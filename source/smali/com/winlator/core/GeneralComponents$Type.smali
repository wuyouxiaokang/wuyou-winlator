.class public final enum Lcom/winlator/core/GeneralComponents$Type;
.super Ljava/lang/Enum;
.source "GeneralComponents.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/core/GeneralComponents;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/winlator/core/GeneralComponents$Type;

.field public static final enum ADRENOTOOLS_DRIVER:Lcom/winlator/core/GeneralComponents$Type;

.field public static final enum BOX64:Lcom/winlator/core/GeneralComponents$Type;

.field public static final enum DXVK:Lcom/winlator/core/GeneralComponents$Type;

.field public static final enum SOUNDFONT:Lcom/winlator/core/GeneralComponents$Type;

.field public static final enum TURNIP:Lcom/winlator/core/GeneralComponents$Type;

.field public static final enum VKD3D:Lcom/winlator/core/GeneralComponents$Type;

.field public static final enum WINED3D:Lcom/winlator/core/GeneralComponents$Type;


# direct methods
.method private static synthetic $values()[Lcom/winlator/core/GeneralComponents$Type;
    .registers 7

    .line 30
    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->BOX64:Lcom/winlator/core/GeneralComponents$Type;

    sget-object v1, Lcom/winlator/core/GeneralComponents$Type;->TURNIP:Lcom/winlator/core/GeneralComponents$Type;

    sget-object v2, Lcom/winlator/core/GeneralComponents$Type;->DXVK:Lcom/winlator/core/GeneralComponents$Type;

    sget-object v3, Lcom/winlator/core/GeneralComponents$Type;->VKD3D:Lcom/winlator/core/GeneralComponents$Type;

    sget-object v4, Lcom/winlator/core/GeneralComponents$Type;->WINED3D:Lcom/winlator/core/GeneralComponents$Type;

    sget-object v5, Lcom/winlator/core/GeneralComponents$Type;->SOUNDFONT:Lcom/winlator/core/GeneralComponents$Type;

    sget-object v6, Lcom/winlator/core/GeneralComponents$Type;->ADRENOTOOLS_DRIVER:Lcom/winlator/core/GeneralComponents$Type;

    filled-new-array/range {v0 .. v6}, [Lcom/winlator/core/GeneralComponents$Type;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 31
    new-instance v0, Lcom/winlator/core/GeneralComponents$Type;

    const-string v1, "BOX64"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/winlator/core/GeneralComponents$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->BOX64:Lcom/winlator/core/GeneralComponents$Type;

    new-instance v0, Lcom/winlator/core/GeneralComponents$Type;

    const-string v1, "TURNIP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/winlator/core/GeneralComponents$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->TURNIP:Lcom/winlator/core/GeneralComponents$Type;

    new-instance v0, Lcom/winlator/core/GeneralComponents$Type;

    const-string v1, "DXVK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/winlator/core/GeneralComponents$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->DXVK:Lcom/winlator/core/GeneralComponents$Type;

    new-instance v0, Lcom/winlator/core/GeneralComponents$Type;

    const-string v1, "VKD3D"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/winlator/core/GeneralComponents$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->VKD3D:Lcom/winlator/core/GeneralComponents$Type;

    new-instance v0, Lcom/winlator/core/GeneralComponents$Type;

    const-string v1, "WINED3D"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/winlator/core/GeneralComponents$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->WINED3D:Lcom/winlator/core/GeneralComponents$Type;

    new-instance v0, Lcom/winlator/core/GeneralComponents$Type;

    const-string v1, "SOUNDFONT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/winlator/core/GeneralComponents$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->SOUNDFONT:Lcom/winlator/core/GeneralComponents$Type;

    new-instance v0, Lcom/winlator/core/GeneralComponents$Type;

    const-string v1, "ADRENOTOOLS_DRIVER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/winlator/core/GeneralComponents$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->ADRENOTOOLS_DRIVER:Lcom/winlator/core/GeneralComponents$Type;

    .line 30
    invoke-static {}, Lcom/winlator/core/GeneralComponents$Type;->$values()[Lcom/winlator/core/GeneralComponents$Type;

    move-result-object v0

    sput-object v0, Lcom/winlator/core/GeneralComponents$Type;->$VALUES:[Lcom/winlator/core/GeneralComponents$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$000(Lcom/winlator/core/GeneralComponents$Type;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/winlator/core/GeneralComponents$Type;

    .line 30
    invoke-direct {p0}, Lcom/winlator/core/GeneralComponents$Type;->lowerName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lcom/winlator/core/GeneralComponents$Type;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/winlator/core/GeneralComponents$Type;

    .line 30
    invoke-direct {p0}, Lcom/winlator/core/GeneralComponents$Type;->assetFolder()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/winlator/core/GeneralComponents$Type;Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 4
    .param p0, "x0"    # Lcom/winlator/core/GeneralComponents$Type;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # Ljava/lang/String;

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/winlator/core/GeneralComponents$Type;->getSource(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lcom/winlator/core/GeneralComponents$Type;)Z
    .registers 2
    .param p0, "x0"    # Lcom/winlator/core/GeneralComponents$Type;

    .line 30
    invoke-direct {p0}, Lcom/winlator/core/GeneralComponents$Type;->isVersioned()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/winlator/core/GeneralComponents$Type;)Lcom/winlator/core/GeneralComponents$InstallMode;
    .registers 2
    .param p0, "x0"    # Lcom/winlator/core/GeneralComponents$Type;

    .line 30
    invoke-direct {p0}, Lcom/winlator/core/GeneralComponents$Type;->getInstallMode()Lcom/winlator/core/GeneralComponents$InstallMode;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lcom/winlator/core/GeneralComponents$Type;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/winlator/core/GeneralComponents$Type;

    .line 30
    invoke-direct {p0}, Lcom/winlator/core/GeneralComponents$Type;->title()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private assetFolder()Ljava/lang/String;
    .registers 3

    .line 59
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1a

    .line 72
    const-string v0, ""

    return-object v0

    .line 69
    :pswitch_e
    const-string v0, "soundfont"

    return-object v0

    .line 67
    :pswitch_11
    const-string v0, "dxwrapper"

    return-object v0

    .line 63
    :pswitch_14
    const-string v0, "graphics_driver"

    return-object v0

    .line 61
    :pswitch_17
    const-string v0, "box64"

    return-object v0

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_e
    .end packed-switch
.end method

.method private getInstallMode()Lcom/winlator/core/GeneralComponents$InstallMode;
    .registers 2

    .line 105
    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->SOUNDFONT:Lcom/winlator/core/GeneralComponents$Type;

    if-eq p0, v0, :cond_8

    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->ADRENOTOOLS_DRIVER:Lcom/winlator/core/GeneralComponents$Type;

    if-ne p0, v0, :cond_9

    :cond_8
    goto :goto_1c

    .line 108
    :cond_9
    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->WINED3D:Lcom/winlator/core/GeneralComponents$Type;

    if-eq p0, v0, :cond_15

    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->DXVK:Lcom/winlator/core/GeneralComponents$Type;

    if-eq p0, v0, :cond_15

    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->VKD3D:Lcom/winlator/core/GeneralComponents$Type;

    if-ne p0, v0, :cond_16

    :cond_15
    goto :goto_19

    .line 111
    :cond_16
    sget-object v0, Lcom/winlator/core/GeneralComponents$InstallMode;->DOWNLOAD:Lcom/winlator/core/GeneralComponents$InstallMode;

    .local v0, "installMode":Lcom/winlator/core/GeneralComponents$InstallMode;
    goto :goto_1e

    .line 109
    .end local v0    # "installMode":Lcom/winlator/core/GeneralComponents$InstallMode;
    :goto_19
    sget-object v0, Lcom/winlator/core/GeneralComponents$InstallMode;->BOTH:Lcom/winlator/core/GeneralComponents$InstallMode;

    .restart local v0    # "installMode":Lcom/winlator/core/GeneralComponents$InstallMode;
    goto :goto_1e

    .line 106
    .end local v0    # "installMode":Lcom/winlator/core/GeneralComponents$InstallMode;
    :goto_1c
    sget-object v0, Lcom/winlator/core/GeneralComponents$InstallMode;->FILE:Lcom/winlator/core/GeneralComponents$InstallMode;

    .line 112
    .restart local v0    # "installMode":Lcom/winlator/core/GeneralComponents$InstallMode;
    :goto_1e
    return-object v0
.end method

.method private getSource(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "identifier"    # Ljava/lang/String;

    .line 76
    invoke-static {p0, p1}, Lcom/winlator/core/GeneralComponents;->getComponentDir(Lcom/winlator/core/GeneralComponents$Type;Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 77
    .local v0, "componentDir":Ljava/io/File;
    sget-object v1, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_50

    .line 83
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/winlator/core/GeneralComponents$Type;->lowerName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tzst"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 81
    :pswitch_32
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 79
    :pswitch_38
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".sf2"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    nop

    :pswitch_data_50
    .packed-switch 0x6
        :pswitch_38
        :pswitch_32
    .end packed-switch
.end method

.method private isVersioned()Z
    .registers 2

    .line 116
    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->BOX64:Lcom/winlator/core/GeneralComponents$Type;

    if-eq p0, v0, :cond_14

    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->TURNIP:Lcom/winlator/core/GeneralComponents$Type;

    if-eq p0, v0, :cond_14

    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->DXVK:Lcom/winlator/core/GeneralComponents$Type;

    if-eq p0, v0, :cond_14

    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->VKD3D:Lcom/winlator/core/GeneralComponents$Type;

    if-eq p0, v0, :cond_14

    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->WINED3D:Lcom/winlator/core/GeneralComponents$Type;

    if-ne p0, v0, :cond_15

    :cond_14
    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method private lowerName()Ljava/lang/String;
    .registers 3

    .line 34
    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private title()Ljava/lang/String;
    .registers 3

    .line 38
    sget-object v0, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_24

    .line 55
    const-string v0, ""

    return-object v0

    .line 52
    :pswitch_e
    const-string v0, "Adrenotools Driver"

    return-object v0

    .line 50
    :pswitch_11
    const-string v0, "SoundFont"

    return-object v0

    .line 48
    :pswitch_14
    const-string v0, "WineD3D"

    return-object v0

    .line 46
    :pswitch_17
    const-string v0, "VKD3D"

    return-object v0

    .line 44
    :pswitch_1a
    const-string v0, "DXVK"

    return-object v0

    .line 42
    :pswitch_1d
    const-string v0, "Turnip"

    return-object v0

    .line 40
    :pswitch_20
    const-string v0, "Box64"

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/winlator/core/GeneralComponents$Type;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 30
    const-class v0, Lcom/winlator/core/GeneralComponents$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/winlator/core/GeneralComponents$Type;

    return-object v0
.end method

.method public static values()[Lcom/winlator/core/GeneralComponents$Type;
    .registers 1

    .line 30
    sget-object v0, Lcom/winlator/core/GeneralComponents$Type;->$VALUES:[Lcom/winlator/core/GeneralComponents$Type;

    invoke-virtual {v0}, [Lcom/winlator/core/GeneralComponents$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/winlator/core/GeneralComponents$Type;

    return-object v0
.end method


# virtual methods
.method public getDestination(Landroid/content/Context;)Ljava/io/File;
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 88
    invoke-static {p1}, Lcom/winlator/xenvironment/RootFS;->find(Landroid/content/Context;)Lcom/winlator/xenvironment/RootFS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/winlator/xenvironment/RootFS;->getRootDir()Ljava/io/File;

    move-result-object v0

    .line 89
    .local v0, "rootDir":Ljava/io/File;
    sget-object v1, Lcom/winlator/core/GeneralComponents$1;->$SwitchMap$com$winlator$core$GeneralComponents$Type:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_32

    .line 99
    return-object v0

    .line 95
    :pswitch_14
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "soundfont"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    .local v1, "destination":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_28

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 97
    :cond_28
    return-object v1

    .line 93
    .end local v1    # "destination":Ljava/io/File;
    :pswitch_29
    new-instance v1, Ljava/io/File;

    const-string v2, "/home/xuser/.wine/drive_c/windows"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    nop

    :pswitch_data_32
    .packed-switch 0x3
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_14
    .end packed-switch
.end method
