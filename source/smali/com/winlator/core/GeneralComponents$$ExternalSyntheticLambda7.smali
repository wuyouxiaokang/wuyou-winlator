.class public final synthetic Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/winlator/core/PreloaderDialog;

.field public final synthetic f$2:Lcom/winlator/core/GeneralComponents$Type;

.field public final synthetic f$3:Landroid/widget/Spinner;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/winlator/core/PreloaderDialog;Lcom/winlator/core/GeneralComponents$Type;Landroid/widget/Spinner;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$1:Lcom/winlator/core/PreloaderDialog;

    iput-object p3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$2:Lcom/winlator/core/GeneralComponents$Type;

    iput-object p4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$3:Landroid/widget/Spinner;

    iput-object p5, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$1:Lcom/winlator/core/PreloaderDialog;

    iget-object v2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$2:Lcom/winlator/core/GeneralComponents$Type;

    iget-object v3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$3:Landroid/widget/Spinner;

    iget-object v4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda7;->f$4:Ljava/lang/String;

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/winlator/core/GeneralComponents;->$r8$lambda$5HBp5Cn4ses999Pb3EwKTtP1q1o(Landroid/app/Activity;Lcom/winlator/core/PreloaderDialog;Lcom/winlator/core/GeneralComponents$Type;Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
