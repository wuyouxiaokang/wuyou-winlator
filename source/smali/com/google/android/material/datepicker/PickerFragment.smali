.class abstract Lcom/google/android/material/datepicker/PickerFragment;
.super Landroidx/fragment/app/Fragment;
.source "PickerFragment.java"


# instance fields
.field protected final onSelectionChangedListeners:Ljava/util/LinkedHashSet;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 21
    .local p0, "this":Lcom/google/android/material/datepicker/PickerFragment;, "Lcom/google/android/material/datepicker/PickerFragment<TS;>;"
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 23
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/material/datepicker/PickerFragment;->onSelectionChangedListeners:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method addOnSelectionChangedListener(Lcom/google/android/material/datepicker/OnSelectionChangedListener;)Z
    .registers 3

    .line 30
    .local p0, "this":Lcom/google/android/material/datepicker/PickerFragment;, "Lcom/google/android/material/datepicker/PickerFragment<TS;>;"
    .local p1, "listener":Lcom/google/android/material/datepicker/OnSelectionChangedListener;, "Lcom/google/android/material/datepicker/OnSelectionChangedListener<TS;>;"
    iget-object v0, p0, Lcom/google/android/material/datepicker/PickerFragment;->onSelectionChangedListeners:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method clearOnSelectionChangedListeners()V
    .registers 2

    .line 40
    .local p0, "this":Lcom/google/android/material/datepicker/PickerFragment;, "Lcom/google/android/material/datepicker/PickerFragment<TS;>;"
    iget-object v0, p0, Lcom/google/android/material/datepicker/PickerFragment;->onSelectionChangedListeners:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->clear()V

    .line 41
    return-void
.end method
