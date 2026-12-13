.class public final synthetic Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

.field public final synthetic f$1:Lcom/winlator/container/FileInfo;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;Lcom/winlator/container/FileInfo;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

    iput-object p2, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda3;->f$1:Lcom/winlator/container/FileInfo;

    iput-object p3, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda3;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

    iget-object v1, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda3;->f$1:Lcom/winlator/container/FileInfo;

    iget-object v2, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda3;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2, p1}, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;->$r8$lambda$1FtwkdXAZB4zYRdZDt0h4oH64Eg(Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;Lcom/winlator/container/FileInfo;Landroid/content/Context;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
