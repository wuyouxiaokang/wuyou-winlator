.class public final synthetic Lcom/winlator/xserver/extensions/GLXExtension$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/xserver/extensions/GLXExtension;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/xserver/extensions/GLXExtension;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/xserver/extensions/GLXExtension$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/xserver/extensions/GLXExtension;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/xserver/extensions/GLXExtension$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/xserver/extensions/GLXExtension;

    check-cast p1, Lcom/winlator/xserver/XClient;

    invoke-static {v0, p1}, Lcom/winlator/xserver/extensions/GLXExtension;->$r8$lambda$mHQvGHM2_mx_y4_x6LGG1-rlbV0(Lcom/winlator/xserver/extensions/GLXExtension;Lcom/winlator/xserver/XClient;)V

    return-void
.end method
