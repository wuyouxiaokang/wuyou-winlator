.class public final synthetic Lcom/winlator/contentdialog/VKD3DConfigDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/Spinner;

.field public final synthetic f$1:Landroid/widget/Spinner;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/view/View;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/contentdialog/VKD3DConfigDialog$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/winlator/contentdialog/VKD3DConfigDialog$$ExternalSyntheticLambda0;->f$1:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/winlator/contentdialog/VKD3DConfigDialog$$ExternalSyntheticLambda0;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/contentdialog/VKD3DConfigDialog$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/winlator/contentdialog/VKD3DConfigDialog$$ExternalSyntheticLambda0;->f$1:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/winlator/contentdialog/VKD3DConfigDialog$$ExternalSyntheticLambda0;->f$2:Landroid/view/View;

    invoke-static {v0, v1, v2}, Lcom/winlator/contentdialog/VKD3DConfigDialog;->$r8$lambda$ufssHzi5Oun4KwBaJdLt9fdvMi8(Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/view/View;)V

    return-void
.end method
