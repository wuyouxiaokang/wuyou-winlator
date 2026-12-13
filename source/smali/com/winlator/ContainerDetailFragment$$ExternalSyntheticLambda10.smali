.class public final synthetic Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ContainerDetailFragment;

.field public final synthetic f$1:Lcom/winlator/container/Drive;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ContainerDetailFragment;Lcom/winlator/container/Drive;Landroid/widget/EditText;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;->f$0:Lcom/winlator/ContainerDetailFragment;

    iput-object p2, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;->f$1:Lcom/winlator/container/Drive;

    iput-object p3, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;->f$0:Lcom/winlator/ContainerDetailFragment;

    iget-object v1, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;->f$1:Lcom/winlator/container/Drive;

    iget-object v2, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;->f$2:Landroid/widget/EditText;

    invoke-static {v0, v1, v2, p1}, Lcom/winlator/ContainerDetailFragment;->$r8$lambda$r_S6WWP_mtKqMdlXJn5KCbh4iNQ(Lcom/winlator/ContainerDetailFragment;Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method
