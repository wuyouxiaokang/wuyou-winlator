.class public final synthetic Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/Spinner;

.field public final synthetic f$1:Lcom/winlator/core/GeneralComponents$Type;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Spinner;Lcom/winlator/core/GeneralComponents$Type;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$0:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$1:Lcom/winlator/core/GeneralComponents$Type;

    iput-object p3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$0:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$1:Lcom/winlator/core/GeneralComponents$Type;

    iget-object v2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/winlator/core/GeneralComponents;->$r8$lambda$e4VSXFuQPiwW0Vdv3ObfkXPzam8(Landroid/widget/Spinner;Lcom/winlator/core/GeneralComponents$Type;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
