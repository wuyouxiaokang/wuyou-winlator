.class public final synthetic Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/InputControlsFragment;

.field public final synthetic f$1:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/InputControlsFragment;Landroid/widget/Spinner;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda13;->f$0:Lcom/winlator/InputControlsFragment;

    iput-object p2, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda13;->f$1:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda13;->f$0:Lcom/winlator/InputControlsFragment;

    iget-object v1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda13;->f$1:Landroid/widget/Spinner;

    invoke-static {v0, v1}, Lcom/winlator/InputControlsFragment;->$r8$lambda$Vy1GEPd-AHTCOkQNCMwcV_OJE_s(Lcom/winlator/InputControlsFragment;Landroid/widget/Spinner;)V

    return-void
.end method
