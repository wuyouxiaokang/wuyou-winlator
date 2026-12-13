.class public final Lcom/wuyou/WlKeyboardHelper;
.super Ljava/lang/Object;
.source "WlKeyboardHelper.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hide(Landroid/app/Activity;)V
    .registers 4

    .line 19
    if-nez p0, :cond_3

    return-void

    .line 21
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v0, v1

    goto :goto_14

    :cond_c
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 23
    :goto_14
    const-string v2, "input_method"

    .line 24
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    .line 25
    if-eqz v2, :cond_2b

    .line 26
    if-nez v0, :cond_21

    goto :goto_25

    :cond_21
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    .line 27
    :goto_25
    if-eqz v1, :cond_2b

    const/4 v0, 0x0

    invoke-virtual {v2, v1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 31
    :cond_2b
    instance-of v0, p0, Lcom/winlator/XServerDisplayActivity;

    if-eqz v0, :cond_3c

    .line 32
    check-cast p0, Lcom/winlator/XServerDisplayActivity;

    invoke-virtual {p0}, Lcom/winlator/XServerDisplayActivity;->wlGetHiddenInput()Lcom/wuyou/WlHiddenEditText;

    move-result-object p0

    .line 33
    if-eqz p0, :cond_3c

    invoke-virtual {p0}, Lcom/wuyou/WlHiddenEditText;->finishInput()V
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_3b

    goto :goto_3c

    .line 36
    :catchall_3b
    move-exception p0

    :cond_3c
    :goto_3c
    nop

    .line 37
    return-void
.end method
