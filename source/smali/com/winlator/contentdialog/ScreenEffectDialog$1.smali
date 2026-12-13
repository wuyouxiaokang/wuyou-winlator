.class Lcom/winlator/contentdialog/ScreenEffectDialog$1;
.super Ljava/lang/Object;
.source "ScreenEffectDialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/winlator/contentdialog/ScreenEffectDialog;-><init>(Lcom/winlator/XServerDisplayActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/winlator/contentdialog/ScreenEffectDialog;


# direct methods
.method constructor <init>(Lcom/winlator/contentdialog/ScreenEffectDialog;)V
    .registers 2
    .param p1, "this$0"    # Lcom/winlator/contentdialog/ScreenEffectDialog;

    .line 63
    iput-object p1, p0, Lcom/winlator/contentdialog/ScreenEffectDialog$1;->this$0:Lcom/winlator/contentdialog/ScreenEffectDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 8
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .line 66
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    if-lez p3, :cond_11

    iget-object v0, p0, Lcom/winlator/contentdialog/ScreenEffectDialog$1;->this$0:Lcom/winlator/contentdialog/ScreenEffectDialog;

    # getter for: Lcom/winlator/contentdialog/ScreenEffectDialog;->sProfile:Landroid/widget/Spinner;
    invoke-static {v0}, Lcom/winlator/contentdialog/ScreenEffectDialog;->access$000(Lcom/winlator/contentdialog/ScreenEffectDialog;)Landroid/widget/Spinner;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 67
    .local v0, "selectedProfile":Ljava/lang/String;
    :goto_12
    if-eqz v0, :cond_19

    iget-object v1, p0, Lcom/winlator/contentdialog/ScreenEffectDialog$1;->this$0:Lcom/winlator/contentdialog/ScreenEffectDialog;

    # invokes: Lcom/winlator/contentdialog/ScreenEffectDialog;->loadProfile(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/winlator/contentdialog/ScreenEffectDialog;->access$100(Lcom/winlator/contentdialog/ScreenEffectDialog;Ljava/lang/String;)V

    .line 68
    :cond_19
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2

    .line 71
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method
