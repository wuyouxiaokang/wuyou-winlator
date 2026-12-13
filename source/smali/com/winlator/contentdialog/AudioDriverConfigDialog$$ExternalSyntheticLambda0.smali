.class public final synthetic Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/Spinner;

.field public final synthetic f$1:Lcom/winlator/widget/SeekBar;

.field public final synthetic f$2:Lcom/winlator/widget/SeekBar;

.field public final synthetic f$3:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Spinner;Lcom/winlator/widget/SeekBar;Lcom/winlator/widget/SeekBar;Landroid/view/View;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/widget/SeekBar;

    iput-object p3, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$2:Lcom/winlator/widget/SeekBar;

    iput-object p4, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$3:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/widget/SeekBar;

    iget-object v2, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$2:Lcom/winlator/widget/SeekBar;

    iget-object v3, p0, Lcom/winlator/contentdialog/AudioDriverConfigDialog$$ExternalSyntheticLambda0;->f$3:Landroid/view/View;

    invoke-static {v0, v1, v2, v3}, Lcom/winlator/contentdialog/AudioDriverConfigDialog;->$r8$lambda$DqXnz_GN9Ej6iTMcB4cCfTc1wPg(Landroid/widget/Spinner;Lcom/winlator/widget/SeekBar;Lcom/winlator/widget/SeekBar;Landroid/view/View;)V

    return-void
.end method
