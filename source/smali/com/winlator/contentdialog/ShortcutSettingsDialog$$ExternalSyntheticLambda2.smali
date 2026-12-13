.class public final synthetic Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/winlator/contentdialog/ShortcutSettingsDialog;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/contentdialog/ShortcutSettingsDialog;Landroid/content/Context;Landroid/widget/EditText;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda2;->f$0:Lcom/winlator/contentdialog/ShortcutSettingsDialog;

    iput-object p2, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda2;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda2;->f$0:Lcom/winlator/contentdialog/ShortcutSettingsDialog;

    iget-object v1, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda2;->f$2:Landroid/widget/EditText;

    invoke-static {v0, v1, v2, p1}, Lcom/winlator/contentdialog/ShortcutSettingsDialog;->$r8$lambda$JIT9A2JyXSw29uafRTej4Sf9fMM(Lcom/winlator/contentdialog/ShortcutSettingsDialog;Landroid/content/Context;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method
