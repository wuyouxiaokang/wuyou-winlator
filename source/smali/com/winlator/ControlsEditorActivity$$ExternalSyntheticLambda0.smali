.class public final synthetic Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ControlsEditorActivity;

.field public final synthetic f$1:Landroid/graphics/PointF;

.field public final synthetic f$2:[Z


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ControlsEditorActivity;Landroid/graphics/PointF;[Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/ControlsEditorActivity;

    iput-object p2, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/PointF;

    iput-object p3, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;->f$2:[Z

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/ControlsEditorActivity;

    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;->f$2:[Z

    invoke-static {v0, v1, v2, p1, p2}, Lcom/winlator/ControlsEditorActivity;->$r8$lambda$pjVFtvDp_MNseCX4dM0LQxUY9Ag(Lcom/winlator/ControlsEditorActivity;Landroid/graphics/PointF;[ZLandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
