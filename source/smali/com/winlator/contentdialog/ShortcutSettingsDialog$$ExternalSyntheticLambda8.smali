.class public final synthetic Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda8;->f$0:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/contentdialog/ShortcutSettingsDialog$$ExternalSyntheticLambda8;->f$0:Landroid/widget/EditText;

    invoke-static {v0, p1}, Lcom/winlator/contentdialog/ShortcutSettingsDialog;->$r8$lambda$UG73UOy-kBaZ1GvsvroK0Ura37o(Landroid/widget/EditText;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
