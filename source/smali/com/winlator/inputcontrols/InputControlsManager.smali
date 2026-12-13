.class public Lcom/winlator/inputcontrols/InputControlsManager;
.super Ljava/lang/Object;
.source "InputControlsManager.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private maxProfileId:I

.field private profiles:Ljava/util/ArrayList;

.field private profilesLoaded:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profilesLoaded:Z

    .line 35
    iput-object p1, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    .line 36
    return-void
.end method

.method private copyAssetProfilesIfNeeded()V
    .registers 21

    .line 54
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/winlator/inputcontrols/InputControlsManager;->getProfilesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 55
    .local v2, "profilesDir":Ljava/io/File;
    invoke-static {v2}, Lcom/winlator/core/FileUtils;->isEmpty(Ljava/io/File;)Z

    move-result v0

    const-string v3, "inputcontrols/profiles"

    if-eqz v0, :cond_16

    .line 56
    iget-object v0, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0, v3, v2}, Lcom/winlator/core/FileUtils;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 57
    return-void

    .line 60
    :cond_16
    iget-object v0, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0}, Landroidx/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 62
    .local v4, "preferences":Landroid/content/SharedPreferences;
    iget-object v0, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/winlator/core/AppUtils;->getVersionCode(Landroid/content/Context;)I

    move-result v5

    .line 63
    .local v5, "newVersion":I
    const-string v0, "inputcontrols_app_version"

    const/4 v6, 0x0

    invoke-interface {v4, v0, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 64
    .local v7, "oldVersion":I
    if-ne v7, v5, :cond_2c

    return-void

    .line 65
    :cond_2c
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v0, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 67
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    .line 68
    .local v8, "files":[Ljava/io/File;
    if-nez v8, :cond_3e

    return-void

    .line 71
    :cond_3e
    :try_start_3e
    iget-object v0, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 72
    .local v0, "assetManager":Landroid/content/res/AssetManager;
    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 73
    .local v3, "assetFiles":[Ljava/lang/String;
    array-length v9, v3

    move v10, v6

    :goto_4a
    if-ge v10, v9, :cond_c9

    aget-object v11, v3, v10

    .line 74
    .local v11, "assetFile":Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "inputcontrols/profiles/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 75
    .local v12, "assetPath":Ljava/lang/String;
    iget-object v13, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v12}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfile(Landroid/content/Context;Ljava/io/InputStream;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v13

    .line 77
    .local v13, "originProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    const/4 v14, 0x0

    .line 78
    .local v14, "targetFile":Ljava/io/File;
    array-length v15, v8

    :goto_6b
    if-ge v6, v15, :cond_ae

    aget-object v16, v8, v6

    move-object/from16 v17, v16

    .line 79
    .local v17, "file":Ljava/io/File;
    move-object/from16 v16, v0

    .end local v0    # "assetManager":Landroid/content/res/AssetManager;
    .local v16, "assetManager":Landroid/content/res/AssetManager;
    iget-object v0, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;
    :try_end_75
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_75} :catch_a8

    move-object/from16 v18, v2

    move-object/from16 v2, v17

    .end local v17    # "file":Ljava/io/File;
    .local v2, "file":Ljava/io/File;
    .local v18, "profilesDir":Ljava/io/File;
    :try_start_79
    invoke-static {v0, v2}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfile(Landroid/content/Context;Ljava/io/File;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v0

    .line 80
    .local v0, "targetProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    move-object/from16 v17, v3

    .end local v3    # "assetFiles":[Ljava/lang/String;
    .local v17, "assetFiles":[Ljava/lang/String;
    iget v3, v13, Lcom/winlator/inputcontrols/ControlsProfile;->id:I
    :try_end_81
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_81} :catch_a4

    move-object/from16 v19, v4

    .end local v4    # "preferences":Landroid/content/SharedPreferences;
    .local v19, "preferences":Landroid/content/SharedPreferences;
    :try_start_83
    iget v4, v0, Lcom/winlator/inputcontrols/ControlsProfile;->id:I

    if-ne v3, v4, :cond_99

    invoke-virtual {v13}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_99

    .line 81
    move-object v14, v2

    .line 82
    goto :goto_b6

    .line 91
    .end local v0    # "targetProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .end local v2    # "file":Ljava/io/File;
    .end local v11    # "assetFile":Ljava/lang/String;
    .end local v12    # "assetPath":Ljava/lang/String;
    .end local v13    # "originProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .end local v14    # "targetFile":Ljava/io/File;
    .end local v16    # "assetManager":Landroid/content/res/AssetManager;
    .end local v17    # "assetFiles":[Ljava/lang/String;
    :catch_97
    move-exception v0

    goto :goto_d1

    .line 78
    .restart local v11    # "assetFile":Ljava/lang/String;
    .restart local v12    # "assetPath":Ljava/lang/String;
    .restart local v13    # "originProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .restart local v14    # "targetFile":Ljava/io/File;
    .restart local v16    # "assetManager":Landroid/content/res/AssetManager;
    .restart local v17    # "assetFiles":[Ljava/lang/String;
    :cond_99
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, v16

    move-object/from16 v3, v17

    move-object/from16 v2, v18

    move-object/from16 v4, v19

    goto :goto_6b

    .line 91
    .end local v11    # "assetFile":Ljava/lang/String;
    .end local v12    # "assetPath":Ljava/lang/String;
    .end local v13    # "originProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .end local v14    # "targetFile":Ljava/io/File;
    .end local v16    # "assetManager":Landroid/content/res/AssetManager;
    .end local v17    # "assetFiles":[Ljava/lang/String;
    .end local v19    # "preferences":Landroid/content/SharedPreferences;
    .restart local v4    # "preferences":Landroid/content/SharedPreferences;
    :catch_a4
    move-exception v0

    move-object/from16 v19, v4

    .end local v4    # "preferences":Landroid/content/SharedPreferences;
    .restart local v19    # "preferences":Landroid/content/SharedPreferences;
    goto :goto_d1

    .end local v18    # "profilesDir":Ljava/io/File;
    .end local v19    # "preferences":Landroid/content/SharedPreferences;
    .local v2, "profilesDir":Ljava/io/File;
    .restart local v4    # "preferences":Landroid/content/SharedPreferences;
    :catch_a8
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v19, v4

    .end local v2    # "profilesDir":Ljava/io/File;
    .end local v4    # "preferences":Landroid/content/SharedPreferences;
    .restart local v18    # "profilesDir":Ljava/io/File;
    .restart local v19    # "preferences":Landroid/content/SharedPreferences;
    goto :goto_d1

    .line 78
    .end local v18    # "profilesDir":Ljava/io/File;
    .end local v19    # "preferences":Landroid/content/SharedPreferences;
    .local v0, "assetManager":Landroid/content/res/AssetManager;
    .restart local v2    # "profilesDir":Ljava/io/File;
    .restart local v3    # "assetFiles":[Ljava/lang/String;
    .restart local v4    # "preferences":Landroid/content/SharedPreferences;
    .restart local v11    # "assetFile":Ljava/lang/String;
    .restart local v12    # "assetPath":Ljava/lang/String;
    .restart local v13    # "originProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .restart local v14    # "targetFile":Ljava/io/File;
    :cond_ae
    move-object/from16 v16, v0

    move-object/from16 v18, v2

    move-object/from16 v17, v3

    move-object/from16 v19, v4

    .line 86
    .end local v0    # "assetManager":Landroid/content/res/AssetManager;
    .end local v2    # "profilesDir":Ljava/io/File;
    .end local v3    # "assetFiles":[Ljava/lang/String;
    .end local v4    # "preferences":Landroid/content/SharedPreferences;
    .restart local v16    # "assetManager":Landroid/content/res/AssetManager;
    .restart local v17    # "assetFiles":[Ljava/lang/String;
    .restart local v18    # "profilesDir":Ljava/io/File;
    .restart local v19    # "preferences":Landroid/content/SharedPreferences;
    :goto_b6
    if-eqz v14, :cond_bd

    .line 87
    iget-object v0, v1, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0, v12, v14}, Lcom/winlator/core/FileUtils;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_83 .. :try_end_bd} :catch_97

    .line 73
    .end local v11    # "assetFile":Ljava/lang/String;
    .end local v12    # "assetPath":Ljava/lang/String;
    .end local v13    # "originProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .end local v14    # "targetFile":Ljava/io/File;
    :cond_bd
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, v16

    move-object/from16 v3, v17

    move-object/from16 v2, v18

    move-object/from16 v4, v19

    const/4 v6, 0x0

    goto :goto_4a

    .end local v16    # "assetManager":Landroid/content/res/AssetManager;
    .end local v17    # "assetFiles":[Ljava/lang/String;
    .end local v18    # "profilesDir":Ljava/io/File;
    .end local v19    # "preferences":Landroid/content/SharedPreferences;
    .restart local v0    # "assetManager":Landroid/content/res/AssetManager;
    .restart local v2    # "profilesDir":Ljava/io/File;
    .restart local v3    # "assetFiles":[Ljava/lang/String;
    .restart local v4    # "preferences":Landroid/content/SharedPreferences;
    :cond_c9
    move-object/from16 v16, v0

    move-object/from16 v18, v2

    move-object/from16 v17, v3

    move-object/from16 v19, v4

    .line 91
    .end local v0    # "assetManager":Landroid/content/res/AssetManager;
    .end local v2    # "profilesDir":Ljava/io/File;
    .end local v3    # "assetFiles":[Ljava/lang/String;
    .end local v4    # "preferences":Landroid/content/SharedPreferences;
    .restart local v18    # "profilesDir":Ljava/io/File;
    .restart local v19    # "preferences":Landroid/content/SharedPreferences;
    :goto_d1
    nop

    .line 92
    return-void
.end method

.method public static getProfilesDir(Landroid/content/Context;)Ljava/io/File;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 39
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "profiles"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    .local v0, "profilesDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 41
    :cond_14
    return-object v0
.end method

.method public static loadProfile(Landroid/content/Context;Ljava/io/File;)Lcom/winlator/inputcontrols/ControlsProfile;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "file"    # Ljava/io/File;

    .line 196
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {p0, v0}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfile(Landroid/content/Context;Ljava/io/InputStream;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v0
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_9} :catch_a

    return-object v0

    .line 198
    :catch_a
    move-exception v0

    .line 199
    .local v0, "e":Ljava/io/FileNotFoundException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static loadProfile(Landroid/content/Context;Ljava/io/InputStream;)Lcom/winlator/inputcontrols/ControlsProfile;
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "inStream"    # Ljava/io/InputStream;

    .line 204
    :try_start_0
    new-instance v0, Landroid/util/JsonReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_7d

    .line 205
    .local v0, "reader":Landroid/util/JsonReader;
    const/4 v1, 0x0

    .line 206
    .local v1, "profileId":I
    const/4 v2, 0x0

    .line 207
    .local v2, "profileName":Ljava/lang/String;
    const/high16 v3, 0x7fc00000    # Float.NaN

    .line 208
    .local v3, "cursorSpeed":F
    const/4 v4, 0x0

    .line 209
    .local v4, "disableMouseInput":Z
    const/4 v5, 0x0

    .line 210
    .local v5, "fieldsRead":I
    const/4 v6, 0x4

    .line 212
    .local v6, "numFieldsToBreak":B
    :try_start_13
    invoke-virtual {v0}, Landroid/util/JsonReader;->beginObject()V

    .line 213
    :goto_16
    invoke-virtual {v0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6a

    .line 214
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v7

    .line 216
    .local v7, "name":Ljava/lang/String;
    const-string v8, "id"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_32

    .line 217
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextInt()I

    move-result v8

    move v1, v8

    .line 218
    add-int/lit8 v5, v5, 0x1

    goto :goto_69

    .line 204
    .end local v1    # "profileId":I
    .end local v2    # "profileName":Ljava/lang/String;
    .end local v3    # "cursorSpeed":F
    .end local v4    # "disableMouseInput":Z
    .end local v5    # "fieldsRead":I
    .end local v6    # "numFieldsToBreak":B
    .end local v7    # "name":Ljava/lang/String;
    :catchall_30
    move-exception v1

    goto :goto_7f

    .line 220
    .restart local v1    # "profileId":I
    .restart local v2    # "profileName":Ljava/lang/String;
    .restart local v3    # "cursorSpeed":F
    .restart local v4    # "disableMouseInput":Z
    .restart local v5    # "fieldsRead":I
    .restart local v6    # "numFieldsToBreak":B
    .restart local v7    # "name":Ljava/lang/String;
    :cond_32
    const-string v8, "name"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_42

    .line 221
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v8

    move-object v2, v8

    .line 222
    add-int/lit8 v5, v5, 0x1

    goto :goto_69

    .line 224
    :cond_42
    const-string v8, "cursorSpeed"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_52

    .line 225
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextDouble()D

    move-result-wide v8

    double-to-float v3, v8

    .line 226
    add-int/lit8 v5, v5, 0x1

    goto :goto_69

    .line 228
    :cond_52
    const-string v8, "disableMouseInput"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_62

    .line 229
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextBoolean()Z

    move-result v8

    move v4, v8

    .line 230
    add-int/lit8 v5, v5, 0x1

    goto :goto_69

    .line 233
    :cond_62
    const/4 v8, 0x4

    if-ne v5, v8, :cond_66

    goto :goto_6a

    .line 234
    :cond_66
    invoke-virtual {v0}, Landroid/util/JsonReader;->skipValue()V

    .line 236
    .end local v7    # "name":Ljava/lang/String;
    :goto_69
    goto :goto_16

    .line 238
    :cond_6a
    :goto_6a
    new-instance v7, Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-direct {v7, p0, v1}, Lcom/winlator/inputcontrols/ControlsProfile;-><init>(Landroid/content/Context;I)V

    .line 239
    .local v7, "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    invoke-virtual {v7, v2}, Lcom/winlator/inputcontrols/ControlsProfile;->setName(Ljava/lang/String;)V

    .line 240
    invoke-virtual {v7, v3}, Lcom/winlator/inputcontrols/ControlsProfile;->setCursorSpeed(F)V

    .line 241
    invoke-virtual {v7, v4}, Lcom/winlator/inputcontrols/ControlsProfile;->setDisableMouseInput(Z)V
    :try_end_78
    .catchall {:try_start_13 .. :try_end_78} :catchall_30

    .line 242
    nop

    .line 243
    :try_start_79
    invoke-virtual {v0}, Landroid/util/JsonReader;->close()V
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_7c} :catch_7d

    .line 242
    return-object v7

    .line 244
    .end local v0    # "reader":Landroid/util/JsonReader;
    .end local v1    # "profileId":I
    .end local v2    # "profileName":Ljava/lang/String;
    .end local v3    # "cursorSpeed":F
    .end local v4    # "disableMouseInput":Z
    .end local v5    # "fieldsRead":I
    .end local v6    # "numFieldsToBreak":B
    .end local v7    # "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    :catch_7d
    move-exception v0

    goto :goto_88

    .line 204
    .restart local v0    # "reader":Landroid/util/JsonReader;
    :goto_7f
    :try_start_7f
    invoke-virtual {v0}, Landroid/util/JsonReader;->close()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_87

    :catchall_83
    move-exception v2

    :try_start_84
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "inStream":Ljava/io/InputStream;
    :goto_87
    throw v1
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_84 .. :try_end_88} :catch_7d

    .line 244
    .end local v0    # "reader":Landroid/util/JsonReader;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "inStream":Ljava/io/InputStream;
    :goto_88
    nop

    .line 245
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public createProfile(Ljava/lang/String;)Lcom/winlator/inputcontrols/ControlsProfile;
    .registers 5
    .param p1, "name"    # Ljava/lang/String;

    .line 114
    new-instance v0, Lcom/winlator/inputcontrols/ControlsProfile;

    iget-object v1, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    iget v2, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    invoke-direct {v0, v1, v2}, Lcom/winlator/inputcontrols/ControlsProfile;-><init>(Landroid/content/Context;I)V

    .line 115
    .local v0, "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    invoke-virtual {v0, p1}, Lcom/winlator/inputcontrols/ControlsProfile;->setName(Ljava/lang/String;)V

    .line 116
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 117
    iget-object v1, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    return-object v0
.end method

.method public duplicateProfile(Lcom/winlator/inputcontrols/ControlsProfile;)Lcom/winlator/inputcontrols/ControlsProfile;
    .registers 9
    .param p1, "source"    # Lcom/winlator/inputcontrols/ControlsProfile;

    .line 123
    const-string v0, "template"

    const/4 v1, 0x1

    .line 124
    .local v1, "i":I
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 125
    .local v2, "newName":Ljava/lang/String;
    const/4 v3, 0x0

    .line 126
    .local v3, "found":Z
    iget-object v4, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_27
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    nop

    if-eqz v5, :cond_42

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/winlator/inputcontrols/ControlsProfile;

    .line 127
    .local v5, "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    invoke-virtual {v5}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_40

    .line 128
    const/4 v3, 0x1

    .line 129
    goto :goto_42

    .line 127
    :cond_40
    nop

    .line 131
    .end local v5    # "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    goto :goto_27

    .line 132
    :cond_42
    :goto_42
    nop

    nop

    if-nez v3, :cond_8d

    .line 135
    .end local v1    # "i":I
    .end local v3    # "found":Z
    iget v1, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    .line 136
    .local v1, "newId":I
    iget-object v3, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/winlator/inputcontrols/ControlsProfile;->getProfileFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v3

    .line 139
    .local v3, "newFile":Ljava/io/File;
    :try_start_52
    new-instance v4, Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    iget v6, p1, Lcom/winlator/inputcontrols/ControlsProfile;->id:I

    invoke-static {v5, v6}, Lcom/winlator/inputcontrols/ControlsProfile;->getProfileFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lcom/winlator/core/FileUtils;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 140
    .local v4, "data":Lorg/json/JSONObject;
    const-string v5, "id"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 141
    const-string v5, "name"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_79

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_79

    .line 145
    .end local v4    # "data":Lorg/json/JSONObject;
    :catch_77
    move-exception v0

    goto :goto_81

    .line 143
    .restart local v4    # "data":Lorg/json/JSONObject;
    :cond_79
    :goto_79
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/winlator/core/FileUtils;->writeString(Ljava/io/File;Ljava/lang/String;)Z
    :try_end_80
    .catch Lorg/json/JSONException; {:try_start_52 .. :try_end_80} :catch_77

    .line 145
    nop

    .line 147
    .end local v4    # "data":Lorg/json/JSONObject;
    :goto_81
    iget-object v0, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0, v3}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfile(Landroid/content/Context;Ljava/io/File;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v0

    .line 148
    .local v0, "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    iget-object v4, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    return-object v0

    .line 123
    .end local v0    # "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    .end local v3    # "newFile":Ljava/io/File;
    .local v1, "i":I
    :cond_8d
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3
.end method

.method public exportProfile(Lcom/winlator/inputcontrols/ControlsProfile;)Ljava/io/File;
    .registers 7
    .param p1, "profile"    # Lcom/winlator/inputcontrols/ControlsProfile;

    .line 187
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 188
    .local v0, "downloadsDir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Winlator/profiles/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".icp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 189
    .local v1, "destination":Ljava/io/File;
    iget-object v2, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    iget v3, p1, Lcom/winlator/inputcontrols/ControlsProfile;->id:I

    invoke-static {v2, v3}, Lcom/winlator/inputcontrols/ControlsProfile;->getProfileFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/winlator/core/FileUtils;->copy(Ljava/io/File;Ljava/io/File;)Z

    .line 190
    iget-object v2, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4, v4}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 191
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_45

    move-object v4, v1

    :cond_45
    return-object v4
.end method

.method public getProfile(I)Lcom/winlator/inputcontrols/ControlsProfile;
    .registers 5
    .param p1, "id"    # I

    .line 250
    invoke-virtual {p0}, Lcom/winlator/inputcontrols/InputControlsManager;->getProfiles()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/inputcontrols/ControlsProfile;

    .local v1, "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    iget v2, v1, Lcom/winlator/inputcontrols/ControlsProfile;->id:I

    if-ne v2, p1, :cond_19

    return-object v1

    .end local v1    # "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    :cond_19
    goto :goto_8

    .line 251
    :cond_1a
    const/4 v0, 0x0

    return-object v0
.end method

.method public getProfiles()Ljava/util/ArrayList;
    .registers 2

    .line 45
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/winlator/inputcontrols/InputControlsManager;->getProfiles(Z)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getProfiles(Z)Ljava/util/ArrayList;
    .registers 3
    .param p1, "ignoreTemplates"    # Z

    .line 49
    iget-boolean v0, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profilesLoaded:Z

    if-nez v0, :cond_7

    invoke-virtual {p0, p1}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfiles(Z)V

    .line 50
    :cond_7
    iget-object v0, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    return-object v0
.end method

.method public importProfile(Lorg/json/JSONObject;)Lcom/winlator/inputcontrols/ControlsProfile;
    .registers 11
    .param p1, "data"    # Lorg/json/JSONObject;

    .line 159
    const-string v0, "id"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    const-string v2, "name"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    :cond_11
    goto :goto_65

    .line 160
    :cond_12
    iget v2, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    .line 161
    .local v2, "newId":I
    iget-object v3, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/winlator/inputcontrols/ControlsProfile;->getProfileFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v3

    .line 162
    .local v3, "newFile":Ljava/io/File;
    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 163
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/winlator/core/FileUtils;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    .line 164
    iget-object v0, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0, v3}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfile(Landroid/content/Context;Ljava/io/File;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v0

    .line 166
    .local v0, "newProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    const/4 v4, -0x1

    .line 167
    .local v4, "foundIndex":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_30
    iget-object v6, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_56

    .line 168
    iget-object v6, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/winlator/inputcontrols/ControlsProfile;

    .line 169
    .local v6, "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    invoke-virtual {v6}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_50

    .line 170
    move v4, v5

    .line 171
    goto :goto_56

    .line 169
    :cond_50
    nop

    .line 167
    .end local v6    # "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 181
    .end local v0    # "newProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .end local v2    # "newId":I
    .end local v3    # "newFile":Ljava/io/File;
    .end local v4    # "foundIndex":I
    .end local v5    # "i":I
    :catch_54
    move-exception v0

    goto :goto_66

    .line 175
    .restart local v0    # "newProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .restart local v2    # "newId":I
    .restart local v3    # "newFile":Ljava/io/File;
    .restart local v4    # "foundIndex":I
    :cond_56
    :goto_56
    const/4 v5, -0x1

    if-eq v4, v5, :cond_5f

    .line 176
    iget-object v5, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v5, v4, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_64

    .line 178
    :cond_5f
    iget-object v5, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_64
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_64} :catch_54

    .line 179
    :goto_64
    return-object v0

    .line 159
    .end local v0    # "newProfile":Lcom/winlator/inputcontrols/ControlsProfile;
    .end local v2    # "newId":I
    .end local v3    # "newFile":Ljava/io/File;
    .end local v4    # "foundIndex":I
    :goto_65
    return-object v1

    .line 181
    :goto_66
    nop

    .line 182
    .local v0, "e":Lorg/json/JSONException;
    return-object v1
.end method

.method public loadProfiles(Z)V
    .registers 11
    .param p1, "ignoreTemplates"    # Z

    .line 95
    iget-object v0, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/winlator/inputcontrols/InputControlsManager;->getProfilesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 96
    .local v0, "profilesDir":Ljava/io/File;
    invoke-direct {p0}, Lcom/winlator/inputcontrols/InputControlsManager;->copyAssetProfilesIfNeeded()V

    .line 98
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 99
    .local v1, "profiles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/inputcontrols/ControlsProfile;>;"
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 100
    .local v2, "files":[Ljava/io/File;
    if-eqz v2, :cond_39

    .line 101
    array-length v3, v2

    const/4 v4, 0x0

    :goto_16
    nop

    if-ge v4, v3, :cond_39

    aget-object v5, v2, v4

    .line 102
    .local v5, "file":Ljava/io/File;
    iget-object v6, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    invoke-static {v6, v5}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfile(Landroid/content/Context;Ljava/io/File;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v6

    .line 103
    .local v6, "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    if-eqz p1, :cond_29

    invoke-virtual {v6}, Lcom/winlator/inputcontrols/ControlsProfile;->isTemplate()Z

    move-result v7

    if-nez v7, :cond_2c

    :cond_29
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    :cond_2c
    iget v7, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    iget v8, v6, Lcom/winlator/inputcontrols/ControlsProfile;->id:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, p0, Lcom/winlator/inputcontrols/InputControlsManager;->maxProfileId:I

    .line 101
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "profile":Lcom/winlator/inputcontrols/ControlsProfile;
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 108
    :cond_39
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 109
    iput-object v1, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    .line 110
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profilesLoaded:Z

    .line 111
    return-void
.end method

.method public removeProfile(Lcom/winlator/inputcontrols/ControlsProfile;)V
    .registers 4
    .param p1, "profile"    # Lcom/winlator/inputcontrols/ControlsProfile;

    .line 153
    iget-object v0, p0, Lcom/winlator/inputcontrols/InputControlsManager;->context:Landroid/content/Context;

    iget v1, p1, Lcom/winlator/inputcontrols/ControlsProfile;->id:I

    invoke-static {v0, v1}, Lcom/winlator/inputcontrols/ControlsProfile;->getProfileFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v0

    .line 154
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_19

    iget-object v1, p0, Lcom/winlator/inputcontrols/InputControlsManager;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 155
    :cond_19
    return-void
.end method
