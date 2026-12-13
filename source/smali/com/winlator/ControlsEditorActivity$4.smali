.class Lcom/winlator/ControlsEditorActivity$4;
.super Ljava/lang/Object;
.source "ControlsEditorActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/winlator/ControlsEditorActivity;

.field final synthetic val$element:Lcom/winlator/inputcontrols/ControlElement;

.field final synthetic val$index:I

.field final synthetic val$sBindingType:Landroid/widget/Spinner;


# direct methods
.method constructor <init>(Lcom/winlator/ControlsEditorActivity;Landroid/widget/Spinner;Lcom/winlator/inputcontrols/ControlElement;I)V
    .registers 5
    .param p1, "this$0"    # Lcom/winlator/ControlsEditorActivity;

    .line 384
    iput-object p1, p0, Lcom/winlator/ControlsEditorActivity$4;->this$0:Lcom/winlator/ControlsEditorActivity;

    iput-object p2, p0, Lcom/winlator/ControlsEditorActivity$4;->val$sBindingType:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/winlator/ControlsEditorActivity$4;->val$element:Lcom/winlator/inputcontrols/ControlElement;

    iput p4, p0, Lcom/winlator/ControlsEditorActivity$4;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 9
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .line 387
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    sget-object v0, Lcom/winlator/inputcontrols/Binding;->NONE:Lcom/winlator/inputcontrols/Binding;

    .line 388
    .local v0, "binding":Lcom/winlator/inputcontrols/Binding;
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$4;->val$sBindingType:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v1

    packed-switch v1, :pswitch_data_46

    goto :goto_21

    .line 396
    :pswitch_c
    invoke-static {}, Lcom/winlator/inputcontrols/Binding;->gamepadBindingValues()[Lcom/winlator/inputcontrols/Binding;

    move-result-object v1

    aget-object v0, v1, p3

    goto :goto_21

    .line 393
    :pswitch_13
    invoke-static {}, Lcom/winlator/inputcontrols/Binding;->mouseBindingValues()[Lcom/winlator/inputcontrols/Binding;

    move-result-object v1

    aget-object v0, v1, p3

    .line 394
    goto :goto_21

    .line 390
    :pswitch_1a
    invoke-static {}, Lcom/winlator/inputcontrols/Binding;->keyboardBindingValues()[Lcom/winlator/inputcontrols/Binding;

    move-result-object v1

    aget-object v0, v1, p3

    .line 391
    nop

    .line 400
    :goto_21
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$4;->val$element:Lcom/winlator/inputcontrols/ControlElement;

    iget v2, p0, Lcom/winlator/ControlsEditorActivity$4;->val$index:I

    invoke-virtual {v1, v2}, Lcom/winlator/inputcontrols/ControlElement;->getBindingAt(I)Lcom/winlator/inputcontrols/Binding;

    move-result-object v1

    if-eq v0, v1, :cond_44

    .line 401
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$4;->val$element:Lcom/winlator/inputcontrols/ControlElement;

    iget v2, p0, Lcom/winlator/ControlsEditorActivity$4;->val$index:I

    invoke-virtual {v1, v2, v0}, Lcom/winlator/inputcontrols/ControlElement;->setBindingAt(ILcom/winlator/inputcontrols/Binding;)V

    .line 402
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$4;->this$0:Lcom/winlator/ControlsEditorActivity;

    # getter for: Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;
    invoke-static {v1}, Lcom/winlator/ControlsEditorActivity;->access$000(Lcom/winlator/ControlsEditorActivity;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 403
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$4;->this$0:Lcom/winlator/ControlsEditorActivity;

    # getter for: Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;
    invoke-static {v1}, Lcom/winlator/ControlsEditorActivity;->access$100(Lcom/winlator/ControlsEditorActivity;)Lcom/winlator/widget/InputControlsView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    .line 405
    :cond_44
    return-void

    nop

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_13
        :pswitch_c
    .end packed-switch
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2

    .line 408
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method
