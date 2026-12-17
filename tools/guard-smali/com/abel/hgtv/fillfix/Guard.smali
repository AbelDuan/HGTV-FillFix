.class public final Lcom/abel/hgtv/fillfix/Guard;
.super Ljava/lang/Object;
.source "Guard.java"


# static fields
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

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_RETRIES:I = 0x4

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

.field private static final RETRY_WINDOW_MS:J = 0xafc8L

.field private static final TAG:Ljava/lang/String; = "HGTVFillFix"

.field private static final ZOOM:I = 0x4

.field private static volatile floatField:Ljava/lang/reflect/Field;

.field private static volatile getter:Ljava/lang/reflect/Method;

.field private static volatile intField:Ljava/lang/reflect/Field;

.field private static volatile probed:Z

.field private static retryCount:I

.field private static retryIndex:I

.field private static retryWindowStart:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    .line 28
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->MAIN:Landroid/os/Handler;

    const/high16 v0, -0x80000000

    .line 41
    sput v0, Lcom/abel/hgtv/fillfix/Guard;->retryIndex:I

    const-wide/16 v0, 0x0

    .line 42
    sput-wide v0, Lcom/abel/hgtv/fillfix/Guard;->retryWindowStart:J

    const/4 v0, 0x0

    .line 43
    sput v0, Lcom/abel/hgtv/fillfix/Guard;->retryCount:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowFeedRetry(I)Z
    .locals 9

    .line 193
    const-class v0, Lcom/abel/hgtv/fillfix/Guard;

    monitor-enter v0

    .line 194
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 195
    sget v3, Lcom/abel/hgtv/fillfix/Guard;->retryIndex:I

    const/4 v4, 0x0

    if-ne p0, v3, :cond_0

    sget-wide v5, Lcom/abel/hgtv/fillfix/Guard;->retryWindowStart:J

    sub-long v5, v1, v5

    const-wide/32 v7, 0xafc8

    cmp-long v3, v5, v7

    if-lez v3, :cond_1

    .line 196
    :cond_0
    sput p0, Lcom/abel/hgtv/fillfix/Guard;->retryIndex:I

    .line 197
    sput-wide v1, Lcom/abel/hgtv/fillfix/Guard;->retryWindowStart:J

    .line 198
    sput v4, Lcom/abel/hgtv/fillfix/Guard;->retryCount:I

    .line 200
    :cond_1
    sget p0, Lcom/abel/hgtv/fillfix/Guard;->retryCount:I

    const/4 v1, 0x4

    if-lt p0, v1, :cond_2

    .line 201
    monitor-exit v0

    return v4

    :cond_2
    const/4 v1, 0x1

    add-int/2addr p0, v1

    .line 203
    sput p0, Lcom/abel/hgtv/fillfix/Guard;->retryCount:I

    .line 204
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    .line 205
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static apply(Landroid/view/View;)V
    .locals 9

    .line 60
    const-string v0, "HGTVFillFix"

    .line 0
    const-string v1, "mode="

    .line 60
    :try_start_0
    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 61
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

    .line 65
    :cond_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readRatio(Landroid/view/View;)F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-lez v5, :cond_8

    .line 66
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

    .line 70
    :goto_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->isLandscape(Landroid/view/View;)Z

    move-result v7

    if-eq v5, v7, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    .line 73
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

    .line 78
    :goto_3
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    if-eq v8, v3, :cond_8

    .line 79
    invoke-virtual {v5, p0, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 80
    sget-object v5, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    if-eqz v8, :cond_7

    .line 82
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eq v8, v6, :cond_8

    .line 83
    :cond_7
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v5, p0, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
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

    .line 89
    const-string v1, "apply"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static feedStageNote(Ljava/lang/String;)V
    .locals 2

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "feed stage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "HGTVFillFix"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static field(Landroid/view/View;)Ljava/lang/reflect/Field;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 106
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    return-object v0

    .line 110
    :cond_0
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 111
    sget-object p0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method private static isLandscape(Landroid/view/View;)Z
    .locals 4

    .line 180
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 181
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    return v3

    .line 184
    :cond_0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x0

    if-ne v0, v3, :cond_1

    return v1

    .line 187
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 188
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

.method public static logFeedError(Ljava/lang/Throwable;)V
    .locals 3

    if-nez p0, :cond_0

    goto :goto_2

    .line 244
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-eqz p0, :cond_3

    const/4 v2, 0x4

    if-ge v1, v2, :cond_3

    if-lez v1, :cond_1

    .line 248
    const-string v2, " <- "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-ne v2, p0, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    move-object p0, v2

    goto :goto_0

    .line 257
    :cond_3
    :goto_1
    const-string p0, "HGTVFillFix"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feed load failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_2
    return-void
.end method

.method private static declared-synchronized probe(Landroid/view/View;)V
    .locals 15

    const-class v0, Lcom/abel/hgtv/fillfix/Guard;

    monitor-enter v0

    .line 120
    :try_start_0
    sget-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v1, :cond_0

    .line 121
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 123
    :try_start_1
    sput-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z

    .line 124
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 126
    :try_start_2
    const-string v5, "getResizeMode"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 128
    :catchall_0
    :try_start_3
    sput-object v4, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :goto_0
    const/4 v5, -0x1

    .line 132
    :try_start_4
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    if-eqz v6, :cond_1

    .line 133
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    invoke-virtual {v6, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 134
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_1

    .line 135
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 148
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

    .line 150
    :try_start_6
    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 151
    invoke-virtual {v12}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-ne v13, v14, :cond_3

    add-int/lit8 v7, v7, 0x1

    if-ltz v5, :cond_2

    .line 154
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

    .line 158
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

    .line 167
    :try_start_9
    sput-object v9, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    goto :goto_3

    :cond_6
    if-gez v5, :cond_7

    if-ne v7, v1, :cond_7

    .line 169
    sput-object v10, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    :cond_7
    :goto_3
    if-ne v8, v1, :cond_8

    .line 172
    sput-object v11, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    .line 174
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

    .line 175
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

    .line 174
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 177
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

.method private static readRatio(Landroid/view/View;)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 94
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 96
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 97
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 102
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method public static record(Landroid/view/View;I)V
    .locals 1

    .line 51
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

    .line 53
    const-string p1, "HGTVFillFix"

    const-string v0, "record"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static scheduleFeedRetry(Ljava/lang/Object;JI)V
    .locals 6

    const-string v0, "feed retry scheduled index="

    .line 214
    const-class v1, Lcom/abel/hgtv/fillfix/Guard;

    monitor-enter v1

    .line 215
    :try_start_0
    sget v2, Lcom/abel/hgtv/fillfix/Guard;->retryCount:I

    .line 216
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x1

    if-gt v2, v1, :cond_0

    const-wide/16 v3, 0x5dc

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v2, v1, :cond_1

    const-wide/16 v3, 0xdac

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v2, v1, :cond_2

    const-wide/16 v3, 0x1b58

    goto :goto_0

    :cond_2
    const-wide/16 v3, 0x2ee0

    .line 219
    :goto_0
    :try_start_1
    sget-object v1, Lcom/abel/hgtv/fillfix/Guard;->MAIN:Landroid/os/Handler;

    new-instance v5, Lcom/abel/hgtv/fillfix/Guard$1;

    invoke-direct {v5, p0, p1, p2, p3}, Lcom/abel/hgtv/fillfix/Guard$1;-><init>(Ljava/lang/Object;JI)V

    invoke-virtual {v1, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 232
    const-string p0, "HGTVFillFix"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " attempt="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " delay="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 234
    const-string p1, "HGTVFillFix"

    const-string p2, "feed retry schedule failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catchall_1
    move-exception p0

    .line 216
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method
