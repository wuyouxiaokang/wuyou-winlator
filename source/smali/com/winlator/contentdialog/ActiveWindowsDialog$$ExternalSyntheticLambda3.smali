.class public final synthetic Lcom/winlator/contentdialog/ActiveWindowsDialog$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageView;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/contentdialog/ActiveWindowsDialog$$ExternalSyntheticLambda3;->f$0:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/winlator/contentdialog/ActiveWindowsDialog$$ExternalSyntheticLambda3;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/contentdialog/ActiveWindowsDialog$$ExternalSyntheticLambda3;->f$0:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/winlator/contentdialog/ActiveWindowsDialog$$ExternalSyntheticLambda3;->f$1:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/winlator/contentdialog/ActiveWindowsDialog;->$r8$lambda$oPs_izmcpdPMBpEdZVa3KsUA5ug(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method
