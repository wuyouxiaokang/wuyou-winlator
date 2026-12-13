.class public final synthetic Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/inputmethod/InputMethodManager;


# direct methods
.method public synthetic constructor <init>(Landroid/view/inputmethod/InputMethodManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda5;->f$0:Landroid/view/inputmethod/InputMethodManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/winlator/core/AppUtils$$ExternalSyntheticLambda5;->f$0:Landroid/view/inputmethod/InputMethodManager;

    invoke-static {v0}, Lcom/winlator/core/AppUtils;->$r8$lambda$DndgY7Z0C9XrZegamI0iqkzSLCU(Landroid/view/inputmethod/InputMethodManager;)V

    return-void
.end method
