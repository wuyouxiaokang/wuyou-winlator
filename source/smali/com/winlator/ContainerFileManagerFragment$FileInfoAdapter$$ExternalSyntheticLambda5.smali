.class public final synthetic Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

.field public final synthetic f$1:Lcom/winlator/container/FileInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;Lcom/winlator/container/FileInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

    iput-object p2, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda5;->f$1:Lcom/winlator/container/FileInfo;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;

    iget-object v1, p0, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter$$ExternalSyntheticLambda5;->f$1:Lcom/winlator/container/FileInfo;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;->$r8$lambda$AYMT3f3Ac8BWzsmi0cwzmpBM6Ug(Lcom/winlator/ContainerFileManagerFragment$FileInfoAdapter;Lcom/winlator/container/FileInfo;Ljava/lang/String;)V

    return-void
.end method
