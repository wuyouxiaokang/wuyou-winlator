.class public final synthetic Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/InputControlsFragment;

.field public final synthetic f$1:Lcom/winlator/MainActivity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/InputControlsFragment;Lcom/winlator/MainActivity;Ljava/lang/String;Landroid/widget/Spinner;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$0:Lcom/winlator/InputControlsFragment;

    iput-object p2, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$1:Lcom/winlator/MainActivity;

    iput-object p3, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$3:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$0:Lcom/winlator/InputControlsFragment;

    iget-object v1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$1:Lcom/winlator/MainActivity;

    iget-object v2, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda21;->f$3:Landroid/widget/Spinner;

    invoke-static {v0, v1, v2, v3}, Lcom/winlator/InputControlsFragment;->$r8$lambda$9Cm3ycUL8LB_l9s0RD54UTyFgcM(Lcom/winlator/InputControlsFragment;Lcom/winlator/MainActivity;Ljava/lang/String;Landroid/widget/Spinner;)V

    return-void
.end method
