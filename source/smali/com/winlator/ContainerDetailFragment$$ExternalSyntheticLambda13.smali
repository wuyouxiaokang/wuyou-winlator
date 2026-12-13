.class public final synthetic Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/container/Drive;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/container/Drive;Landroid/widget/EditText;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda13;->f$0:Lcom/winlator/container/Drive;

    iput-object p2, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda13;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda13;->f$0:Lcom/winlator/container/Drive;

    iget-object v1, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda13;->f$1:Landroid/widget/EditText;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/winlator/ContainerDetailFragment;->$r8$lambda$j0uazgrox9Wkl12eGbFgluGSAYo(Lcom/winlator/container/Drive;Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method
