.class public final Lcom/wuyou/WlHiddenEditText;
.super Landroid/widget/EditText;
.source "WlHiddenEditText.java"

# interfaces
.implements Landroid/text/TextWatcher;


# static fields
.field private static final MAX_KEEP:I = 0xc8


# instance fields
.field private lastCommitted:I

.field private sink:Lcom/wuyou/WlImeBridge$WlTextSink;

.field private suppress:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 28
    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 22
    const/4 p1, 0x0

    iput p1, p0, Lcom/wuyou/WlHiddenEditText;->lastCommitted:I

    .line 24
    iput-boolean p1, p0, Lcom/wuyou/WlHiddenEditText;->suppress:Z

    .line 29
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/wuyou/WlHiddenEditText;->setFocusable(Z)V

    .line 30
    invoke-virtual {p0, v0}, Lcom/wuyou/WlHiddenEditText;->setFocusableInTouchMode(Z)V

    .line 31
    invoke-virtual {p0, v0}, Lcom/wuyou/WlHiddenEditText;->setCursorVisible(Z)V

    .line 32
    invoke-virtual {p0, p1}, Lcom/wuyou/WlHiddenEditText;->setBackgroundColor(I)V

    .line 33
    invoke-virtual {p0, p1}, Lcom/wuyou/WlHiddenEditText;->setTextColor(I)V

    .line 34
    const v0, 0x3c23d70a    # 0.01f

    invoke-virtual {p0, v0}, Lcom/wuyou/WlHiddenEditText;->setAlpha(F)V

    .line 35
    invoke-virtual {p0, p1}, Lcom/wuyou/WlHiddenEditText;->setLongClickable(Z)V

    .line 36
    invoke-virtual {p0, p1}, Lcom/wuyou/WlHiddenEditText;->setTextIsSelectable(Z)V

    .line 37
    invoke-virtual {p0}, Lcom/wuyou/WlHiddenEditText;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/wuyou/WlImeToggle;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    const p1, 0xa0001

    if-eqz v0, :cond_34

    const p1, 0x20001

    :cond_34
    invoke-virtual {p0, p1}, Lcom/wuyou/WlHiddenEditText;->setInputType(I)V

    .line 40
    invoke-virtual {p0, p0}, Lcom/wuyou/WlHiddenEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 41
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 7

    .line 66
    iget-boolean v0, p0, Lcom/wuyou/WlHiddenEditText;->suppress:Z

    if-nez v0, :cond_99

    iget-object v0, p0, Lcom/wuyou/WlHiddenEditText;->sink:Lcom/wuyou/WlImeBridge$WlTextSink;

    if-eqz v0, :cond_99

    if-nez p1, :cond_c

    goto/16 :goto_99

    .line 69
    :cond_c
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    .line 71
    :try_start_10
    invoke-static {p1}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v1

    .line 72
    invoke-static {p1}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v2

    .line 73
    if-ltz v1, :cond_26

    if-le v2, v1, :cond_26

    .line 74
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0
    :try_end_24
    .catchall {:try_start_10 .. :try_end_24} :catchall_25

    goto :goto_26

    .line 77
    :catchall_25
    move-exception v1

    :cond_26
    :goto_26
    nop

    .line 79
    iget v1, p0, Lcom/wuyou/WlHiddenEditText;->lastCommitted:I

    const/4 v2, 0x0

    if-le v0, v1, :cond_42

    .line 80
    invoke-interface {p1, v1, v0}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 81
    iput v0, p0, Lcom/wuyou/WlHiddenEditText;->lastCommitted:I

    .line 82
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/wuyou/WlHiddenEditText;->sink:Lcom/wuyou/WlImeBridge$WlTextSink;

    invoke-interface {v0, v1}, Lcom/wuyou/WlImeBridge$WlTextSink;->onText(Ljava/lang/String;)V

    .line 83
    :cond_41
    goto :goto_66

    .line 84
    :cond_42
    if-ge v0, v1, :cond_66

    .line 85
    sub-int/2addr v1, v0

    .line 86
    iput v0, p0, Lcom/wuyou/WlHiddenEditText;->lastCommitted:I

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 88
    move v3, v2

    :goto_4d
    if-ge v3, v1, :cond_57

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    .line 89
    :cond_57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_66

    iget-object v1, p0, Lcom/wuyou/WlHiddenEditText;->sink:Lcom/wuyou/WlImeBridge$WlTextSink;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/wuyou/WlImeBridge$WlTextSink;->onText(Ljava/lang/String;)V

    .line 93
    :cond_66
    :goto_66
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v1, 0xc8

    if-le v0, v1, :cond_98

    .line 94
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/wuyou/WlHiddenEditText;->suppress:Z

    .line 96
    :try_start_71
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x64

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-interface {p1, v0, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 97
    invoke-virtual {p0, p1}, Lcom/wuyou/WlHiddenEditText;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/wuyou/WlHiddenEditText;->setSelection(I)V

    .line 99
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lcom/wuyou/WlHiddenEditText;->lastCommitted:I
    :try_end_93
    .catchall {:try_start_71 .. :try_end_93} :catchall_94

    goto :goto_95

    .line 101
    :catchall_94
    move-exception p1

    :goto_95
    nop

    .line 102
    iput-boolean v2, p0, Lcom/wuyou/WlHiddenEditText;->suppress:Z

    .line 104
    :cond_98
    return-void

    .line 66
    :cond_99
    :goto_99
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 59
    return-void
.end method

.method public finishInput()V
    .registers 3

    .line 48
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/wuyou/WlHiddenEditText;->suppress:Z

    .line 50
    const/4 v0, 0x0

    :try_start_4
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/wuyou/WlHiddenEditText;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iput v0, p0, Lcom/wuyou/WlHiddenEditText;->lastCommitted:I
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_c

    goto :goto_d

    .line 53
    :catchall_c
    move-exception v1

    :goto_d
    nop

    .line 54
    iput-boolean v0, p0, Lcom/wuyou/WlHiddenEditText;->suppress:Z

    .line 55
    invoke-virtual {p0}, Lcom/wuyou/WlHiddenEditText;->clearFocus()V

    .line 56
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 62
    return-void
.end method

.method public setTextSink(Lcom/wuyou/WlImeBridge$WlTextSink;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/wuyou/WlHiddenEditText;->sink:Lcom/wuyou/WlImeBridge$WlTextSink;

    .line 45
    return-void
.end method
