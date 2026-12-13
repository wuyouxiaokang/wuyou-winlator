.class public final synthetic Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/core/GeneralComponents$Type;

.field public final synthetic f$1:Landroid/widget/Spinner;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/core/GeneralComponents$Type;Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$0:Lcom/winlator/core/GeneralComponents$Type;

    iput-object p2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$1:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$4:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$0:Lcom/winlator/core/GeneralComponents$Type;

    iget-object v1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$1:Landroid/widget/Spinner;

    iget-object v2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda11;->f$4:Landroid/app/Activity;

    move-object v5, p1

    check-cast v5, Ljava/lang/Boolean;

    invoke-static/range {v0 .. v5}, Lcom/winlator/core/GeneralComponents;->$r8$lambda$0xCUe4lLM8rnvQVwx3Gd71FcaGY(Lcom/winlator/core/GeneralComponents$Type;Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Boolean;)V

    return-void
.end method
