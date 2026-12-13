.class public final synthetic Lcom/winlator/renderer/GPUImage$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/renderer/Texture;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/renderer/Texture;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/renderer/GPUImage$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/renderer/Texture;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/winlator/renderer/GPUImage$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/renderer/Texture;

    invoke-virtual {v0}, Lcom/winlator/renderer/Texture;->destroy()V

    return-void
.end method
