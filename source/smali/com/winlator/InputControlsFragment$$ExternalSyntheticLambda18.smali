.class public final synthetic Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/InputControlsFragment;

.field public final synthetic f$1:Lcom/winlator/MainActivity;

.field public final synthetic f$2:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/InputControlsFragment;Lcom/winlator/MainActivity;Landroid/widget/Spinner;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda18;->f$0:Lcom/winlator/InputControlsFragment;

    iput-object p2, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda18;->f$1:Lcom/winlator/MainActivity;

    iput-object p3, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda18;->f$2:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda18;->f$0:Lcom/winlator/InputControlsFragment;

    iget-object v1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda18;->f$1:Lcom/winlator/MainActivity;

    iget-object v2, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda18;->f$2:Landroid/widget/Spinner;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/winlator/InputControlsFragment;->$r8$lambda$3gssJIqBfBl-aZAUEBMCL3PQBEc(Lcom/winlator/InputControlsFragment;Lcom/winlator/MainActivity;Landroid/widget/Spinner;Ljava/lang/String;)V

    return-void
.end method
