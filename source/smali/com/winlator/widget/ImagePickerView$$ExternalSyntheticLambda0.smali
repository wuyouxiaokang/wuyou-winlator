.class public final synthetic Lcom/winlator/widget/ImagePickerView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/widget/ImagePickerView;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:[Landroid/widget/PopupWindow;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/widget/ImagePickerView;Ljava/io/File;[Landroid/widget/PopupWindow;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/widget/ImagePickerView$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/widget/ImagePickerView;

    iput-object p2, p0, Lcom/winlator/widget/ImagePickerView$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/winlator/widget/ImagePickerView$$ExternalSyntheticLambda0;->f$2:[Landroid/widget/PopupWindow;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/widget/ImagePickerView$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/widget/ImagePickerView;

    iget-object v1, p0, Lcom/winlator/widget/ImagePickerView$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/winlator/widget/ImagePickerView$$ExternalSyntheticLambda0;->f$2:[Landroid/widget/PopupWindow;

    invoke-static {v0, v1, v2, p1}, Lcom/winlator/widget/ImagePickerView;->$r8$lambda$Vz7H6oWMNVrVySqu8uf4v5hfyi4(Lcom/winlator/widget/ImagePickerView;Ljava/io/File;[Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void
.end method
