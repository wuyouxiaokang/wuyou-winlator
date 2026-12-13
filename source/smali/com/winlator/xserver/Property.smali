.class public Lcom/winlator/xserver/Property;
.super Ljava/lang/Object;
.source "Property.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/Property$Format;,
        Lcom/winlator/xserver/Property$Mode;
    }
.end annotation


# instance fields
.field private cachedString:Ljava/lang/String;

.field public data:Ljava/nio/ByteBuffer;

.field public final format:Lcom/winlator/xserver/Property$Format;

.field public final name:I

.field public final type:I


# direct methods
.method public constructor <init>(IILcom/winlator/xserver/Property$Format;[B)V
    .registers 5
    .param p1, "name"    # I
    .param p2, "type"    # I
    .param p3, "format"    # Lcom/winlator/xserver/Property$Format;
    .param p4, "data"    # [B

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput p1, p0, Lcom/winlator/xserver/Property;->name:I

    .line 39
    iput p2, p0, Lcom/winlator/xserver/Property;->type:I

    .line 40
    iput-object p3, p0, Lcom/winlator/xserver/Property;->format:Lcom/winlator/xserver/Property$Format;

    .line 41
    invoke-virtual {p0, p4}, Lcom/winlator/xserver/Property;->replace([B)V

    .line 42
    return-void
.end method


# virtual methods
.method public append([B)V
    .registers 3
    .param p1, "values"    # [B

    .line 55
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    .line 56
    iget-object v0, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    filled-new-array {v0, p1}, [[B

    move-result-object v0

    invoke-static {v0}, Lcom/winlator/core/ArrayUtils;->concat([[B)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/Property;->replace([B)V

    .line 57
    return-void
.end method

.method public getInt(I)I
    .registers 4
    .param p1, "index"    # I

    .line 97
    iget-object v0, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    mul-int/lit8 v1, p1, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    return v0
.end method

.method public getLong(I)J
    .registers 4
    .param p1, "index"    # I

    .line 101
    iget-object v0, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    mul-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public prepend([B)V
    .registers 3
    .param p1, "values"    # [B

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    .line 51
    iget-object v0, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    filled-new-array {p1, v0}, [[B

    move-result-object v0

    invoke-static {v0}, Lcom/winlator/core/ArrayUtils;->concat([[B)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/Property;->replace([B)V

    .line 52
    return-void
.end method

.method public replace([B)V
    .registers 4
    .param p1, "data"    # [B

    .line 45
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    .line 46
    if-eqz p1, :cond_7

    move-object v0, p1

    goto :goto_a

    :cond_7
    const/4 v0, 0x0

    new-array v0, v0, [B

    :goto_a
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    .line 47
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 62
    iget v0, p0, Lcom/winlator/xserver/Property;->type:I

    invoke-static {v0}, Lcom/winlator/xserver/Atom;->getName(I)Ljava/lang/String;

    move-result-object v0

    .line 63
    .local v0, "type":Ljava/lang/String;
    iget-object v1, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 64
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    sparse-switch v1, :sswitch_data_c8

    :cond_13
    goto :goto_32

    :sswitch_14
    const-string v1, "UTF8_STRING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    move v1, v2

    goto :goto_33

    :sswitch_1e
    const-string v1, "ATOM"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x2

    goto :goto_33

    :sswitch_28
    const-string v1, "STRING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x1

    goto :goto_33

    :goto_32
    const/4 v1, -0x1

    :goto_33
    packed-switch v1, :pswitch_data_d6

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 77
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    iget-object v3, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->capacity()I

    move-result v3

    iget-object v4, p0, Lcom/winlator/xserver/Property;->format:Lcom/winlator/xserver/Property$Format;

    iget-byte v4, v4, Lcom/winlator/xserver/Property$Format;->value:B

    shr-int/lit8 v4, v4, 0x3

    div-int/2addr v3, v4

    .local v3, "size":I
    :goto_49
    if-ge v2, v3, :cond_81

    .line 78
    if-lez v2, :cond_52

    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    :cond_52
    sget-object v4, Lcom/winlator/xserver/Property$1;->$SwitchMap$com$winlator$xserver$Property$Format:[I

    iget-object v5, p0, Lcom/winlator/xserver/Property;->format:Lcom/winlator/xserver/Property$Format;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_e0

    goto :goto_7e

    .line 87
    :pswitch_60
    iget-object v4, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_7e

    .line 84
    :pswitch_6a
    iget-object v4, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 85
    goto :goto_7e

    .line 81
    :pswitch_74
    iget-object v4, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    nop

    .line 77
    :goto_7e
    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    :cond_81
    nop

    .line 91
    .end local v2    # "i":I
    .end local v3    # "size":I
    iget-object v2, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 92
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 74
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    :pswitch_8c
    iget-object v1, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/winlator/xserver/Atom;->getName(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 70
    :pswitch_97
    iget-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    if-eqz v1, :cond_9e

    iget-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    return-object v1

    .line 71
    :cond_9e
    iget-object v1, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    sget-object v2, Lcom/winlator/xserver/XServer;->LATIN1_CHARSET:Ljava/nio/charset/Charset;

    invoke-static {v1, v2}, Lcom/winlator/core/StringUtils;->fromANSIString([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    .line 72
    iget-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    return-object v1

    .line 66
    :pswitch_af
    iget-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    if-eqz v1, :cond_b6

    iget-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    return-object v1

    .line 67
    :cond_b6
    iget-object v1, p0, Lcom/winlator/xserver/Property;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v1, v2}, Lcom/winlator/core/StringUtils;->fromANSIString([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    .line 68
    iget-object v1, p0, Lcom/winlator/xserver/Property;->cachedString:Ljava/lang/String;

    return-object v1

    nop

    :sswitch_data_c8
    .sparse-switch
        -0x6d97abef -> :sswitch_28
        0x1ed151 -> :sswitch_1e
        0xfd8f47f -> :sswitch_14
    .end sparse-switch

    :pswitch_data_d6
    .packed-switch 0x0
        :pswitch_af
        :pswitch_97
        :pswitch_8c
    .end packed-switch

    :pswitch_data_e0
    .packed-switch 0x1
        :pswitch_74
        :pswitch_6a
        :pswitch_60
    .end packed-switch
.end method
