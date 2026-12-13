.class public final synthetic Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Lcom/winlator/core/Callback;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;[ZLcom/winlator/core/Callback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda8;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda8;->f$1:[Z

    iput-object p3, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda8;->f$2:Lcom/winlator/core/Callback;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda8;->f$0:Landroid/view/View;

    iget-object v1, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda8;->f$1:[Z

    iget-object v2, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda8;->f$2:Lcom/winlator/core/Callback;

    invoke-static {v0, v1, v2}, Lcom/winlator/core/AppUtils;->$r8$lambda$lOrt8vY2LjJ0QrP96BCuwh35wGc(Landroid/view/View;[ZLcom/winlator/core/Callback;)V

    return-void
.end method
