.class public final enum Lcom/winlator/inputcontrols/ControlElement$Range;
.super Ljava/lang/Enum;
.source "ControlElement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/inputcontrols/ControlElement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Range"
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/winlator/inputcontrols/ControlElement$Range;

.field public static final enum FROM_0_TO_9:Lcom/winlator/inputcontrols/ControlElement$Range;

.field public static final enum FROM_A_TO_Z:Lcom/winlator/inputcontrols/ControlElement$Range;

.field public static final enum FROM_F1_TO_F12:Lcom/winlator/inputcontrols/ControlElement$Range;

.field public static final enum FROM_NP0_TO_NP9:Lcom/winlator/inputcontrols/ControlElement$Range;


# instance fields
.field public final max:B


# direct methods
.method private static synthetic $values()[Lcom/winlator/inputcontrols/ControlElement$Range;
    .registers 4

    .line 63
    sget-object v0, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_A_TO_Z:Lcom/winlator/inputcontrols/ControlElement$Range;

    sget-object v1, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_0_TO_9:Lcom/winlator/inputcontrols/ControlElement$Range;

    sget-object v2, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_F1_TO_F12:Lcom/winlator/inputcontrols/ControlElement$Range;

    sget-object v3, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_NP0_TO_NP9:Lcom/winlator/inputcontrols/ControlElement$Range;

    filled-new-array {v0, v1, v2, v3}, [Lcom/winlator/inputcontrols/ControlElement$Range;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 64
    new-instance v0, Lcom/winlator/inputcontrols/ControlElement$Range;

    const/4 v1, 0x0

    const/16 v2, 0x1a

    const-string v3, "FROM_A_TO_Z"

    invoke-direct {v0, v3, v1, v2}, Lcom/winlator/inputcontrols/ControlElement$Range;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_A_TO_Z:Lcom/winlator/inputcontrols/ControlElement$Range;

    new-instance v0, Lcom/winlator/inputcontrols/ControlElement$Range;

    const-string v1, "FROM_0_TO_9"

    const/4 v2, 0x1

    const/16 v3, 0xa

    invoke-direct {v0, v1, v2, v3}, Lcom/winlator/inputcontrols/ControlElement$Range;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_0_TO_9:Lcom/winlator/inputcontrols/ControlElement$Range;

    new-instance v0, Lcom/winlator/inputcontrols/ControlElement$Range;

    const/4 v1, 0x2

    const/16 v2, 0xc

    const-string v4, "FROM_F1_TO_F12"

    invoke-direct {v0, v4, v1, v2}, Lcom/winlator/inputcontrols/ControlElement$Range;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_F1_TO_F12:Lcom/winlator/inputcontrols/ControlElement$Range;

    new-instance v0, Lcom/winlator/inputcontrols/ControlElement$Range;

    const-string v1, "FROM_NP0_TO_NP9"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/winlator/inputcontrols/ControlElement$Range;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/winlator/inputcontrols/ControlElement$Range;->FROM_NP0_TO_NP9:Lcom/winlator/inputcontrols/ControlElement$Range;

    .line 63
    invoke-static {}, Lcom/winlator/inputcontrols/ControlElement$Range;->$values()[Lcom/winlator/inputcontrols/ControlElement$Range;

    move-result-object v0

    sput-object v0, Lcom/winlator/inputcontrols/ControlElement$Range;->$VALUES:[Lcom/winlator/inputcontrols/ControlElement$Range;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p3, "max"    # I

    .line 67
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 68
    int-to-byte p1, p3

    iput-byte p1, p0, Lcom/winlator/inputcontrols/ControlElement$Range;->max:B

    .line 69
    return-void
.end method

.method public static names()[Ljava/lang/String;
    .registers 6

    .line 72
    invoke-static {}, Lcom/winlator/inputcontrols/ControlElement$Range;->values()[Lcom/winlator/inputcontrols/ControlElement$Range;

    move-result-object v0

    .line 73
    .local v0, "ranges":[Lcom/winlator/inputcontrols/ControlElement$Range;
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    .line 74
    .local v1, "names":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    array-length v3, v0

    if-ge v2, v3, :cond_1e

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    const-string v4, "_"

    const-string v5, " "

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 75
    .end local v2    # "i":I
    :cond_1e
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/winlator/inputcontrols/ControlElement$Range;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 63
    const-class v0, Lcom/winlator/inputcontrols/ControlElement$Range;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/winlator/inputcontrols/ControlElement$Range;

    return-object v0
.end method

.method public static values()[Lcom/winlator/inputcontrols/ControlElement$Range;
    .registers 1

    .line 63
    sget-object v0, Lcom/winlator/inputcontrols/ControlElement$Range;->$VALUES:[Lcom/winlator/inputcontrols/ControlElement$Range;

    invoke-virtual {v0}, [Lcom/winlator/inputcontrols/ControlElement$Range;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/winlator/inputcontrols/ControlElement$Range;

    return-object v0
.end method
