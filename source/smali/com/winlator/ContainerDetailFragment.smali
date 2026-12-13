.class public Lcom/winlator/ContainerDetailFragment;
.super Landroidx/fragment/app/Fragment;
.source "ContainerDetailFragment.java"


# instance fields
.field private container:Lcom/winlator/container/Container;

.field private final containerId:I

.field private manager:Lcom/winlator/container/ContainerManager;

.field private openDirectoryCallback:Lcom/winlator/core/Callback;

.field private preloaderDialog:Lcom/winlator/core/PreloaderDialog;


# direct methods
.method public static synthetic $r8$lambda$-MPGFsOA4THbtCTBiA38K5qI_rI(Lcom/winlator/ContainerDetailFragment;Landroid/widget/Spinner;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/winlator/ContainerDetailFragment;->lambda$onCreateView$2(Landroid/widget/Spinner;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$99BtkziM3RCW6hHAickz_hu2SG0(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/winlator/ContainerDetailFragment;->lambda$createDrivesTab$8(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$A4UtrhibZBsD0XCmE8xDegJzno4(Landroid/widget/LinearLayout;[Ljava/lang/String;Lcom/winlator/core/Callback;Landroid/view/View;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/winlator/ContainerDetailFragment;->lambda$createDrivesTab$10(Landroid/widget/LinearLayout;[Ljava/lang/String;Lcom/winlator/core/Callback;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$C9Ngl0pJd8FG8jB2jt8txPaVZpE(Landroid/content/Context;Lcom/winlator/widget/EnvVarsView;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/winlator/ContainerDetailFragment;->lambda$createEnvVarsTab$6(Landroid/content/Context;Lcom/winlator/widget/EnvVarsView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$D07xqAD0fDT3bOug-av7_FIvLoI(Lcom/winlator/ContainerDetailFragment;Landroid/widget/EditText;Landroid/view/View;Lcom/winlator/widget/EnvVarsView;Lcom/winlator/container/GraphicsDriverPicker;Lcom/winlator/container/DXWrapperPicker;Landroid/view/View;Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/widget/CPUListView;Lcom/winlator/widget/CPUListView;Landroid/widget/Spinner;Landroid/widget/Spinner;Ljava/lang/String;Landroid/content/Context;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/view/View;)V
    .registers 18

    .line 0
    invoke-direct/range {p0 .. p17}, Lcom/winlator/ContainerDetailFragment;->lambda$onCreateView$5(Landroid/widget/EditText;Landroid/view/View;Lcom/winlator/widget/EnvVarsView;Lcom/winlator/container/GraphicsDriverPicker;Lcom/winlator/container/DXWrapperPicker;Landroid/view/View;Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/widget/CPUListView;Lcom/winlator/widget/CPUListView;Landroid/widget/Spinner;Landroid/widget/Spinner;Ljava/lang/String;Landroid/content/Context;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NfqXnorB-xLU_RibPOMnGADuhHI(Landroid/content/Context;Landroid/view/View;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/winlator/ContainerDetailFragment;->lambda$onCreateView$0(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$V_dxDKOxSUbDBxqkt9W1l8EkTHs(Lcom/winlator/ContainerDetailFragment;Landroid/view/View;Lcom/winlator/container/Container;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/winlator/ContainerDetailFragment;->lambda$onCreateView$4(Landroid/view/View;Lcom/winlator/container/Container;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y29i0OjE8N0D8FKgBM1NDQm_tl0(Landroid/view/View;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/winlator/ContainerDetailFragment;->lambda$onCreateView$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e3AUXtbZUzCKG8S-KScO3Xpwmc8(Landroid/content/Context;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/winlator/ContainerDetailFragment;->lambda$onCreateView$3(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hhac9c3D2JoYvtzfO1gUHkNXhNQ(Lcom/winlator/ContainerDetailFragment;Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/MenuItem;)Z
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/winlator/ContainerDetailFragment;->lambda$showDriveSearchPopupMenu$12(Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$j0uazgrox9Wkl12eGbFgluGSAYo(Lcom/winlator/container/Drive;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/winlator/ContainerDetailFragment;->lambda$showDriveSearchPopupMenu$11(Lcom/winlator/container/Drive;Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mB_DvHXLxz2IJyz-nVCYo3nwO08(Lcom/winlator/ContainerDetailFragment;Landroid/view/LayoutInflater;Landroid/widget/LinearLayout;Landroid/content/Context;[Ljava/lang/String;Landroid/view/View;Lcom/winlator/container/Drive;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/winlator/ContainerDetailFragment;->lambda$createDrivesTab$9(Landroid/view/LayoutInflater;Landroid/widget/LinearLayout;Landroid/content/Context;[Ljava/lang/String;Landroid/view/View;Lcom/winlator/container/Drive;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r_S6WWP_mtKqMdlXJn5KCbh4iNQ(Lcom/winlator/ContainerDetailFragment;Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroid/view/View;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ContainerDetailFragment;->lambda$createDrivesTab$7(Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 82
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/winlator/ContainerDetailFragment;-><init>(I)V

    .line 83
    return-void
.end method

.method public constructor <init>(I)V
    .registers 2
    .param p1, "containerId"    # I

    .line 85
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 86
    iput p1, p0, Lcom/winlator/ContainerDetailFragment;->containerId:I

    .line 87
    return-void
.end method

.method private createDrivesTab(Landroid/view/View;)V
    .registers 16
    .param p1, "view"    # Landroid/view/View;

    .line 459
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 461
    .local v7, "context":Landroid/content/Context;
    const v0, 0x7f090072

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/LinearLayout;

    .line 462
    .local v8, "parent":Landroid/widget/LinearLayout;
    const v0, 0x7f0900ea

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 463
    .local v9, "emptyTextView":Landroid/view/View;
    invoke-static {v7}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v10

    .line 464
    .local v10, "inflater":Landroid/view/LayoutInflater;
    invoke-virtual {p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getDrives()Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    :cond_26
    sget-object v0, Lcom/winlator/container/Container;->DEFAULT_DRIVES:Ljava/lang/String;

    :goto_28
    move-object v11, v0

    .line 465
    .local v11, "drives":Ljava/lang/String;
    const/16 v0, 0x8

    new-array v12, v0, [Ljava/lang/String;

    .line 466
    .local v12, "driveLetters":[Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2e
    array-length v1, v12

    if-ge v0, v1, :cond_4a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v2, v0, 0x44

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v12, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    .line 468
    .end local v0    # "i":I
    :cond_4a
    new-instance v13, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;

    move-object v0, v13

    move-object v1, p0

    move-object v2, v10

    move-object v3, v8

    move-object v4, v7

    move-object v5, v12

    move-object v6, v9

    invoke-direct/range {v0 .. v6}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda8;-><init>(Lcom/winlator/ContainerDetailFragment;Landroid/view/LayoutInflater;Landroid/widget/LinearLayout;Landroid/content/Context;[Ljava/lang/String;Landroid/view/View;)V

    .line 484
    .local v0, "addItem":Lcom/winlator/core/Callback;, "Lcom/winlator/core/Callback<Lcom/winlator/container/Drive;>;"
    invoke-static {v11}, Lcom/winlator/container/Container;->drivesIterator(Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/winlator/container/Drive;

    .local v2, "drive":Lcom/winlator/container/Drive;
    invoke-interface {v0, v2}, Lcom/winlator/core/Callback;->call(Ljava/lang/Object;)V

    .end local v2    # "drive":Lcom/winlator/container/Drive;
    goto :goto_5e

    .line 486
    :cond_6e
    const v1, 0x7f090006

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda9;

    invoke-direct {v2, v8, v12, v0}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda9;-><init>(Landroid/widget/LinearLayout;[Ljava/lang/String;Lcom/winlator/core/Callback;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 492
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Landroid/view/View;->setVisibility(I)V

    .line 493
    :cond_87
    return-void
.end method

.method private createEnvVarsTab(Landroid/view/View;)Lcom/winlator/widget/EnvVarsView;
    .registers 6
    .param p1, "view"    # Landroid/view/View;

    .line 437
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 438
    .local v0, "context":Landroid/content/Context;
    const v1, 0x7f09005c

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/winlator/widget/EnvVarsView;

    .line 439
    .local v1, "envVarsView":Lcom/winlator/widget/EnvVarsView;
    new-instance v2, Lcom/winlator/core/EnvVars;

    invoke-virtual {p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v3

    if-eqz v3, :cond_1c

    iget-object v3, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v3}, Lcom/winlator/container/Container;->getEnvVars()Ljava/lang/String;

    move-result-object v3

    goto :goto_1e

    :cond_1c
    const-string v3, "ZINK_DESCRIPTORS=lazy ZINK_DEBUG=compact MESA_SHADER_CACHE_DISABLE=false MESA_SHADER_CACHE_MAX_SIZE=512MB mesa_glthread=true WINEESYNC=1 TU_DEBUG=noconform"

    :goto_1e
    invoke-direct {v2, v3}, Lcom/winlator/core/EnvVars;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/winlator/widget/EnvVarsView;->setEnvVars(Lcom/winlator/core/EnvVars;)V

    .line 440
    const v2, 0x7f090008

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0, v1}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda5;-><init>(Landroid/content/Context;Lcom/winlator/widget/EnvVarsView;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 441
    return-object v1
.end method

.method public static createWinComponentsTab(Landroid/view/View;Ljava/lang/String;)V
    .registers 15
    .param p0, "view"    # Landroid/view/View;
    .param p1, "wincomponents"    # Ljava/lang/String;

    .line 418
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 419
    .local v0, "context":Landroid/content/Context;
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 420
    .local v1, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f090085

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 421
    .local v2, "tabView":Landroid/view/ViewGroup;
    const v3, 0x7f090089

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 422
    .local v3, "directxSectionView":Landroid/view/ViewGroup;
    const v4, 0x7f09008a

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 424
    .local v4, "generalSectionView":Landroid/view/ViewGroup;
    new-instance v5, Lcom/winlator/core/KeyValueSet;

    invoke-direct {v5, p1}, Lcom/winlator/core/KeyValueSet;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/winlator/core/KeyValueSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_80

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 425
    .local v6, "wincomponent":[Ljava/lang/String;
    const/4 v7, 0x0

    aget-object v8, v6, v7

    .line 426
    .local v8, "name":Ljava/lang/String;
    const-string v9, "direct"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4b

    const-string v9, "x"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4c

    :cond_4b
    goto :goto_4e

    :cond_4c
    move-object v9, v4

    goto :goto_4f

    :goto_4e
    move-object v9, v3

    .line 427
    .local v9, "parent":Landroid/view/ViewGroup;
    :goto_4f
    const v10, 0x7f0c00be

    invoke-virtual {v1, v10, v9, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v10

    .line 428
    .local v10, "itemView":Landroid/view/View;
    const v11, 0x7f0900f9

    invoke-virtual {v10, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    invoke-static {v0, v8}, Lcom/winlator/core/StringUtils;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    const v11, 0x7f0900e2

    invoke-virtual {v10, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/Spinner;

    .line 430
    .local v11, "spinner":Landroid/widget/Spinner;
    const/4 v12, 0x1

    aget-object v12, v6, v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v11, v12, v7}, Landroid/widget/AbsSpinner;->setSelection(IZ)V

    .line 431
    invoke-virtual {v11, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 432
    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 433
    .end local v6    # "wincomponent":[Ljava/lang/String;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "parent":Landroid/view/ViewGroup;
    .end local v10    # "itemView":Landroid/view/View;
    .end local v11    # "spinner":Landroid/widget/Spinner;
    goto :goto_2c

    .line 434
    :cond_80
    return-void
.end method

.method private createWineConfigurationTab(Landroid/view/View;)V
    .registers 20
    .param p1, "view"    # Landroid/view/View;

    .line 298
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 300
    .local v3, "context":Landroid/content/Context;
    new-instance v0, Lcom/winlator/core/WineThemeManager$ThemeInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v4

    if-eqz v4, :cond_17

    iget-object v4, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v4}, Lcom/winlator/container/Container;->getDesktopTheme()Ljava/lang/String;

    move-result-object v4

    goto :goto_19

    :cond_17
    sget-object v4, Lcom/winlator/core/WineThemeManager;->DEFAULT_DESKTOP_THEME:Ljava/lang/String;

    :goto_19
    invoke-direct {v0, v4}, Lcom/winlator/core/WineThemeManager$ThemeInfo;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 301
    .local v4, "desktopTheme":Lcom/winlator/core/WineThemeManager$ThemeInfo;
    const v0, 0x7f09009f

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/RadioGroup;

    .line 302
    .local v5, "rgDesktopTheme":Landroid/widget/RadioGroup;
    iget-object v0, v4, Lcom/winlator/core/WineThemeManager$ThemeInfo;->theme:Lcom/winlator/core/WineThemeManager$Theme;

    sget-object v6, Lcom/winlator/core/WineThemeManager$Theme;->LIGHT:Lcom/winlator/core/WineThemeManager$Theme;

    if-ne v0, v6, :cond_31

    const v0, 0x7f09009c

    goto :goto_34

    :cond_31
    const v0, 0x7f090099

    :goto_34
    invoke-virtual {v5, v0}, Landroid/widget/RadioGroup;->check(I)V

    .line 303
    const v0, 0x7f090062

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/winlator/widget/ImagePickerView;

    .line 304
    .local v6, "ipvDesktopBackgroundImage":Lcom/winlator/widget/ImagePickerView;
    iget-object v0, v4, Lcom/winlator/core/WineThemeManager$ThemeInfo;->wallpaperId:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/winlator/widget/ImagePickerView;->setSelectedSource(Ljava/lang/String;)V

    .line 305
    const v0, 0x7f09004c

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/winlator/widget/ColorPickerView;

    .line 306
    .local v7, "cpvDesktopBackgroundColor":Lcom/winlator/widget/ColorPickerView;
    iget v0, v4, Lcom/winlator/core/WineThemeManager$ThemeInfo;->backgroundColor:I

    invoke-virtual {v7, v0}, Lcom/winlator/widget/ColorPickerView;->setColor(I)V

    .line 308
    const v0, 0x7f0900bb

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/Spinner;

    .line 309
    .local v8, "sDesktopBackgroundType":Landroid/widget/Spinner;
    new-instance v0, Lcom/winlator/ContainerDetailFragment$1;

    invoke-direct {v0, v1, v6, v7}, Lcom/winlator/ContainerDetailFragment$1;-><init>(Lcom/winlator/ContainerDetailFragment;Lcom/winlator/widget/ImagePickerView;Lcom/winlator/widget/ColorPickerView;)V

    invoke-virtual {v8, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 327
    iget-object v0, v4, Lcom/winlator/core/WineThemeManager$ThemeInfo;->backgroundType:Lcom/winlator/core/WineThemeManager$BackgroundType;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 329
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_7d

    iget-object v0, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getRootDir()Ljava/io/File;

    move-result-object v0

    goto :goto_7e

    :cond_7d
    const/4 v0, 0x0

    :goto_7e
    move-object v9, v0

    .line 330
    .local v9, "containerDir":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    const-string v10, ".wine/user.reg"

    invoke-direct {v0, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v10, v0

    .line 332
    .local v10, "userRegFile":Ljava/io/File;
    new-instance v0, Lcom/winlator/core/WineRegistryEditor;

    invoke-direct {v0, v10}, Lcom/winlator/core/WineRegistryEditor;-><init>(Ljava/io/File;)V

    move-object v11, v0

    .line 333
    .local v11, "registryEditor":Lcom/winlator/core/WineRegistryEditor;
    const v0, 0x7f0900d8

    :try_start_90
    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 334
    .local v0, "sSystemFont":Landroid/widget/Spinner;
    new-instance v12, Lcom/winlator/win32/MSLogFont;

    invoke-direct {v12}, Lcom/winlator/win32/MSLogFont;-><init>()V

    const-string v13, "Control Panel\\Desktop\\WindowMetrics"

    const-string v14, "CaptionFont"

    invoke-virtual {v11, v13, v14}, Lcom/winlator/core/WineRegistryEditor;->getHexValues(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/winlator/win32/MSLogFont;->fromByteArray([B)Lcom/winlator/win32/MSLogFont;

    move-result-object v12

    .line 335
    .local v12, "msLogFont":Lcom/winlator/win32/MSLogFont;
    invoke-virtual {v12}, Lcom/winlator/win32/MSLogFont;->getFaceName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromValue(Landroid/widget/Spinner;Ljava/lang/String;)Z

    .line 337
    const v13, 0x7f0900ab

    invoke-virtual {v2, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Lcom/winlator/widget/SeekBar;

    .line 338
    .local v13, "sbLogPixels":Lcom/winlator/widget/SeekBar;
    const-string v14, "Control Panel\\Desktop"

    const-string v15, "LogPixels"

    const/16 v16, 0x60

    move-object/from16 v17, v0

    .end local v0    # "sSystemFont":Landroid/widget/Spinner;
    .local v17, "sSystemFont":Landroid/widget/Spinner;
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11, v14, v15, v0}, Lcom/winlator/core/WineRegistryEditor;->getDwordValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v13, v0}, Lcom/winlator/widget/SeekBar;->setValue(F)V

    .line 340
    const v0, 0x7f100076

    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v14, 0x7f100096

    invoke-virtual {v3, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const v15, 0x7f1000bc

    invoke-virtual {v3, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    filled-new-array {v0, v14, v15}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 341
    .local v0, "mouseWarpOverrideList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const v14, 0x7f0900ca

    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/Spinner;

    .line 342
    .local v14, "sMouseWarpOverride":Landroid/widget/Spinner;
    new-instance v15, Landroid/widget/ArrayAdapter;

    const v1, 0x1090009

    invoke-direct {v15, v3, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v14, v15}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 343
    const-string v1, "Software\\Wine\\DirectInput"

    const-string v15, "MouseWarpOverride"

    move-object/from16 v16, v0

    .end local v0    # "mouseWarpOverrideList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v16, "mouseWarpOverrideList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v0, "disable"

    invoke-virtual {v11, v1, v15, v0}, Lcom/winlator/core/WineRegistryEditor;->getStringValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromValue(Landroid/widget/Spinner;Ljava/lang/String;)Z
    :try_end_10f
    .catchall {:try_start_90 .. :try_end_10f} :catchall_114

    .line 344
    nop

    .end local v12    # "msLogFont":Lcom/winlator/win32/MSLogFont;
    .end local v13    # "sbLogPixels":Lcom/winlator/widget/SeekBar;
    .end local v14    # "sMouseWarpOverride":Landroid/widget/Spinner;
    .end local v16    # "mouseWarpOverrideList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v17    # "sSystemFont":Landroid/widget/Spinner;
    invoke-virtual {v11}, Lcom/winlator/core/WineRegistryEditor;->close()V

    .line 345
    .end local v11    # "registryEditor":Lcom/winlator/core/WineRegistryEditor;
    return-void

    .line 332
    .restart local v11    # "registryEditor":Lcom/winlator/core/WineRegistryEditor;
    :catchall_114
    move-exception v0

    move-object v1, v0

    :try_start_116
    invoke-virtual {v11}, Lcom/winlator/core/WineRegistryEditor;->close()V
    :try_end_119
    .catchall {:try_start_116 .. :try_end_119} :catchall_11a

    goto :goto_11f

    :catchall_11a
    move-exception v0

    move-object v12, v0

    invoke-virtual {v1, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11f
    throw v1
.end method

.method private getDesktopTheme(Landroid/view/View;)Ljava/lang/String;
    .registers 16
    .param p1, "view"    # Landroid/view/View;

    .line 364
    const v0, 0x7f0900bb

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 365
    .local v0, "sDesktopBackgroundType":Landroid/widget/Spinner;
    invoke-static {}, Lcom/winlator/core/WineThemeManager$BackgroundType;->values()[Lcom/winlator/core/WineThemeManager$BackgroundType;

    move-result-object v1

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v2

    aget-object v1, v1, v2

    .line 366
    .local v1, "type":Lcom/winlator/core/WineThemeManager$BackgroundType;
    const v2, 0x7f09009f

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RadioGroup;

    .line 367
    .local v2, "rgDesktopTheme":Landroid/widget/RadioGroup;
    const v3, 0x7f090062

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/winlator/widget/ImagePickerView;

    .line 368
    .local v3, "ipvDesktopBackgroundImage":Lcom/winlator/widget/ImagePickerView;
    const v4, 0x7f09004c

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/winlator/widget/ColorPickerView;

    .line 369
    .local v4, "cpvDesktopBackground":Lcom/winlator/widget/ColorPickerView;
    invoke-virtual {v2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v5

    const v6, 0x7f09009c

    if-ne v5, v6, :cond_3a

    sget-object v5, Lcom/winlator/core/WineThemeManager$Theme;->LIGHT:Lcom/winlator/core/WineThemeManager$Theme;

    goto :goto_3c

    :cond_3a
    sget-object v5, Lcom/winlator/core/WineThemeManager$Theme;->DARK:Lcom/winlator/core/WineThemeManager$Theme;

    .line 371
    .local v5, "theme":Lcom/winlator/core/WineThemeManager$Theme;
    :goto_3c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/winlator/widget/ColorPickerView;->getColorAsString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 372
    .local v6, "desktopTheme":Ljava/lang/String;
    sget-object v8, Lcom/winlator/core/WineThemeManager$BackgroundType;->IMAGE:Lcom/winlator/core/WineThemeManager$BackgroundType;

    if-ne v1, v8, :cond_a8

    .line 373
    invoke-virtual {v3}, Lcom/winlator/widget/ImagePickerView;->getSelectedSource()Ljava/lang/String;

    move-result-object v8

    .line 374
    .local v8, "selectedSource":Ljava/lang/String;
    const-string v9, "wallpaper-1"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_74

    const-string v9, "wallpaper-"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_74

    move-object v9, v8

    goto :goto_76

    :cond_74
    const-string v9, "0"

    .line 375
    .local v9, "wallpaperId":Ljava/lang/String;
    :goto_76
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Lcom/winlator/core/WineThemeManager;->getUserWallpaperFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v10

    .line 376
    .local v10, "userWallpaperFile":Ljava/io/File;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_a0

    const-string v7, "user-wallpaper"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a0

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    goto :goto_a1

    :cond_a0
    move-object v7, v9

    :goto_a1
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 378
    .end local v8    # "selectedSource":Ljava/lang/String;
    .end local v9    # "wallpaperId":Ljava/lang/String;
    .end local v10    # "userWallpaperFile":Ljava/io/File;
    :cond_a8
    return-object v6
.end method

.method private getDrives(Landroid/view/View;)Ljava/lang/String;
    .registers 11
    .param p1, "view"    # Landroid/view/View;

    .line 445
    const v0, 0x7f090072

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 446
    .local v0, "parent":Landroid/widget/LinearLayout;
    const-string v1, ""

    .line 448
    .local v1, "drives":Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_5b

    .line 449
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 450
    .local v3, "child":Landroid/view/View;
    const v4, 0x7f0900e2

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Spinner;

    .line 451
    .local v4, "spinner":Landroid/widget/Spinner;
    const v5, 0x7f09005b

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    .line 452
    .local v5, "editText":Landroid/widget/EditText;
    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, ":"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 453
    .local v6, "path":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_58

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 448
    .end local v3    # "child":Landroid/view/View;
    .end local v4    # "spinner":Landroid/widget/Spinner;
    .end local v5    # "editText":Landroid/widget/EditText;
    .end local v6    # "path":Ljava/lang/String;
    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_5b
    nop

    .line 455
    .end local v2    # "i":I
    return-object v1
.end method

.method public static getScreenSize(Landroid/view/View;)Ljava/lang/String;
    .registers 9
    .param p0, "view"    # Landroid/view/View;

    .line 348
    const v0, 0x7f0900d3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 349
    .local v0, "sScreenSize":Landroid/widget/Spinner;
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 350
    .local v1, "value":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v2

    if-nez v2, :cond_76

    .line 351
    const-string v1, "1280x720"

    .line 352
    const v2, 0x7f090057

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 353
    .local v2, "strWidth":Ljava/lang/String;
    const v3, 0x7f090056

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 354
    .local v3, "strHeight":Ljava/lang/String;
    const-string v4, "[0-9]+"

    invoke-virtual {v2, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_76

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_76

    .line 355
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 356
    .local v4, "width":I
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 357
    .local v5, "height":I
    rem-int/lit8 v6, v4, 0x2

    if-nez v6, :cond_76

    rem-int/lit8 v6, v5, 0x2

    if-nez v6, :cond_76

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 360
    .end local v2    # "strWidth":Ljava/lang/String;
    .end local v3    # "strHeight":Ljava/lang/String;
    .end local v4    # "width":I
    .end local v5    # "height":I
    :cond_76
    invoke-static {v1}, Lcom/winlator/core/StringUtils;->parseIdentifier(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public static getWinComponents(Landroid/view/View;)Ljava/lang/String;
    .registers 8
    .param p0, "view"    # Landroid/view/View;

    .line 405
    const v0, 0x7f090085

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 406
    .local v0, "parent":Landroid/view/ViewGroup;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 407
    .local v1, "views":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    const-class v2, Landroid/widget/Spinner;

    invoke-static {v0, v2, v1}, Lcom/winlator/core/AppUtils;->findViewsWithClass(Landroid/view/ViewGroup;Ljava/lang/Class;Ljava/util/ArrayList;)V

    .line 408
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    .line 410
    .local v2, "wincomponents":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1a
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_47

    .line 411
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/Spinner;

    .line 412
    .local v4, "spinner":Landroid/widget/Spinner;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v3

    .line 410
    .end local v4    # "spinner":Landroid/widget/Spinner;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_47
    nop

    .line 414
    .end local v3    # "i":I
    const-string v3, ","

    invoke-static {v3, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private static synthetic lambda$createDrivesTab$10(Landroid/widget/LinearLayout;[Ljava/lang/String;Lcom/winlator/core/Callback;Landroid/view/View;)V
    .registers 7
    .param p0, "parent"    # Landroid/widget/LinearLayout;
    .param p1, "driveLetters"    # [Ljava/lang/String;
    .param p2, "addItem"    # Lcom/winlator/core/Callback;
    .param p3, "v"    # Landroid/view/View;

    .line 487
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_9

    return-void

    .line 488
    :cond_9
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    aget-object v0, p1, v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    .line 489
    .local v0, "nextDriveLetter":Ljava/lang/String;
    new-instance v1, Lcom/winlator/container/Drive;

    const-string v2, ""

    invoke-direct {v1, v0, v2}, Lcom/winlator/container/Drive;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v1}, Lcom/winlator/core/Callback;->call(Ljava/lang/Object;)V

    .line 490
    return-void
.end method

.method private synthetic lambda$createDrivesTab$7(Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroid/view/View;)V
    .registers 4
    .param p1, "drive"    # Lcom/winlator/container/Drive;
    .param p2, "editText"    # Landroid/widget/EditText;
    .param p3, "v"    # Landroid/view/View;

    .line 477
    invoke-direct {p0, p3, p1, p2}, Lcom/winlator/ContainerDetailFragment;->showDriveSearchPopupMenu(Landroid/view/View;Lcom/winlator/container/Drive;Landroid/widget/EditText;)V

    return-void
.end method

.method private static synthetic lambda$createDrivesTab$8(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .registers 5
    .param p0, "parent"    # Landroid/widget/LinearLayout;
    .param p1, "itemView"    # Landroid/view/View;
    .param p2, "emptyTextView"    # Landroid/view/View;
    .param p3, "v"    # Landroid/view/View;

    .line 479
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 480
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_d

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 481
    :cond_d
    return-void
.end method

.method private synthetic lambda$createDrivesTab$9(Landroid/view/LayoutInflater;Landroid/widget/LinearLayout;Landroid/content/Context;[Ljava/lang/String;Landroid/view/View;Lcom/winlator/container/Drive;)V
    .registers 12
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "parent"    # Landroid/widget/LinearLayout;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "driveLetters"    # [Ljava/lang/String;
    .param p5, "emptyTextView"    # Landroid/view/View;
    .param p6, "drive"    # Lcom/winlator/container/Drive;

    .line 469
    const v0, 0x7f0c0043

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 470
    .local v0, "itemView":Landroid/view/View;
    const v1, 0x7f0900e2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    .line 471
    .local v1, "spinner":Landroid/widget/Spinner;
    new-instance v2, Landroid/widget/ArrayAdapter;

    const v3, 0x1090009

    invoke-direct {v2, p3, v3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 472
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p6, Lcom/winlator/container/Drive;->letter:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromValue(Landroid/widget/Spinner;Ljava/lang/String;)Z

    .line 474
    const v2, 0x7f09005b

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 475
    .local v2, "editText":Landroid/widget/EditText;
    iget-object v3, p6, Lcom/winlator/container/Drive;->path:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    const v3, 0x7f09002d

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0, p6, v2}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda10;-><init>(Lcom/winlator/ContainerDetailFragment;Lcom/winlator/container/Drive;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    const v3, 0x7f090025

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda11;

    invoke-direct {v4, p2, v0, p5}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda11;-><init>(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 482
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 483
    return-void
.end method

.method private static synthetic lambda$createEnvVarsTab$6(Landroid/content/Context;Lcom/winlator/widget/EnvVarsView;Landroid/view/View;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "envVarsView"    # Lcom/winlator/widget/EnvVarsView;
    .param p2, "v"    # Landroid/view/View;

    .line 440
    new-instance v0, Lcom/winlator/contentdialog/AddEnvVarDialog;

    invoke-direct {v0, p0, p1}, Lcom/winlator/contentdialog/AddEnvVarDialog;-><init>(Landroid/content/Context;Lcom/winlator/widget/EnvVarsView;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static synthetic lambda$onCreateView$0(Landroid/content/Context;Landroid/view/View;)V
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "v"    # Landroid/view/View;

    .line 147
    const v0, 0x7f100093

    invoke-static {p0, p1, v0}, Lcom/winlator/core/AppUtils;->showHelpBox(Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method

.method private static synthetic lambda$onCreateView$1(Landroid/view/View;)V
    .registers 2
    .param p0, "v"    # Landroid/view/View;

    .line 154
    new-instance v0, Lcom/winlator/contentdialog/AudioDriverConfigDialog;

    invoke-direct {v0, p0}, Lcom/winlator/contentdialog/AudioDriverConfigDialog;-><init>(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private synthetic lambda$onCreateView$2(Landroid/widget/Spinner;Ljava/lang/Integer;)V
    .registers 5
    .param p1, "sWinVersion"    # Landroid/widget/Spinner;
    .param p2, "tabResId"    # Ljava/lang/Integer;

    .line 181
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v1, 0x7f090082

    if-ne v0, v1, :cond_1b

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-static {v0, p1}, Lcom/winlator/win32/WinVersions;->loadSpinner(Lcom/winlator/container/Container;Landroid/widget/Spinner;)V

    .line 182
    :cond_1b
    return-void
.end method

.method private static synthetic lambda$onCreateView$3(Landroid/content/Context;)V
    .registers 1
    .param p0, "context"    # Landroid/content/Context;

    .line 227
    invoke-static {p0}, Lcom/winlator/core/AppUtils;->restartApplication(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$onCreateView$4(Landroid/view/View;Lcom/winlator/container/Container;)V
    .registers 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "container"    # Lcom/winlator/container/Container;

    .line 257
    if-eqz p2, :cond_7

    .line 258
    iput-object p2, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    .line 259
    invoke-direct {p0, p1}, Lcom/winlator/ContainerDetailFragment;->saveWineRegistryKeys(Landroid/view/View;)V

    .line 261
    :cond_7
    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment;->preloaderDialog:Lcom/winlator/core/PreloaderDialog;

    invoke-virtual {v0}, Lcom/winlator/core/PreloaderDialog;->close()V

    .line 262
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    .line 263
    return-void
.end method

.method private synthetic lambda$onCreateView$5(Landroid/widget/EditText;Landroid/view/View;Lcom/winlator/widget/EnvVarsView;Lcom/winlator/container/GraphicsDriverPicker;Lcom/winlator/container/DXWrapperPicker;Landroid/view/View;Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/widget/CPUListView;Lcom/winlator/widget/CPUListView;Landroid/widget/Spinner;Landroid/widget/Spinner;Ljava/lang/String;Landroid/content/Context;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/view/View;)V
    .registers 40
    .param p1, "etName"    # Landroid/widget/EditText;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "envVarsView"    # Lcom/winlator/widget/EnvVarsView;
    .param p4, "graphicsDriverPicker"    # Lcom/winlator/container/GraphicsDriverPicker;
    .param p5, "dxwrapperPicker"    # Lcom/winlator/container/DXWrapperPicker;
    .param p6, "vAudioDriverConfig"    # Landroid/view/View;
    .param p7, "sAudioDriver"    # Landroid/widget/Spinner;
    .param p8, "sHUDMode"    # Landroid/widget/Spinner;
    .param p9, "cpuListView"    # Lcom/winlator/widget/CPUListView;
    .param p10, "cpuListViewWoW64"    # Lcom/winlator/widget/CPUListView;
    .param p11, "sStartupSelection"    # Landroid/widget/Spinner;
    .param p12, "sBox64Preset"    # Landroid/widget/Spinner;
    .param p13, "oldGraphicsDriverConfig"    # Ljava/lang/String;
    .param p14, "context"    # Landroid/content/Context;
    .param p15, "wineInfos"    # Ljava/util/ArrayList;
    .param p16, "sWineVersion"    # Landroid/widget/Spinner;
    .param p17, "v"    # Landroid/view/View;

    .line 186
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p14

    :try_start_6
    invoke-virtual/range {p1 .. p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 187
    .local v0, "name":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Lcom/winlator/ContainerDetailFragment;->getScreenSize(Landroid/view/View;)Ljava/lang/String;

    move-result-object v4

    .line 188
    .local v4, "screenSize":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Lcom/winlator/widget/EnvVarsView;->getEnvVars()Ljava/lang/String;

    move-result-object v5

    .line 189
    .local v5, "envVars":Ljava/lang/String;
    invoke-virtual/range {p4 .. p4}, Lcom/winlator/container/GraphicsDriverPicker;->getGraphicsDriver()Ljava/lang/String;

    move-result-object v6

    .line 190
    .local v6, "graphicsDriver":Ljava/lang/String;
    invoke-virtual/range {p5 .. p5}, Lcom/winlator/container/DXWrapperPicker;->getDXWrapper()Ljava/lang/String;

    move-result-object v7

    .line 191
    .local v7, "dxwrapper":Ljava/lang/String;
    invoke-virtual/range {p5 .. p5}, Lcom/winlator/container/DXWrapperPicker;->getDXWrapperConfig()Ljava/lang/String;

    move-result-object v8

    .line 192
    .local v8, "dxwrapperConfig":Ljava/lang/String;
    invoke-virtual/range {p4 .. p4}, Lcom/winlator/container/GraphicsDriverPicker;->getGraphicsDriverConfig()Ljava/lang/String;

    move-result-object v9

    .line 193
    .local v9, "graphicsDriverConfig":Ljava/lang/String;
    invoke-virtual/range {p6 .. p6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    .line 194
    .local v10, "audioDriverConfig":Ljava/lang/String;
    invoke-virtual/range {p7 .. p7}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Lcom/winlator/core/StringUtils;->parseIdentifier(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 195
    .local v11, "audioDriver":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Lcom/winlator/ContainerDetailFragment;->getWinComponents(Landroid/view/View;)Ljava/lang/String;

    move-result-object v12

    .line 196
    .local v12, "wincomponents":Ljava/lang/String;
    invoke-direct {v1, v2}, Lcom/winlator/ContainerDetailFragment;->getDrives(Landroid/view/View;)Ljava/lang/String;

    move-result-object v13

    .line 197
    .local v13, "drives":Ljava/lang/String;
    invoke-virtual/range {p8 .. p8}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v14

    int-to-byte v14, v14

    .line 198
    .local v14, "hudMode":B
    invoke-virtual/range {p9 .. p9}, Lcom/winlator/widget/CPUListView;->getCheckedCPUListAsString()Ljava/lang/String;

    move-result-object v15

    .line 199
    .local v15, "cpuList":Ljava/lang/String;
    invoke-virtual/range {p10 .. p10}, Lcom/winlator/widget/CPUListView;->getCheckedCPUListAsString()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v17, v16

    .line 200
    .local v17, "cpuListWoW64":Ljava/lang/String;
    invoke-virtual/range {p11 .. p11}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v3

    int-to-byte v3, v3

    .line 201
    .local v3, "startupSelection":B
    invoke-static/range {p12 .. p12}, Lcom/winlator/box64/Box64PresetManager;->getSpinnerSelectedId(Landroid/widget/Spinner;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v18, v16

    .line 202
    .local v18, "box64Preset":Ljava/lang/String;
    invoke-direct {v1, v2}, Lcom/winlator/ContainerDetailFragment;->getDesktopTheme(Landroid/view/View;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v19, v16

    .line 204
    .local v19, "desktopTheme":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v16
    :try_end_62
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_62} :catch_1d1

    if-eqz v16, :cond_11b

    .line 205
    :try_start_64
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v0}, Lcom/winlator/container/Container;->setName(Ljava/lang/String;)V

    .line 206
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v4}, Lcom/winlator/container/Container;->setScreenSize(Ljava/lang/String;)V

    .line 207
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v5}, Lcom/winlator/container/Container;->setEnvVars(Ljava/lang/String;)V

    .line 208
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v15}, Lcom/winlator/container/Container;->setCPUList(Ljava/lang/String;)V

    .line 209
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    move-object/from16 v20, v15

    move-object/from16 v15, v17

    .end local v17    # "cpuListWoW64":Ljava/lang/String;
    .local v15, "cpuListWoW64":Ljava/lang/String;
    .local v20, "cpuList":Ljava/lang/String;
    invoke-virtual {v2, v15}, Lcom/winlator/container/Container;->setCPUListWoW64(Ljava/lang/String;)V

    .line 210
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v6}, Lcom/winlator/container/Container;->setGraphicsDriver(Ljava/lang/String;)V

    .line 211
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v7}, Lcom/winlator/container/Container;->setDXWrapper(Ljava/lang/String;)V

    .line 212
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v8}, Lcom/winlator/container/Container;->setDXWrapperConfig(Ljava/lang/String;)V

    .line 213
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v9}, Lcom/winlator/container/Container;->setGraphicsDriverConfig(Ljava/lang/String;)V

    .line 214
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v11}, Lcom/winlator/container/Container;->setAudioDriver(Ljava/lang/String;)V

    .line 215
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v10}, Lcom/winlator/container/Container;->setAudioDriverConfig(Ljava/lang/String;)V

    .line 216
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v12}, Lcom/winlator/container/Container;->setWinComponents(Ljava/lang/String;)V

    .line 217
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v13}, Lcom/winlator/container/Container;->setDrives(Ljava/lang/String;)V

    .line 218
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v14}, Lcom/winlator/container/Container;->setHUDMode(B)V

    .line 219
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2, v3}, Lcom/winlator/container/Container;->setStartupSelection(B)V

    .line 220
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    move/from16 v17, v3

    move-object/from16 v3, v18

    .end local v18    # "box64Preset":Ljava/lang/String;
    .local v3, "box64Preset":Ljava/lang/String;
    .local v17, "startupSelection":B
    invoke-virtual {v2, v3}, Lcom/winlator/container/Container;->setBox64Preset(Ljava/lang/String;)V

    .line 221
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    move-object/from16 v18, v3

    move-object/from16 v3, v19

    .end local v19    # "desktopTheme":Ljava/lang/String;
    .local v3, "desktopTheme":Ljava/lang/String;
    .restart local v18    # "box64Preset":Ljava/lang/String;
    invoke-virtual {v2, v3}, Lcom/winlator/container/Container;->setDesktopTheme(Ljava/lang/String;)V

    .line 222
    iget-object v2, v1, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2}, Lcom/winlator/container/Container;->saveData()V

    .line 224
    move-object/from16 v2, p2

    invoke-direct {v1, v2}, Lcom/winlator/ContainerDetailFragment;->saveWineRegistryKeys(Landroid/view/View;)V

    .line 226
    const-string v2, "vortek"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_d5
    .catch Lorg/json/JSONException; {:try_start_64 .. :try_end_d5} :catch_106

    if-eqz v2, :cond_e8

    move-object/from16 v2, p13

    :try_start_d9
    invoke-static {v2, v9}, Lcom/winlator/contentdialog/VortekConfigDialog;->isRequireRestart(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v19
    :try_end_dd
    .catch Lorg/json/JSONException; {:try_start_d9 .. :try_end_dd} :catch_e2

    if-eqz v19, :cond_ea

    const/16 v16, 0x1

    goto :goto_ec

    .line 266
    .end local v0    # "name":Ljava/lang/String;
    .end local v3    # "desktopTheme":Ljava/lang/String;
    .end local v4    # "screenSize":Ljava/lang/String;
    .end local v5    # "envVars":Ljava/lang/String;
    .end local v6    # "graphicsDriver":Ljava/lang/String;
    .end local v7    # "dxwrapper":Ljava/lang/String;
    .end local v8    # "dxwrapperConfig":Ljava/lang/String;
    .end local v9    # "graphicsDriverConfig":Ljava/lang/String;
    .end local v10    # "audioDriverConfig":Ljava/lang/String;
    .end local v11    # "audioDriver":Ljava/lang/String;
    .end local v12    # "wincomponents":Ljava/lang/String;
    .end local v13    # "drives":Ljava/lang/String;
    .end local v14    # "hudMode":B
    .end local v15    # "cpuListWoW64":Ljava/lang/String;
    .end local v17    # "startupSelection":B
    .end local v18    # "box64Preset":Ljava/lang/String;
    .end local v20    # "cpuList":Ljava/lang/String;
    :catch_e2
    move-exception v0

    move-object/from16 v4, p2

    move-object v3, v1

    goto/16 :goto_1cb

    .line 226
    .restart local v0    # "name":Ljava/lang/String;
    .restart local v3    # "desktopTheme":Ljava/lang/String;
    .restart local v4    # "screenSize":Ljava/lang/String;
    .restart local v5    # "envVars":Ljava/lang/String;
    .restart local v6    # "graphicsDriver":Ljava/lang/String;
    .restart local v7    # "dxwrapper":Ljava/lang/String;
    .restart local v8    # "dxwrapperConfig":Ljava/lang/String;
    .restart local v9    # "graphicsDriverConfig":Ljava/lang/String;
    .restart local v10    # "audioDriverConfig":Ljava/lang/String;
    .restart local v11    # "audioDriver":Ljava/lang/String;
    .restart local v12    # "wincomponents":Ljava/lang/String;
    .restart local v13    # "drives":Ljava/lang/String;
    .restart local v14    # "hudMode":B
    .restart local v15    # "cpuListWoW64":Ljava/lang/String;
    .restart local v17    # "startupSelection":B
    .restart local v18    # "box64Preset":Ljava/lang/String;
    .restart local v20    # "cpuList":Ljava/lang/String;
    :cond_e8
    move-object/from16 v2, p13

    :cond_ea
    const/16 v16, 0x0

    :goto_ec
    nop

    .line 227
    .local v16, "requireRestart":Z
    if-eqz v16, :cond_10a

    :try_start_ef
    new-instance v2, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda6;
    :try_end_f1
    .catch Lorg/json/JSONException; {:try_start_ef .. :try_end_f1} :catch_106

    move-object/from16 v1, p14

    :try_start_f3
    invoke-direct {v2, v1}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;)V

    move-object/from16 v19, v3

    .end local v3    # "desktopTheme":Ljava/lang/String;
    .restart local v19    # "desktopTheme":Ljava/lang/String;
    const v3, 0x7f100182

    invoke-static {v1, v3, v2}, Lcom/winlator/contentdialog/ContentDialog;->confirm(Landroid/content/Context;ILjava/lang/Runnable;)V

    goto :goto_10e

    .line 266
    .end local v0    # "name":Ljava/lang/String;
    .end local v4    # "screenSize":Ljava/lang/String;
    .end local v5    # "envVars":Ljava/lang/String;
    .end local v6    # "graphicsDriver":Ljava/lang/String;
    .end local v7    # "dxwrapper":Ljava/lang/String;
    .end local v8    # "dxwrapperConfig":Ljava/lang/String;
    .end local v9    # "graphicsDriverConfig":Ljava/lang/String;
    .end local v10    # "audioDriverConfig":Ljava/lang/String;
    .end local v11    # "audioDriver":Ljava/lang/String;
    .end local v12    # "wincomponents":Ljava/lang/String;
    .end local v13    # "drives":Ljava/lang/String;
    .end local v14    # "hudMode":B
    .end local v15    # "cpuListWoW64":Ljava/lang/String;
    .end local v16    # "requireRestart":Z
    .end local v17    # "startupSelection":B
    .end local v18    # "box64Preset":Ljava/lang/String;
    .end local v19    # "desktopTheme":Ljava/lang/String;
    .end local v20    # "cpuList":Ljava/lang/String;
    :catch_ff
    move-exception v0

    :goto_100
    move-object/from16 v3, p0

    :goto_102
    move-object/from16 v4, p2

    goto/16 :goto_1cb

    :catch_106
    move-exception v0

    move-object/from16 v1, p14

    goto :goto_100

    .line 227
    .restart local v0    # "name":Ljava/lang/String;
    .restart local v3    # "desktopTheme":Ljava/lang/String;
    .restart local v4    # "screenSize":Ljava/lang/String;
    .restart local v5    # "envVars":Ljava/lang/String;
    .restart local v6    # "graphicsDriver":Ljava/lang/String;
    .restart local v7    # "dxwrapper":Ljava/lang/String;
    .restart local v8    # "dxwrapperConfig":Ljava/lang/String;
    .restart local v9    # "graphicsDriverConfig":Ljava/lang/String;
    .restart local v10    # "audioDriverConfig":Ljava/lang/String;
    .restart local v11    # "audioDriver":Ljava/lang/String;
    .restart local v12    # "wincomponents":Ljava/lang/String;
    .restart local v13    # "drives":Ljava/lang/String;
    .restart local v14    # "hudMode":B
    .restart local v15    # "cpuListWoW64":Ljava/lang/String;
    .restart local v16    # "requireRestart":Z
    .restart local v17    # "startupSelection":B
    .restart local v18    # "box64Preset":Ljava/lang/String;
    .restart local v20    # "cpuList":Ljava/lang/String;
    :cond_10a
    move-object/from16 v1, p14

    move-object/from16 v19, v3

    .line 229
    .end local v3    # "desktopTheme":Ljava/lang/String;
    .restart local v19    # "desktopTheme":Ljava/lang/String;
    :goto_10e
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    .line 230
    .end local v16    # "requireRestart":Z
    move-object/from16 v3, p0

    move-object/from16 v4, p2

    goto/16 :goto_1cb

    .line 232
    .end local v20    # "cpuList":Ljava/lang/String;
    .local v3, "startupSelection":B
    .local v15, "cpuList":Ljava/lang/String;
    .local v17, "cpuListWoW64":Ljava/lang/String;
    :cond_11b
    move-object/from16 v1, p14

    move-object/from16 v20, v15

    move-object/from16 v15, v17

    move/from16 v17, v3

    .end local v3    # "startupSelection":B
    .local v15, "cpuListWoW64":Ljava/lang/String;
    .local v17, "startupSelection":B
    .restart local v20    # "cpuList":Ljava/lang/String;
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 233
    .local v2, "data":Lorg/json/JSONObject;
    const-string v3, "name"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 234
    const-string v3, "screenSize"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 235
    const-string v3, "envVars"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 236
    const-string v3, "cpuList"

    move-object/from16 v21, v0

    move-object/from16 v0, v20

    .end local v20    # "cpuList":Ljava/lang/String;
    .local v0, "cpuList":Ljava/lang/String;
    .local v21, "name":Ljava/lang/String;
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 237
    const-string v3, "cpuListWoW64"

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 238
    const-string v3, "graphicsDriver"

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 239
    const-string v3, "dxwrapper"

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 240
    const-string v3, "dxwrapperConfig"

    invoke-virtual {v2, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 241
    const-string v3, "graphicsDriverConfig"

    invoke-virtual {v2, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 242
    const-string v3, "audioDriver"

    invoke-virtual {v2, v3, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 243
    const-string v3, "audioDriverConfig"

    invoke-virtual {v2, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 244
    const-string v3, "wincomponents"

    invoke-virtual {v2, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 245
    const-string v3, "drives"

    invoke-virtual {v2, v3, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 246
    const-string v3, "hudMode"

    invoke-virtual {v2, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 247
    const-string v3, "startupSelection"

    move-object/from16 v20, v0

    move/from16 v0, v17

    .end local v17    # "startupSelection":B
    .local v0, "startupSelection":B
    .restart local v20    # "cpuList":Ljava/lang/String;
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 248
    const-string v3, "box64Preset"

    move/from16 v17, v0

    move-object/from16 v0, v18

    .end local v18    # "box64Preset":Ljava/lang/String;
    .local v0, "box64Preset":Ljava/lang/String;
    .restart local v17    # "startupSelection":B
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 249
    const-string v3, "desktopTheme"

    move-object/from16 v18, v0

    move-object/from16 v0, v19

    .end local v19    # "desktopTheme":Ljava/lang/String;
    .local v0, "desktopTheme":Ljava/lang/String;
    .restart local v18    # "box64Preset":Ljava/lang/String;
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 251
    invoke-virtual/range {p15 .. p15}, Ljava/util/ArrayList;->size()I

    move-result v3
    :try_end_191
    .catch Lorg/json/JSONException; {:try_start_f3 .. :try_end_191} :catch_ff

    move-object/from16 v19, v0

    const/4 v0, 0x1

    .end local v0    # "desktopTheme":Ljava/lang/String;
    .restart local v19    # "desktopTheme":Ljava/lang/String;
    if-le v3, v0, :cond_1b1

    .line 252
    :try_start_196
    const-string v0, "wineVersion"

    invoke-virtual/range {p16 .. p16}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v3
    :try_end_19c
    .catch Lorg/json/JSONException; {:try_start_196 .. :try_end_19c} :catch_1ac

    move-object/from16 v1, p15

    :try_start_19e
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/winlator/core/WineInfo;

    invoke-virtual {v3}, Lcom/winlator/core/WineInfo;->identifier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1ab
    .catch Lorg/json/JSONException; {:try_start_19e .. :try_end_1ab} :catch_ff

    goto :goto_1b3

    .line 266
    .end local v2    # "data":Lorg/json/JSONObject;
    .end local v4    # "screenSize":Ljava/lang/String;
    .end local v5    # "envVars":Ljava/lang/String;
    .end local v6    # "graphicsDriver":Ljava/lang/String;
    .end local v7    # "dxwrapper":Ljava/lang/String;
    .end local v8    # "dxwrapperConfig":Ljava/lang/String;
    .end local v9    # "graphicsDriverConfig":Ljava/lang/String;
    .end local v10    # "audioDriverConfig":Ljava/lang/String;
    .end local v11    # "audioDriver":Ljava/lang/String;
    .end local v12    # "wincomponents":Ljava/lang/String;
    .end local v13    # "drives":Ljava/lang/String;
    .end local v14    # "hudMode":B
    .end local v15    # "cpuListWoW64":Ljava/lang/String;
    .end local v17    # "startupSelection":B
    .end local v18    # "box64Preset":Ljava/lang/String;
    .end local v19    # "desktopTheme":Ljava/lang/String;
    .end local v20    # "cpuList":Ljava/lang/String;
    .end local v21    # "name":Ljava/lang/String;
    :catch_1ac
    move-exception v0

    move-object/from16 v1, p15

    goto/16 :goto_100

    .line 251
    .restart local v2    # "data":Lorg/json/JSONObject;
    .restart local v4    # "screenSize":Ljava/lang/String;
    .restart local v5    # "envVars":Ljava/lang/String;
    .restart local v6    # "graphicsDriver":Ljava/lang/String;
    .restart local v7    # "dxwrapper":Ljava/lang/String;
    .restart local v8    # "dxwrapperConfig":Ljava/lang/String;
    .restart local v9    # "graphicsDriverConfig":Ljava/lang/String;
    .restart local v10    # "audioDriverConfig":Ljava/lang/String;
    .restart local v11    # "audioDriver":Ljava/lang/String;
    .restart local v12    # "wincomponents":Ljava/lang/String;
    .restart local v13    # "drives":Ljava/lang/String;
    .restart local v14    # "hudMode":B
    .restart local v15    # "cpuListWoW64":Ljava/lang/String;
    .restart local v17    # "startupSelection":B
    .restart local v18    # "box64Preset":Ljava/lang/String;
    .restart local v19    # "desktopTheme":Ljava/lang/String;
    .restart local v20    # "cpuList":Ljava/lang/String;
    .restart local v21    # "name":Ljava/lang/String;
    :cond_1b1
    move-object/from16 v1, p15

    .line 255
    :goto_1b3
    move-object/from16 v3, p0

    :try_start_1b5
    iget-object v0, v3, Lcom/winlator/ContainerDetailFragment;->preloaderDialog:Lcom/winlator/core/PreloaderDialog;

    const v1, 0x7f100060

    invoke-virtual {v0, v1}, Lcom/winlator/core/PreloaderDialog;->show(I)V

    .line 256
    iget-object v0, v3, Lcom/winlator/ContainerDetailFragment;->manager:Lcom/winlator/container/ContainerManager;

    new-instance v1, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda7;
    :try_end_1c1
    .catch Lorg/json/JSONException; {:try_start_1b5 .. :try_end_1c1} :catch_1ce

    move-object/from16 v16, v4

    move-object/from16 v4, p2

    .end local v4    # "screenSize":Ljava/lang/String;
    .local v16, "screenSize":Ljava/lang/String;
    :try_start_1c5
    invoke-direct {v1, v3, v4}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda7;-><init>(Lcom/winlator/ContainerDetailFragment;Landroid/view/View;)V

    invoke-virtual {v0, v2, v1}, Lcom/winlator/container/ContainerManager;->createContainerAsync(Lorg/json/JSONObject;Lcom/winlator/core/Callback;)V
    :try_end_1cb
    .catch Lorg/json/JSONException; {:try_start_1c5 .. :try_end_1cb} :catch_1cc

    .line 266
    .end local v2    # "data":Lorg/json/JSONObject;
    .end local v5    # "envVars":Ljava/lang/String;
    .end local v6    # "graphicsDriver":Ljava/lang/String;
    .end local v7    # "dxwrapper":Ljava/lang/String;
    .end local v8    # "dxwrapperConfig":Ljava/lang/String;
    .end local v9    # "graphicsDriverConfig":Ljava/lang/String;
    .end local v10    # "audioDriverConfig":Ljava/lang/String;
    .end local v11    # "audioDriver":Ljava/lang/String;
    .end local v12    # "wincomponents":Ljava/lang/String;
    .end local v13    # "drives":Ljava/lang/String;
    .end local v14    # "hudMode":B
    .end local v15    # "cpuListWoW64":Ljava/lang/String;
    .end local v16    # "screenSize":Ljava/lang/String;
    .end local v17    # "startupSelection":B
    .end local v18    # "box64Preset":Ljava/lang/String;
    .end local v19    # "desktopTheme":Ljava/lang/String;
    .end local v20    # "cpuList":Ljava/lang/String;
    .end local v21    # "name":Ljava/lang/String;
    :goto_1cb
    goto :goto_1d5

    :catch_1cc
    move-exception v0

    goto :goto_1cb

    :catch_1ce
    move-exception v0

    goto/16 :goto_102

    :catch_1d1
    move-exception v0

    move-object v3, v1

    move-object v4, v2

    goto :goto_1cb

    .line 267
    :goto_1d5
    return-void
.end method

.method private static synthetic lambda$showDriveSearchPopupMenu$11(Lcom/winlator/container/Drive;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 3
    .param p0, "drive"    # Lcom/winlator/container/Drive;
    .param p1, "editText"    # Landroid/widget/EditText;
    .param p2, "path"    # Ljava/lang/String;

    .line 515
    iput-object p2, p0, Lcom/winlator/container/Drive;->path:Ljava/lang/String;

    .line 516
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 517
    return-void
.end method

.method private synthetic lambda$showDriveSearchPopupMenu$12(Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;Landroid/view/MenuItem;)Z
    .registers 10
    .param p1, "drive"    # Lcom/winlator/container/Drive;
    .param p2, "editText"    # Landroid/widget/EditText;
    .param p3, "activity"    # Landroidx/fragment/app/FragmentActivity;
    .param p4, "$this"    # Landroidx/fragment/app/Fragment;
    .param p5, "menuItem"    # Landroid/view/MenuItem;

    .line 511
    invoke-interface {p5}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 512
    .local v0, "itemId":I
    sparse-switch v0, :sswitch_data_62

    .line 532
    iget-object v1, p0, Lcom/winlator/ContainerDetailFragment;->manager:Lcom/winlator/container/ContainerManager;

    invoke-interface {p5}, Landroid/view/MenuItem;->getOrder()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/winlator/container/ContainerManager;->getContainerById(I)Lcom/winlator/container/Container;

    move-result-object v1

    .line 533
    .local v1, "container":Lcom/winlator/container/Container;
    if-eqz v1, :cond_60

    .line 534
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getRootDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/.wine/drive_c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 535
    .local v2, "path":Ljava/lang/String;
    iput-object v2, p1, Lcom/winlator/container/Drive;->path:Ljava/lang/String;

    .line 536
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_60

    .line 514
    .end local v1    # "container":Lcom/winlator/container/Container;
    .end local v2    # "path":Ljava/lang/String;
    :sswitch_2e
    new-instance v1, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda13;

    invoke-direct {v1, p1, p2}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda13;-><init>(Lcom/winlator/container/Drive;Landroid/widget/EditText;)V

    iput-object v1, p0, Lcom/winlator/ContainerDetailFragment;->openDirectoryCallback:Lcom/winlator/core/Callback;

    .line 519
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 520
    .local v1, "intent":Landroid/content/Intent;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.provider.extra.INITIAL_URI"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 521
    const/4 v2, 0x4

    invoke-virtual {p3, p4, v1, v2}, Landroidx/fragment/app/FragmentActivity;->startActivityFromFragment(Landroidx/fragment/app/Fragment;Landroid/content/Intent;I)V

    .line 522
    goto :goto_60

    .line 528
    .end local v1    # "intent":Landroid/content/Intent;
    :sswitch_4e
    const-string v1, "/data/data/com.wuyou.wl/storage"

    iput-object v1, p1, Lcom/winlator/container/Drive;->path:Ljava/lang/String;

    .line 529
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    goto :goto_60

    .line 524
    :sswitch_56
    sget-object v1, Lcom/winlator/core/AppUtils;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    iput-object v1, p1, Lcom/winlator/container/Drive;->path:Ljava/lang/String;

    .line 525
    sget-object v1, Lcom/winlator/core/AppUtils;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 526
    nop

    .line 540
    :cond_60
    :goto_60
    const/4 v1, 0x1

    return v1

    :sswitch_data_62
    .sparse-switch
        0x7f0901de -> :sswitch_56
        0x7f0901e7 -> :sswitch_4e
        0x7f0901ed -> :sswitch_2e
    .end sparse-switch
.end method

.method public static loadScreenSizeSpinner(Landroid/view/View;Ljava/lang/String;)V
    .registers 8
    .param p0, "view"    # Landroid/view/View;
    .param p1, "selectedValue"    # Ljava/lang/String;

    .line 382
    const v0, 0x7f0900d3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 384
    .local v0, "sScreenSize":Landroid/widget/Spinner;
    const v1, 0x7f09006e

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 385
    .local v1, "llCustomScreenSize":Landroid/widget/LinearLayout;
    new-instance v2, Lcom/winlator/ContainerDetailFragment$2;

    invoke-direct {v2, v1, v0}, Lcom/winlator/ContainerDetailFragment$2;-><init>(Landroid/widget/LinearLayout;Landroid/widget/Spinner;)V

    invoke-virtual {v0, v2}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 395
    invoke-static {v0, p1}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromIdentifier(Landroid/widget/Spinner;Ljava/lang/String;)Z

    move-result v2

    .line 396
    .local v2, "found":Z
    if-nez v2, :cond_47

    .line 397
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 398
    const-string v4, "x"

    invoke-virtual {p1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 399
    .local v4, "screenSize":[Ljava/lang/String;
    const v5, 0x7f090057

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    aget-object v3, v4, v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 400
    const v3, 0x7f090056

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    const/4 v5, 0x1

    aget-object v5, v4, v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 402
    .end local v4    # "screenSize":[Ljava/lang/String;
    :cond_47
    return-void
.end method

.method private loadWineVersionSpinner(Landroid/view/View;Landroid/widget/Spinner;Ljava/util/ArrayList;)V
    .registers 7
    .param p1, "view"    # Landroid/view/View;
    .param p2, "sWineVersion"    # Landroid/widget/Spinner;

    .line 547
    .local p3, "wineInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/core/WineInfo;>;"
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 548
    .local v0, "context":Landroid/content/Context;
    invoke-virtual {p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {p2, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 549
    const v1, 0x7f09008e

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 550
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090009

    invoke-direct {v1, v0, v2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {p2, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 551
    invoke-virtual {p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getWineVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/winlator/core/WineInfo;->fromIdentifier(Landroid/content/Context;Ljava/lang/String;)Lcom/winlator/core/WineInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/winlator/core/WineInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromValue(Landroid/widget/Spinner;Ljava/lang/String;)Z

    .line 552
    :cond_3a
    return-void
.end method

.method private saveWineRegistryKeys(Landroid/view/View;)V
    .registers 12
    .param p1, "view"    # Landroid/view/View;

    .line 272
    const-string v0, "Software\\Wine\\Direct3D"

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v2}, Lcom/winlator/container/Container;->getRootDir()Ljava/io/File;

    move-result-object v2

    const-string v3, ".wine/user.reg"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 273
    .local v1, "userRegFile":Ljava/io/File;
    new-instance v2, Lcom/winlator/core/WineRegistryEditor;

    invoke-direct {v2, v1}, Lcom/winlator/core/WineRegistryEditor;-><init>(Ljava/io/File;)V

    .line 274
    .local v2, "registryEditor":Lcom/winlator/core/WineRegistryEditor;
    const v3, 0x7f0900d8

    :try_start_17
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    .line 275
    .local v3, "sSystemFont":Landroid/widget/Spinner;
    invoke-virtual {v3}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/winlator/core/WineUtils;->setSystemFont(Lcom/winlator/core/WineRegistryEditor;Ljava/lang/String;)V

    .line 277
    const v4, 0x7f0900ab

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/winlator/widget/SeekBar;

    .line 278
    .local v4, "sbLogPixels":Lcom/winlator/widget/SeekBar;
    const-string v5, "Control Panel\\Desktop"

    const-string v6, "LogPixels"

    invoke-virtual {v4}, Lcom/winlator/widget/SeekBar;->getValue()F

    move-result v7

    float-to-int v7, v7

    invoke-virtual {v2, v5, v6, v7}, Lcom/winlator/core/WineRegistryEditor;->setDwordValue(Ljava/lang/String;Ljava/lang/String;I)V

    .line 280
    const v5, 0x7f0900ca

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Spinner;

    .line 282
    .local v5, "sMouseWarpOverride":Landroid/widget/Spinner;
    const-string v6, "disable"

    const-string v7, "enable"

    const-string v8, "force"

    filled-new-array {v6, v7, v8}, [Ljava/lang/String;

    move-result-object v6

    .line 283
    .local v6, "mouseWarpOverrideValues":[Ljava/lang/String;
    const-string v7, "Software\\Wine\\DirectInput"

    const-string v8, "MouseWarpOverride"

    invoke-virtual {v5}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v9

    aget-object v9, v6, v9

    invoke-virtual {v2, v7, v8, v9}, Lcom/winlator/core/WineRegistryEditor;->setStringValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    const-string v7, "shader_backend"

    const-string v8, "glsl"

    invoke-virtual {v2, v0, v7, v8}, Lcom/winlator/core/WineRegistryEditor;->setStringValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    const-string v7, "UseGLSL"

    const-string v8, "enabled"

    invoke-virtual {v2, v0, v7, v8}, Lcom/winlator/core/WineRegistryEditor;->setStringValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_17 .. :try_end_6b} :catchall_90

    .line 287
    .end local v3    # "sSystemFont":Landroid/widget/Spinner;
    .end local v4    # "sbLogPixels":Lcom/winlator/widget/SeekBar;
    .end local v5    # "sMouseWarpOverride":Landroid/widget/Spinner;
    .end local v6    # "mouseWarpOverrideValues":[Ljava/lang/String;
    invoke-virtual {v2}, Lcom/winlator/core/WineRegistryEditor;->close()V

    .line 289
    .end local v2    # "registryEditor":Lcom/winlator/core/WineRegistryEditor;
    const v0, 0x7f0900dd

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 290
    .local v0, "sWinVersion":Landroid/widget/Spinner;
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 291
    .local v2, "oldPosition":I
    const/4 v3, -0x1

    if-eq v2, v3, :cond_8f

    .line 292
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v3

    .line 293
    .local v3, "newPosition":I
    if-eq v2, v3, :cond_8f

    iget-object v4, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-static {v4, v3}, Lcom/winlator/core/WineUtils;->setWinVersion(Lcom/winlator/container/Container;I)V

    .line 295
    .end local v3    # "newPosition":I
    :cond_8f
    return-void

    .line 273
    .end local v0    # "sWinVersion":Landroid/widget/Spinner;
    .local v2, "registryEditor":Lcom/winlator/core/WineRegistryEditor;
    :catchall_90
    move-exception v0

    :try_start_91
    invoke-virtual {v2}, Lcom/winlator/core/WineRegistryEditor;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_99

    :catchall_95
    move-exception v3

    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_99
    throw v0
.end method

.method private showDriveSearchPopupMenu(Landroid/view/View;Lcom/winlator/container/Drive;Landroid/widget/EditText;)V
    .registers 16
    .param p1, "anchorView"    # Landroid/view/View;
    .param p2, "drive"    # Lcom/winlator/container/Drive;
    .param p3, "editText"    # Landroid/widget/EditText;

    .line 496
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    .line 497
    .local v6, "activity":Landroidx/fragment/app/FragmentActivity;
    move-object v5, p0

    .line 499
    .local v5, "$this":Landroidx/fragment/app/Fragment;
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-direct {v0, v6, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    move-object v7, v0

    .line 500
    .local v7, "popupMenu":Landroid/widget/PopupMenu;
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_15

    const/4 v0, 0x1

    invoke-static {v7, v0}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/PopupMenu;Z)V

    .line 501
    :cond_15
    const v0, 0x7f0d0003

    invoke-virtual {v7, v0}, Landroid/widget/PopupMenu;->inflate(I)V

    .line 502
    invoke-virtual {v7}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v8

    .line 503
    .local v8, "menu":Landroid/view/Menu;
    const v0, 0x7f0901e9

    invoke-interface {v8, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    move-result-object v9

    .line 504
    .local v9, "subMenu":Landroid/view/SubMenu;
    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment;->manager:Lcom/winlator/container/ContainerManager;

    invoke-virtual {v0}, Lcom/winlator/container/ContainerManager;->getContainers()Ljava/util/ArrayList;

    move-result-object v10

    .line 505
    .local v10, "containers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/container/Container;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_31
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_5b

    .line 506
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/container/Container;

    .line 507
    .local v1, "container":Lcom/winlator/container/Container;
    iget v2, v1, Lcom/winlator/container/Container;->id:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " (Drive C:)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v9, v4, v4, v2, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 505
    .end local v1    # "container":Lcom/winlator/container/Container;
    add-int/lit8 v0, v0, 0x1

    goto :goto_31

    :cond_5b
    nop

    .line 510
    .end local v0    # "i":I
    new-instance v11, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda12;

    move-object v0, v11

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, v6

    invoke-direct/range {v0 .. v5}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda12;-><init>(Lcom/winlator/ContainerDetailFragment;Lcom/winlator/container/Drive;Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v7, v11}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 543
    invoke-virtual {v7}, Landroid/widget/PopupMenu;->show()V

    .line 544
    return-void
.end method


# virtual methods
.method public isEditMode()Z
    .registers 2

    .line 114
    iget-object v0, p0, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 6
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 98
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1e

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1e

    .line 99
    if-eqz p3, :cond_1b

    .line 100
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lcom/winlator/core/FileUtils;->getFilePathFromUri(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 101
    .local v0, "path":Ljava/lang/String;
    if-eqz v0, :cond_1b

    iget-object v1, p0, Lcom/winlator/ContainerDetailFragment;->openDirectoryCallback:Lcom/winlator/core/Callback;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/winlator/ContainerDetailFragment;->openDirectoryCallback:Lcom/winlator/core/Callback;

    invoke-interface {v1, v0}, Lcom/winlator/core/Callback;->call(Ljava/lang/Object;)V

    .line 103
    .end local v0    # "path":Ljava/lang/String;
    :cond_1b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/ContainerDetailFragment;->openDirectoryCallback:Lcom/winlator/core/Callback;

    .line 105
    :cond_1e
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 91
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 92
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->setHasOptionsMenu(Z)V

    .line 93
    new-instance v0, Lcom/winlator/core/PreloaderDialog;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/winlator/core/PreloaderDialog;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/winlator/ContainerDetailFragment;->preloaderDialog:Lcom/winlator/core/PreloaderDialog;

    .line 94
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 45
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "root"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 120
    move-object/from16 v15, p0

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v14

    .line 121
    .local v14, "context":Landroid/content/Context;
    invoke-static {v14}, Landroidx/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v13

    .line 122
    .local v13, "preferences":Landroid/content/SharedPreferences;
    const v0, 0x7f0c0025

    const/4 v1, 0x0

    move-object/from16 v12, p1

    move-object/from16 v11, p2

    invoke-virtual {v12, v0, v11, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v10

    .line 123
    .local v10, "view":Landroid/view/View;
    new-instance v0, Lcom/winlator/container/ContainerManager;

    invoke-direct {v0, v14}, Lcom/winlator/container/ContainerManager;-><init>(Landroid/content/Context;)V

    iput-object v0, v15, Lcom/winlator/ContainerDetailFragment;->manager:Lcom/winlator/container/ContainerManager;

    .line 124
    iget v0, v15, Lcom/winlator/ContainerDetailFragment;->containerId:I

    if-lez v0, :cond_2a

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->manager:Lcom/winlator/container/ContainerManager;

    iget v1, v15, Lcom/winlator/ContainerDetailFragment;->containerId:I

    invoke-virtual {v0, v1}, Lcom/winlator/container/ContainerManager;->getContainerById(I)Lcom/winlator/container/Container;

    move-result-object v0

    goto :goto_2b

    :cond_2a
    const/4 v0, 0x0

    :goto_2b
    iput-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    .line 126
    const v0, 0x7f090055

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/EditText;

    .line 128
    .local v9, "etName":Landroid/widget/EditText;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 129
    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6b

    .line 131
    :cond_47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f100058

    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v15, Lcom/winlator/ContainerDetailFragment;->manager:Lcom/winlator/container/ContainerManager;

    invoke-virtual {v1}, Lcom/winlator/container/ContainerManager;->getNextContainerId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    :goto_6b
    invoke-static {v14}, Lcom/winlator/core/WineInstaller;->getInstalledWineInfos(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v8

    .line 134
    .local v8, "wineInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/core/WineInfo;>;"
    const v0, 0x7f0900de

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/Spinner;

    .line 135
    .local v7, "sWineVersion":Landroid/widget/Spinner;
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_83

    invoke-direct {v15, v10, v7, v8}, Lcom/winlator/ContainerDetailFragment;->loadWineVersionSpinner(Landroid/view/View;Landroid/widget/Spinner;Ljava/util/ArrayList;)V

    .line 137
    :cond_83
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_90

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getScreenSize()Ljava/lang/String;

    move-result-object v0

    goto :goto_92

    :cond_90
    const-string v0, "1280x720"

    :goto_92
    invoke-static {v10, v0}, Lcom/winlator/ContainerDetailFragment;->loadScreenSizeSpinner(Landroid/view/View;Ljava/lang/String;)V

    .line 139
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    const-string v2, ""

    if-eqz v0, :cond_a4

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getGraphicsDriverConfig()Ljava/lang/String;

    move-result-object v0

    goto :goto_a5

    :cond_a4
    move-object v0, v2

    :goto_a5
    move-object v5, v0

    .line 140
    .local v5, "oldGraphicsDriverConfig":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_b3

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getGraphicsDriver()Ljava/lang/String;

    move-result-object v0

    goto :goto_b7

    :cond_b3
    invoke-static {v14}, Lcom/winlator/container/GraphicsDrivers;->getDefaultDriver(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :goto_b7
    move-object v4, v0

    .line 141
    .local v4, "selectedGraphicsDriver":Ljava/lang/String;
    new-instance v0, Lcom/winlator/container/GraphicsDriverPicker;

    const v3, 0x7f090077

    invoke-virtual {v10, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    invoke-direct {v0, v3, v4, v5}, Lcom/winlator/container/GraphicsDriverPicker;-><init>(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    move-object v3, v0

    .line 143
    .local v3, "graphicsDriverPicker":Lcom/winlator/container/GraphicsDriverPicker;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_d4

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getDXWrapperConfig()Ljava/lang/String;

    move-result-object v0

    goto :goto_d5

    :cond_d4
    move-object v0, v2

    .line 144
    .local v0, "oldDXWrapperConfig":Ljava/lang/String;
    :goto_d5
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v6

    if-eqz v6, :cond_e2

    iget-object v6, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v6}, Lcom/winlator/container/Container;->getDXWrapper()Ljava/lang/String;

    move-result-object v6

    goto :goto_e4

    :cond_e2
    const-string v6, "dxvk"

    .line 145
    .local v6, "selectedDXWrapper":Ljava/lang/String;
    :goto_e4
    new-instance v1, Lcom/winlator/container/DXWrapperPicker;

    move-object/from16 v17, v2

    const v2, 0x7f090070

    invoke-virtual {v10, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-direct {v1, v2, v3, v6, v0}, Lcom/winlator/container/DXWrapperPicker;-><init>(Landroid/widget/LinearLayout;Lcom/winlator/container/GraphicsDriverPicker;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v18, v6

    .end local v6    # "selectedDXWrapper":Ljava/lang/String;
    .local v18, "selectedDXWrapper":Ljava/lang/String;
    move-object v6, v1

    .line 147
    .local v6, "dxwrapperPicker":Lcom/winlator/container/DXWrapperPicker;
    const v1, 0x7f09001a

    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda1;

    invoke-direct {v2, v14}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    const v1, 0x7f0900a4

    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/widget/Spinner;

    .line 150
    .local v2, "sAudioDriver":Landroid/widget/Spinner;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v1

    if-eqz v1, :cond_11d

    iget-object v1, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getAudioDriver()Ljava/lang/String;

    move-result-object v1

    goto :goto_11f

    :cond_11d
    const-string v1, "alsa"

    :goto_11f
    invoke-static {v2, v1}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromIdentifier(Landroid/widget/Spinner;Ljava/lang/String;)Z

    .line 152
    const v1, 0x7f09000a

    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 153
    .local v1, "vAudioDriverConfig":Landroid/view/View;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v19

    if-eqz v19, :cond_138

    move-object/from16 v19, v0

    .end local v0    # "oldDXWrapperConfig":Ljava/lang/String;
    .local v19, "oldDXWrapperConfig":Ljava/lang/String;
    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getAudioDriverConfig()Ljava/lang/String;

    move-result-object v0

    goto :goto_13c

    .end local v19    # "oldDXWrapperConfig":Ljava/lang/String;
    .restart local v0    # "oldDXWrapperConfig":Ljava/lang/String;
    :cond_138
    move-object/from16 v19, v0

    .end local v0    # "oldDXWrapperConfig":Ljava/lang/String;
    .restart local v19    # "oldDXWrapperConfig":Ljava/lang/String;
    move-object/from16 v0, v17

    :goto_13c
    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 154
    new-instance v0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    const v0, 0x7f0900c4

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 157
    .local v0, "sHUDMode":Landroid/widget/Spinner;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v17

    if-eqz v17, :cond_15f

    move-object/from16 v17, v1

    .end local v1    # "vAudioDriverConfig":Landroid/view/View;
    .local v17, "vAudioDriverConfig":Landroid/view/View;
    iget-object v1, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getHUDMode()B

    move-result v1

    goto :goto_167

    .end local v17    # "vAudioDriverConfig":Landroid/view/View;
    .restart local v1    # "vAudioDriverConfig":Landroid/view/View;
    :cond_15f
    move-object/from16 v17, v1

    .end local v1    # "vAudioDriverConfig":Landroid/view/View;
    .restart local v17    # "vAudioDriverConfig":Landroid/view/View;
    sget-object v1, Lcom/winlator/widget/FrameRating$Mode;->DISABLED:Lcom/winlator/widget/FrameRating$Mode;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    :goto_167
    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 159
    const v1, 0x7f0900d7

    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    .line 160
    .local v1, "sStartupSelection":Landroid/widget/Spinner;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v20

    move-object/from16 v21, v0

    .end local v0    # "sHUDMode":Landroid/widget/Spinner;
    .local v21, "sHUDMode":Landroid/widget/Spinner;
    if-eqz v20, :cond_182

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getStartupSelection()B

    move-result v0

    goto :goto_183

    :cond_182
    const/4 v0, -0x1

    .line 161
    .local v0, "oldStartupSelection":B
    :goto_183
    move-object/from16 v22, v2

    const/4 v2, -0x1

    .end local v2    # "sAudioDriver":Landroid/widget/Spinner;
    .local v22, "sAudioDriver":Landroid/widget/Spinner;
    if-eq v0, v2, :cond_18a

    move v2, v0

    goto :goto_18b

    :cond_18a
    const/4 v2, 0x1

    :goto_18b
    invoke-virtual {v1, v2}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 163
    const v2, 0x7f0900dd

    invoke-virtual {v10, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    .line 164
    .local v2, "sWinVersion":Landroid/widget/Spinner;
    move/from16 v23, v0

    const/16 v20, -0x1

    .end local v0    # "oldStartupSelection":B
    .local v23, "oldStartupSelection":B
    invoke-static/range {v20 .. v20}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 166
    const v0, 0x7f0900b3

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 167
    .local v0, "sBox64Preset":Landroid/widget/Spinner;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v20

    if-eqz v20, :cond_1bc

    move-object/from16 v20, v1

    .end local v1    # "sStartupSelection":Landroid/widget/Spinner;
    .local v20, "sStartupSelection":Landroid/widget/Spinner;
    iget-object v1, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v1}, Lcom/winlator/container/Container;->getBox64Preset()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v24, v3

    goto :goto_1c8

    .end local v20    # "sStartupSelection":Landroid/widget/Spinner;
    .restart local v1    # "sStartupSelection":Landroid/widget/Spinner;
    :cond_1bc
    move-object/from16 v20, v1

    .end local v1    # "sStartupSelection":Landroid/widget/Spinner;
    .restart local v20    # "sStartupSelection":Landroid/widget/Spinner;
    const-string v1, "box64_preset"

    move-object/from16 v24, v3

    .end local v3    # "graphicsDriverPicker":Lcom/winlator/container/GraphicsDriverPicker;
    .local v24, "graphicsDriverPicker":Lcom/winlator/container/GraphicsDriverPicker;
    const-string v3, "PERFORMANCE"

    invoke-interface {v13, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1c8
    invoke-static {v0, v1}, Lcom/winlator/box64/Box64PresetManager;->loadSpinner(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 169
    const v1, 0x7f090049

    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/winlator/widget/CPUListView;

    .line 170
    .local v3, "cpuListView":Lcom/winlator/widget/CPUListView;
    const v1, 0x7f09004a

    invoke-virtual {v10, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/winlator/widget/CPUListView;

    .line 172
    .local v1, "cpuListViewWoW64":Lcom/winlator/widget/CPUListView;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v25

    if-eqz v25, :cond_1f0

    move-object/from16 v25, v0

    .end local v0    # "sBox64Preset":Landroid/widget/Spinner;
    .local v25, "sBox64Preset":Landroid/widget/Spinner;
    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    move-object/from16 v26, v4

    const/4 v4, 0x1

    .end local v4    # "selectedGraphicsDriver":Ljava/lang/String;
    .local v26, "selectedGraphicsDriver":Ljava/lang/String;
    invoke-virtual {v0, v4}, Lcom/winlator/container/Container;->getCPUList(Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_1f8

    .end local v25    # "sBox64Preset":Landroid/widget/Spinner;
    .end local v26    # "selectedGraphicsDriver":Ljava/lang/String;
    .restart local v0    # "sBox64Preset":Landroid/widget/Spinner;
    .restart local v4    # "selectedGraphicsDriver":Ljava/lang/String;
    :cond_1f0
    move-object/from16 v25, v0

    move-object/from16 v26, v4

    .end local v0    # "sBox64Preset":Landroid/widget/Spinner;
    .end local v4    # "selectedGraphicsDriver":Ljava/lang/String;
    .restart local v25    # "sBox64Preset":Landroid/widget/Spinner;
    .restart local v26    # "selectedGraphicsDriver":Ljava/lang/String;
    invoke-static {}, Lcom/winlator/container/Container;->getFallbackCPUList()Ljava/lang/String;

    move-result-object v0

    :goto_1f8
    invoke-virtual {v3, v0}, Lcom/winlator/widget/CPUListView;->setCheckedCPUList(Ljava/lang/String;)V

    .line 173
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_209

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/winlator/container/Container;->getCPUListWoW64(Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_20d

    :cond_209
    invoke-static {}, Lcom/winlator/container/Container;->getFallbackCPUList()Ljava/lang/String;

    move-result-object v0

    :goto_20d
    invoke-virtual {v1, v0}, Lcom/winlator/widget/CPUListView;->setCheckedCPUList(Ljava/lang/String;)V

    .line 175
    invoke-direct {v15, v10}, Lcom/winlator/ContainerDetailFragment;->createWineConfigurationTab(Landroid/view/View;)V

    .line 176
    invoke-direct {v15, v10}, Lcom/winlator/ContainerDetailFragment;->createEnvVarsTab(Landroid/view/View;)Lcom/winlator/widget/EnvVarsView;

    move-result-object v27

    .line 177
    .local v27, "envVarsView":Lcom/winlator/widget/EnvVarsView;
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_224

    iget-object v0, v15, Lcom/winlator/ContainerDetailFragment;->container:Lcom/winlator/container/Container;

    invoke-virtual {v0}, Lcom/winlator/container/Container;->getWinComponents()Ljava/lang/String;

    move-result-object v0

    goto :goto_226

    :cond_224
    const-string v0, "direct3d=1,directsound=1,directmusic=1,directshow=0,directplay=0,xaudio=1,vcrun2005=0,vcrun2010=1,wmdecoder=1"

    :goto_226
    invoke-static {v10, v0}, Lcom/winlator/ContainerDetailFragment;->createWinComponentsTab(Landroid/view/View;Ljava/lang/String;)V

    .line 178
    invoke-direct {v15, v10}, Lcom/winlator/ContainerDetailFragment;->createDrivesTab(Landroid/view/View;)V

    .line 180
    new-instance v0, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, v15, v2}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda3;-><init>(Lcom/winlator/ContainerDetailFragment;Landroid/widget/Spinner;)V

    const v4, 0x7f090086

    move-object/from16 v29, v1

    .end local v1    # "cpuListViewWoW64":Lcom/winlator/widget/CPUListView;
    .local v29, "cpuListViewWoW64":Lcom/winlator/widget/CPUListView;
    const v1, 0x7f090085

    move-object/from16 v30, v2

    .end local v2    # "sWinVersion":Landroid/widget/Spinner;
    .local v30, "sWinVersion":Landroid/widget/Spinner;
    const v2, 0x7f090084

    move-object/from16 v31, v3

    move-object/from16 v16, v5

    const v3, 0x7f090083

    const v5, 0x7f090082

    .end local v3    # "cpuListView":Lcom/winlator/widget/CPUListView;
    .end local v5    # "oldGraphicsDriverConfig":Ljava/lang/String;
    .local v16, "oldGraphicsDriverConfig":Ljava/lang/String;
    .local v31, "cpuListView":Lcom/winlator/widget/CPUListView;
    filled-new-array {v4, v1, v2, v3, v5}, [I

    move-result-object v1

    const v2, 0x7f0900f8

    invoke-static {v10, v2, v0, v1}, Lcom/winlator/core/AppUtils;->setupTabLayout(Landroid/view/View;ILcom/winlator/core/Callback;[I)V

    .line 184
    const v0, 0x7f09000e

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    new-instance v4, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda4;

    move-object v0, v4

    move-object/from16 v28, v20

    move-object/from16 v20, v17

    .end local v17    # "vAudioDriverConfig":Landroid/view/View;
    .local v20, "vAudioDriverConfig":Landroid/view/View;
    .local v28, "sStartupSelection":Landroid/widget/Spinner;
    move-object/from16 v1, p0

    move-object v2, v9

    move-object v3, v10

    move-object/from16 v32, v4

    move-object/from16 v4, v27

    move-object/from16 v34, v5

    move-object/from16 v33, v16

    .end local v16    # "oldGraphicsDriverConfig":Ljava/lang/String;
    .local v33, "oldGraphicsDriverConfig":Ljava/lang/String;
    move-object/from16 v5, v24

    move-object/from16 v35, v7

    .end local v7    # "sWineVersion":Landroid/widget/Spinner;
    .local v35, "sWineVersion":Landroid/widget/Spinner;
    move-object/from16 v7, v20

    move-object/from16 v36, v8

    .end local v8    # "wineInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/core/WineInfo;>;"
    .local v36, "wineInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/core/WineInfo;>;"
    move-object/from16 v8, v22

    move-object/from16 v37, v9

    .end local v9    # "etName":Landroid/widget/EditText;
    .local v37, "etName":Landroid/widget/EditText;
    move-object/from16 v9, v21

    move-object/from16 v38, v10

    .end local v10    # "view":Landroid/view/View;
    .local v38, "view":Landroid/view/View;
    move-object/from16 v10, v31

    move-object/from16 v11, v29

    move-object/from16 v12, v28

    move-object/from16 v39, v13

    .end local v13    # "preferences":Landroid/content/SharedPreferences;
    .local v39, "preferences":Landroid/content/SharedPreferences;
    move-object/from16 v13, v25

    move-object/from16 v40, v14

    .end local v14    # "context":Landroid/content/Context;
    .local v40, "context":Landroid/content/Context;
    move-object/from16 v14, v33

    move-object/from16 v15, v40

    move-object/from16 v16, v36

    move-object/from16 v17, v35

    invoke-direct/range {v0 .. v17}, Lcom/winlator/ContainerDetailFragment$$ExternalSyntheticLambda4;-><init>(Lcom/winlator/ContainerDetailFragment;Landroid/widget/EditText;Landroid/view/View;Lcom/winlator/widget/EnvVarsView;Lcom/winlator/container/GraphicsDriverPicker;Lcom/winlator/container/DXWrapperPicker;Landroid/view/View;Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/widget/CPUListView;Lcom/winlator/widget/CPUListView;Landroid/widget/Spinner;Landroid/widget/Spinner;Ljava/lang/String;Landroid/content/Context;Ljava/util/ArrayList;Landroid/widget/Spinner;)V

    move-object/from16 v1, v32

    move-object/from16 v0, v34

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    return-object v38
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "view"    # Landroid/view/View;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 109
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 110
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {p0}, Lcom/winlator/ContainerDetailFragment;->isEditMode()Z

    move-result v1

    if-eqz v1, :cond_17

    const v1, 0x7f100095

    goto :goto_1a

    :cond_17
    const v1, 0x7f10012c

    :goto_1a
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    .line 111
    return-void
.end method
