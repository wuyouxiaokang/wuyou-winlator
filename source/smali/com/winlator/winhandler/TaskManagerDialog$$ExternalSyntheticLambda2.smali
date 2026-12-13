.class public final synthetic Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/winhandler/TaskManagerDialog;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/winlator/winhandler/ProcessInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/winhandler/TaskManagerDialog;IILcom/winlator/winhandler/ProcessInfo;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$0:Lcom/winlator/winhandler/TaskManagerDialog;

    iput p2, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$2:I

    iput-object p4, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$3:Lcom/winlator/winhandler/ProcessInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$0:Lcom/winlator/winhandler/TaskManagerDialog;

    iget v1, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$1:I

    iget v2, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$2:I

    iget-object v3, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda2;->f$3:Lcom/winlator/winhandler/ProcessInfo;

    invoke-static {v0, v1, v2, v3}, Lcom/winlator/winhandler/TaskManagerDialog;->$r8$lambda$uT2E4m_pNKG46vFKxr_-ewng-Ks(Lcom/winlator/winhandler/TaskManagerDialog;IILcom/winlator/winhandler/ProcessInfo;)V

    return-void
.end method
