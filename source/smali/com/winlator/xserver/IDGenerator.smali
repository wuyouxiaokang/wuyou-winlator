.class public abstract Lcom/winlator/xserver/IDGenerator;
.super Ljava/lang/Object;
.source "IDGenerator.java"


# static fields
.field private static id:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 4
    const/4 v0, 0x0

    sput v0, Lcom/winlator/xserver/IDGenerator;->id:I

    return-void
.end method

.method public static generate()I
    .registers 1

    .line 7
    sget v0, Lcom/winlator/xserver/IDGenerator;->id:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/winlator/xserver/IDGenerator;->id:I

    return v0
.end method
