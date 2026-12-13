.class public Lcom/winlator/xserver/XServer;
.super Ljava/lang/Object;
.source "XServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/XServer$Lockable;,
        Lcom/winlator/xserver/XServer$SingleXLock;,
        Lcom/winlator/xserver/XServer$MultiXLock;
    }
.end annotation


# static fields
.field public static final LATIN1_CHARSET:Ljava/nio/charset/Charset;


# instance fields
.field public final activity:Lcom/winlator/XServerDisplayActivity;

.field public final cursorManager:Lcom/winlator/xserver/CursorManager;

.field public final drawableManager:Lcom/winlator/xserver/DrawableManager;

.field private final extensions:[Lcom/winlator/xserver/extensions/Extension;

.field public final grabManager:Lcom/winlator/xserver/GrabManager;

.field public final graphicsContextManager:Lcom/winlator/xserver/GraphicsContextManager;

.field public final inputDeviceManager:Lcom/winlator/xserver/InputDeviceManager;

.field public final keyboard:Lcom/winlator/xserver/Keyboard;

.field private final locks:Ljava/util/EnumMap;

.field public final pixmapManager:Lcom/winlator/xserver/PixmapManager;

.field public final pointer:Lcom/winlator/xserver/Pointer;

.field private relativeMouseMovement:Z

.field private renderer:Lcom/winlator/renderer/GLRenderer;

.field public final resourceIDs:Lcom/winlator/xserver/ResourceIDs;

.field public final screenInfo:Lcom/winlator/xserver/ScreenInfo;

.field public final selectionManager:Lcom/winlator/xserver/SelectionManager;

.field private shmSegmentManager:Lcom/winlator/xserver/SHMSegmentManager;

.field private winHandler:Lcom/winlator/winhandler/WinHandler;

.field public final windowManager:Lcom/winlator/xserver/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 28
    const-string v0, "latin1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/winlator/xserver/XServer;->LATIN1_CHARSET:Ljava/nio/charset/Charset;

    return-void
.end method

.method public constructor <init>(Lcom/winlator/XServerDisplayActivity;Lcom/winlator/xserver/ScreenInfo;)V
    .registers 9
    .param p1, "activity"    # Lcom/winlator/XServerDisplayActivity;
    .param p2, "screenInfo"    # Lcom/winlator/xserver/ScreenInfo;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Lcom/winlator/xserver/ResourceIDs;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lcom/winlator/xserver/ResourceIDs;-><init>(I)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->resourceIDs:Lcom/winlator/xserver/ResourceIDs;

    .line 34
    new-instance v0, Lcom/winlator/xserver/GraphicsContextManager;

    invoke-direct {v0}, Lcom/winlator/xserver/GraphicsContextManager;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->graphicsContextManager:Lcom/winlator/xserver/GraphicsContextManager;

    .line 39
    invoke-static {p0}, Lcom/winlator/xserver/Keyboard;->createKeyboard(Lcom/winlator/xserver/XServer;)Lcom/winlator/xserver/Keyboard;

    move-result-object v0

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->keyboard:Lcom/winlator/xserver/Keyboard;

    .line 40
    new-instance v0, Lcom/winlator/xserver/Pointer;

    invoke-direct {v0, p0}, Lcom/winlator/xserver/Pointer;-><init>(Lcom/winlator/xserver/XServer;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    .line 47
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/winlator/xserver/XServer$Lockable;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->locks:Ljava/util/EnumMap;

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/winlator/xserver/XServer;->relativeMouseMovement:Z

    .line 51
    iput-object p1, p0, Lcom/winlator/xserver/XServer;->activity:Lcom/winlator/XServerDisplayActivity;

    .line 52
    iput-object p2, p0, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    .line 53
    nop

    .line 54
    invoke-static {}, Lcom/winlator/xserver/XServer$Lockable;->values()[Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v1

    array-length v2, v1

    :goto_36
    if-ge v0, v2, :cond_47

    aget-object v3, v1, v0

    .local v3, "lockable":Lcom/winlator/xserver/XServer$Lockable;
    iget-object v4, p0, Lcom/winlator/xserver/XServer;->locks:Ljava/util/EnumMap;

    new-instance v5, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v5}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    invoke-virtual {v4, v3, v5}, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v3    # "lockable":Lcom/winlator/xserver/XServer$Lockable;
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 56
    :cond_47
    new-instance v0, Lcom/winlator/xserver/PixmapManager;

    invoke-direct {v0}, Lcom/winlator/xserver/PixmapManager;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->pixmapManager:Lcom/winlator/xserver/PixmapManager;

    .line 57
    new-instance v0, Lcom/winlator/xserver/DrawableManager;

    invoke-direct {v0, p0}, Lcom/winlator/xserver/DrawableManager;-><init>(Lcom/winlator/xserver/XServer;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    .line 58
    new-instance v0, Lcom/winlator/xserver/CursorManager;

    iget-object v1, p0, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-direct {v0, v1}, Lcom/winlator/xserver/CursorManager;-><init>(Lcom/winlator/xserver/DrawableManager;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->cursorManager:Lcom/winlator/xserver/CursorManager;

    .line 59
    new-instance v0, Lcom/winlator/xserver/WindowManager;

    iget-object v1, p0, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-direct {v0, p2, v1}, Lcom/winlator/xserver/WindowManager;-><init>(Lcom/winlator/xserver/ScreenInfo;Lcom/winlator/xserver/DrawableManager;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    .line 60
    new-instance v0, Lcom/winlator/xserver/SelectionManager;

    iget-object v1, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-direct {v0, v1}, Lcom/winlator/xserver/SelectionManager;-><init>(Lcom/winlator/xserver/WindowManager;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->selectionManager:Lcom/winlator/xserver/SelectionManager;

    .line 61
    new-instance v0, Lcom/winlator/xserver/InputDeviceManager;

    invoke-direct {v0, p0}, Lcom/winlator/xserver/InputDeviceManager;-><init>(Lcom/winlator/xserver/XServer;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->inputDeviceManager:Lcom/winlator/xserver/InputDeviceManager;

    .line 62
    new-instance v0, Lcom/winlator/xserver/GrabManager;

    invoke-direct {v0, p0}, Lcom/winlator/xserver/GrabManager;-><init>(Lcom/winlator/xserver/XServer;)V

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->grabManager:Lcom/winlator/xserver/GrabManager;

    .line 64
    invoke-static {p0}, Lcom/winlator/xserver/DesktopHelper;->attachTo(Lcom/winlator/xserver/XServer;)V

    .line 65
    invoke-direct {p0}, Lcom/winlator/xserver/XServer;->setupExtensions()[Lcom/winlator/xserver/extensions/Extension;

    move-result-object v0

    iput-object v0, p0, Lcom/winlator/xserver/XServer;->extensions:[Lcom/winlator/xserver/extensions/Extension;

    .line 66
    return-void
.end method

.method static synthetic access$000(Lcom/winlator/xserver/XServer;)Ljava/util/EnumMap;
    .registers 2
    .param p0, "x0"    # Lcom/winlator/xserver/XServer;

    .line 23
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->locks:Ljava/util/EnumMap;

    return-object v0
.end method

.method private setupExtensions()[Lcom/winlator/xserver/extensions/Extension;
    .registers 14

    .line 199
    const/16 v0, -0x64

    .line 200
    .local v0, "opcode":B
    new-instance v1, Lcom/winlator/xserver/extensions/BigReqExtension;

    const/4 v2, 0x1

    add-int/lit8 v3, v0, -0x1

    int-to-byte v3, v3

    .end local v0    # "opcode":B
    .local v3, "opcode":B
    invoke-direct {v1, p0, v0}, Lcom/winlator/xserver/extensions/BigReqExtension;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v0, Lcom/winlator/xserver/extensions/MITSHMExtension;

    add-int/lit8 v4, v3, -0x1

    int-to-byte v4, v4

    .end local v3    # "opcode":B
    .local v4, "opcode":B
    invoke-direct {v0, p0, v3}, Lcom/winlator/xserver/extensions/MITSHMExtension;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v3, Lcom/winlator/xserver/extensions/DRI3Extension;

    add-int/lit8 v5, v4, -0x1

    int-to-byte v5, v5

    .end local v4    # "opcode":B
    .local v5, "opcode":B
    invoke-direct {v3, p0, v4}, Lcom/winlator/xserver/extensions/DRI3Extension;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v4, Lcom/winlator/xserver/extensions/PresentExtension;

    add-int/lit8 v6, v5, -0x1

    int-to-byte v6, v6

    .end local v5    # "opcode":B
    .local v6, "opcode":B
    invoke-direct {v4, p0, v5}, Lcom/winlator/xserver/extensions/PresentExtension;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v5, Lcom/winlator/xserver/extensions/SyncExtension;

    add-int/lit8 v7, v6, -0x1

    int-to-byte v7, v7

    .end local v6    # "opcode":B
    .local v7, "opcode":B
    invoke-direct {v5, p0, v6}, Lcom/winlator/xserver/extensions/SyncExtension;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v6, Lcom/winlator/xserver/extensions/XComposite;

    add-int/lit8 v8, v7, -0x1

    int-to-byte v8, v8

    .end local v7    # "opcode":B
    .local v8, "opcode":B
    invoke-direct {v6, p0, v7}, Lcom/winlator/xserver/extensions/XComposite;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v7, Lcom/winlator/xserver/extensions/GLXExtension;

    add-int/lit8 v9, v8, -0x1

    int-to-byte v9, v9

    .end local v8    # "opcode":B
    .local v9, "opcode":B
    invoke-direct {v7, p0, v8}, Lcom/winlator/xserver/extensions/GLXExtension;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v8, Lcom/winlator/xserver/extensions/GenericEventExtension;

    add-int/lit8 v10, v9, -0x1

    int-to-byte v10, v10

    .end local v9    # "opcode":B
    .local v10, "opcode":B
    invoke-direct {v8, p0, v9}, Lcom/winlator/xserver/extensions/GenericEventExtension;-><init>(Lcom/winlator/xserver/XServer;B)V

    new-instance v9, Lcom/winlator/xserver/extensions/XInputExtension;

    add-int/lit8 v11, v10, -0x1

    int-to-byte v11, v11

    .end local v10    # "opcode":B
    .local v11, "opcode":B
    invoke-direct {v9, p0, v10}, Lcom/winlator/xserver/extensions/XInputExtension;-><init>(Lcom/winlator/xserver/XServer;B)V

    const/16 v10, 0x9

    new-array v10, v10, [Lcom/winlator/xserver/extensions/Extension;

    const/4 v12, 0x0

    aput-object v1, v10, v12

    aput-object v0, v10, v2

    const/4 v0, 0x2

    aput-object v3, v10, v0

    const/4 v0, 0x3

    aput-object v4, v10, v0

    const/4 v0, 0x4

    aput-object v5, v10, v0

    const/4 v0, 0x5

    aput-object v6, v10, v0

    const/4 v0, 0x6

    aput-object v7, v10, v0

    const/4 v0, 0x7

    aput-object v8, v10, v0

    const/16 v0, 0x8

    aput-object v9, v10, v0

    move-object v0, v10

    .line 212
    .local v0, "extensions":[Lcom/winlator/xserver/extensions/Extension;
    const/16 v1, 0x40

    .line 213
    .local v1, "nextEventId":S
    const/16 v3, 0x80

    .line 214
    .local v3, "nextErrorId":S
    array-length v4, v0

    :goto_70
    if-ge v12, v4, :cond_90

    aget-object v5, v0, v12

    .line 215
    .local v5, "extension":Lcom/winlator/xserver/extensions/Extension;
    invoke-virtual {v5}, Lcom/winlator/xserver/extensions/Extension;->getEventCount()B

    move-result v6

    .line 216
    .local v6, "eventCount":B
    invoke-virtual {v5}, Lcom/winlator/xserver/extensions/Extension;->getErrorCount()B

    move-result v7

    .line 217
    .local v7, "errorCount":B
    if-lez v6, :cond_85

    .line 218
    int-to-byte v8, v1

    invoke-virtual {v5, v8}, Lcom/winlator/xserver/extensions/Extension;->setFirstEventId(B)V

    .line 219
    add-int v8, v1, v6

    int-to-short v1, v8

    .line 221
    :cond_85
    if-lez v7, :cond_8e

    .line 222
    int-to-byte v8, v3

    invoke-virtual {v5, v8}, Lcom/winlator/xserver/extensions/Extension;->setFirstErrorId(B)V

    .line 223
    add-int v8, v3, v7

    int-to-short v3, v8

    .line 214
    .end local v5    # "extension":Lcom/winlator/xserver/extensions/Extension;
    .end local v6    # "eventCount":B
    .end local v7    # "errorCount":B
    :cond_8e
    add-int/2addr v12, v2

    goto :goto_70

    .line 226
    :cond_90
    return-object v0
.end method


# virtual methods
.method public debugPrint(Ljava/lang/String;)V
    .registers 5
    .param p1, "line"    # Ljava/lang/String;

    .line 242
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->activity:Lcom/winlator/XServerDisplayActivity;

    invoke-virtual {v0}, Lcom/winlator/XServerDisplayActivity;->getDebugDialog()Lcom/winlator/contentdialog/DebugDialog;

    move-result-object v0

    .line 243
    .local v0, "debugDialog":Lcom/winlator/contentdialog/DebugDialog;
    if-eqz v0, :cond_1c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "xserver:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/winlator/contentdialog/DebugDialog;->call(Ljava/lang/String;)V

    .line 244
    :cond_1c
    return-void
.end method

.method public getExtension(B)Lcom/winlator/xserver/extensions/Extension;
    .registers 4
    .param p1, "opcode"    # B

    .line 230
    rsub-int/lit8 v0, p1, -0x64

    .line 231
    .local v0, "index":I
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->extensions:[Lcom/winlator/xserver/extensions/Extension;

    aget-object v1, v1, v0

    return-object v1
.end method

.method public getExtension(Ljava/lang/Class;)Lcom/winlator/xserver/extensions/Extension;
    .registers 7

    .line 235
    .local p1, "extensionClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->extensions:[Lcom/winlator/xserver/extensions/Extension;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    .line 236
    .local v3, "extension":Lcom/winlator/xserver/extensions/Extension;
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-ne v4, p1, :cond_f

    return-object v3

    .line 235
    .end local v3    # "extension":Lcom/winlator/xserver/extensions/Extension;
    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 238
    :cond_12
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExtensionByName(Ljava/lang/String;)Lcom/winlator/xserver/extensions/Extension;
    .registers 7
    .param p1, "name"    # Ljava/lang/String;

    .line 144
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->extensions:[Lcom/winlator/xserver/extensions/Extension;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_16

    aget-object v3, v0, v2

    .local v3, "extension":Lcom/winlator/xserver/extensions/Extension;
    invoke-virtual {v3}, Lcom/winlator/xserver/extensions/Extension;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    return-object v3

    .end local v3    # "extension":Lcom/winlator/xserver/extensions/Extension;
    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 145
    :cond_16
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRenderer()Lcom/winlator/renderer/GLRenderer;
    .registers 2

    .line 78
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->renderer:Lcom/winlator/renderer/GLRenderer;

    return-object v0
.end method

.method public getSHMSegmentManager()Lcom/winlator/xserver/SHMSegmentManager;
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->shmSegmentManager:Lcom/winlator/xserver/SHMSegmentManager;

    return-object v0
.end method

.method public getWinHandler()Lcom/winlator/winhandler/WinHandler;
    .registers 2

    .line 86
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->winHandler:Lcom/winlator/winhandler/WinHandler;

    return-object v0
.end method

.method public injectKeyPress(Lcom/winlator/xserver/XKeycode;)V
    .registers 3
    .param p1, "xKeycode"    # Lcom/winlator/xserver/XKeycode;

    .line 183
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/winlator/xserver/XServer;->injectKeyPress(Lcom/winlator/xserver/XKeycode;I)V

    .line 184
    return-void
.end method

.method public injectKeyPress(Lcom/winlator/xserver/XKeycode;I)V
    .registers 6
    .param p1, "xKeycode"    # Lcom/winlator/xserver/XKeycode;
    .param p2, "keysym"    # I

    .line 187
    sget-object v0, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v1, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 188
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_c
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->keyboard:Lcom/winlator/xserver/Keyboard;

    iget-byte v2, p1, Lcom/winlator/xserver/XKeycode;->id:B

    invoke-virtual {v1, v2, p2}, Lcom/winlator/xserver/Keyboard;->setKeyPress(BI)V
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_19

    .line 189
    if-eqz v0, :cond_18

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 190
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_18
    return-void

    .line 187
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_19
    move-exception v1

    if-eqz v0, :cond_24

    :try_start_1c
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_24
    :goto_24
    throw v1
.end method

.method public injectKeyRelease(Lcom/winlator/xserver/XKeycode;)V
    .registers 5
    .param p1, "xKeycode"    # Lcom/winlator/xserver/XKeycode;

    .line 193
    sget-object v0, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v1, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 194
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_c
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->keyboard:Lcom/winlator/xserver/Keyboard;

    iget-byte v2, p1, Lcom/winlator/xserver/XKeycode;->id:B

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/Keyboard;->setKeyRelease(B)V
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_19

    .line 195
    if-eqz v0, :cond_18

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 196
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_18
    return-void

    .line 193
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_19
    move-exception v1

    if-eqz v0, :cond_24

    :try_start_1c
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_24
    :goto_24
    throw v1
.end method

.method public injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V
    .registers 6
    .param p1, "buttonCode"    # Lcom/winlator/xserver/Pointer$Button;

    .line 165
    sget-object v0, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v1, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 166
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_c
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Lcom/winlator/xserver/Pointer;->setButton(Lcom/winlator/xserver/Pointer$Button;Z)V

    .line 168
    const-class v1, Lcom/winlator/xserver/extensions/XInputExtension;

    invoke-virtual {p0, v1}, Lcom/winlator/xserver/XServer;->getExtension(Ljava/lang/Class;)Lcom/winlator/xserver/extensions/Extension;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/XInputExtension;

    .line 169
    .local v1, "xInputExtension":Lcom/winlator/xserver/extensions/XInputExtension;
    if-eqz v1, :cond_26

    invoke-virtual {p1}, Lcom/winlator/xserver/Pointer$Button;->code()B

    move-result v3

    invoke-virtual {v1, v3, v2}, Lcom/winlator/xserver/extensions/XInputExtension;->sendRawButtonState(IZ)V
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_24

    goto :goto_26

    .line 165
    .end local v1    # "xInputExtension":Lcom/winlator/xserver/extensions/XInputExtension;
    :catchall_24
    move-exception v1

    goto :goto_2c

    .line 170
    :cond_26
    :goto_26
    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 171
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_2b
    return-void

    .line 165
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :goto_2c
    if-eqz v0, :cond_36

    :try_start_2e
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    :goto_36
    throw v1
.end method

.method public injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V
    .registers 6
    .param p1, "buttonCode"    # Lcom/winlator/xserver/Pointer$Button;

    .line 174
    sget-object v0, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v1, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 175
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_c
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lcom/winlator/xserver/Pointer;->setButton(Lcom/winlator/xserver/Pointer$Button;Z)V

    .line 177
    const-class v1, Lcom/winlator/xserver/extensions/XInputExtension;

    invoke-virtual {p0, v1}, Lcom/winlator/xserver/XServer;->getExtension(Ljava/lang/Class;)Lcom/winlator/xserver/extensions/Extension;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/XInputExtension;

    .line 178
    .local v1, "xInputExtension":Lcom/winlator/xserver/extensions/XInputExtension;
    if-eqz v1, :cond_26

    invoke-virtual {p1}, Lcom/winlator/xserver/Pointer$Button;->code()B

    move-result v3

    invoke-virtual {v1, v3, v2}, Lcom/winlator/xserver/extensions/XInputExtension;->sendRawButtonState(IZ)V
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_24

    goto :goto_26

    .line 174
    .end local v1    # "xInputExtension":Lcom/winlator/xserver/extensions/XInputExtension;
    :catchall_24
    move-exception v1

    goto :goto_2c

    .line 179
    :cond_26
    :goto_26
    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 180
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_2b
    return-void

    .line 174
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :goto_2c
    if-eqz v0, :cond_36

    :try_start_2e
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    :goto_36
    throw v1
.end method

.method public injectPointerMove(II)V
    .registers 6
    .param p1, "x"    # I
    .param p2, "y"    # I

    .line 149
    sget-object v0, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v1, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 150
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_c
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    invoke-virtual {v1, p1, p2}, Lcom/winlator/xserver/Pointer;->setPosition(II)V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_17

    .line 151
    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 152
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_16
    return-void

    .line 149
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_17
    move-exception v1

    if-eqz v0, :cond_22

    :try_start_1a
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22
    :goto_22
    throw v1
.end method

.method public injectPointerMoveDelta(II)V
    .registers 7
    .param p1, "dx"    # I
    .param p2, "dy"    # I

    .line 155
    sget-object v0, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v1, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 156
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_c
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    iget-object v2, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    invoke-virtual {v2}, Lcom/winlator/xserver/Pointer;->getX()S

    move-result v2

    add-int/2addr v2, p1

    iget-object v3, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    invoke-virtual {v3}, Lcom/winlator/xserver/Pointer;->getY()S

    move-result v3

    add-int/2addr v3, p2

    invoke-virtual {v1, v2, v3}, Lcom/winlator/xserver/Pointer;->setPosition(II)V

    .line 157
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    invoke-virtual {v1}, Lcom/winlator/xserver/Pointer;->clampPosition()V

    .line 159
    const-class v1, Lcom/winlator/xserver/extensions/XInputExtension;

    invoke-virtual {p0, v1}, Lcom/winlator/xserver/XServer;->getExtension(Ljava/lang/Class;)Lcom/winlator/xserver/extensions/Extension;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/XInputExtension;

    .line 160
    .local v1, "xInputExtension":Lcom/winlator/xserver/extensions/XInputExtension;
    if-eqz v1, :cond_36

    int-to-float v2, p1

    int-to-float v3, p2

    invoke-virtual {v1, v2, v3}, Lcom/winlator/xserver/extensions/XInputExtension;->sendRawMotion(FF)V
    :try_end_33
    .catchall {:try_start_c .. :try_end_33} :catchall_34

    goto :goto_36

    .line 155
    .end local v1    # "xInputExtension":Lcom/winlator/xserver/extensions/XInputExtension;
    :catchall_34
    move-exception v1

    goto :goto_3c

    .line 161
    :cond_36
    :goto_36
    if-eqz v0, :cond_3b

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 162
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_3b
    return-void

    .line 155
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :goto_3c
    if-eqz v0, :cond_46

    :try_start_3e
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw v1
.end method

.method public isRelativeMouseMovement()Z
    .registers 2

    .line 69
    iget-boolean v0, p0, Lcom/winlator/xserver/XServer;->relativeMouseMovement:Z

    return v0
.end method

.method public lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;
    .registers 4
    .param p1, "lockable"    # Lcom/winlator/xserver/XServer$Lockable;

    .line 132
    new-instance v0, Lcom/winlator/xserver/XServer$SingleXLock;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/winlator/xserver/XServer$SingleXLock;-><init>(Lcom/winlator/xserver/XServer;Lcom/winlator/xserver/XServer$Lockable;Lcom/winlator/xserver/XServer$1;)V

    return-object v0
.end method

.method public varargs lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;
    .registers 4
    .param p1, "lockables"    # [Lcom/winlator/xserver/XServer$Lockable;

    .line 136
    new-instance v0, Lcom/winlator/xserver/XServer$MultiXLock;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/winlator/xserver/XServer$MultiXLock;-><init>(Lcom/winlator/xserver/XServer;[Lcom/winlator/xserver/XServer$Lockable;Lcom/winlator/xserver/XServer$1;)V

    return-object v0
.end method

.method public lockAll()Lcom/winlator/xserver/XLock;
    .registers 4

    .line 140
    new-instance v0, Lcom/winlator/xserver/XServer$MultiXLock;

    invoke-static {}, Lcom/winlator/xserver/XServer$Lockable;->values()[Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/winlator/xserver/XServer$MultiXLock;-><init>(Lcom/winlator/xserver/XServer;[Lcom/winlator/xserver/XServer$Lockable;Lcom/winlator/xserver/XServer$1;)V

    return-object v0
.end method

.method public setRelativeMouseMovement(Z)V
    .registers 2
    .param p1, "relativeMouseMovement"    # Z

    .line 73
    nop

    .line 74
    iput-boolean p1, p0, Lcom/winlator/xserver/XServer;->relativeMouseMovement:Z

    .line 75
    return-void
.end method

.method public setRenderer(Lcom/winlator/renderer/GLRenderer;)V
    .registers 2
    .param p1, "renderer"    # Lcom/winlator/renderer/GLRenderer;

    .line 82
    iput-object p1, p0, Lcom/winlator/xserver/XServer;->renderer:Lcom/winlator/renderer/GLRenderer;

    .line 83
    return-void
.end method

.method public setSHMSegmentManager(Lcom/winlator/xserver/SHMSegmentManager;)V
    .registers 2
    .param p1, "shmSegmentManager"    # Lcom/winlator/xserver/SHMSegmentManager;

    .line 98
    iput-object p1, p0, Lcom/winlator/xserver/XServer;->shmSegmentManager:Lcom/winlator/xserver/SHMSegmentManager;

    .line 99
    return-void
.end method

.method public setWinHandler(Lcom/winlator/winhandler/WinHandler;)V
    .registers 2
    .param p1, "winHandler"    # Lcom/winlator/winhandler/WinHandler;

    .line 90
    iput-object p1, p0, Lcom/winlator/xserver/XServer;->winHandler:Lcom/winlator/winhandler/WinHandler;

    .line 91
    return-void
.end method
