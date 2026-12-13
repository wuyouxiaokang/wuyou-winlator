.class public Lcom/winlator/renderer/effects/CRTEffect;
.super Lcom/winlator/renderer/effects/Effect;
.source "CRTEffect.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Lcom/winlator/renderer/effects/Effect;-><init>()V

    return-void
.end method


# virtual methods
.method protected createMaterial()Lcom/winlator/renderer/material/ScreenMaterial;
    .registers 2

    .line 8
    new-instance v0, Lcom/winlator/renderer/effects/CRTEffect$1;

    invoke-direct {v0, p0}, Lcom/winlator/renderer/effects/CRTEffect$1;-><init>(Lcom/winlator/renderer/effects/CRTEffect;)V

    return-object v0
.end method
