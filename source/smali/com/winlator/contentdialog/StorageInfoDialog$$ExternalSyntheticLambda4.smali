.class public final synthetic Lcom/winlator/contentdialog/StorageInfoDialog$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic f$1:Lcom/winlator/core/Callback;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicLong;Lcom/winlator/core/Callback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/contentdialog/StorageInfoDialog$$ExternalSyntheticLambda4;->f$0:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p2, p0, Lcom/winlator/contentdialog/StorageInfoDialog$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/core/Callback;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/contentdialog/StorageInfoDialog$$ExternalSyntheticLambda4;->f$0:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v1, p0, Lcom/winlator/contentdialog/StorageInfoDialog$$ExternalSyntheticLambda4;->f$1:Lcom/winlator/core/Callback;

    check-cast p1, Ljava/lang/Long;

    invoke-static {v0, v1, p1}, Lcom/winlator/contentdialog/StorageInfoDialog;->$r8$lambda$ZfFKoPa61fYJAU4HrtY4a7ocOoQ(Ljava/util/concurrent/atomic/AtomicLong;Lcom/winlator/core/Callback;Ljava/lang/Long;)V

    return-void
.end method
