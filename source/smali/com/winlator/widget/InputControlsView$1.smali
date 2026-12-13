.class Lcom/winlator/widget/InputControlsView$1;
.super Ljava/util/TimerTask;
.source "InputControlsView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/winlator/widget/InputControlsView;->createMouseMoveTimer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/winlator/widget/InputControlsView;

.field final synthetic val$cursorSpeed:F


# direct methods
.method constructor <init>(Lcom/winlator/widget/InputControlsView;F)V
    .registers 3
    .param p1, "this$0"    # Lcom/winlator/widget/InputControlsView;

    .line 278
    iput-object p1, p0, Lcom/winlator/widget/InputControlsView$1;->this$0:Lcom/winlator/widget/InputControlsView;

    iput p2, p0, Lcom/winlator/widget/InputControlsView$1;->val$cursorSpeed:F

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 281
    iget-object v0, p0, Lcom/winlator/widget/InputControlsView$1;->this$0:Lcom/winlator/widget/InputControlsView;

    # getter for: Lcom/winlator/widget/InputControlsView;->xServer:Lcom/winlator/xserver/XServer;
    invoke-static {v0}, Lcom/winlator/widget/InputControlsView;->access$100(Lcom/winlator/widget/InputControlsView;)Lcom/winlator/xserver/XServer;

    move-result-object v0

    iget-object v1, p0, Lcom/winlator/widget/InputControlsView$1;->this$0:Lcom/winlator/widget/InputControlsView;

    # getter for: Lcom/winlator/widget/InputControlsView;->mouseMoveOffset:Landroid/graphics/PointF;
    invoke-static {v1}, Lcom/winlator/widget/InputControlsView;->access$000(Lcom/winlator/widget/InputControlsView;)Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    iget v3, p0, Lcom/winlator/widget/InputControlsView$1;->val$cursorSpeed:F

    mul-float/2addr v1, v3

    float-to-int v1, v1

    iget-object v3, p0, Lcom/winlator/widget/InputControlsView$1;->this$0:Lcom/winlator/widget/InputControlsView;

    # getter for: Lcom/winlator/widget/InputControlsView;->mouseMoveOffset:Landroid/graphics/PointF;
    invoke-static {v3}, Lcom/winlator/widget/InputControlsView;->access$000(Lcom/winlator/widget/InputControlsView;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    mul-float/2addr v3, v2

    iget v2, p0, Lcom/winlator/widget/InputControlsView$1;->val$cursorSpeed:F

    mul-float/2addr v3, v2

    float-to-int v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/winlator/xserver/XServer;->injectPointerMoveDelta(II)V

    .line 282
    return-void
.end method
