.class public final synthetic Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:B


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;B)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda15;->f$0:Landroid/view/View;

    iput-byte p2, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda15;->f$1:B

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda15;->f$0:Landroid/view/View;

    iget-byte v1, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda15;->f$1:B

    invoke-static {v0, v1, p1}, Lcom/winlator/SettingsFragment;->$r8$lambda$DvT-j9wlmAI4gMldft8YI5yFDT8(Landroid/view/View;BLandroid/view/View;)V

    return-void
.end method
