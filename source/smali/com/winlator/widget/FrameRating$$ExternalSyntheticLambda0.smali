.class public final synthetic Lcom/winlator/widget/FrameRating$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/widget/FrameRating;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/widget/FrameRating;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/widget/FrameRating$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/widget/FrameRating;

    iput-object p2, p0, Lcom/winlator/widget/FrameRating$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/widget/FrameRating$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/widget/FrameRating;

    iget-object v1, p0, Lcom/winlator/widget/FrameRating$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/winlator/widget/FrameRating;->$r8$lambda$uW5vcu9geUFE715PzskD24RQQWM(Lcom/winlator/widget/FrameRating;Ljava/lang/String;)V

    return-void
.end method
