.class abstract synthetic Lcom/winlator/xserver/WindowManager$1;
.super Ljava/lang/Object;
.source "WindowManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/xserver/WindowManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$winlator$xserver$Window$StackMode:[I

.field static final synthetic $SwitchMap$com$winlator$xserver$WindowAttributes$WindowClass:[I

.field static final synthetic $SwitchMap$com$winlator$xserver$WindowManager$FocusRevertTo:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 231
    invoke-static {}, Lcom/winlator/xserver/Window$StackMode;->values()[Lcom/winlator/xserver/Window$StackMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$Window$StackMode:[I

    const/4 v0, 0x1

    :try_start_a
    sget-object v1, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$Window$StackMode:[I

    sget-object v2, Lcom/winlator/xserver/Window$StackMode;->ABOVE:Lcom/winlator/xserver/Window$StackMode;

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
    sget-object v2, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$Window$StackMode:[I

    sget-object v3, Lcom/winlator/xserver/Window$StackMode;->BELOW:Lcom/winlator/xserver/Window$StackMode;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v2

    .line 162
    :goto_23
    invoke-static {}, Lcom/winlator/xserver/WindowAttributes$WindowClass;->values()[Lcom/winlator/xserver/WindowAttributes$WindowClass;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowAttributes$WindowClass:[I

    :try_start_2c
    sget-object v2, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowAttributes$WindowClass:[I

    sget-object v3, Lcom/winlator/xserver/WindowAttributes$WindowClass;->COPY_FROM_PARENT:Lcom/winlator/xserver/WindowAttributes$WindowClass;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_36
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2c .. :try_end_36} :catch_37

    goto :goto_38

    :catch_37
    move-exception v2

    :goto_38
    :try_start_38
    sget-object v2, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowAttributes$WindowClass:[I

    sget-object v3, Lcom/winlator/xserver/WindowAttributes$WindowClass;->INPUT_OUTPUT:Lcom/winlator/xserver/WindowAttributes$WindowClass;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_38 .. :try_end_42} :catch_43

    goto :goto_44

    :catch_43
    move-exception v2

    :goto_44
    const/4 v2, 0x3

    :try_start_45
    sget-object v3, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowAttributes$WindowClass:[I

    sget-object v4, Lcom/winlator/xserver/WindowAttributes$WindowClass;->INPUT_ONLY:Lcom/winlator/xserver/WindowAttributes$WindowClass;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_4f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_45 .. :try_end_4f} :catch_50

    goto :goto_51

    :catch_50
    move-exception v3

    .line 136
    :goto_51
    invoke-static {}, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->values()[Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowManager$FocusRevertTo:[I

    :try_start_5a
    sget-object v3, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowManager$FocusRevertTo:[I

    sget-object v4, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->NONE:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_64
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5a .. :try_end_64} :catch_65

    goto :goto_66

    :catch_65
    move-exception v0

    :goto_66
    :try_start_66
    sget-object v0, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowManager$FocusRevertTo:[I

    sget-object v3, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->POINTER_ROOT:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aput v1, v0, v3
    :try_end_70
    .catch Ljava/lang/NoSuchFieldError; {:try_start_66 .. :try_end_70} :catch_71

    goto :goto_72

    :catch_71
    move-exception v0

    :goto_72
    :try_start_72
    sget-object v0, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowManager$FocusRevertTo:[I

    sget-object v1, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->PARENT:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_7c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_72 .. :try_end_7c} :catch_7d

    goto :goto_7e

    :catch_7d
    move-exception v0

    :goto_7e
    return-void
.end method
