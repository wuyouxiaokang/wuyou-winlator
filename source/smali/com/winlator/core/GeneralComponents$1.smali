.class abstract synthetic Lcom/winlator/core/GeneralComponents$1;
.super Ljava/lang/Object;
.source "GeneralComponents.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/core/GeneralComponents;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$winlator$core$GeneralComponents$InstallMode:[I

.field static final synthetic $SwitchMap$com$winlator$core$GeneralComponents$Type:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 359
    invoke-static {}, Lcom/winlator/core/GeneralComponents$InstallMode;->values()[Lcom/winlator/core/GeneralComponents$InstallMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$InstallMode:[I

    const/4 v0, 0x1

    :try_start_a
    sget-object v1, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$InstallMode:[I

    sget-object v2, Lcom/winlator/core/GeneralComponents$InstallMode;->DOWNLOAD:Lcom/winlator/core/GeneralComponents$InstallMode;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v1

    :goto_16
    const/4 v1, 0x2

    :try_start_17
    sget-object v2, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$InstallMode:[I

    sget-object v3, Lcom/winlator/core/GeneralComponents$InstallMode;->FILE:Lcom/winlator/core/GeneralComponents$InstallMode;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v2

    :goto_23
    const/4 v2, 0x3

    :try_start_24
    sget-object v3, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$InstallMode:[I

    sget-object v4, Lcom/winlator/core/GeneralComponents$InstallMode;->BOTH:Lcom/winlator/core/GeneralComponents$InstallMode;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v3

    .line 38
    :goto_30
    invoke-static {}, Lcom/winlator/core/GeneralComponents$Type;->values()[Lcom/winlator/core/GeneralComponents$Type;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    :try_start_39
    sget-object v3, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    sget-object v4, Lcom/winlator/core/GeneralComponents$Type;->BOX64:Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_43} :catch_44

    goto :goto_45

    :catch_44
    move-exception v0

    :goto_45
    :try_start_45
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    sget-object v3, Lcom/winlator/core/GeneralComponents$Type;->TURNIP:Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v1, v0, v3
    :try_end_4f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_45 .. :try_end_4f} :catch_50

    goto :goto_51

    :catch_50
    move-exception v0

    :goto_51
    :try_start_51
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    sget-object v1, Lcom/winlator/core/GeneralComponents$Type;->DXVK:Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_5b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_51 .. :try_end_5b} :catch_5c

    goto :goto_5d

    :catch_5c
    move-exception v0

    :goto_5d
    :try_start_5d
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    sget-object v1, Lcom/winlator/core/GeneralComponents$Type;->VKD3D:Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_68
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5d .. :try_end_68} :catch_69

    goto :goto_6a

    :catch_69
    move-exception v0

    :goto_6a
    :try_start_6a
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    sget-object v1, Lcom/winlator/core/GeneralComponents$Type;->WINED3D:Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_75
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6a .. :try_end_75} :catch_76

    goto :goto_77

    :catch_76
    move-exception v0

    :goto_77
    :try_start_77
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    sget-object v1, Lcom/winlator/core/GeneralComponents$Type;->SOUNDFONT:Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_82
    .catch Ljava/lang/NoSuchFieldError; {:try_start_77 .. :try_end_82} :catch_83

    goto :goto_84

    :catch_83
    move-exception v0

    :goto_84
    :try_start_84
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    sget-object v1, Lcom/winlator/core/GeneralComponents$Type;->ADRENOTOOLS_DRIVER:Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_8f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_84 .. :try_end_8f} :catch_90

    goto :goto_91

    :catch_90
    move-exception v0

    :goto_91
    return-void
.end method
