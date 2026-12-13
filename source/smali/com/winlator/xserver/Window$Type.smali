.class public final enum Lcom/winlator/xserver/Window$Type;
.super Ljava/lang/Enum;
.source "Window.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/xserver/Window;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/winlator/xserver/Window$Type;

.field public static final enum DIALOG:Lcom/winlator/xserver/Window$Type;

.field public static final enum NORMAL:Lcom/winlator/xserver/Window$Type;


# direct methods
.method private static synthetic $values()[Lcom/winlator/xserver/Window$Type;
    .registers 2

    .line 27
    sget-object v0, Lcom/winlator/xserver/Window$Type;->NORMAL:Lcom/winlator/xserver/Window$Type;

    sget-object v1, Lcom/winlator/xserver/Window$Type;->DIALOG:Lcom/winlator/xserver/Window$Type;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/Window$Type;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 27
    new-instance v0, Lcom/winlator/xserver/Window$Type;

    const-string v1, "NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/winlator/xserver/Window$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/xserver/Window$Type;->NORMAL:Lcom/winlator/xserver/Window$Type;

    new-instance v0, Lcom/winlator/xserver/Window$Type;

    const-string v1, "DIALOG"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/winlator/xserver/Window$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/xserver/Window$Type;->DIALOG:Lcom/winlator/xserver/Window$Type;

    invoke-static {}, Lcom/winlator/xserver/Window$Type;->$values()[Lcom/winlator/xserver/Window$Type;

    move-result-object v0

    sput-object v0, Lcom/winlator/xserver/Window$Type;->$VALUES:[Lcom/winlator/xserver/Window$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/winlator/xserver/Window$Type;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 27
    const-class v0, Lcom/winlator/xserver/Window$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/Window$Type;

    return-object v0
.end method

.method public static values()[Lcom/winlator/xserver/Window$Type;
    .registers 1

    .line 27
    sget-object v0, Lcom/winlator/xserver/Window$Type;->$VALUES:[Lcom/winlator/xserver/Window$Type;

    invoke-virtual {v0}, [Lcom/winlator/xserver/Window$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/winlator/xserver/Window$Type;

    return-object v0
.end method
