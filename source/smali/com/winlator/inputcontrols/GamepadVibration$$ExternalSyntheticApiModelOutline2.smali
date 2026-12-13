.class public abstract synthetic Lcom/winlator/inputcontrols/GamepadVibration$$ExternalSyntheticApiModelOutline2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static bridge synthetic m(Landroid/os/VibratorManager;)[I
    .registers 1

    .line 0
    invoke-virtual {p0}, Landroid/os/VibratorManager;->getVibratorIds()[I

    move-result-object p0

    return-object p0
.end method
