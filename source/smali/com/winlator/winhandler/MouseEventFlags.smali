.class public abstract Lcom/winlator/winhandler/MouseEventFlags;
.super Ljava/lang/Object;
.source "MouseEventFlags.java"


# direct methods
.method public static getFlagFor(Lcom/winlator/xserver/Pointer$Button;Z)I
    .registers 4
    .param p0, "button"    # Lcom/winlator/xserver/Pointer$Button;
    .param p1, "isActionDown"    # Z

    .line 20
    sget-object v0, Lcom/winlator/winhandler/MouseEventFlags$1;->$SwitchMap$com$winlator$xserver$Pointer$Button:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_26

    .line 31
    const/4 v0, 0x0

    return v0

    .line 29
    :pswitch_d
    const/16 v0, 0x800

    return v0

    .line 26
    :pswitch_10
    if-eqz p1, :cond_15

    const/16 v0, 0x8

    goto :goto_17

    :cond_15
    const/16 v0, 0x10

    :goto_17
    return v0

    .line 24
    :pswitch_18
    if-eqz p1, :cond_1d

    const/16 v0, 0x20

    goto :goto_1f

    :cond_1d
    const/16 v0, 0x40

    :goto_1f
    return v0

    .line 22
    :pswitch_20
    if-eqz p1, :cond_24

    const/4 v0, 0x2

    goto :goto_25

    :cond_24
    const/4 v0, 0x4

    :goto_25
    return v0

    :pswitch_data_26
    .packed-switch 0x1
        :pswitch_20
        :pswitch_18
        :pswitch_10
        :pswitch_d
        :pswitch_d
    .end packed-switch
.end method
