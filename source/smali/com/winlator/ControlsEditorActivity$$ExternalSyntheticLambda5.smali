.class public final synthetic Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/widget/SeekBar$OnValueChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ControlsEditorActivity;

.field public final synthetic f$1:Lcom/winlator/inputcontrols/ControlElement;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/ControlsEditorActivity;

    iput-object p2, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda5;->f$1:Lcom/winlator/inputcontrols/ControlElement;

    return-void
.end method


# virtual methods
.method public final onValueChangeListener(Lcom/winlator/widget/SeekBar;F)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/ControlsEditorActivity;

    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda5;->f$1:Lcom/winlator/inputcontrols/ControlElement;

    invoke-static {v0, v1, p1, p2}, Lcom/winlator/ControlsEditorActivity;->$r8$lambda$W6NgmXL8xVv_XzD6sX8XTgoKgCc(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/SeekBar;F)V

    return-void
.end method
