.class public final Lcom/wuyou/WlKeyboardPrompt;
.super Ljava/lang/Object;
.source "WlKeyboardPrompt.java"


# static fields
.field static wlDialog:Landroid/app/Dialog;

.field static wlShowing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/wuyou/WlKeyboardPrompt;->wlShowing:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dismiss()V
    .registers 2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/wuyou/WlKeyboardPrompt;->wlShowing:Z

    sget-object v1, Lcom/wuyou/WlKeyboardPrompt;->wlDialog:Landroid/app/Dialog;

    if-eqz v1, :cond_f

    :try_start_7
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_c

    :catchall_b
    move-exception v1

    :goto_c
    const/4 v1, 0x0

    sput-object v1, Lcom/wuyou/WlKeyboardPrompt;->wlDialog:Landroid/app/Dialog;

    :cond_f
    return-void
.end method

.method public static show(Lcom/winlator/XServerDisplayActivity;)V
    .registers 7
    .param p0, "activity"    # Lcom/winlator/XServerDisplayActivity;

    if-nez p0, :cond_3

    return-void

    :cond_3
    sget-boolean v0, Lcom/wuyou/WlKeyboardPrompt;->wlShowing:Z

    if-eqz v0, :cond_8

    return-void

    :cond_8
    const/4 v0, 0x1

    sput-boolean v0, Lcom/wuyou/WlKeyboardPrompt;->wlShowing:Z

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u865a\u62df\u952e\u76d8"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "\u68c0\u6d4b\u5230\u8f93\u5165\u72b6\u6001\uff0c\u662f\u5426\u5f39\u51fa\u865a\u62df\u952e\u76d8\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lcom/wuyou/WlKeyboardPrompt$$Yes;

    invoke-direct {v1, p0}, Lcom/wuyou/WlKeyboardPrompt$$Yes;-><init>(Lcom/winlator/XServerDisplayActivity;)V

    const-string v2, "\u8c03\u51fa\u952e\u76d8"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lcom/wuyou/WlKeyboardPrompt$$No;

    invoke-direct {v1}, Lcom/wuyou/WlKeyboardPrompt$$No;-><init>()V

    const-string v2, "\u53d6\u6d88"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lcom/wuyou/WlKeyboardPrompt$$Cancel;

    invoke-direct {v1}, Lcom/wuyou/WlKeyboardPrompt$$Cancel;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    sput-object v0, Lcom/wuyou/WlKeyboardPrompt;->wlDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
