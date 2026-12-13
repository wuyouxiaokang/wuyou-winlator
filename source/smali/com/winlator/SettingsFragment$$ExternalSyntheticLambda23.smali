.class public final synthetic Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/SettingsFragment;

.field public final synthetic f$1:Lcom/winlator/core/WineInfo;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/SettingsFragment;Lcom/winlator/core/WineInfo;Landroid/view/View;Landroid/widget/Spinner;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$0:Lcom/winlator/SettingsFragment;

    iput-object p2, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$1:Lcom/winlator/core/WineInfo;

    iput-object p3, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$3:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$0:Lcom/winlator/SettingsFragment;

    iget-object v1, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$1:Lcom/winlator/core/WineInfo;

    iget-object v2, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda23;->f$3:Landroid/widget/Spinner;

    invoke-static {v0, v1, v2, v3}, Lcom/winlator/SettingsFragment;->$r8$lambda$T-ZrUQKQG5BaS13mdp5S1songoE(Lcom/winlator/SettingsFragment;Lcom/winlator/core/WineInfo;Landroid/view/View;Landroid/widget/Spinner;)V

    return-void
.end method
