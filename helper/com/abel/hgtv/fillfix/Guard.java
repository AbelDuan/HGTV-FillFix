package com.abel.hgtv.fillfix;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Insets;
import android.os.Build;
import android.util.Log;
import android.view.DisplayCutout;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.util.WeakHashMap;

import org.json.JSONObject;

/**
 * 运行时守卫：只改 ExoPlayer 的画面几何，不碰播放器状态。
 *
 * 补丁在 AspectRatioFrameLayout 的两个方法里各插一行 smali：
 *   setResizeMode(int)  -> Guard.record(view, mode)
 *   onMeasure(int,int)  -> Guard.apply(view)
 *
 * 另在播放页刷新控件 / 设置窗口时调用 onPlayerChromeChanged：
 *   - 非沉浸状态显示状态栏，沉浸且控件全部隐藏时才隐藏；
 *   - 状态栏与摄像头缺口只平移/内边距上层控件，不改根布局和视频尺寸。
 */
public final class Guard {
    private static final String TAG = "HGTVFillFix";
    private static final int FIT = 0;
    private static final int FILL = 3;
    private static final int ZOOM = 4;

    private static final WeakHashMap<View, Integer> MODE = new WeakHashMap<View, Integer>();
    private static final WeakHashMap<View, Boolean> FORCED = new WeakHashMap<View, Boolean>();
    private static final WeakHashMap<View, int[]> BASE_PADDING = new WeakHashMap<View, int[]>();
    private static final WeakHashMap<View, int[]> BASE_CONTENT_PADDING = new WeakHashMap<View, int[]>();
    private static final String PREFS = "hgtv_fillfix_prefs";
    private static final String RESUME_KEY = "resume_last_episode";
    private static final String RESUME_TAG = "hgtv_fillfix_resume_row";
    private static volatile boolean resumeHandled;

    private static volatile Field intField;
    private static volatile Field floatField;
    private static volatile Method getter;
    private static volatile boolean probed;

    private Guard() {
    }

    /** setResizeMode 入口：记住用户真正选的模式。 */
    public static void record(View view, int mode) {
        try {
            MODE.put(view, Integer.valueOf(mode));
        } catch (Throwable t) {
            Log.e(TAG, "record", t);
        }
    }

    /** onMeasure 入口：方向不匹配就把本次测量的模式改成 FIT。 */
    public static void apply(View view) {
        try {
            Integer boxed = MODE.get(view);
            int desired = boxed != null ? boxed.intValue() : 0;
            if (desired != FILL && desired != ZOOM) {
                return;
            }
            float ratio = readRatio(view);
            if (!(ratio > 0.0f) || Float.isNaN(ratio) || Float.isInfinite(ratio)) {
                return;
            }
            boolean videoLandscape = ratio >= 1.0f;
            boolean screenLandscape = isLandscape(view);
            boolean force = videoLandscape != screenLandscape;

            Field f = field(view);
            if (f == null) {
                return;
            }
            int target = force ? FIT : desired;
            if (f.getInt(view) != target) {
                f.setInt(view, target);
                Boolean was = FORCED.get(view);
                boolean now = force;
                if (was == null || was.booleanValue() != now) {
                    FORCED.put(view, Boolean.valueOf(now));
                    Log.i(TAG, "mode=" + desired + " ratio=" + ratio
                            + " screenLandscape=" + screenLandscape + " -> resizeMode=" + target);
                }
            }
        } catch (Throwable t) {
            Log.e(TAG, "apply", t);
        }
    }

    /** 播放页控件、系统栏或方向变化后调用。 */
    public static void onPlayerChromeChanged(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            boolean landscape = activity.getResources().getConfiguration().orientation
                    == Configuration.ORIENTATION_LANDSCAPE;
            boolean controlsVisible = readBoolean(activity, "j0", true);
            boolean hideStatusBar = landscape && !controlsVisible;

            int[] cutout = readCutoutInsets(activity);
            int[] bars = readSystemBarInsets(activity);
            int left = Math.max(cutout[0], bars[0]);
            int top = Math.max(cutout[1], bars[1]);
            int right = Math.max(cutout[2], bars[2]);
            int bottom = Math.max(cutout[3], bars[3]);

            applySystemBars(activity, hideStatusBar);
            applyChromeInsets(activity, landscape, left, top, right, bottom);

            Log.i(TAG, "chrome landscape=" + landscape + " controls=" + controlsVisible
                    + " hideStatus=" + hideStatusBar + " cutout=" + rect(cutout)
                    + " bars=" + rect(bars));
        } catch (Throwable t) {
            Log.e(TAG, "chrome", t);
        }
    }


    /** 所有非播放页统一入口：显示状态栏，并只给内容根视图加安全边距。 */
    public static void onActivityResumed(Activity activity) {
        if (activity == null) {
            return;
        }
        if (activity.getClass().getName().indexOf("PhonePlayer") >= 0) {
            onPlayerChromeChanged(activity);
        } else {
            onNonPlayerPage(activity);
        }
    }

    /**
     * 非视频播放页（主页、详情、搜索、设置等）：状态栏常显。
     * 内容根视图只做 padding，不改变窗口 flags 的全屏布局，也不隐藏导航栏的原有行为。
     */
    public static void onNonPlayerPage(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            Window window = activity.getWindow();
            window.clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
            window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
            if (Build.VERSION.SDK_INT >= 21) {
                window.setStatusBarColor(Color.TRANSPARENT);
                window.setNavigationBarColor(Color.TRANSPARENT);
            }
            if (Build.VERSION.SDK_INT >= 29) {
                window.setStatusBarContrastEnforced(false);
                window.setNavigationBarContrastEnforced(false);
            }

            if (Build.VERSION.SDK_INT >= 30) {
                window.setDecorFitsSystemWindows(false);
            }
            if (Build.VERSION.SDK_INT >= 28) {
                WindowManager.LayoutParams attrs = window.getAttributes();
                attrs.layoutInDisplayCutoutMode = 1;
                window.setAttributes(attrs);
            }

            View decor = window.getDecorView();
            int vis = decor.getSystemUiVisibility();
            vis |= View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                    | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                    | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                    | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                    | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION;
            vis &= ~View.SYSTEM_UI_FLAG_FULLSCREEN;
            vis &= ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
            decor.setSystemUiVisibility(vis);

            if (Build.VERSION.SDK_INT >= 30) {
                WindowInsetsController controller = window.getInsetsController();
                if (controller != null) {
                    controller.setSystemBarsBehavior(
                            WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
                    controller.hide(WindowInsets.Type.navigationBars());
                    controller.show(WindowInsets.Type.statusBars());
                    controller.setSystemBarsAppearance(0,
                            WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS);
                }
            }

            int[] insets = readSystemBarInsets(activity);
            int[] cutout = readCutoutInsets(activity);
            int left = Math.max(insets[0], cutout[0]);
            // 竖屏时页面的 X0.j0 顶栏 / 详情 / 搜索页已经按 status_bar_height 自己留出顶部，
            // 再给根视图加一次就成了双倍顶边距；只有横屏（j0 的 top padding 为 0）才需要这里补。
            boolean landscape = activity.getResources().getConfiguration().orientation
                    == Configuration.ORIENTATION_LANDSCAPE;
            int topInset = landscape ? Math.max(insets[1], cutout[1]) : 0;
            int top = topInset;
            int right = Math.max(insets[2], cutout[2]);
            int bottom = cutout[3];

            // 首页推荐是铺满的视频流，状态栏与播放页一致：透明覆盖在视频上。
            // 只把视频流的顶部标签栏往下平移，视频背景继续铺到状态栏下面；
            // 「我的/历史」等普通页面仍整页避开状态栏。
            boolean homeVideo = false;
            View homePage = null;
            if (activity.getClass().getName().indexOf("PhoneMainActivity") >= 0) {
                View pageHost = viewField(activity, "e");
                if (pageHost instanceof ViewGroup && ((ViewGroup) pageHost).getChildCount() > 0) {
                    homePage = ((ViewGroup) pageHost).getChildAt(0);
                    homeVideo = "W0.M".equals(homePage.getClass().getName());
                }
            }
            if (homeVideo) {
                top = 0;
                View topBar = viewField(homePage, "l");
                if (topBar != null) {
                    topBar.setTranslationY(Math.max(0, topInset - topBar.getPaddingTop()));
                }
            }

            View content = activity.findViewById(android.R.id.content);
            if (content != null) {
                int[] base = BASE_CONTENT_PADDING.get(content);
                if (base == null) {
                    base = new int[]{content.getPaddingLeft(), content.getPaddingTop(),
                            content.getPaddingRight(), content.getPaddingBottom()};
                    BASE_CONTENT_PADDING.put(content, base);
                }
                content.setPadding(base[0] + left, base[1] + top,
                        base[2] + right, base[3] + bottom);
            }
        } catch (Throwable t) {
            Log.e(TAG, "pageChrome", t);
        }
    }

    /** 在设置页播放设置末尾追加「启动时继续上次播放」开关。 */
    public static void installResumeSetting(Activity activity) {
        if (activity == null) {
            return;
        }
        onNonPlayerPage(activity);
        try {
            Object section = fieldValue(activity, "r");
            if (section != null && !"PLAYBACK".equals(String.valueOf(section))) {
                return;
            }
            View container = viewField(activity, "e");
            if (!(container instanceof LinearLayout)) {
                return;
            }
            LinearLayout parent = (LinearLayout) container;
            for (int i = 0; i < parent.getChildCount(); i++) {
                View child = parent.getChildAt(i);
                if (RESUME_TAG.equals(child.getTag())) {
                    return;
                }
            }

            final Context ctx = activity;
            final SharedPreferences prefs = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            boolean enabled = prefs.getBoolean(RESUME_KEY, true);

            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(ctx, 20), dp(ctx, 16), dp(ctx, 20), dp(ctx, 16));
            row.setTag(RESUME_TAG);
            android.graphics.drawable.GradientDrawable rowBg =
                    new android.graphics.drawable.GradientDrawable();
            rowBg.setColor(0xFF23272E);
            rowBg.setCornerRadius(dp(ctx, 18));
            row.setBackground(rowBg);

            LinearLayout textColumn = new LinearLayout(ctx);
            textColumn.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams textLp = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
            textColumn.setLayoutParams(textLp);
            TextView title = new TextView(ctx);
            title.setText("启动时继续上次播放");
            title.setTextColor(0xFFFFFFFF);
            title.setTextSize(15);
            TextView desc = new TextView(ctx);
            desc.setText("打开应用后自动回到上次观看的剧集和进度；默认开启");
            desc.setTextColor(0xFFB8B8B8);
            desc.setTextSize(12);
            desc.setPadding(0, dp(ctx, 3), dp(ctx, 8), 0);
            textColumn.addView(title);
            textColumn.addView(desc);
            row.addView(textColumn);

            final Switch toggle = new Switch(ctx);
            toggle.setChecked(enabled);
            row.addView(toggle);
            toggle.setOnCheckedChangeListener((buttonView, isChecked) ->
                    prefs.edit().putBoolean(RESUME_KEY, isChecked).apply());
            row.setOnClickListener(v -> toggle.toggle());

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.leftMargin = dp(ctx, 8);
            lp.rightMargin = dp(ctx, 8);
            lp.topMargin = dp(ctx, 14);
            int insertAt = parent.getChildCount();
            for (int i = 0; i < parent.getChildCount(); i++) {
                View child = parent.getChildAt(i);
                if (child instanceof TextView) {
                    CharSequence text = ((TextView) child).getText();
                    if (text != null && text.toString().startsWith("HGTV")) {
                        insertAt = i;
                        break;
                    }
                }
            }
            parent.addView(row, insertAt, lp);
        } catch (Throwable t) {
            Log.e(TAG, "resumeSetting", t);
        }
    }

    /** 主页 onCreate 末尾调用：默认开启时，自动打开上次观看的剧集和进度。 */
    public static void maybeAutoResume(Activity activity) {
        if (activity == null || resumeHandled) {
            return;
        }
        resumeHandled = true;
        try {
            SharedPreferences prefs = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            if (!prefs.getBoolean(RESUME_KEY, true)) {
                return;
            }
            File dir = new File(activity.getFilesDir(), "library/progress");
            File[] files = dir.listFiles();
            if (files == null || files.length == 0) {
                return;
            }
            JSONObject best = null;
            long bestTime = Long.MIN_VALUE;
            File bestFile = null;
            for (File file : files) {
                if (!file.isFile() || !file.getName().endsWith(".json")) {
                    continue;
                }
                try {
                    String text = readFile(file);
                    JSONObject obj = new JSONObject(text);
                    long updated = obj.optLong("updatedAt", 0L);
                    if (updated == 0L) {
                        updated = file.lastModified();
                    }
                    if (updated > bestTime) {
                        bestTime = updated;
                        best = obj;
                        bestFile = file;
                    }
                } catch (Throwable ignored) {
                    // 跳过损坏的进度文件
                }
            }
            if (best == null) {
                return;
            }
            JSONObject series = best.optJSONObject("series");
            if (series == null) {
                return;
            }
            String seriesId = series.optString("id", "");
            int episode = best.optInt("episodeIndex", -1);
            if (seriesId.length() == 0 || episode < 0) {
                return;
            }
            Intent intent = new Intent();
            intent.setClassName(activity, "com.hgtv.star.phone.PhonePlayerOpaqueActivity");
            intent.putExtra("series_id", seriesId);
            intent.putExtra("title", series.optString("title", ""));
            intent.putExtra("episode", episode);
            long position = best.optLong("position", 0L);
            if (position > 0L) {
                intent.putExtra("position_ms", position);
            }
            int bookType = series.optInt("bookType", 0);
            if (bookType > 0) {
                intent.putExtra("bookType", bookType);
            }
            if (activity.getResources().getConfiguration().orientation
                    == Configuration.ORIENTATION_LANDSCAPE) {
                intent.putExtra("fullscreen", true);
            }
            Log.i(TAG, "autoResume series=" + seriesId + " episode=" + episode
                    + " position=" + position + " file=" + (bestFile == null ? "?" : bestFile.getName()));
            activity.startActivity(intent);
        } catch (Throwable t) {
            Log.e(TAG, "autoResume", t);
        }
    }

    private static String readFile(File file) throws Exception {
        BufferedReader reader = null;
        try {
            reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            return sb.toString();
        } finally {
            if (reader != null) {
                try {
                    reader.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static Object fieldValue(Object target, String name) {
        Class<?> cls = target.getClass();
        while (cls != null) {
            try {
                Field f = cls.getDeclaredField(name);
                f.setAccessible(true);
                return f.get(target);
            } catch (NoSuchFieldException ignored) {
                cls = cls.getSuperclass();
            } catch (Throwable t) {
                Log.e(TAG, "value " + name, t);
                return null;
            }
        }
        return null;
    }

    private static int dp(Context context, int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static String rect(int[] r) {
        return r[0] + "," + r[1] + "," + r[2] + "," + r[3];
    }

    /** 显示/隐藏系统栏，不要求 Activity 重新布局。 */
    private static void applySystemBars(Activity activity, boolean hideStatusBar) {
        Window window = activity.getWindow();
        if (hideStatusBar) {
            window.addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        }
        if (Build.VERSION.SDK_INT >= 21) {
            window.setStatusBarColor(Color.TRANSPARENT);
            window.setNavigationBarColor(Color.TRANSPARENT);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            window.setStatusBarContrastEnforced(false);
            window.setNavigationBarContrastEnforced(false);
        }

        View decor = window.getDecorView();
        int vis = decor.getSystemUiVisibility();
        vis |= View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION;
        if (hideStatusBar) {
            vis |= View.SYSTEM_UI_FLAG_FULLSCREEN;
        } else {
            vis &= ~View.SYSTEM_UI_FLAG_FULLSCREEN;
        }
        decor.setSystemUiVisibility(vis);

        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController controller = window.getInsetsController();
            if (controller != null) {
                controller.setSystemBarsBehavior(
                        WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
                controller.hide(WindowInsets.Type.navigationBars());
                if (hideStatusBar) {
                    controller.hide(WindowInsets.Type.statusBars());
                } else {
                    controller.show(WindowInsets.Type.statusBars());
                }
            }
        }
    }

    /** 只移动/加内边距到覆盖控件上，根布局和视频本体保持不动。 */
    private static void applyChromeInsets(Activity activity, boolean landscape,
                                          int left, int top, int right, int bottom) {
        View portraitTop = viewField(activity, "C");
        if (portraitTop != null) {
            pinTop(portraitTop, left, top, right);
        }
        View landTop = viewField(activity, "o");
        if (landTop != null) {
            pinTop(landTop, left, top, right);
        }
        View landInfo = viewField(activity, "N");
        if (landInfo != null) {
            pinTop(landInfo, left, top, right);
        }
        View landBottom = viewField(activity, "p");
        if (landBottom != null) {
            pinBottom(landBottom, left, bottom, right);
        }
        if (!landscape) {
            View page = viewField(activity, "g");
            if (page != null) {
                View infoColumn = viewField(page, "u");
                if (infoColumn != null) {
                    pinBottom(infoColumn, left, bottom, right);
                }
            }
        }
    }

    private static void pinTop(View view, int left, int top, int right) {
        setSidePadding(view, left, right);
        view.setTranslationY(top);
    }

    private static void pinBottom(View view, int left, int bottom, int right) {
        setSidePadding(view, left, right);
        view.setTranslationY(-bottom);
    }

    private static void setSidePadding(View view, int left, int right) {
        int[] base = BASE_PADDING.get(view);
        if (base == null) {
            base = new int[]{view.getPaddingLeft(), view.getPaddingRight()};
            BASE_PADDING.put(view, base);
        }
        int newLeft = base[0] + left;
        int newRight = base[1] + right;
        if (view.getPaddingLeft() != newLeft || view.getPaddingRight() != newRight) {
            view.setPadding(newLeft, view.getPaddingTop(), newRight, view.getPaddingBottom());
        }
    }

    private static int[] readCutoutInsets(Activity activity) {
        int[] out = new int[4];
        if (Build.VERSION.SDK_INT < 28) {
            return out;
        }
        WindowInsets wi = activity.getWindow().getDecorView().getRootWindowInsets();
        if (wi == null) {
            return out;
        }
        DisplayCutout cutout = wi.getDisplayCutout();
        if (cutout != null) {
            out[0] = cutout.getSafeInsetLeft();
            out[1] = cutout.getSafeInsetTop();
            out[2] = cutout.getSafeInsetRight();
            out[3] = cutout.getSafeInsetBottom();
        }
        return out;
    }

    private static int[] readSystemBarInsets(Activity activity) {
        int[] out = new int[4];
        if (Build.VERSION.SDK_INT < 20) {
            return out;
        }
        WindowInsets wi = activity.getWindow().getDecorView().getRootWindowInsets();
        if (wi == null) {
            return out;
        }
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                Insets insets = wi.getInsetsIgnoringVisibility(
                        WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                out[0] = insets.left;
                out[1] = insets.top;
                out[2] = insets.right;
                out[3] = insets.bottom;
            } else {
                out[0] = wi.getSystemWindowInsetLeft();
                out[1] = wi.getSystemWindowInsetTop();
                out[2] = wi.getSystemWindowInsetRight();
                out[3] = wi.getSystemWindowInsetBottom();
            }
        } catch (Throwable t) {
            Log.e(TAG, "insets", t);
        }
        return out;
    }

    private static boolean readBoolean(Activity activity, String name, boolean fallback) {
        Class<?> cls = activity.getClass();
        while (cls != null) {
            try {
                Field f = cls.getDeclaredField(name);
                f.setAccessible(true);
                return f.getBoolean(activity);
            } catch (NoSuchFieldException ignored) {
                cls = cls.getSuperclass();
            } catch (Throwable t) {
                Log.e(TAG, "field " + name, t);
                return fallback;
            }
        }
        return fallback;
    }

    private static View viewField(Activity activity, String name) {
        return viewField((Object) activity, name);
    }

    private static View viewField(Object target, String name) {
        Class<?> cls = target.getClass();
        while (cls != null) {
            try {
                Field f = cls.getDeclaredField(name);
                f.setAccessible(true);
                Object value = f.get(target);
                return value instanceof View ? (View) value : null;
            } catch (NoSuchFieldException ignored) {
                cls = cls.getSuperclass();
            } catch (Throwable t) {
                Log.e(TAG, "field " + name, t);
                return null;
            }
        }
        return null;
    }

    private static float readRatio(View view) throws IllegalAccessException {
        Field f = floatField;
        if (f == null) {
            probe(view);
            f = floatField;
            if (f == null) {
                return 0.0f;
            }
        }
        return f.getFloat(view);
    }

    private static Field field(View view) throws IllegalAccessException {
        Field f = intField;
        if (f != null) {
            return f;
        }
        probe(view);
        return intField;
    }

    /**
     * AspectRatioFrameLayout 的私有字段名会被 R8 改掉，只能运行时找：
     *  - resizeMode：值等于 getResizeMode() 的唯一 int 字段（找不到 getter 时取唯一 int 字段）
     *  - aspectRatio：唯一的 float 字段
     */
    private static synchronized void probe(View view) {
        if (probed) {
            return;
        }
        probed = true;
        Class<?> cls = view.getClass();
        try {
            getter = cls.getDeclaredMethod("getResizeMode");
        } catch (Throwable ignored) {
            getter = null;
        }
        int current = -1;
        try {
            if (getter != null) {
                Object r = getter.invoke(view);
                if (r instanceof Integer) {
                    current = ((Integer) r).intValue();
                }
            }
        } catch (Throwable ignored) {
            current = -1;
        }

        Field intsSingle = null;
        int intCount = 0;
        Field intsMatch = null;
        int matchCount = 0;
        Field floatSingle = null;
        int floatCount = 0;
        for (Field f : cls.getDeclaredFields()) {
            try {
                f.setAccessible(true);
                if (f.getType() == int.class) {
                    intCount++;
                    intsSingle = f;
                    if (current >= 0 && f.getInt(view) == current) {
                        matchCount++;
                        intsMatch = f;
                    }
                } else if (f.getType() == float.class) {
                    floatCount++;
                    floatSingle = f;
                }
            } catch (Throwable ignored) {
                // 跳过不可读字段
            }
        }
        if (matchCount == 1) {
            intField = intsMatch;
        } else if (current < 0 && intCount == 1) {
            intField = intsSingle;
        }
        if (floatCount == 1) {
            floatField = floatSingle;
        }
        Log.i(TAG, "probe: int=" + (intField == null ? "null" : intField.getName())
                + " float=" + (floatField == null ? "null" : floatField.getName())
                + " (intCount=" + intCount + " match=" + matchCount + " floatCount=" + floatCount + ")");
    }

    private static boolean isLandscape(View view) {
        Configuration cfg = view.getResources().getConfiguration();
        if (cfg.orientation == Configuration.ORIENTATION_LANDSCAPE) {
            return true;
        }
        if (cfg.orientation == Configuration.ORIENTATION_PORTRAIT) {
            return false;
        }
        return view.getResources().getDisplayMetrics().widthPixels
                > view.getResources().getDisplayMetrics().heightPixels;
    }
}
