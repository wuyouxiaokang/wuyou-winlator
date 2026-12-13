.class public Lcom/winlator/alsaserver/ALSAClient$Options;
.super Ljava/lang/Object;
.source "ALSAClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/alsaserver/ALSAClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Options"
.end annotation


# instance fields
.field public latencyMillis:S

.field public performanceMode:B

.field public volume:F


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/16 v0, 0x10

    iput-short v0, p0, Lcom/winlator/alsaserver/ALSAClient$Options;->latencyMillis:S

    .line 43
    const/4 v0, 0x1

    iput-byte v0, p0, Lcom/winlator/alsaserver/ALSAClient$Options;->performanceMode:B

    .line 44
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/winlator/alsaserver/ALSAClient$Options;->volume:F

    return-void
.end method

.method public static fromKeyValueSet(Lcom/winlator/core/KeyValueSet;)Lcom/winlator/alsaserver/ALSAClient$Options;
    .registers 7
    .param p0, "config"    # Lcom/winlator/core/KeyValueSet;

    .line 47
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Lcom/winlator/core/KeyValueSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_61

    .line 48
    :cond_9
    new-instance v0, Lcom/winlator/alsaserver/ALSAClient$Options;

    invoke-direct {v0}, Lcom/winlator/alsaserver/ALSAClient$Options;-><init>()V

    .line 49
    .local v0, "options":Lcom/winlator/alsaserver/ALSAClient$Options;
    const-string v1, "performanceMode"

    invoke-virtual {p0, v1}, Lcom/winlator/core/KeyValueSet;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    packed-switch v2, :pswitch_data_68

    :cond_1e
    goto :goto_3d

    :pswitch_1f
    const-string v2, "2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    move v1, v5

    goto :goto_3e

    :pswitch_29
    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    move v1, v4

    goto :goto_3e

    :pswitch_33
    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    move v1, v3

    goto :goto_3e

    :goto_3d
    const/4 v1, -0x1

    :goto_3e
    packed-switch v1, :pswitch_data_72

    goto :goto_4b

    .line 57
    :pswitch_42
    iput-byte v5, v0, Lcom/winlator/alsaserver/ALSAClient$Options;->performanceMode:B

    goto :goto_4b

    .line 54
    :pswitch_45
    iput-byte v4, v0, Lcom/winlator/alsaserver/ALSAClient$Options;->performanceMode:B

    .line 55
    goto :goto_4b

    .line 51
    :pswitch_48
    iput-byte v3, v0, Lcom/winlator/alsaserver/ALSAClient$Options;->performanceMode:B

    .line 52
    nop

    .line 61
    :goto_4b
    const-string v1, "volume"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1, v2}, Lcom/winlator/core/KeyValueSet;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, v0, Lcom/winlator/alsaserver/ALSAClient$Options;->volume:F

    .line 62
    const-string v1, "latencyMillis"

    const/16 v2, 0x10

    invoke-virtual {p0, v1, v2}, Lcom/winlator/core/KeyValueSet;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-short v1, v1

    iput-short v1, v0, Lcom/winlator/alsaserver/ALSAClient$Options;->latencyMillis:S

    .line 63
    return-object v0

    .line 47
    .end local v0    # "options":Lcom/winlator/alsaserver/ALSAClient$Options;
    :goto_61
    new-instance v0, Lcom/winlator/alsaserver/ALSAClient$Options;

    invoke-direct {v0}, Lcom/winlator/alsaserver/ALSAClient$Options;-><init>()V

    return-object v0

    nop

    :pswitch_data_68
    .packed-switch 0x30
        :pswitch_33
        :pswitch_29
        :pswitch_1f
    .end packed-switch

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_48
        :pswitch_45
        :pswitch_42
    .end packed-switch
.end method
