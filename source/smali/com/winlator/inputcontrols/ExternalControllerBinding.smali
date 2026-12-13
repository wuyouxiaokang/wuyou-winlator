.class public Lcom/winlator/inputcontrols/ExternalControllerBinding;
.super Ljava/lang/Object;
.source "ExternalControllerBinding.java"


# instance fields
.field private binding:Lcom/winlator/inputcontrols/Binding;

.field private keyCode:S


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    sget-object v0, Lcom/winlator/inputcontrols/Binding;->NONE:Lcom/winlator/inputcontrols/Binding;

    iput-object v0, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->binding:Lcom/winlator/inputcontrols/Binding;

    return-void
.end method

.method public static getKeyCodeForAxis(IB)I
    .registers 3
    .param p0, "axis"    # I
    .param p1, "sign"    # B

    .line 77
    sparse-switch p0, :sswitch_data_2e

    .line 91
    const/4 v0, 0x0

    return v0

    .line 89
    :sswitch_5
    if-lez p1, :cond_a

    const/16 v0, 0x14

    goto :goto_c

    :cond_a
    const/16 v0, 0x13

    :goto_c
    return v0

    .line 87
    :sswitch_d
    if-lez p1, :cond_12

    const/16 v0, 0x16

    goto :goto_14

    :cond_12
    const/16 v0, 0x15

    :goto_14
    return v0

    .line 85
    :sswitch_15
    if-lez p1, :cond_19

    const/4 v0, -0x7

    goto :goto_1a

    :cond_19
    const/4 v0, -0x8

    :goto_1a
    return v0

    .line 83
    :sswitch_1b
    if-lez p1, :cond_1f

    const/4 v0, -0x6

    goto :goto_20

    :cond_1f
    const/4 v0, -0x5

    :goto_20
    return v0

    .line 81
    :sswitch_21
    if-lez p1, :cond_25

    const/4 v0, -0x3

    goto :goto_26

    :cond_25
    const/4 v0, -0x4

    :goto_26
    return v0

    .line 79
    :sswitch_27
    if-lez p1, :cond_2b

    const/4 v0, -0x2

    goto :goto_2c

    :cond_2b
    const/4 v0, -0x1

    :goto_2c
    return v0

    nop

    :sswitch_data_2e
    .sparse-switch
        0x0 -> :sswitch_27
        0x1 -> :sswitch_21
        0xb -> :sswitch_1b
        0xe -> :sswitch_15
        0xf -> :sswitch_d
        0x10 -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public getBinding()Lcom/winlator/inputcontrols/Binding;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->binding:Lcom/winlator/inputcontrols/Binding;

    return-object v0
.end method

.method public getKeyCodeForAxis()I
    .registers 2

    .line 24
    iget-short v0, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->keyCode:S

    return v0
.end method

.method public setBinding(Lcom/winlator/inputcontrols/Binding;)V
    .registers 2
    .param p1, "binding"    # Lcom/winlator/inputcontrols/Binding;

    .line 36
    iput-object p1, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->binding:Lcom/winlator/inputcontrols/Binding;

    .line 37
    return-void
.end method

.method public setKeyCode(I)V
    .registers 3
    .param p1, "keyCode"    # I

    .line 28
    int-to-short v0, p1

    iput-short v0, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->keyCode:S

    .line 29
    return-void
.end method

.method public toJSONObject()Lorg/json/JSONObject;
    .registers 4

    .line 41
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 42
    .local v0, "controllerBindingJSONObject":Lorg/json/JSONObject;
    const-string v1, "keyCode"

    iget-short v2, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->keyCode:S

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 43
    const-string v1, "binding"

    iget-object v2, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->binding:Lcom/winlator/inputcontrols/Binding;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_17
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_17} :catch_18

    .line 44
    return-object v0

    .line 46
    .end local v0    # "controllerBindingJSONObject":Lorg/json/JSONObject;
    :catch_18
    move-exception v0

    .line 47
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 54
    iget-short v0, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->keyCode:S

    packed-switch v0, :pswitch_data_34

    .line 72
    iget-short v0, p0, Lcom/winlator/inputcontrols/ExternalControllerBinding;->keyCode:S

    invoke-static {v0}, Landroid/view/KeyEvent;->keyCodeToString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "KEYCODE_"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 56
    :pswitch_1c
    const-string v0, "AXIS X-"

    return-object v0

    .line 58
    :pswitch_1f
    const-string v0, "AXIS X+"

    return-object v0

    .line 60
    :pswitch_22
    const-string v0, "AXIS Y-"

    return-object v0

    .line 62
    :pswitch_25
    const-string v0, "AXIS Y+"

    return-object v0

    .line 64
    :pswitch_28
    const-string v0, "AXIS Z-"

    return-object v0

    .line 66
    :pswitch_2b
    const-string v0, "AXIS Z+"

    return-object v0

    .line 68
    :pswitch_2e
    const-string v0, "AXIS RZ-"

    return-object v0

    .line 70
    :pswitch_31
    const-string v0, "AXIS RZ+"

    return-object v0

    :pswitch_data_34
    .packed-switch -0x8
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
    .end packed-switch
.end method
