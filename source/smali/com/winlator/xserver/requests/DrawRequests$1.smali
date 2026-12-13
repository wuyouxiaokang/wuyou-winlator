.class abstract synthetic Lcom/winlator/xserver/requests/DrawRequests$1;
.super Ljava/lang/Object;
.source "DrawRequests.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/xserver/requests/DrawRequests;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$winlator$xserver$requests$DrawRequests$Format:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 50
    invoke-static {}, Lcom/winlator/xserver/requests/DrawRequests$Format;->values()[Lcom/winlator/xserver/requests/DrawRequests$Format;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/winlator/xserver/requests/DrawRequests$1;->$SwitchMap$com$winlator$xserver$requests$DrawRequests$Format:[I

    :try_start_9
    sget-object v0, Lcom/winlator/xserver/requests/DrawRequests$1;->$SwitchMap$com$winlator$xserver$requests$DrawRequests$Format:[I

    sget-object v1, Lcom/winlator/xserver/requests/DrawRequests$Format;->BITMAP:Lcom/winlator/xserver/requests/DrawRequests$Format;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v0

    :goto_16
    :try_start_16
    sget-object v0, Lcom/winlator/xserver/requests/DrawRequests$1;->$SwitchMap$com$winlator$xserver$requests$DrawRequests$Format:[I

    sget-object v1, Lcom/winlator/xserver/requests/DrawRequests$Format;->XY_PIXMAP:Lcom/winlator/xserver/requests/DrawRequests$Format;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v0

    :goto_23
    :try_start_23
    sget-object v0, Lcom/winlator/xserver/requests/DrawRequests$1;->$SwitchMap$com$winlator$xserver$requests$DrawRequests$Format:[I

    sget-object v1, Lcom/winlator/xserver/requests/DrawRequests$Format;->Z_PIXMAP:Lcom/winlator/xserver/requests/DrawRequests$Format;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v0

    :goto_30
    return-void
.end method
