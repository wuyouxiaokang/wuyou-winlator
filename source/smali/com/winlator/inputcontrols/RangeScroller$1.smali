.class Lcom/winlator/inputcontrols/RangeScroller$1;
.super Ljava/util/TimerTask;
.source "RangeScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/winlator/inputcontrols/RangeScroller;->handleTouchDown(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/winlator/inputcontrols/RangeScroller;


# direct methods
.method public static synthetic $r8$lambda$zQhy2pqJvcacFBE9TNc0_1O2FrM(Lcom/winlator/inputcontrols/RangeScroller$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/winlator/inputcontrols/RangeScroller$1;->lambda$run$0()V

    return-void
.end method

.method constructor <init>(Lcom/winlator/inputcontrols/RangeScroller;)V
    .registers 2
    .param p1, "this$0"    # Lcom/winlator/inputcontrols/RangeScroller;

    .line 100
    iput-object p1, p0, Lcom/winlator/inputcontrols/RangeScroller$1;->this$0:Lcom/winlator/inputcontrols/RangeScroller;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0()V
    .registers 4

    .line 103
    iget-object v0, p0, Lcom/winlator/inputcontrols/RangeScroller$1;->this$0:Lcom/winlator/inputcontrols/RangeScroller;

    # getter for: Lcom/winlator/inputcontrols/RangeScroller;->inputControlsView:Lcom/winlator/widget/InputControlsView;
    invoke-static {v0}, Lcom/winlator/inputcontrols/RangeScroller;->access$100(Lcom/winlator/inputcontrols/RangeScroller;)Lcom/winlator/widget/InputControlsView;

    move-result-object v0

    iget-object v1, p0, Lcom/winlator/inputcontrols/RangeScroller$1;->this$0:Lcom/winlator/inputcontrols/RangeScroller;

    # getter for: Lcom/winlator/inputcontrols/RangeScroller;->binding:Lcom/winlator/inputcontrols/Binding;
    invoke-static {v1}, Lcom/winlator/inputcontrols/RangeScroller;->access$200(Lcom/winlator/inputcontrols/RangeScroller;)Lcom/winlator/inputcontrols/Binding;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/winlator/widget/InputControlsView;->handleInputEvent(Lcom/winlator/inputcontrols/Binding;Z)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 103
    iget-object v0, p0, Lcom/winlator/inputcontrols/RangeScroller$1;->this$0:Lcom/winlator/inputcontrols/RangeScroller;

    # getter for: Lcom/winlator/inputcontrols/RangeScroller;->scrolling:Z
    invoke-static {v0}, Lcom/winlator/inputcontrols/RangeScroller;->access$000(Lcom/winlator/inputcontrols/RangeScroller;)Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/winlator/inputcontrols/RangeScroller$1;->this$0:Lcom/winlator/inputcontrols/RangeScroller;

    # getter for: Lcom/winlator/inputcontrols/RangeScroller;->inputControlsView:Lcom/winlator/widget/InputControlsView;
    invoke-static {v0}, Lcom/winlator/inputcontrols/RangeScroller;->access$100(Lcom/winlator/inputcontrols/RangeScroller;)Lcom/winlator/widget/InputControlsView;

    move-result-object v0

    new-instance v1, Lcom/winlator/inputcontrols/RangeScroller$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/winlator/inputcontrols/RangeScroller$1$$ExternalSyntheticLambda0;-><init>(Lcom/winlator/inputcontrols/RangeScroller$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 104
    :cond_16
    return-void
.end method
