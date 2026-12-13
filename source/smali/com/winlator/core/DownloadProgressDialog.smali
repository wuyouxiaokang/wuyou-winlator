.class public Lcom/winlator/core/DownloadProgressDialog;
.super Ljava/lang/Object;
.source "DownloadProgressDialog.java"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private dialog:Landroid/app/Dialog;


# direct methods
.method public static synthetic $r8$lambda$oZiL2jI4p1887I3STLl2z6JBz2Q(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/winlator/core/DownloadProgressDialog;->lambda$show$0(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/winlator/core/DownloadProgressDialog;->activity:Landroid/app/Activity;

    .line 20
    return-void
.end method

.method private create()V
    .registers 4

    .line 23
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_5

    return-void

    .line 24
    :cond_5
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/winlator/core/DownloadProgressDialog;->activity:Landroid/app/Activity;

    const v2, 0x1030011

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    .line 25
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 26
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 27
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 28
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const v1, 0x7f0c0042

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 30
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 31
    .local v0, "window":Landroid/view/Window;
    if-eqz v0, :cond_3c

    .line 32
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 33
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 35
    :cond_3c
    return-void
.end method

.method private static synthetic lambda$show$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2
    .param p0, "onCancelCallback"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 58
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 73
    :try_start_0
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_b

    .line 74
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_b

    .line 77
    :catch_a
    move-exception v0

    :cond_b
    :goto_b
    nop

    .line 78
    return-void
.end method

.method public closeOnUiThread()V
    .registers 3

    .line 81
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/winlator/core/DownloadProgressDialog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/winlator/core/DownloadProgressDialog$$ExternalSyntheticLambda1;-><init>(Lcom/winlator/core/DownloadProgressDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 82
    return-void
.end method

.method public isShowing()Z
    .registers 2

    .line 85
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public setProgress(I)V
    .registers 5
    .param p1, "progress"    # I

    .line 65
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    if-nez v0, :cond_5

    return-void

    .line 66
    :cond_5
    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p1, v0, v1}, Lcom/winlator/math/Mathf;->clamp(III)I

    move-result p1

    .line 67
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const v1, 0x7f09004f

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/progressindicator/CircularProgressIndicator;

    invoke-virtual {v0, p1}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setProgress(I)V

    .line 68
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const v1, 0x7f0900f2

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    return-void
.end method

.method public show(I)V
    .registers 3
    .param p1, "textResId"    # I

    .line 42
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/winlator/core/DownloadProgressDialog;->show(ILjava/lang/Runnable;)V

    .line 43
    return-void
.end method

.method public show(ILjava/lang/Runnable;)V
    .registers 6
    .param p1, "textResId"    # I
    .param p2, "onCancelCallback"    # Ljava/lang/Runnable;

    .line 50
    invoke-virtual {p0}, Lcom/winlator/core/DownloadProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 51
    :cond_7
    invoke-virtual {p0}, Lcom/winlator/core/DownloadProgressDialog;->close()V

    .line 52
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    if-nez v0, :cond_11

    invoke-direct {p0}, Lcom/winlator/core/DownloadProgressDialog;->create()V

    .line 54
    :cond_11
    if-lez p1, :cond_21

    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const v1, 0x7f0900f9

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 56
    :cond_21
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/winlator/core/DownloadProgressDialog;->setProgress(I)V

    .line 57
    if-eqz p2, :cond_44

    .line 58
    iget-object v1, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const v2, 0x7f09000c

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/winlator/core/DownloadProgressDialog$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lcom/winlator/core/DownloadProgressDialog$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object v1, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    const v2, 0x7f09006a

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 61
    :cond_44
    iget-object v0, p0, Lcom/winlator/core/DownloadProgressDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 62
    return-void
.end method

.method public show(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "onCancelCallback"    # Ljava/lang/Runnable;

    .line 46
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/winlator/core/DownloadProgressDialog;->show(ILjava/lang/Runnable;)V

    .line 47
    return-void
.end method
