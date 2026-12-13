.class public final synthetic Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/winhandler/WinHandler;

.field public final synthetic f$1:J

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/winhandler/WinHandler;JI)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda12;->f$0:Lcom/winlator/winhandler/WinHandler;

    iput-wide p2, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda12;->f$1:J

    iput p4, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda12;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda12;->f$0:Lcom/winlator/winhandler/WinHandler;

    iget-wide v1, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda12;->f$1:J

    iget v3, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda12;->f$2:I

    invoke-static {v0, v1, v2, v3}, Lcom/winlator/winhandler/WinHandler;->$r8$lambda$kdo1ITKQTdFyV0VaoOvS-JcysZ4(Lcom/winlator/winhandler/WinHandler;JI)V

    return-void
.end method
