.class public final synthetic Lcom/wuyou/WlAbout$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object v0, p0, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    invoke-static {v0, p1}, Lcom/wuyou/WlAbout;->lambda$show$1(Landroid/app/Dialog;Landroid/content/DialogInterface;)V

    return-void
.end method
