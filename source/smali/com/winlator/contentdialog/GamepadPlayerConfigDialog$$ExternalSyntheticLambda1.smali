.class public final synthetic Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/RadioGroup;

.field public final synthetic f$1:Landroid/widget/Spinner;

.field public final synthetic f$2:Landroid/widget/CheckBox;

.field public final synthetic f$3:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/RadioGroup;Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/view/View;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$0:Landroid/widget/RadioGroup;

    iput-object p2, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$1:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$2:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$3:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$0:Landroid/widget/RadioGroup;

    iget-object v1, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$1:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$2:Landroid/widget/CheckBox;

    iget-object v3, p0, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog$$ExternalSyntheticLambda1;->f$3:Landroid/view/View;

    invoke-static {v0, v1, v2, v3}, Lcom/winlator/contentdialog/GamepadPlayerConfigDialog;->$r8$lambda$DJosY23DKLJxDfrD6oHeRhkdF8g(Landroid/widget/RadioGroup;Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/view/View;)V

    return-void
.end method
