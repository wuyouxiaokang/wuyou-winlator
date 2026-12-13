.class public final Lcom/wuyou/WlKeyboardPrompt$$Yes;
.super Ljava/lang/Object;
.source "WlKeyboardPrompt.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final activity:Lcom/winlator/XServerDisplayActivity;


# direct methods
.method public constructor <init>(Lcom/winlator/XServerDisplayActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/wuyou/WlKeyboardPrompt$$Yes;->activity:Lcom/winlator/XServerDisplayActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    const/4 v0, 0x0

    sput-boolean v0, Lcom/wuyou/WlKeyboardPrompt;->wlShowing:Z

    iget-object v1, p0, Lcom/wuyou/WlKeyboardPrompt$$Yes;->activity:Lcom/winlator/XServerDisplayActivity;

    if-nez v1, :cond_8

    return-void

    :cond_8
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/wuyou/WlKeyboardPrompt$$ShowKb;

    iget-object v3, p0, Lcom/wuyou/WlKeyboardPrompt$$Yes;->activity:Lcom/winlator/XServerDisplayActivity;

    invoke-direct {v2, v3}, Lcom/wuyou/WlKeyboardPrompt$$ShowKb;-><init>(Lcom/winlator/XServerDisplayActivity;)V

    const-wide/16 v3, 0x96

    invoke-virtual {v1, v2, v3, p0}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
