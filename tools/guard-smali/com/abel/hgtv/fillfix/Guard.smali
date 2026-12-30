.class public final Lcom/abel/hgtv/fillfix/Guard;
.super Ljava/lang/Object;
.source "Guard.java"


# static fields
.field private static final BASE_CONTENT_PADDING:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "[I>;"
        }
    .end annotation
.end field

.field private static final BASE_PADDING:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "[I>;"
        }
    .end annotation
.end field

.field private static final FILL:I = 0x3

.field private static final FIT:I = 0x0

.field private static final FORCED:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final MODE:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final PREFS:Ljava/lang/String; = "hgtv_fillfix_prefs"

.field private static final RESUME_KEY:Ljava/lang/String; = "resume_last_episode"

.field private static final RESUME_TAG:Ljava/lang/String; = "hgtv_fillfix_resume_row"

.field private static final TAG:Ljava/lang/String; = "HGTVFillFix"

.field private static final ZOOM:I = 0x4

.field private static volatile floatField:Ljava/lang/reflect/Field;

.field private static volatile getter:Ljava/lang/reflect/Method;

.field private static volatile intField:Ljava/lang/reflect/Field;

.field private static volatile probed:Z

.field private static volatile resumeHandled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    .line 52
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    .line 53
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->BASE_PADDING:Ljava/util/WeakHashMap;

    .line 54
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->BASE_CONTENT_PADDING:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/view/View;)V
    .locals 9

    .line 80
    const-string v0, "HGTVFillFix"

    .line 0
    const-string v1, "mode="

    .line 80
    :try_start_0
    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 81
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x3

    if-eq v2, v4, :cond_1

    const/4 v4, 0x4

    if-eq v2, v4, :cond_1

    goto/16 :goto_4

    .line 85
    :cond_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readRatio(Landroid/view/View;)F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-lez v5, :cond_8

    .line 86
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_8

    invoke-static {v4}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_4

    :cond_2
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_3

    const/4 v5, 0x1

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    .line 90
    :goto_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->isLandscape(Landroid/view/View;)Z

    move-result v7

    if-eq v5, v7, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    .line 93
    :goto_2
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->field(Landroid/view/View;)Ljava/lang/reflect/Field;

    move-result-object v5

    if-nez v5, :cond_5

    goto :goto_4

    :cond_5
    if-eqz v6, :cond_6

    goto :goto_3

    :cond_6
    move v3, v2

    .line 98
    :goto_3
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    if-eq v8, v3, :cond_8

    .line 99
    invoke-virtual {v5, p0, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 100
    sget-object v5, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    if-eqz v8, :cond_7

    .line 102
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eq v8, v6, :cond_8

    .line 103
    :cond_7
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v5, p0, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ratio="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " screenLandscape="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " -> resizeMode="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    :goto_4
    return-void

    :catchall_0
    move-exception p0

    .line 109
    const-string v1, "apply"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static applyChromeInsets(Landroid/app/Activity;ZIIII)V
    .locals 1

    .line 507
    const-string v0, "C"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 509
    invoke-static {v0, p2, p3, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinTop(Landroid/view/View;III)V

    .line 511
    :cond_0
    const-string v0, "o"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 513
    invoke-static {v0, p2, p3, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinTop(Landroid/view/View;III)V

    .line 515
    :cond_1
    const-string v0, "N"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 517
    invoke-static {v0, p2, p3, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinTop(Landroid/view/View;III)V

    .line 519
    :cond_2
    const-string p3, "p"

    invoke-static {p0, p3}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 521
    invoke-static {p3, p2, p5, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinBottom(Landroid/view/View;III)V

    :cond_3
    if-nez p1, :cond_4

    .line 524
    const-string p1, "g"

    invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 526
    const-string p1, "u"

    invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 528
    invoke-static {p0, p2, p5, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinBottom(Landroid/view/View;III)V

    :cond_4
    return-void
.end method

.method private static applySystemBars(Landroid/app/Activity;Z)V
    .locals 3

    .line 460
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x400

    if-eqz p1, :cond_0

    .line 462
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 464
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 466
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 467
    invoke-virtual {p0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 468
    invoke-virtual {p0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 470
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_2

    .line 471
    invoke-virtual {p0, v2}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 472
    invoke-virtual {p0, v2}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 475
    :cond_2
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 476
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    or-int/lit16 v2, v1, 0x1702

    if-eqz p1, :cond_3

    or-int/lit16 v1, v1, 0x1706

    goto :goto_1

    :cond_3
    and-int/lit8 v1, v2, -0x5

    .line 487
    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 489
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_5

    .line 490
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_5

    const/4 v0, 0x2

    .line 492
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 494
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    if-eqz p1, :cond_4

    .line 496
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p1

    invoke-interface {p0, p1}, Landroid/view/WindowInsetsController;->hide(I)V

    return-void

    .line 498
    :cond_4
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p1

    invoke-interface {p0, p1}, Landroid/view/WindowInsetsController;->show(I)V

    :cond_5
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    .line 451
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static field(Landroid/view/View;)Ljava/lang/reflect/Field;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 657
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    return-object v0

    .line 661
    :cond_0
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 662
    sget-object p0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method private static fieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 434
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 437
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 438
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 439
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "value "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HGTVFillFix"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    .line 441
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static installResumeSetting(Landroid/app/Activity;)V
    .locals 13

    if-nez p0, :cond_0

    goto :goto_1

    .line 257
    :cond_0
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->onNonPlayerPage(Landroid/app/Activity;)V

    .line 259
    :try_start_0
    const-string v0, "r"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->fieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 260
    const-string v1, "PLAYBACK"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 263
    :cond_1
    const-string v0, "e"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 264
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_2

    goto :goto_1

    .line 267
    :cond_2
    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 268
    :goto_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "hgtv_fillfix_resume_row"

    if-ge v2, v3, :cond_4

    .line 269
    :try_start_1
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 270
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    :goto_1
    return-void

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 276
    :cond_4
    const-string v2, "hgtv_fillfix_prefs"

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 277
    const-string v3, "resume_last_episode"

    const/4 v5, 0x1

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 279
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 280
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 281
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v8, 0x14

    .line 282
    invoke-static {p0, v8}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v8}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v6, v9, v10, v8, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 283
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 284
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v7, -0xdcd8d2

    .line 286
    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v7, 0x12

    .line 287
    invoke-static {p0, v7}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 288
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 290
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 291
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 292
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v5, v1, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 294
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 296
    const-string v7, "\u542f\u52a8\u65f6\u7ee7\u7eed\u4e0a\u6b21\u64ad\u653e"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, -0x1

    .line 297
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41700000    # 15.0f

    .line 298
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 299
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 300
    const-string v10, "\u6253\u5f00\u5e94\u7528\u540e\u81ea\u52a8\u56de\u5230\u4e0a\u6b21\u89c2\u770b\u7684\u5267\u96c6\u548c\u8fdb\u5ea6\uff1b\u9ed8\u8ba4\u5f00\u542f"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v10, -0x474748

    .line 301
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41400000    # 12.0f

    .line 302
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v10, 0x3

    .line 303
    invoke-static {p0, v10}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v10

    const/16 v11, 0x8

    invoke-static {p0, v11}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v9, v1, v10, v12, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 304
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    new-instance v4, Landroid/widget/Switch;

    invoke-direct {v4, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 309
    invoke-virtual {v4, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 310
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    new-instance v3, Lcom/abel/hgtv/fillfix/Guard$0;

    invoke-direct {v3, v2}, Lcom/abel/hgtv/fillfix/Guard$0;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v4, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 313
    new-instance v2, Lcom/abel/hgtv/fillfix/Guard$1;

    invoke-direct {v2, v4}, Lcom/abel/hgtv/fillfix/Guard$1;-><init>(Landroid/widget/Switch;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 317
    invoke-static {p0, v11}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 318
    invoke-static {p0, v11}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v3, 0xe

    .line 319
    invoke-static {p0, v3}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 320
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    .line 321
    :goto_2
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 322
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 323
    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_5

    .line 324
    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 325
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "HGTV"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    move p0, v1

    goto :goto_3

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 331
    :cond_6
    :goto_3
    invoke-virtual {v0, v6, p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 333
    const-string v0, "HGTVFillFix"

    const-string v1, "resumeSetting"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static isLandscape(Landroid/view/View;)Z
    .locals 4

    .line 731
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 732
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    return v3

    .line 735
    :cond_0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x0

    if-ne v0, v3, :cond_1

    return v1

    .line 738
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 739
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v0, p0, :cond_2

    return v3

    :cond_2
    return v1
.end method

.method static synthetic lambda$installResumeSetting$0(Landroid/content/SharedPreferences;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 312
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "resume_last_episode"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static synthetic lambda$installResumeSetting$1(Landroid/widget/Switch;Landroid/view/View;)V
    .locals 0

    .line 313
    invoke-virtual {p0}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

.method public static maybeAutoResume(Landroid/app/Activity;)V
    .locals 20

    move-object/from16 v0, p0

    .line 339
    const-string v1, "bookType"

    const-string v2, "title"

    const-string v3, ""

    const-string v4, "HGTVFillFix"

    if-eqz v0, :cond_e

    sget-boolean v5, Lcom/abel/hgtv/fillfix/Guard;->resumeHandled:Z

    if-eqz v5, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v5, 0x1

    .line 342
    sput-boolean v5, Lcom/abel/hgtv/fillfix/Guard;->resumeHandled:Z

    .line 344
    :try_start_0
    const-string v6, "hgtv_fillfix_prefs"

    const/4 v7, 0x0

    invoke-virtual {v0, v6, v7}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 345
    const-string v8, "resume_last_episode"

    invoke-interface {v6, v8, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_3

    .line 348
    :cond_1
    new-instance v6, Ljava/io/File;

    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "library/progress"

    invoke-direct {v6, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 349
    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_e

    .line 350
    array-length v8, v6

    if-nez v8, :cond_2

    goto/16 :goto_3

    .line 356
    :cond_2
    array-length v8, v6

    const/4 v9, 0x0

    const-wide/high16 v10, -0x8000000000000000L

    move-wide v11, v10

    const/4 v13, 0x0

    move-object v10, v9

    :goto_0
    const-wide/16 v14, 0x0

    if-ge v13, v8, :cond_6

    aget-object v16, v6, v13

    .line 357
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->isFile()Z

    move-result v17

    if-eqz v17, :cond_5

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v7, ".json"

    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v5, :cond_3

    goto :goto_1

    .line 361
    :cond_3
    :try_start_1
    invoke-static/range {v16 .. v16}, Lcom/abel/hgtv/fillfix/Guard;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    .line 362
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 363
    const-string v5, "updatedAt"

    invoke-virtual {v7, v5, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v18

    cmp-long v5, v18, v14

    if-nez v5, :cond_4

    .line 365
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->lastModified()J

    move-result-wide v18
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    cmp-long v5, v18, v11

    if-lez v5, :cond_5

    move-object v9, v7

    move-object/from16 v10, v16

    move-wide/from16 v11, v18

    :catchall_0
    :cond_5
    :goto_1
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x1

    const/4 v7, 0x0

    goto :goto_0

    :cond_6
    if-nez v9, :cond_7

    goto/16 :goto_3

    .line 379
    :cond_7
    :try_start_2
    const-string v5, "series"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_8

    goto/16 :goto_3

    .line 383
    :cond_8
    const-string v6, "id"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 384
    const-string v7, "episodeIndex"

    const/4 v8, -0x1

    invoke-virtual {v9, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 385
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_e

    if-gez v7, :cond_9

    goto/16 :goto_3

    .line 388
    :cond_9
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    .line 389
    const-string v11, "com.hgtv.star.phone.PhonePlayerOpaqueActivity"

    invoke-virtual {v8, v0, v11}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 390
    const-string v11, "series_id"

    invoke-virtual {v8, v11, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 391
    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 392
    const-string v2, "episode"

    invoke-virtual {v8, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 393
    const-string v2, "position"

    invoke-virtual {v9, v2, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v9, v2, v14

    if-lez v9, :cond_a

    .line 395
    const-string v9, "position_ms"

    invoke-virtual {v8, v9, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    :cond_a
    const/4 v9, 0x0

    .line 397
    invoke-virtual {v5, v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    if-lez v5, :cond_b

    .line 399
    invoke-virtual {v8, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 401
    :cond_b
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x2

    if-ne v1, v5, :cond_c

    .line 403
    const-string v1, "fullscreen"

    const/4 v5, 0x1

    invoke-virtual {v8, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 405
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "autoResume series="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " episode="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " position="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " file="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v10, :cond_d

    .line 406
    const-string v2, "?"

    goto :goto_2

    :cond_d
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 405
    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    invoke-virtual {v0, v8}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 409
    const-string v1, "autoResume"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_e
    :goto_3
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 148
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PhonePlayer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    .line 149
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->onPlayerChromeChanged(Landroid/app/Activity;)V

    return-void

    .line 151
    :cond_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->onNonPlayerPage(Landroid/app/Activity;)V

    return-void
.end method

.method public static onNonPlayerPage(Landroid/app/Activity;)V
    .locals 13

    if-nez p0, :cond_0

    goto/16 :goto_1

    .line 164
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    .line 165
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    const/high16 v1, -0x80000000

    .line 166
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 167
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    .line 168
    invoke-virtual {v0, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 169
    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 171
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_2

    .line 172
    invoke-virtual {v0, v3}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 173
    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 176
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_3

    .line 177
    invoke-virtual {v0, v3}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 179
    :cond_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    const/4 v5, 0x1

    if-lt v1, v4, :cond_4

    .line 180
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 181
    iput v5, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 182
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 185
    :cond_4
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 186
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v4

    or-int/lit16 v4, v4, 0x1702

    and-int/lit16 v4, v4, -0x2005

    .line 194
    invoke-virtual {v1, v4}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 196
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v4, 0x2

    if-lt v1, v2, :cond_5

    .line 197
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 199
    invoke-interface {v0, v4}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 201
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 202
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->show(I)V

    const/16 v1, 0x8

    .line 203
    invoke-interface {v0, v3, v1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 208
    :cond_5
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readSystemBarInsets(Landroid/app/Activity;)[I

    move-result-object v0

    .line 209
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readCutoutInsets(Landroid/app/Activity;)[I

    move-result-object v1

    .line 210
    aget v2, v0, v3

    aget v6, v1, v3

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 211
    aget v6, v0, v5

    aget v7, v1, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 213
    aget v0, v0, v4

    aget v7, v1, v4

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v7, 0x3

    .line 214
    aget v1, v1, v7

    .line 221
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "PhoneMainActivity"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    if-ltz v8, :cond_6

    .line 222
    const-string v8, "e"

    invoke-static {p0, v8}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 223
    instance-of v9, v8, Landroid/view/ViewGroup;

    if-eqz v9, :cond_6

    move-object v9, v8

    check-cast v9, Landroid/view/ViewGroup;

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    if-lez v9, :cond_6

    .line 224
    check-cast v8, Landroid/view/ViewGroup;

    invoke-virtual {v8, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 225
    const-string v9, "W0.M"

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_0

    :cond_6
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    if-eqz v9, :cond_8

    .line 230
    const-string v9, "l"

    invoke-static {v8, v9}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_7

    int-to-float v6, v6

    .line 232
    invoke-virtual {v8, v6}, Landroid/view/View;->setTranslationY(F)V

    :cond_7
    const/4 v6, 0x0

    :cond_8
    const v8, 0x1020002

    .line 236
    invoke-virtual {p0, v8}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 238
    sget-object v8, Lcom/abel/hgtv/fillfix/Guard;->BASE_CONTENT_PADDING:Ljava/util/WeakHashMap;

    invoke-virtual {v8, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    if-nez v9, :cond_9

    .line 240
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v10

    .line 241
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    filled-new-array {v9, v10, v11, v12}, [I

    move-result-object v9

    .line 242
    invoke-virtual {v8, p0, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    :cond_9
    aget v3, v9, v3

    add-int/2addr v3, v2

    aget v2, v9, v5

    add-int/2addr v2, v6

    aget v4, v9, v4

    add-int/2addr v4, v0

    aget v0, v9, v7

    add-int/2addr v0, v1

    invoke-virtual {p0, v3, v2, v4, v0}, Landroid/view/View;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_a
    :goto_1
    return-void

    :catchall_0
    move-exception p0

    .line 248
    const-string v0, "HGTVFillFix"

    const-string v1, "pageChrome"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static onPlayerChromeChanged(Landroid/app/Activity;)V
    .locals 15

    .line 115
    const-string v1, "HGTVFillFix"

    .line 0
    const-string v0, "chrome landscape="

    if-nez p0, :cond_0

    return-void

    .line 119
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_1

    const/4 v7, 0x1

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    .line 121
    :goto_0
    const-string v2, "j0"

    invoke-static {p0, v2, v5}, Lcom/abel/hgtv/fillfix/Guard;->readBoolean(Landroid/app/Activity;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v7, :cond_2

    if-nez v2, :cond_2

    const/4 v12, 0x1

    goto :goto_1

    :cond_2
    const/4 v12, 0x0

    .line 124
    :goto_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readCutoutInsets(Landroid/app/Activity;)[I

    move-result-object v13

    .line 125
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readSystemBarInsets(Landroid/app/Activity;)[I

    move-result-object v14

    .line 126
    aget v6, v13, v4

    aget v4, v14, v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 127
    aget v4, v13, v5

    aget v5, v14, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 128
    aget v4, v13, v3

    aget v3, v14, v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/4 v3, 0x3

    .line 129
    aget v4, v13, v3

    aget v3, v14, v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 131
    invoke-static {p0, v12}, Lcom/abel/hgtv/fillfix/Guard;->applySystemBars(Landroid/app/Activity;Z)V

    move-object v6, p0

    .line 132
    invoke-static/range {v6 .. v11}, Lcom/abel/hgtv/fillfix/Guard;->applyChromeInsets(Landroid/app/Activity;ZIIII)V

    .line 134
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " controls="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " hideStatus="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " cutout="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-static {v13}, Lcom/abel/hgtv/fillfix/Guard;->rect([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " bars="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    invoke-static {v14}, Lcom/abel/hgtv/fillfix/Guard;->rect([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 134
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 138
    const-string v0, "chrome"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static pinBottom(Landroid/view/View;III)V
    .locals 0

    .line 540
    invoke-static {p0, p1, p3}, Lcom/abel/hgtv/fillfix/Guard;->setSidePadding(Landroid/view/View;II)V

    neg-int p1, p2

    int-to-float p1, p1

    .line 541
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private static pinTop(Landroid/view/View;III)V
    .locals 0

    .line 535
    invoke-static {p0, p1, p3}, Lcom/abel/hgtv/fillfix/Guard;->setSidePadding(Landroid/view/View;II)V

    int-to-float p1, p2

    .line 536
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private static declared-synchronized probe(Landroid/view/View;)V
    .locals 15

    const-class v0, Lcom/abel/hgtv/fillfix/Guard;

    monitor-enter v0

    .line 671
    :try_start_0
    sget-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v1, :cond_0

    .line 672
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 674
    :try_start_1
    sput-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z

    .line 675
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 677
    :try_start_2
    const-string v5, "getResizeMode"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 679
    :catchall_0
    :try_start_3
    sput-object v4, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :goto_0
    const/4 v5, -0x1

    .line 683
    :try_start_4
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    if-eqz v6, :cond_1

    .line 684
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    invoke-virtual {v6, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 685
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_1

    .line 686
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 699
    :catchall_1
    :cond_1
    :try_start_5
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v6, v2

    move-object v9, v4

    move-object v10, v9

    move-object v11, v10

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v3, v6, :cond_5

    aget-object v12, v2, v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 701
    :try_start_6
    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 702
    invoke-virtual {v12}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-ne v13, v14, :cond_3

    add-int/lit8 v7, v7, 0x1

    if-ltz v5, :cond_2

    .line 705
    :try_start_7
    invoke-virtual {v12, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-ne v10, v5, :cond_2

    add-int/lit8 v4, v4, 0x1

    move-object v9, v12

    move-object v10, v9

    goto :goto_2

    :catchall_2
    :cond_2
    move-object v10, v12

    goto :goto_2

    .line 709
    :cond_3
    :try_start_8
    invoke-virtual {v12}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-ne v13, v14, :cond_4

    add-int/lit8 v8, v8, 0x1

    move-object v11, v12

    :catchall_3
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    if-ne v4, v1, :cond_6

    .line 718
    :try_start_9
    sput-object v9, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    goto :goto_3

    :cond_6
    if-gez v5, :cond_7

    if-ne v7, v1, :cond_7

    .line 720
    sput-object v10, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    :cond_7
    :goto_3
    if-ne v8, v1, :cond_8

    .line 723
    sput-object v11, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    .line 725
    :cond_8
    const-string p0, "HGTVFillFix"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "probe: int="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    if-nez v2, :cond_9

    const-string v2, "null"

    goto :goto_4

    :cond_9
    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " float="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 726
    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v2, :cond_a

    const-string v2, "null"

    goto :goto_5

    :cond_a
    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_5
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (intCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " match="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " floatCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 725
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 728
    monitor-exit v0

    return-void

    :catchall_4
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_7

    :goto_6
    throw p0

    :goto_7
    goto :goto_6
.end method

.method private static readBoolean(Landroid/app/Activity;Ljava/lang/String;Z)Z
    .locals 3

    .line 606
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    .line 609
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 610
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 611
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 615
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "field "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HGTVFillFix"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p2

    .line 613
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_0
    return p2
.end method

.method private static readCutoutInsets(Landroid/app/Activity;)[I
    .locals 3

    const/4 v0, 0x4

    .line 558
    new-array v0, v0, [I

    .line 559
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 562
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 566
    :cond_1
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    if-eqz p0, :cond_2

    const/4 v1, 0x0

    .line 568
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    .line 569
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x2

    .line 570
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x3

    .line 571
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p0

    aput p0, v0, v1

    :cond_2
    :goto_0
    return-object v0
.end method

.method private static readFile(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 416
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 417
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 419
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 420
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 422
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 426
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    return-object p0

    :catchall_1
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catchall_2
    move-exception p0

    :goto_1
    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 430
    :catchall_3
    :cond_1
    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method private static readRatio(Landroid/view/View;)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 645
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 647
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 648
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 653
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method private static readSystemBarInsets(Landroid/app/Activity;)[I
    .locals 7

    const/4 v0, 0x4

    .line 577
    new-array v0, v0, [I

    .line 578
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x14

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 581
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    if-nez p0, :cond_1

    :goto_0
    return-object v0

    .line 586
    :cond_1
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lt v1, v2, :cond_2

    .line 588
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    .line 587
    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p0

    .line 589
    iget v1, p0, Landroid/graphics/Insets;->left:I

    aput v1, v0, v6

    .line 590
    iget v1, p0, Landroid/graphics/Insets;->top:I

    aput v1, v0, v5

    .line 591
    iget v1, p0, Landroid/graphics/Insets;->right:I

    aput v1, v0, v4

    .line 592
    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    aput p0, v0, v3

    return-object v0

    .line 594
    :cond_2
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    aput v1, v0, v6

    .line 595
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    aput v1, v0, v5

    .line 596
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v1

    aput v1, v0, v4

    .line 597
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p0

    aput p0, v0, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 600
    const-string v1, "HGTVFillFix"

    const-string v2, "insets"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public static record(Landroid/view/View;I)V
    .locals 1

    .line 71
    :try_start_0
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 73
    const-string p1, "HGTVFillFix"

    const-string v0, "record"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static rect([I)Ljava/lang/String;
    .locals 3

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    aget v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    aget v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    aget v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    aget p0, p0, v1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static setSidePadding(Landroid/view/View;II)V
    .locals 5

    .line 545
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->BASE_PADDING:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x2

    .line 547
    new-array v1, v1, [I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    aput v4, v1, v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    aput v4, v1, v2

    .line 548
    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    :cond_0
    aget v0, v1, v3

    add-int/2addr v0, p1

    .line 551
    aget p1, v1, v2

    add-int/2addr p1, p2

    .line 552
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    if-ne p2, v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    if-eq p2, p1, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 553
    :cond_2
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    invoke-virtual {p0, v0, p2, p1, v1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private static viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 623
    invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 627
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 630
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 631
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 632
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 633
    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v2

    :cond_0
    return-object v1

    :catchall_0
    move-exception p0

    .line 637
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "field "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HGTVFillFix"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    .line 635
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_1
    return-object v1
.end method
