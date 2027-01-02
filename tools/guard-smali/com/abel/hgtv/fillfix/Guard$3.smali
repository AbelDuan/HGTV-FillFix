.class public final synthetic Lcom/abel/hgtv/fillfix/Guard$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/Switch;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Switch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/abel/hgtv/fillfix/Guard$3;->f$0:Landroid/widget/Switch;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/abel/hgtv/fillfix/Guard$3;->f$0:Landroid/widget/Switch;

    invoke-static {v0, p1}, Lcom/abel/hgtv/fillfix/Guard;->lambda$installResumeSetting$1(Landroid/widget/Switch;Landroid/view/View;)V

    return-void
.end method
