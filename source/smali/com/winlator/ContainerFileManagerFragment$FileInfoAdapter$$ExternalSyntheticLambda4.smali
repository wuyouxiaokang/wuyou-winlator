.class public final synthetic Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

.field public final synthetic f$1:Lcom/winlator/container/FileInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;Lcom/winlator/container/FileInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda4;->f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

    iput-object p2, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/container/FileInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda4;->f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

    iget-object v1, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/container/FileInfo;

    invoke-static {v0, v1}, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;->$r8$lambda$Ap6aVi2vmYHxhT3dff55m9l2-HI(Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;Lcom/winlator/container/FileInfo;)V

    return-void
.end method
