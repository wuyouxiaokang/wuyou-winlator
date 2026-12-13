.class public abstract synthetic Lcom/winlator/inputcontrols/GamepadVibration$$ExternalSyntheticApiModelOutline3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static bridge synthetic m(Landroid/os/VibratorManager;I)Landroid/os/Vibrator;
    .registers 2

    .line 0
    invoke-virtual {p0, p1}, Landroid/os/VibratorManager;->getVibrator(I)Landroid/os/Vibrator;

    move-result-object p0

    return-object p0
.end method
