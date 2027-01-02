.class public final Lcom/abel/hgtv/fillfix/Guard;
.super Ljava/lang/Object;
.source "Guard.java"


# static fields
.field private static final ACCOUNT_CACHE:Ljava/lang/String; = "native-account-cache-v1"

.field private static final ACCOUNT_KEY:Ljava/lang/String; = "account"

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

.field private static final CLOUD_RESUME_TIMEOUT_MS:J = 0xfa0L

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

.field private static final PLAYER_INFO_INTERVAL_MS:J = 0x7d0L

.field private static final PLAYER_INFO_LAST:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final PREFS:Ljava/lang/String; = "hgtv_fillfix_prefs"

.field private static final RESUME_KEY:Ljava/lang/String; = "resume_last_episode"

.field private static final RESUME_TAG:Ljava/lang/String; = "hgtv_fillfix_resume_row"

.field private static final SESSION_PREFS:Ljava/lang/String; = "native-session-v1"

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

    .line 58
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    .line 59
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    .line 60
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->BASE_PADDING:Ljava/util/WeakHashMap;

    .line 61
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->BASE_CONTENT_PADDING:Ljava/util/WeakHashMap;

    .line 70
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->PLAYER_INFO_LAST:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 0

    .line 52
    invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->resumeStored(Landroid/app/Activity;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;)Lorg/json/JSONObject;
    .locals 0

    .line 52
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->fetchCloudHistory(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 0

    .line 52
    invoke-static/range {p0 .. p5}, Lcom/abel/hgtv/fillfix/Guard;->startResume(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result p0

    return p0
.end method

.method public static apply(Landroid/view/View;)V
    .locals 9

    .line 94
    const-string v0, "HGTVFillFix"

    .line 0
    const-string v1, "mode="

    .line 94
    :try_start_0
    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 95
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

    .line 99
    :cond_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readRatio(Landroid/view/View;)F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-lez v5, :cond_8

    .line 100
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

    .line 104
    :goto_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->isLandscape(Landroid/view/View;)Z

    move-result v7

    if-eq v5, v7, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    .line 107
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

    .line 112
    :goto_3
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    if-eq v8, v3, :cond_8

    .line 113
    invoke-virtual {v5, p0, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 114
    sget-object v5, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    if-eqz v8, :cond_7

    .line 116
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eq v8, v6, :cond_8

    .line 117
    :cond_7
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v5, p0, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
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

    .line 123
    const-string v1, "apply"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static applyChromeInsets(Landroid/app/Activity;ZIIII)V
    .locals 1

    .line 742
    const-string v0, "C"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 744
    invoke-static {v0, p2, p3, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinTop(Landroid/view/View;III)V

    .line 746
    :cond_0
    const-string v0, "o"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 748
    invoke-static {v0, p2, p3, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinTop(Landroid/view/View;III)V

    .line 750
    :cond_1
    const-string v0, "N"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 752
    invoke-static {v0, p2, p3, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinTop(Landroid/view/View;III)V

    .line 754
    :cond_2
    const-string p3, "p"

    invoke-static {p0, p3}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 756
    invoke-static {p3, p2, p5, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinBottom(Landroid/view/View;III)V

    :cond_3
    if-nez p1, :cond_4

    .line 759
    const-string p1, "g"

    invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 761
    const-string p1, "u"

    invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 763
    invoke-static {p0, p2, p5, p4}, Lcom/abel/hgtv/fillfix/Guard;->pinBottom(Landroid/view/View;III)V

    :cond_4
    return-void
.end method

.method private static applySystemBars(Landroid/app/Activity;Z)V
    .locals 3

    .line 695
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x400

    if-eqz p1, :cond_0

    .line 697
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 699
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 701
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 702
    invoke-virtual {p0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 703
    invoke-virtual {p0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 705
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_2

    .line 706
    invoke-virtual {p0, v2}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 707
    invoke-virtual {p0, v2}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 710
    :cond_2
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 711
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    or-int/lit16 v2, v1, 0x1702

    if-eqz p1, :cond_3

    or-int/lit16 v1, v1, 0x1706

    goto :goto_1

    :cond_3
    and-int/lit8 v1, v2, -0x5

    .line 722
    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 724
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_5

    .line 725
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_5

    const/4 v0, 0x2

    .line 727
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 729
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    if-eqz p1, :cond_4

    .line 731
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p1

    invoke-interface {p0, p1}, Landroid/view/WindowInsetsController;->hide(I)V

    return-void

    .line 733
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

    .line 686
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

.method private static fetchCloudHistory(Landroid/app/Activity;)Lorg/json/JSONObject;
    .locals 21

    .line 541
    const-string v0, "b"

    const-string v1, "a"

    const-string v2, "h"

    const-string v3, "HGTVFillFix"

    .line 0
    const-string v4, "cloudFetch result="

    const/4 v5, 0x0

    .line 541
    :try_start_0
    const-string v6, "c1.a"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x1

    .line 542
    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    const/4 v10, 0x0

    aput-object v9, v8, v10

    invoke-virtual {v6, v2, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 543
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    new-array v9, v7, [Ljava/lang/Object;

    aput-object v8, v9, v10

    invoke-virtual {v6, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 544
    const-string v8, "O0.s0"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    .line 545
    const-string v9, "O0.h1"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    .line 546
    new-array v11, v7, [Ljava/lang/Class;

    aput-object v8, v11, v10

    invoke-virtual {v9, v2, v11}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 547
    new-array v8, v7, [Ljava/lang/Object;

    aput-object v6, v8, v10

    invoke-virtual {v2, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 548
    instance-of v6, v2, Ljava/util/List;

    if-nez v6, :cond_0

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v5

    .line 553
    :cond_0
    const-string v4, "O0.f"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 554
    invoke-virtual {v4, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 555
    invoke-virtual {v4, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    .line 556
    const-string v9, "d"

    invoke-virtual {v4, v9}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    .line 557
    const-string v10, "f"

    invoke-virtual {v4, v10}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 558
    const-string v10, "O0.F3"

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    .line 559
    invoke-virtual {v10, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 560
    invoke-virtual {v10, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 561
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 562
    invoke-virtual {v8, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 563
    invoke-virtual {v9, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 564
    invoke-virtual {v4, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 565
    invoke-virtual {v1, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 566
    invoke-virtual {v0, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 570
    check-cast v2, Ljava/util/List;

    .line 571
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const-wide/high16 v10, -0x8000000000000000L

    move-object v12, v5

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v14, "id"

    const-string v15, "series"

    if-eqz v13, :cond_7

    :try_start_1
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v13, :cond_2

    move-object/from16 p0, v1

    move-object/from16 v17, v2

    move-object/from16 v16, v5

    :goto_1
    move-object/from16 v18, v6

    move-object/from16 v19, v7

    :cond_1
    move-object/from16 v20, v8

    goto/16 :goto_3

    :cond_2
    move-object/from16 v16, v5

    .line 575
    :try_start_2
    invoke-virtual {v6, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_3

    move-object/from16 p0, v1

    move-object/from16 v17, v2

    goto :goto_1

    .line 579
    :cond_3
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 p0, v1

    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v17, v2

    .line 580
    invoke-virtual {v8, v13}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    .line 581
    invoke-virtual {v9, v13}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v6

    .line 582
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v20

    if-eqz v20, :cond_1

    move-object/from16 v20, v8

    const-string v8, "null"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    if-ltz v2, :cond_6

    cmp-long v8, v6, v10

    if-gtz v8, :cond_4

    goto :goto_3

    .line 585
    :cond_4
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 586
    invoke-virtual {v8, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 587
    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 588
    const-string v5, "title"

    if-nez v1, :cond_5

    const-string v1, ""

    goto :goto_2

    :cond_5
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v8, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 589
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 590
    invoke-virtual {v12, v15, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 591
    const-string v1, "episodeIndex"

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 592
    const-string v1, "position"

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v10

    invoke-virtual {v12, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 593
    const-string v1, "updatedAt"

    invoke-virtual {v12, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-object/from16 v1, p0

    move-wide v10, v6

    goto :goto_4

    :cond_6
    :goto_3
    move-object/from16 v1, p0

    :goto_4
    move-object/from16 v5, v16

    move-object/from16 v2, v17

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move-object/from16 v8, v20

    goto/16 :goto_0

    :cond_7
    move-object/from16 v17, v2

    move-object/from16 v16, v5

    .line 597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cloudFetch count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " latest="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v12, :cond_8

    .line 598
    const-string v1, "none"

    goto :goto_5

    :cond_8
    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " updatedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 597
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v12

    :catchall_0
    move-exception v0

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object/from16 v16, v5

    .line 602
    :goto_6
    const-string v1, "cloudFetch"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v16
.end method

.method private static field(Landroid/view/View;)Ljava/lang/reflect/Field;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 892
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    return-object v0

    .line 896
    :cond_0
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 897
    sget-object p0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method private static fieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 669
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 672
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 673
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 674
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 678
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "value "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HGTVFillFix"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    .line 676
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static hasAccountSession(Landroid/app/Activity;)Z
    .locals 4

    .line 529
    const-string v0, "native-session-v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 530
    const-string v0, "session-token"

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 531
    const-string v3, "account-cookie"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 532
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static installResumeSetting(Landroid/app/Activity;)V
    .locals 13

    if-nez p0, :cond_0

    goto :goto_1

    .line 297
    :cond_0
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->onNonPlayerPage(Landroid/app/Activity;)V

    .line 299
    :try_start_0
    const-string v0, "r"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->fieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 300
    const-string v1, "PLAYBACK"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 303
    :cond_1
    const-string v0, "e"

    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 304
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_2

    goto :goto_1

    .line 307
    :cond_2
    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 308
    :goto_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "hgtv_fillfix_resume_row"

    if-ge v2, v3, :cond_4

    .line 309
    :try_start_1
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 310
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

    .line 316
    :cond_4
    const-string v2, "hgtv_fillfix_prefs"

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 317
    const-string v3, "resume_last_episode"

    const/4 v5, 0x1

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 319
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 320
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 321
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v8, 0x14

    .line 322
    invoke-static {p0, v8}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v8}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v6, v9, v10, v8, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 323
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 324
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v7, -0xdcd8d2

    .line 326
    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v7, 0x12

    .line 327
    invoke-static {p0, v7}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 328
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 330
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 331
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 332
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v5, v1, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 334
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 336
    const-string v7, "\u542f\u52a8\u65f6\u7ee7\u7eed\u4e0a\u6b21\u64ad\u653e"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, -0x1

    .line 337
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41700000    # 15.0f

    .line 338
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 339
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 340
    const-string v10, "\u6309\u8d26\u53f7\u4e91\u7aef\u5386\u53f2\u56de\u5230\u4e0a\u6b21\u89c2\u770b\u7684\u5267\u96c6\u548c\u8fdb\u5ea6\uff0c\u591a\u8bbe\u5907\u540c\u6b65\uff1b\u672a\u767b\u5f55\u65f6\u7528\u672c\u673a\u8fdb\u5ea6"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v10, -0x474748

    .line 341
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41400000    # 12.0f

    .line 342
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v10, 0x3

    .line 343
    invoke-static {p0, v10}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v10

    const/16 v11, 0x8

    invoke-static {p0, v11}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v9, v1, v10, v12, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 344
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 345
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 346
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 348
    new-instance v4, Landroid/widget/Switch;

    invoke-direct {v4, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 349
    invoke-virtual {v4, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 350
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 351
    new-instance v3, Lcom/abel/hgtv/fillfix/Guard$0;

    invoke-direct {v3, v2}, Lcom/abel/hgtv/fillfix/Guard$0;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v4, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 353
    new-instance v2, Lcom/abel/hgtv/fillfix/Guard$3;

    invoke-direct {v2, v4}, Lcom/abel/hgtv/fillfix/Guard$3;-><init>(Landroid/widget/Switch;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 357
    invoke-static {p0, v11}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 358
    invoke-static {p0, v11}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v3, 0xe

    .line 359
    invoke-static {p0, v3}, Lcom/abel/hgtv/fillfix/Guard;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 360
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    .line 361
    :goto_2
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 362
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 363
    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_5

    .line 364
    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 365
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

    .line 371
    :cond_6
    :goto_3
    invoke-virtual {v0, v6, p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 373
    const-string v0, "HGTVFillFix"

    const-string v1, "resumeSetting"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static isLandscape(Landroid/view/View;)Z
    .locals 4

    .line 966
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 967
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    return v3

    .line 970
    :cond_0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x0

    if-ne v0, v3, :cond_1

    return v1

    .line 973
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 974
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

    .line 352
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

    .line 353
    invoke-virtual {p0}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

.method private static latestCloudHistory(Landroid/app/Activity;)Lorg/json/JSONObject;
    .locals 9

    const/4 v0, 0x0

    .line 484
    :try_start_0
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->hasAccountSession(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 488
    :cond_0
    const-string v1, "native-account-cache-v1"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 489
    const-string v1, "account"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 490
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    .line 493
    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 494
    const-string p0, "profile"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 495
    const-string v3, "anonymous"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_2

    .line 498
    :cond_2
    const-string p0, "history"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_3

    return-object v0

    :cond_3
    const-wide/high16 v3, -0x8000000000000000L

    move-object v1, v0

    .line 505
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_7

    .line 506
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_1

    .line 510
    :cond_4
    const-string v6, "series"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 511
    const-string v7, "id"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_6

    const-string v6, "episodeIndex"

    const/4 v7, -0x1

    .line 512
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    if-gez v6, :cond_5

    goto :goto_1

    .line 515
    :cond_5
    const-string v6, "updatedAt"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v8, v6, v3

    if-lez v8, :cond_6

    move-object v1, v5

    move-wide v3, v6

    :cond_6
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    return-object v1

    :cond_8
    :goto_2
    return-object v0

    :catchall_0
    move-exception p0

    .line 523
    const-string v1, "HGTVFillFix"

    const-string v2, "cloudResume"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public static maybeAutoResume(Landroid/app/Activity;)V
    .locals 7

    if-eqz p0, :cond_3

    .line 379
    sget-boolean v0, Lcom/abel/hgtv/fillfix/Guard;->resumeHandled:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 382
    sput-boolean v0, Lcom/abel/hgtv/fillfix/Guard;->resumeHandled:Z

    .line 384
    :try_start_0
    const-string v1, "hgtv_fillfix_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 385
    const-string v3, "resume_last_episode"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 389
    :cond_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->hasAccountSession(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 390
    invoke-static {p0, v0}, Lcom/abel/hgtv/fillfix/Guard;->resumeStored(Landroid/app/Activity;Lorg/json/JSONObject;)V

    return-void

    .line 396
    :cond_2
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->latestCloudHistory(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object v5

    .line 397
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 398
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 399
    new-instance v4, Lcom/abel/hgtv/fillfix/Guard$1;

    invoke-direct {v4, v3, p0, v5}, Lcom/abel/hgtv/fillfix/Guard$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Lorg/json/JSONObject;)V

    const-wide/16 v0, 0xfa0

    .line 408
    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 409
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/abel/hgtv/fillfix/Guard$2;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/abel/hgtv/fillfix/Guard$2;-><init>(Landroid/app/Activity;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;Lorg/json/JSONObject;)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 432
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 434
    const-string v0, "HGTVFillFix"

    const-string v1, "autoResume"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 184
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PhonePlayer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    .line 185
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->onPlayerChromeChanged(Landroid/app/Activity;)V

    return-void

    .line 187
    :cond_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->onNonPlayerPage(Landroid/app/Activity;)V

    return-void
.end method

.method public static onNonPlayerPage(Landroid/app/Activity;)V
    .locals 13

    if-nez p0, :cond_0

    goto/16 :goto_2

    .line 200
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    .line 201
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    const/high16 v1, -0x80000000

    .line 202
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 203
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    .line 204
    invoke-virtual {v0, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 205
    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 207
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_2

    .line 208
    invoke-virtual {v0, v3}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 209
    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 212
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_3

    .line 213
    invoke-virtual {v0, v3}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 215
    :cond_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    const/4 v5, 0x1

    if-lt v1, v4, :cond_4

    .line 216
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 217
    iput v5, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 218
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 221
    :cond_4
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 222
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v4

    or-int/lit16 v4, v4, 0x1702

    and-int/lit16 v4, v4, -0x2005

    .line 230
    invoke-virtual {v1, v4}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 232
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v4, 0x2

    if-lt v1, v2, :cond_5

    .line 233
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 235
    invoke-interface {v0, v4}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 237
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 238
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->show(I)V

    const/16 v1, 0x8

    .line 239
    invoke-interface {v0, v3, v1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 244
    :cond_5
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readSystemBarInsets(Landroid/app/Activity;)[I

    move-result-object v0

    .line 245
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readCutoutInsets(Landroid/app/Activity;)[I

    move-result-object v1

    .line 246
    aget v2, v0, v3

    aget v6, v1, v3

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 249
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->orientation:I

    if-ne v6, v4, :cond_6

    .line 251
    aget v6, v0, v5

    aget v7, v1, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_0

    :cond_6
    const/4 v6, 0x0

    .line 253
    :goto_0
    aget v0, v0, v4

    aget v7, v1, v4

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v7, 0x3

    .line 254
    aget v1, v1, v7

    .line 261
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "PhoneMainActivity"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    if-ltz v8, :cond_7

    .line 262
    const-string v8, "e"

    invoke-static {p0, v8}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 263
    instance-of v9, v8, Landroid/view/ViewGroup;

    if-eqz v9, :cond_7

    move-object v9, v8

    check-cast v9, Landroid/view/ViewGroup;

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    if-lez v9, :cond_7

    .line 264
    check-cast v8, Landroid/view/ViewGroup;

    invoke-virtual {v8, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 265
    const-string v9, "W0.M"

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_1

    :cond_7
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1
    if-eqz v9, :cond_9

    .line 270
    const-string v9, "l"

    invoke-static {v8, v9}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_8

    .line 272
    invoke-virtual {v8}, Landroid/view/View;->getPaddingTop()I

    move-result v9

    sub-int/2addr v6, v9

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v8, v6}, Landroid/view/View;->setTranslationY(F)V

    :cond_8
    const/4 v6, 0x0

    :cond_9
    const v8, 0x1020002

    .line 276
    invoke-virtual {p0, v8}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 278
    sget-object v8, Lcom/abel/hgtv/fillfix/Guard;->BASE_CONTENT_PADDING:Ljava/util/WeakHashMap;

    invoke-virtual {v8, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    if-nez v9, :cond_a

    .line 280
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v10

    .line 281
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    filled-new-array {v9, v10, v11, v12}, [I

    move-result-object v9

    .line 282
    invoke-virtual {v8, p0, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    :cond_a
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

    :cond_b
    :goto_2
    return-void

    :catchall_0
    move-exception p0

    .line 288
    const-string v0, "HGTVFillFix"

    const-string v1, "pageChrome"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static onPlayerChromeChanged(Landroid/app/Activity;)V
    .locals 15

    .line 129
    const-string v1, "HGTVFillFix"

    .line 0
    const-string v0, " hideStatus=true cutout="

    const-string v2, "chrome landscape="

    if-nez p0, :cond_0

    return-void

    .line 133
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-ne v3, v6, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    .line 135
    :goto_0
    const-string v3, "j0"

    invoke-static {p0, v3, v4}, Lcom/abel/hgtv/fillfix/Guard;->readBoolean(Landroid/app/Activity;Ljava/lang/String;Z)Z

    move-result v3

    .line 140
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readCutoutInsets(Landroid/app/Activity;)[I

    move-result-object v13

    .line 141
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readSystemBarInsets(Landroid/app/Activity;)[I

    move-result-object v14

    .line 142
    aget v7, v13, v5

    aget v5, v14, v5

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 145
    aget v5, v13, v6

    aget v6, v14, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v11

    const/4 v5, 0x3

    .line 146
    aget v6, v13, v5

    aget v5, v14, v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 148
    invoke-static {p0, v4}, Lcom/abel/hgtv/fillfix/Guard;->applySystemBars(Landroid/app/Activity;Z)V

    const/4 v10, 0x0

    move-object v7, p0

    .line 149
    invoke-static/range {v7 .. v12}, Lcom/abel/hgtv/fillfix/Guard;->applyChromeInsets(Landroid/app/Activity;ZIIII)V

    .line 151
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " controls="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    invoke-static {v13}, Lcom/abel/hgtv/fillfix/Guard;->rect([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " bars="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    invoke-static {v14}, Lcom/abel/hgtv/fillfix/Guard;->rect([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 151
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 155
    const-string v0, "chrome"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static pinBottom(Landroid/view/View;III)V
    .locals 0

    .line 775
    invoke-static {p0, p1, p3}, Lcom/abel/hgtv/fillfix/Guard;->setSidePadding(Landroid/view/View;II)V

    neg-int p1, p2

    int-to-float p1, p1

    .line 776
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private static pinTop(Landroid/view/View;III)V
    .locals 0

    .line 770
    invoke-static {p0, p1, p3}, Lcom/abel/hgtv/fillfix/Guard;->setSidePadding(Landroid/view/View;II)V

    int-to-float p1, p2

    .line 771
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private static declared-synchronized probe(Landroid/view/View;)V
    .locals 15

    const-class v0, Lcom/abel/hgtv/fillfix/Guard;

    monitor-enter v0

    .line 906
    :try_start_0
    sget-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v1, :cond_0

    .line 907
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 909
    :try_start_1
    sput-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z

    .line 910
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 912
    :try_start_2
    const-string v5, "getResizeMode"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 914
    :catchall_0
    :try_start_3
    sput-object v4, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :goto_0
    const/4 v5, -0x1

    .line 918
    :try_start_4
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    if-eqz v6, :cond_1

    .line 919
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    invoke-virtual {v6, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 920
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_1

    .line 921
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 934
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

    .line 936
    :try_start_6
    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 937
    invoke-virtual {v12}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-ne v13, v14, :cond_3

    add-int/lit8 v7, v7, 0x1

    if-ltz v5, :cond_2

    .line 940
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

    .line 944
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

    .line 953
    :try_start_9
    sput-object v9, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    goto :goto_3

    :cond_6
    if-gez v5, :cond_7

    if-ne v7, v1, :cond_7

    .line 955
    sput-object v10, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    :cond_7
    :goto_3
    if-ne v8, v1, :cond_8

    .line 958
    sput-object v11, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    .line 960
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

    .line 961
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

    .line 960
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 963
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

    .line 841
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    .line 844
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 845
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 846
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 850
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "field "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HGTVFillFix"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p2

    .line 848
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

    .line 793
    new-array v0, v0, [I

    .line 794
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 797
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 801
    :cond_1
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    if-eqz p0, :cond_2

    const/4 v1, 0x0

    .line 803
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    .line 804
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x2

    .line 805
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x3

    .line 806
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

    .line 651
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

    .line 652
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 654
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 655
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 657
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 661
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

    .line 665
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

    .line 880
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 882
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 883
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 888
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method private static readSystemBarInsets(Landroid/app/Activity;)[I
    .locals 7

    const/4 v0, 0x4

    .line 812
    new-array v0, v0, [I

    .line 813
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x14

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 816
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

    .line 821
    :cond_1
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lt v1, v2, :cond_2

    .line 823
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    .line 822
    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p0

    .line 824
    iget v1, p0, Landroid/graphics/Insets;->left:I

    aput v1, v0, v6

    .line 825
    iget v1, p0, Landroid/graphics/Insets;->top:I

    aput v1, v0, v5

    .line 826
    iget v1, p0, Landroid/graphics/Insets;->right:I

    aput v1, v0, v4

    .line 827
    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    aput p0, v0, v3

    return-object v0

    .line 829
    :cond_2
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    aput v1, v0, v6

    .line 830
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    aput v1, v0, v5

    .line 831
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v1

    aput v1, v0, v4

    .line 832
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p0

    aput p0, v0, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 835
    const-string v1, "HGTVFillFix"

    const-string v2, "insets"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public static record(Landroid/view/View;I)V
    .locals 1

    .line 85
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

    .line 87
    const-string p1, "HGTVFillFix"

    const-string v0, "record"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static rect([I)Ljava/lang/String;
    .locals 3

    .line 690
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

.method private static resumeStored(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 14

    .line 439
    const-string v0, "updatedAt"

    const-wide/16 v1, 0x0

    if-eqz p1, :cond_0

    const-string v6, "account-cache"

    .line 440
    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 439
    const-string v5, "cloud"

    move-object v3, p0

    move-object v4, p1

    invoke-static/range {v3 .. v8}, Lcom/abel/hgtv/fillfix/Guard;->startResume(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result p0

    if-eqz p0, :cond_1

    goto/16 :goto_3

    :cond_0
    move-object v3, p0

    .line 444
    :cond_1
    :try_start_0
    new-instance p0, Ljava/io/File;

    invoke-virtual {v3}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v4, "library/progress"

    invoke-direct {p0, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 445
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 446
    array-length p1, p0

    if-nez p1, :cond_2

    goto :goto_3

    .line 452
    :cond_2
    array-length p1, p0

    const/4 v4, 0x0

    const-wide/high16 v5, -0x8000000000000000L

    const/4 v7, 0x0

    move-wide v7, v5

    const/4 v6, 0x0

    move-object v5, v4

    :goto_0
    if-ge v6, p1, :cond_6

    aget-object v9, p0, v6

    .line 453
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, ".json"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v10, :cond_3

    goto :goto_1

    .line 457
    :cond_3
    :try_start_1
    invoke-static {v9}, Lcom/abel/hgtv/fillfix/Guard;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    .line 458
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 459
    invoke-virtual {v11, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    cmp-long v10, v12, v1

    if-nez v10, :cond_4

    .line 461
    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    cmp-long v10, v12, v7

    if-lez v10, :cond_5

    move-object v5, v9

    move-object v4, v11

    move-wide v7, v12

    :catchall_0
    :cond_5
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_6
    if-nez v4, :cond_7

    goto :goto_3

    :cond_7
    move-object p0, v5

    .line 475
    :try_start_2
    const-string v5, "local"

    if-nez p0, :cond_8

    const-string p0, "?"

    goto :goto_2

    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_2
    move-object v6, p0

    invoke-static/range {v3 .. v8}, Lcom/abel/hgtv/fillfix/Guard;->startResume(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object p0, v0

    .line 477
    const-string p1, "HGTVFillFix"

    const-string v0, "localResume"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_9
    :goto_3
    return-void
.end method

.method private static setSidePadding(Landroid/view/View;II)V
    .locals 5

    .line 780
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->BASE_PADDING:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x2

    .line 782
    new-array v1, v1, [I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    aput v4, v1, v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    aput v4, v1, v2

    .line 783
    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 785
    :cond_0
    aget v0, v1, v3

    add-int/2addr v0, p1

    .line 786
    aget p1, v1, v2

    add-int/2addr p1, p2

    .line 787
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    if-ne p2, v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    if-eq p2, p1, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 788
    :cond_2
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    invoke-virtual {p0, v0, p2, p1, v1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public static shouldRefreshPlayerInfo(Landroid/app/Activity;)Z
    .locals 9

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 165
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 166
    sget-object v3, Lcom/abel/hgtv/fillfix/Guard;->PLAYER_INFO_LAST:Ljava/util/WeakHashMap;

    invoke-virtual {v3, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    if-eqz v4, :cond_1

    .line 167
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v1, v4

    const-wide/16 v6, 0x7d0

    cmp-long v8, v4, v6

    if-gez v8, :cond_1

    return v0

    .line 170
    :cond_1
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v3, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 173
    const-string v1, "HGTVFillFix"

    const-string v2, "playerInfoTick"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static startResume(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 14

    move-object/from16 v1, p2

    .line 611
    const-string v2, "bookType"

    const-string v3, "title"

    const-string v4, ""

    const-string v5, "HGTVFillFix"

    .line 0
    const-string v6, "autoResume source="

    const/4 v7, 0x0

    .line 611
    :try_start_0
    const-string v8, "series"

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_0

    return v7

    .line 615
    :cond_0
    const-string v9, "id"

    invoke-virtual {v8, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 616
    const-string v10, "episodeIndex"

    const/4 v11, -0x1

    invoke-virtual {p1, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 617
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    if-eqz v11, :cond_5

    if-gez v10, :cond_1

    goto/16 :goto_0

    .line 620
    :cond_1
    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11}, Landroid/content/Intent;-><init>()V

    .line 621
    const-string v12, "com.hgtv.star.phone.PhonePlayerOpaqueActivity"

    invoke-virtual {v11, p0, v12}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 622
    const-string v12, "series_id"

    invoke-virtual {v11, v12, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 623
    invoke-virtual {v8, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 624
    const-string v3, "episode"

    invoke-virtual {v11, v3, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 625
    const-string v3, "position"

    const-wide/16 v12, 0x0

    invoke-virtual {p1, v3, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v0, v3, v12

    if-lez v0, :cond_2

    .line 627
    const-string v0, "position_ms"

    invoke-virtual {v11, v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 629
    :cond_2
    invoke-virtual {v8, v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_3

    .line 631
    invoke-virtual {v11, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 633
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    const/4 v8, 0x1

    if-ne v0, v2, :cond_4

    .line 635
    const-string v0, "fullscreen"

    invoke-virtual {v11, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 637
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " series="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " episode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " position="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " updatedAt="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v2, p4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " detail="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    invoke-virtual {p0, v11}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v8

    :cond_5
    :goto_0
    return v7

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 643
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "startResume "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v7
.end method

.method private static viewField(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 858
    invoke-static {p0, p1}, Lcom/abel/hgtv/fillfix/Guard;->viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static viewField(Ljava/lang/Object;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 862
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 865
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 866
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 867
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 868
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

    .line 872
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "field "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HGTVFillFix"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    .line 870
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_1
    return-object v1
.end method
