package com.abel.hgtv.fillfix;

import android.content.res.Configuration;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

/**
 * 运行时守卫：只改 ExoPlayer 的画面几何，不碰播放器状态。
 *
 * 补丁在 AspectRatioFrameLayout 的两个方法里各插一行 smali：
 *   setResizeMode(int)  -> Guard.record(view, mode)
 *   onMeasure(int,int)  -> Guard.apply(view)
 */
public final class Guard {
    private static final String TAG = "HGTVFillFix";
    private static final int FIT = 0;
    private static final int FILL = 3;
    private static final int ZOOM = 4;

    private static final WeakHashMap<View, Integer> MODE = new WeakHashMap<View, Integer>();
    private static final WeakHashMap<View, Boolean> FORCED = new WeakHashMap<View, Boolean>();

    private static volatile Field intField;
    private static volatile Field floatField;
    private static volatile Method getter;
    private static volatile boolean probed;

    // 首页推荐自动重试：官方接口偶发 20s 超时 / v5 空响应时，恢复分类会直接
    // 判死并显示「加载失败，点此重试」。这里在同一条恢复路径（S0.m）上自动
    // 重试，限流/抖动窗口过去后即可继续播放。
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final long RETRY_WINDOW_MS = 45000L;
    private static final int MAX_RETRIES = 4;
    private static int retryIndex = Integer.MIN_VALUE;
    private static long retryWindowStart = 0L;
    private static int retryCount = 0;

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

    /** 首页条目加载失败时决定是否自动重试（按条目索引、45s 窗口计数，最多 4 次）。 */
    public static boolean allowFeedRetry(int index) {
        synchronized (Guard.class) {
            long now = SystemClock.elapsedRealtime();
            if (index != retryIndex || now - retryWindowStart > RETRY_WINDOW_MS) {
                retryIndex = index;
                retryWindowStart = now;
                retryCount = 0;
            }
            if (retryCount >= MAX_RETRIES) {
                return false;
            }
            retryCount++;
            return true;
        }
    }

    /**
     * 延迟后重新走一遍当前条目的加载（与「点此重试」同一入口 S0.m(JIZ)）。
     * 延迟逐次递增：1.5s / 3.5s / 7s / 12s。
     */
    public static void scheduleFeedRetry(final Object feed, final long token, final int index) {
        int attempt;
        synchronized (Guard.class) {
            attempt = retryCount;
        }
        long delayMs = attempt <= 1 ? 1500L : attempt == 2 ? 3500L : attempt == 3 ? 7000L : 12000L;
        try {
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    try {
                        Method m = feed.getClass().getMethod("m", long.class, int.class, boolean.class);
                        m.setAccessible(true);
                        m.invoke(feed, Long.valueOf(token), Integer.valueOf(index), Boolean.FALSE);
                        Log.i(TAG, "feed retry dispatch index=" + index);
                    } catch (Throwable t) {
                        Log.e(TAG, "feed retry invoke failed", t);
                    }
                }
            }, delayMs);
            Log.i(TAG, "feed retry scheduled index=" + index + " attempt=" + attempt + " delay=" + delayMs);
        } catch (Throwable t) {
            Log.e(TAG, "feed retry schedule failed", t);
        }
    }

    /** 记录首页条目加载失败的异常链，便于排查上游接口问题。 */
    public static void logFeedError(Throwable t) {
        if (t == null) {
            return;
        }
        try {
            StringBuilder sb = new StringBuilder();
            Throwable cur = t;
            for (int i = 0; cur != null && i < 4; i++) {
                if (i > 0) {
                    sb.append(" <- ");
                }
                sb.append(cur.getClass().getSimpleName()).append(": ").append(String.valueOf(cur.getMessage()));
                Throwable next = cur.getCause();
                if (next == cur) {
                    break;
                }
                cur = next;
            }
            Log.w(TAG, "feed load failed: " + sb);
        } catch (Throwable ignored) {
        }
    }

    /** 首页解析阶段标记（诊断用，不影响流程）。 */
    public static void feedStageNote(String stage) {
        Log.i(TAG, "feed stage: " + stage);
    }
}
