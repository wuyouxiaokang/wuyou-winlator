.class public abstract Lcom/winlator/core/DefaultVersion;
.super Ljava/lang/Object;
.source "DefaultVersion.java"


# direct methods
.method public static DXVK(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "vulkanDriver"    # Ljava/lang/String;

    .line 28
    const/4 v0, 0x0

    .line 29
    .local v0, "vkApiVersion":I
    if-eqz p0, :cond_f

    const-string v1, "vortek"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/winlator/core/GPUHelper;->vkGetApiVersion()I

    move-result v0

    .line 30
    :cond_f
    if-eqz p0, :cond_22

    const-string v1, "turnip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v3, v1, v2}, Lcom/winlator/core/GPUHelper;->vkMakeVersion(III)I

    move-result v1

    if-lt v0, v1, :cond_23

    :cond_22
    goto :goto_26

    :cond_23
    const-string v1, "1.10.3"

    goto :goto_28

    :goto_26
    const-string v1, "2.4.1"

    :goto_28
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "name"    # Ljava/lang/String;

    .line 34
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_b8

    :cond_d
    goto/16 :goto_8d

    :sswitch_f
    const-string v1, "GLADIO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x5

    goto/16 :goto_8e

    :sswitch_1a
    const-string v1, "WINED3D"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 v0, 0x9

    goto/16 :goto_8e

    :sswitch_26
    const-string v1, "SOUNDFONT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 v0, 0xb

    goto :goto_8e

    :sswitch_31
    const-string v1, "VKD3D"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 v0, 0x8

    goto :goto_8e

    :sswitch_3c
    const-string v1, "VIRGL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x4

    goto :goto_8e

    :sswitch_46
    const-string v1, "BOX64"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x0

    goto :goto_8e

    :sswitch_50
    const-string v1, "ZINK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x3

    goto :goto_8e

    :sswitch_5a
    const-string v1, "D8VK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x7

    goto :goto_8e

    :sswitch_64
    const-string v1, "D7VK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x6

    goto :goto_8e

    :sswitch_6e
    const-string v1, "CNC_DDRAW"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 v0, 0xa

    goto :goto_8e

    :sswitch_79
    const-string v1, "VORTEK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x2

    goto :goto_8e

    :sswitch_83
    const-string v1, "TURNIP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_8e

    :goto_8d
    const/4 v0, -0x1

    :goto_8e
    packed-switch v0, :pswitch_data_ea

    .line 47
    const-string v0, "0.0"

    return-object v0

    .line 46
    :pswitch_94
    const-string v0, "SONiVOX-EAS-GM-Wavetable"

    return-object v0

    .line 45
    :pswitch_97
    const-string v0, "6.6"

    return-object v0

    .line 44
    :pswitch_9a
    const-string v0, "10.10"

    return-object v0

    .line 43
    :pswitch_9d
    const-string v0, "2.14.1"

    return-object v0

    .line 42
    :pswitch_a0
    const-string v0, "1.0"

    return-object v0

    .line 41
    :pswitch_a3
    const-string v0, "1.11"

    return-object v0

    .line 40
    :pswitch_a6
    const-string v0, "1.1"

    return-object v0

    .line 39
    :pswitch_a9
    const-string v0, "23.1.9"

    return-object v0

    .line 38
    :pswitch_ac
    const-string v0, "22.2.5"

    return-object v0

    .line 37
    :pswitch_af
    const-string v0, "2.1"

    return-object v0

    .line 36
    :pswitch_b2
    const-string v0, "26.2.0"

    return-object v0

    .line 35
    :pswitch_b5
    const-string v0, "0.4.4"

    return-object v0

    :sswitch_data_b8
    .sparse-switch
        -0x6bd4a99c -> :sswitch_83
        -0x68bf6f5f -> :sswitch_79
        -0xd3efe3f -> :sswitch_6e
        0x1fc268 -> :sswitch_64
        0x1fc629 -> :sswitch_5a
        0x2a052c -> :sswitch_50
        0x3c749a9 -> :sswitch_46
        0x4de5124 -> :sswitch_3c
        0x4df02e0 -> :sswitch_31
        0x3a17c5be -> :sswitch_26
        0x7b3b750c -> :sswitch_1a
        0x7d75a2ee -> :sswitch_f
    .end sparse-switch

    :pswitch_data_ea
    .packed-switch 0x0
        :pswitch_b5
        :pswitch_b2
        :pswitch_af
        :pswitch_ac
        :pswitch_a9
        :pswitch_a6
        :pswitch_a3
        :pswitch_a0
        :pswitch_9d
        :pswitch_9a
        :pswitch_97
        :pswitch_94
    .end packed-switch
.end method
