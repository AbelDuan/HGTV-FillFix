.class Lcom/abel/hgtv/fillfix/Guard$1;
.super Ljava/lang/Object;
.source "Guard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/abel/hgtv/fillfix/Guard;->maybeAutoResume(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$cached:Lorg/json/JSONObject;

.field final synthetic val$finished:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 399
    iput-object p1, p0, Lcom/abel/hgtv/fillfix/Guard$1;->val$finished:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/abel/hgtv/fillfix/Guard$1;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/abel/hgtv/fillfix/Guard$1;->val$cached:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 402
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$1;->val$finished:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 403
    const-string v0, "HGTVFillFix"

    const-string v1, "cloudResume timeout fallback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/abel/hgtv/fillfix/Guard$1;->val$cached:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/abel/hgtv/fillfix/Guard;->access$000(Landroid/app/Activity;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method
