.class public final synthetic Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/winhandler/TaskManagerDialog;

.field public final synthetic f$1:Lcom/winlator/winhandler/ProcessInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/winhandler/TaskManagerDialog;Lcom/winlator/winhandler/ProcessInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/winhandler/TaskManagerDialog;

    iput-object p2, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda5;->f$1:Lcom/winlator/winhandler/ProcessInfo;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/winhandler/TaskManagerDialog;

    iget-object v1, p0, Lcom/winlator/winhandler/TaskManagerDialog$$ExternalSyntheticLambda5;->f$1:Lcom/winlator/winhandler/ProcessInfo;

    invoke-static {v0, v1, p1}, Lcom/winlator/winhandler/TaskManagerDialog;->$r8$lambda$K9E9x6Opu8PoQAAGK1A72kA8ueI(Lcom/winlator/winhandler/TaskManagerDialog;Lcom/winlator/winhandler/ProcessInfo;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
