.class final Lcom/wuyou/BootSplash$1;
.super Ljava/lang/Object;
.source "BootSplash.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$overlay:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/wuyou/BootSplash$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/wuyou/BootSplash$1;->val$overlay:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static detach(Landroid/view/View;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_10

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_10
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v0, p0, Lcom/wuyou/BootSplash$1;->val$overlay:Landroid/view/View;

    if-nez v0, :cond_6

    return-void

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f010031

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    if-nez v1, :cond_1e

    invoke-static {v0}, Lcom/wuyou/BootSplash$1;->detach(Landroid/view/View;)V

    return-void

    :cond_1e
    new-instance v2, Lcom/wuyou/BootSplash$1$1;

    invoke-direct {v2, p0, v0}, Lcom/wuyou/BootSplash$1$1;-><init>(Lcom/wuyou/BootSplash$1;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2a

    goto :goto_2e

    :catchall_2a
    move-exception v1

    invoke-static {v0}, Lcom/wuyou/BootSplash$1;->detach(Landroid/view/View;)V

    :goto_2e
    return-void
.end method
