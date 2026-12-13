.class public final synthetic Lcom/winlator/core/WineRegistryEditor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    .line 0
    check-cast p1, Lcom/winlator/core/WineRegistryEditor$Location;

    invoke-static {p1}, Lcom/winlator/core/WineRegistryEditor;->$r8$lambda$75GPSCPw4frtVKrARD7ly9CMZwQ(Lcom/winlator/core/WineRegistryEditor$Location;)I

    move-result p1

    return p1
.end method
