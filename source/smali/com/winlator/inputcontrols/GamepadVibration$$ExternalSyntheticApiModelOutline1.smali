.class public abstract synthetic Lcom/winlator/inputcontrols/GamepadVibration$$ExternalSyntheticApiModelOutline1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static bridge synthetic m(Landroid/view/InputDevice;)Landroid/os/VibratorManager;
    .registers 1

    .line 0
    invoke-virtual {p0}, Landroid/view/InputDevice;->getVibratorManager()Landroid/os/VibratorManager;

    move-result-object p0

    return-object p0
.end method
