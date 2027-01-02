.class Lcom/abel/hgtv/fillfix/Guard$2;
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

.field final synthetic val$fallback:Ljava/lang/Runnable;

.field final synthetic val$finished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$handler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 409
    iput-object p1, p0, Lcom/abel/hgtv/fillfix/Guard$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/abel/hgtv/fillfix/Guard$2;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/abel/hgtv/fillfix/Guard$2;->val$finished:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lcom/abel/hgtv/fillfix/Guard$2;->val$fallback:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/abel/hgtv/fillfix/Guard$2;->val$cached:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 412
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/abel/hgtv/fillfix/Guard;->access$100(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object v0

    .line 413
    iget-object v1, p0, Lcom/abel/hgtv/fillfix/Guard$2;->val$handler:Landroid/os/Handler;

    new-instance v2, Lcom/abel/hgtv/fillfix/Guard$2$1;

    invoke-direct {v2, p0, v0}, Lcom/abel/hgtv/fillfix/Guard$2$1;-><init>(Lcom/abel/hgtv/fillfix/Guard$2;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
