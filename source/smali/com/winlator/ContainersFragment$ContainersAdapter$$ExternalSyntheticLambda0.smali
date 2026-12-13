.class public final synthetic Lcom/winlator/ContainersFragment$ContainersAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ContainersFragment$ContainersAdapter;

.field public final synthetic f$1:Lcom/winlator/container/Container;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ContainersFragment$ContainersAdapter;Lcom/winlator/container/Container;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ContainersFragment$ContainersAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/ContainersFragment$ContainersAdapter;

    iput-object p2, p0, Lcom/winlator/ContainersFragment$ContainersAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/container/Container;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/ContainersFragment$ContainersAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/ContainersFragment$ContainersAdapter;

    iget-object v1, p0, Lcom/winlator/ContainersFragment$ContainersAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/container/Container;

    invoke-static {v0, v1, p1}, Lcom/winlator/ContainersFragment$ContainersAdapter;->$r8$lambda$0WTaT6LgpjbSiXeVTe9fkfJ9YIU(Lcom/winlator/ContainersFragment$ContainersAdapter;Lcom/winlator/container/Container;Landroid/view/View;)V

    return-void
.end method
