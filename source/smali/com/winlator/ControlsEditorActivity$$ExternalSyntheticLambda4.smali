.class public final synthetic Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/widget/NumberPicker$OnValueChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ControlsEditorActivity;

.field public final synthetic f$1:Lcom/winlator/inputcontrols/ControlElement;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;->f$0:Lcom/winlator/ControlsEditorActivity;

    iput-object p2, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/inputcontrols/ControlElement;

    iput-object p3, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onValueChange(Lcom/winlator/widget/NumberPicker;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;->f$0:Lcom/winlator/ControlsEditorActivity;

    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/inputcontrols/ControlElement;

    iget-object v2, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;->f$2:Landroid/view/View;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/winlator/ControlsEditorActivity;->$r8$lambda$SM3NvSNQuJUGMOR3stf-SAhj-UU(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;Lcom/winlator/widget/NumberPicker;I)V

    return-void
.end method
