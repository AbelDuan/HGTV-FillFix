.class Lcom/abel/hgtv/fillfix/Guard$2$1;
.super Ljava/lang/Object;
.source "Guard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/abel/hgtv/fillfix/Guard$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/abel/hgtv/fillfix/Guard$2;

.field final synthetic val$live:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/abel/hgtv/fillfix/Guard$2;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 413
    iput-object p1, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->this$0:Lcom/abel/hgtv/fillfix/Guard$2;

    iput-object p2, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->val$live:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 416
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->this$0:Lcom/abel/hgtv/fillfix/Guard$2;

    iget-object v0, v0, Lcom/abel/hgtv/fillfix/Guard$2;->val$finished:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 419
    :cond_0
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->this$0:Lcom/abel/hgtv/fillfix/Guard$2;

    iget-object v0, v0, Lcom/abel/hgtv/fillfix/Guard$2;->val$handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->this$0:Lcom/abel/hgtv/fillfix/Guard$2;

    iget-object v1, v1, Lcom/abel/hgtv/fillfix/Guard$2;->val$fallback:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 422
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->val$live:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    .line 423
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->this$0:Lcom/abel/hgtv/fillfix/Guard$2;

    iget-object v1, v0, Lcom/abel/hgtv/fillfix/Guard$2;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->val$live:Lorg/json/JSONObject;

    const-string v0, "updatedAt"

    const-wide/16 v3, 0x0

    .line 424
    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 423
    const-string v3, "cloud-live"

    const-string v4, "account-api"

    invoke-static/range {v1 .. v6}, Lcom/abel/hgtv/fillfix/Guard;->access$200(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 428
    :cond_1
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->this$0:Lcom/abel/hgtv/fillfix/Guard$2;

    iget-object v0, v0, Lcom/abel/hgtv/fillfix/Guard$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/abel/hgtv/fillfix/Guard$2$1;->this$0:Lcom/abel/hgtv/fillfix/Guard$2;

    iget-object v1, v1, Lcom/abel/hgtv/fillfix/Guard$2;->val$cached:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/abel/hgtv/fillfix/Guard;->access$000(Landroid/app/Activity;Lorg/json/JSONObject;)V

    return-void
.end method
