.class Lcom/winlator/InputControlsFragment$1;
.super Ljava/lang/Object;
.source "InputControlsFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/winlator/InputControlsFragment;->loadProfileSpinner(Landroid/widget/Spinner;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/winlator/InputControlsFragment;

.field final synthetic val$profiles:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/winlator/InputControlsFragment;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "this$0"    # Lcom/winlator/InputControlsFragment;

    .line 287
    iput-object p1, p0, Lcom/winlator/InputControlsFragment$1;->this$0:Lcom/winlator/InputControlsFragment;

    iput-object p2, p0, Lcom/winlator/InputControlsFragment$1;->val$profiles:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 9
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .line 290
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/winlator/InputControlsFragment$1;->this$0:Lcom/winlator/InputControlsFragment;

    if-lez p3, :cond_f

    iget-object v1, p0, Lcom/winlator/InputControlsFragment$1;->val$profiles:Ljava/util/ArrayList;

    add-int/lit8 v2, p3, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/inputcontrols/ControlsProfile;

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    # setter for: Lcom/winlator/InputControlsFragment;->currentProfile:Lcom/winlator/inputcontrols/ControlsProfile;
    invoke-static {v0, v1}, Lcom/winlator/InputControlsFragment;->access$002(Lcom/winlator/InputControlsFragment;Lcom/winlator/inputcontrols/ControlsProfile;)Lcom/winlator/inputcontrols/ControlsProfile;

    .line 291
    iget-object v0, p0, Lcom/winlator/InputControlsFragment$1;->this$0:Lcom/winlator/InputControlsFragment;

    # getter for: Lcom/winlator/InputControlsFragment;->updateLayout:Ljava/lang/Runnable;
    invoke-static {v0}, Lcom/winlator/InputControlsFragment;->access$100(Lcom/winlator/InputControlsFragment;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 292
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2

    .line 295
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method
