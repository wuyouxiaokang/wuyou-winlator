.class public final synthetic Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/SettingsFragment;

.field public final synthetic f$1:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/SettingsFragment;Landroid/widget/Spinner;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/SettingsFragment;

    iput-object p2, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda5;->f$1:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/SettingsFragment;

    iget-object v1, p0, Lcom/winlator/SettingsFragment$$ExternalSyntheticLambda5;->f$1:Landroid/widget/Spinner;

    invoke-static {v0, v1}, Lcom/winlator/SettingsFragment;->$r8$lambda$5cqy0thMqZWLomZBIpA7EVPWwsY(Lcom/winlator/SettingsFragment;Landroid/widget/Spinner;)V

    return-void
.end method
