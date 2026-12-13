.class public final synthetic Lcom/winlator/xserver/extensions/DRI3Extension$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 2

    .line 0
    check-cast p1, Lcom/winlator/xserver/Drawable;

    invoke-static {p1}, Lcom/winlator/xserver/extensions/DRI3Extension;->$r8$lambda$aH7fNz9hBL0BOE9R31nA0j9mwPg(Lcom/winlator/xserver/Drawable;)V

    return-void
.end method
