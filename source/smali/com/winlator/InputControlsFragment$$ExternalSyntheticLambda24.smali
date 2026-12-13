.class public final synthetic Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/InputControlsFragment;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$2:Ljava/util/ArrayList;

.field public final synthetic f$3:Lcom/winlator/MainActivity;

.field public final synthetic f$4:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/InputControlsFragment;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/ArrayList;Lcom/winlator/MainActivity;Landroid/widget/Spinner;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$0:Lcom/winlator/InputControlsFragment;

    iput-object p2, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$2:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$3:Lcom/winlator/MainActivity;

    iput-object p5, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$4:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$0:Lcom/winlator/InputControlsFragment;

    iget-object v1, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$3:Lcom/winlator/MainActivity;

    iget-object v4, p0, Lcom/winlator/InputControlsFragment$$ExternalSyntheticLambda24;->f$4:Landroid/widget/Spinner;

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/winlator/InputControlsFragment;->$r8$lambda$8PnuISC27ThINY-HWPVkFisFifw(Lcom/winlator/InputControlsFragment;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/ArrayList;Lcom/winlator/MainActivity;Landroid/widget/Spinner;Ljava/lang/String;)V

    return-void
.end method
