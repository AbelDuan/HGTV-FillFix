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

.field private static final TAG:Ljava/lang/String; = "HGTVFillFix"

.field private static final ZOOM:I = 0x4

.field private static volatile floatField:Ljava/lang/reflect/Field;

.field private static volatile getter:Ljava/lang/reflect/Method;

.field private static volatile intField:Ljava/lang/reflect/Field;

.field private static volatile probed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    .line 25
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/view/View;)V
    .locals 9

    .line 47
    const-string v0, "HGTVFillFix"

    .line 0
    const-string v1, "mode="

    .line 47
    :try_start_0
    sget-object v2, Lcom/abel/hgtv/fillfix/Guard;->MODE:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 48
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

    .line 52
    :cond_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->readRatio(Landroid/view/View;)F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-lez v5, :cond_8

    .line 53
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

    .line 57
    :goto_1
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->isLandscape(Landroid/view/View;)Z

    move-result v7

    if-eq v5, v7, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    .line 60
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

    .line 65
    :goto_3
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    if-eq v8, v3, :cond_8

    .line 66
    invoke-virtual {v5, p0, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 67
    sget-object v5, Lcom/abel/hgtv/fillfix/Guard;->FORCED:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    if-eqz v8, :cond_7

    .line 69
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eq v8, v6, :cond_8

    .line 70
    :cond_7
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v5, p0, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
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

    .line 76
    const-string v1, "apply"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static field(Landroid/view/View;)Ljava/lang/reflect/Field;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 93
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    return-object v0

    .line 97
    :cond_0
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 98
    sget-object p0, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method private static isLandscape(Landroid/view/View;)Z
    .locals 4

    .line 167
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 168
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    return v3

    .line 171
    :cond_0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x0

    if-ne v0, v3, :cond_1

    return v1

    .line 174
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 175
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

.method private static declared-synchronized probe(Landroid/view/View;)V
    .locals 15

    const-class v0, Lcom/abel/hgtv/fillfix/Guard;

    monitor-enter v0

    .line 107
    :try_start_0
    sget-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v1, :cond_0

    .line 108
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 110
    :try_start_1
    sput-boolean v1, Lcom/abel/hgtv/fillfix/Guard;->probed:Z

    .line 111
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 113
    :try_start_2
    const-string v5, "getResizeMode"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 115
    :catchall_0
    :try_start_3
    sput-object v4, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :goto_0
    const/4 v5, -0x1

    .line 119
    :try_start_4
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    if-eqz v6, :cond_1

    .line 120
    sget-object v6, Lcom/abel/hgtv/fillfix/Guard;->getter:Ljava/lang/reflect/Method;

    invoke-virtual {v6, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 121
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_1

    .line 122
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 135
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

    .line 137
    :try_start_6
    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 138
    invoke-virtual {v12}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-ne v13, v14, :cond_3

    add-int/lit8 v7, v7, 0x1

    if-ltz v5, :cond_2

    .line 141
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

    .line 145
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

    .line 154
    :try_start_9
    sput-object v9, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    goto :goto_3

    :cond_6
    if-gez v5, :cond_7

    if-ne v7, v1, :cond_7

    .line 156
    sput-object v10, Lcom/abel/hgtv/fillfix/Guard;->intField:Ljava/lang/reflect/Field;

    :cond_7
    :goto_3
    if-ne v8, v1, :cond_8

    .line 159
    sput-object v11, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    .line 161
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

    .line 162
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

    .line 161
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 164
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

    .line 81
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 83
    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->probe(Landroid/view/View;)V

    .line 84
    sget-object v0, Lcom/abel/hgtv/fillfix/Guard;->floatField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 89
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method public static record(Landroid/view/View;I)V
    .locals 1

    .line 38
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

    .line 40
    const-string p1, "HGTVFillFix"

    const-string v0, "record"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
