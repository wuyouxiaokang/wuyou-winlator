.class public final synthetic Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/XServerDisplayActivity;

.field public final synthetic f$1:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/XServerDisplayActivity;Landroid/widget/Spinner;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda9;->f$0:Lcom/winlator/XServerDisplayActivity;

    iput-object p2, p0, Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda9;->f$1:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda9;->f$0:Lcom/winlator/XServerDisplayActivity;

    iget-object v1, p0, Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda9;->f$1:Landroid/widget/Spinner;

    invoke-static {v0, v1}, Lcom/winlator/XServerDisplayActivity;->$r8$lambda$FnxYuPyRXzqjwlPcgFoPyc0lVNI(Lcom/winlator/XServerDisplayActivity;Landroid/widget/Spinner;)V

    return-void
.end method
