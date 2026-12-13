.class public final synthetic Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/winhandler/TaskManagerDialog;

.field public final synthetic f$1:Lcom/winlator/winhandler/ProcessInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/winhandler/TaskManagerDialog;Lcom/winlator/winhandler/ProcessInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda4;->f$0:Lcom/winlator/winhandler/TaskManagerDialog;

    iput-object p2, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/winhandler/ProcessInfo;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda4;->f$0:Lcom/winlator/winhandler/TaskManagerDialog;

    iget-object v1, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/winhandler/ProcessInfo;

    invoke-static {v0, v1, p1}, Lcom/winlator/winhandler/TaskManagerDialog;->$r8$lambda$ZpJOdmhOh-WnJNEbgTcHdRRpj_k(Lcom/winlator/winhandler/TaskManagerDialog;Lcom/winlator/winhandler/ProcessInfo;Landroid/view/View;)V

    return-void
.end method
