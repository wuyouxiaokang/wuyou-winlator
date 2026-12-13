.class Lcom/winlator/winhandler/MIDIHandler$1;
.super Landroid/media/midi/MidiReceiver;
.source "MIDIHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/winhandler/MIDIHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/winlator/winhandler/MIDIHandler;


# direct methods
.method constructor <init>(Lcom/winlator/winhandler/MIDIHandler;)V
    .registers 2
    .param p1, "this$0"    # Lcom/winlator/winhandler/MIDIHandler;

    .line 45
    iput-object p1, p0, Lcom/winlator/winhandler/MIDIHandler$1;->this$0:Lcom/winlator/winhandler/MIDIHandler;

    invoke-direct {p0}, Landroid/media/midi/MidiReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onSend([BIIJ)V
    .registers 12
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "count"    # I
    .param p4, "timestamp"    # J

    .line 48
    move v0, p2

    .local v0, "i":I
    :goto_1
    if-ge v0, p3, :cond_18

    iget-object v1, p0, Lcom/winlator/winhandler/MIDIHandler$1;->this$0:Lcom/winlator/winhandler/MIDIHandler;

    add-int/lit8 v2, v0, 0x0

    aget-byte v2, p1, v2

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, p1, v3

    add-int/lit8 v4, v0, 0x2

    aget-byte v4, p1, v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Lcom/winlator/winhandler/MIDIHandler;->sendShortMsg(BBBB)Z

    add-int/lit8 v0, v0, 0x3

    goto :goto_1

    .line 49
    .end local v0    # "i":I
    :cond_18
    return-void
.end method
