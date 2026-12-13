.class public final synthetic Lcom/winlator/widget/EnvVarsView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/widget/EnvVarsView$GetValueCallback;


# instance fields
.field public final synthetic f$0:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Spinner;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/widget/EnvVarsView$$ExternalSyntheticLambda1;->f$0:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/winlator/widget/EnvVarsView$$ExternalSyntheticLambda1;->f$0:Landroid/widget/Spinner;

    invoke-static {v0}, Lcom/winlator/widget/EnvVarsView;->$r8$lambda$mdw8iUmjNVZXm3QnZLIvgyRmMEY(Landroid/widget/Spinner;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
