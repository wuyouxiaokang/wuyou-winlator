.class public final synthetic Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/ContainerDetailFragment;

.field public final synthetic f$1:Landroid/view/LayoutInflater;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:[Ljava/lang/String;

.field public final synthetic f$5:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/ContainerDetailFragment;Landroid/view/LayoutInflater;Landroid/widget/LinearLayout;Landroid/content/Context;[Ljava/lang/String;Landroid/view/View;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$0:Lcom/winlator/ContainerDetailFragment;

    iput-object p2, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$1:Landroid/view/LayoutInflater;

    iput-object p3, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$4:[Ljava/lang/String;

    iput-object p6, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$5:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$0:Lcom/winlator/ContainerDetailFragment;

    iget-object v1, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$1:Landroid/view/LayoutInflater;

    iget-object v2, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$4:[Ljava/lang/String;

    iget-object v5, p0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;->f$5:Landroid/view/View;

    move-object v6, p1

    check-cast v6, Lcom/winlator/container/Drive;

    invoke-static/range {v0 .. v6}, Lcom/winlator/ContainerDetailFragment;->$r8$lambda$mB_DvHXLxz2IJyz-nVCYo3nwO08(Lcom/winlator/ContainerDetailFragment;Landroid/view/LayoutInflater;Landroid/widget/LinearLayout;Landroid/content/Context;[Ljava/lang/String;Landroid/view/View;Lcom/winlator/container/Drive;)V

    return-void
.end method
