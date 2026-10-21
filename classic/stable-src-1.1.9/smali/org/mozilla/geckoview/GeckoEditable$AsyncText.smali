.class final Lorg/mozilla/geckoview/GeckoEditable$AsyncText;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoEditable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AsyncText"
.end annotation


# instance fields
.field private mCurrentNewEnd:I

.field private mCurrentOldEnd:I

.field private mCurrentSelectionChanged:Z

.field private mCurrentStart:I

.field private final mCurrentText:Landroid/text/SpannableStringBuilder;

.field private mShadowNewEnd:I

.field private mShadowOldEnd:I

.field private mShadowStart:I

.field private final mShadowText:Landroid/text/SpannableStringBuilder;

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance p1, Landroid/text/SpannableStringBuilder;

    .line 7
    .line 8
    invoke-direct {p1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 12
    .line 13
    const p1, 0x7fffffff

    .line 14
    .line 15
    .line 16
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 17
    .line 18
    new-instance v0, Landroid/text/SpannableStringBuilder;

    .line 19
    .line 20
    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 24
    .line 25
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    .line 26
    .line 27
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;-><init>(Lorg/mozilla/geckoview/GeckoEditable;)V

    return-void
.end method

.method private addCurrentChangeLocked(III)V
    .locals 2

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 2
    .line 3
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 8
    .line 9
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 10
    .line 11
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 12
    .line 13
    sub-int v0, p2, v0

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    add-int/2addr v0, p1

    .line 21
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 22
    .line 23
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 24
    .line 25
    sub-int/2addr p1, p2

    .line 26
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    add-int/2addr p1, p3

    .line 31
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 32
    .line 33
    return-void
.end method

.method private addShadowChange(III)V
    .locals 2

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    .line 2
    .line 3
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    .line 8
    .line 9
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    .line 10
    .line 11
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    .line 12
    .line 13
    sub-int v0, p2, v0

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    add-int/2addr v0, p1

    .line 21
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    .line 22
    .line 23
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    .line 24
    .line 25
    sub-int/2addr p1, p2

    .line 26
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    add-int/2addr p1, p3

    .line 31
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    .line 32
    .line 33
    return-void
.end method

.method private isDiscardingComposition()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->Q(Landroid/text/Spanned;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 12
    .line 13
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoEditable;->Q(Landroid/text/Spanned;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    xor-int/lit8 p0, p0, 0x1

    .line 18
    .line 19
    return p0
.end method


# virtual methods
.method public declared-synchronized currentRemoveSpan(Ljava/lang/Object;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 3
    .line 4
    if-nez p1, :cond_0

    .line 5
    .line 6
    :try_start_0
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clearSpans()V

    .line 7
    .line 8
    .line 9
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    const/4 v1, 0x0

    .line 22
    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    .line 24
    .line 25
    monitor-exit p0

    .line 26
    return-void

    .line 27
    :catchall_0
    move-exception p1

    .line 28
    goto :goto_1

    .line 29
    :cond_0
    :try_start_1
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 34
    .line 35
    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-ltz v0, :cond_2

    .line 40
    .line 41
    if-gez v1, :cond_1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 45
    .line 46
    invoke-virtual {v2, p1}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    invoke-direct {p0, v0, v1, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    .line 51
    .line 52
    monitor-exit p0

    .line 53
    return-void

    .line 54
    :cond_2
    :goto_0
    monitor-exit p0

    .line 55
    return-void

    .line 56
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 57
    throw p1
.end method

.method public declared-synchronized currentReplace(IILjava/lang/CharSequence;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 3
    .line 4
    invoke-virtual {v0, p1, p2, p3}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 5
    .line 6
    .line 7
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    .line 8
    .line 9
    .line 10
    move-result p3

    .line 11
    add-int/2addr p3, p1

    .line 12
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    .line 15
    monitor-exit p0

    .line 16
    return-void

    .line 17
    :catchall_0
    move-exception p1

    .line 18
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    throw p1
.end method

.method public declared-synchronized currentSetSelection(II)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 3
    .line 4
    invoke-static {v0, p1, p2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 5
    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-void

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw p1
.end method

.method public declared-synchronized currentSetSpan(Ljava/lang/Object;III)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 3
    .line 4
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p2, p3, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-void

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw p1
.end method

.method public getCurrentText()Landroid/text/Spanned;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 2
    .line 3
    return-object p0
.end method

.method public getShadowText()Landroid/text/Spanned;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 2
    .line 3
    return-object p0
.end method

.method public shadowRemoveSpan(Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clearSpans()V

    .line 6
    .line 7
    .line 8
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    const/4 v1, 0x0

    .line 21
    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_0
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 30
    .line 31
    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-ltz v0, :cond_2

    .line 36
    .line 37
    if-gez v1, :cond_1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 41
    .line 42
    invoke-virtual {v2, p1}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    invoke-direct {p0, v0, v1, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 46
    .line 47
    .line 48
    :cond_2
    :goto_0
    return-void
.end method

.method public shadowReplace(IILjava/lang/CharSequence;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2, p3}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 4
    .line 5
    .line 6
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    .line 7
    .line 8
    .line 9
    move-result p3

    .line 10
    add-int/2addr p3, p1

    .line 11
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public shadowSetSpan(Ljava/lang/Object;III)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, p2, p3, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public declared-synchronized syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    .locals 9

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 3
    .line 4
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    if-le v0, v1, :cond_2

    .line 8
    .line 9
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    .line 10
    .line 11
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    .line 12
    .line 13
    if-le v0, v1, :cond_2

    .line 14
    .line 15
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    monitor-exit p0

    .line 20
    return-void

    .line 21
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 22
    .line 23
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 28
    .line 29
    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 34
    .line 35
    invoke-static {v3, v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 36
    .line 37
    .line 38
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z

    .line 39
    .line 40
    if-eqz p1, :cond_1

    .line 41
    .line 42
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onSelectionChange()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :catchall_0
    move-exception v0

    .line 47
    move-object p1, v0

    .line 48
    goto/16 :goto_4

    .line 49
    .line 50
    :cond_1
    :goto_0
    monitor-exit p0

    .line 51
    return-void

    .line 52
    :cond_2
    :try_start_2
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->isDiscardingComposition()Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_3

    .line 57
    .line 58
    if-eqz p1, :cond_3

    .line 59
    .line 60
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onDiscardComposition()V

    .line 61
    .line 62
    .line 63
    :cond_3
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    .line 64
    .line 65
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 66
    .line 67
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    .line 68
    .line 69
    .line 70
    move-result v4

    .line 71
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    .line 72
    .line 73
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 74
    .line 75
    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    .line 76
    .line 77
    sub-int/2addr v1, v3

    .line 78
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    .line 79
    .line 80
    .line 81
    move-result v1

    .line 82
    add-int v5, v0, v1

    .line 83
    .line 84
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 85
    .line 86
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    .line 87
    .line 88
    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 89
    .line 90
    sub-int/2addr v1, v3

    .line 91
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    .line 92
    .line 93
    .line 94
    move-result v1

    .line 95
    add-int v8, v0, v1

    .line 96
    .line 97
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 98
    .line 99
    const-class v1, Ljava/lang/Object;

    .line 100
    .line 101
    invoke-virtual {v0, v4, v5, v1}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    array-length v1, v0

    .line 106
    move v3, v2

    .line 107
    :goto_1
    if-ge v3, v1, :cond_4

    .line 108
    .line 109
    aget-object v6, v0, v3

    .line 110
    .line 111
    iget-object v7, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 112
    .line 113
    invoke-virtual {v7, v6}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    add-int/lit8 v3, v3, 0x1

    .line 117
    .line 118
    goto :goto_1

    .line 119
    :cond_4
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 120
    .line 121
    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 122
    .line 123
    move v7, v4

    .line 124
    invoke-virtual/range {v3 .. v8}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Landroid/text/SpannableStringBuilder;

    .line 125
    .line 126
    .line 127
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 128
    .line 129
    add-int/lit8 v4, v4, -0x1

    .line 130
    .line 131
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    .line 132
    .line 133
    .line 134
    move-result v1

    .line 135
    add-int/lit8 v8, v8, 0x1

    .line 136
    .line 137
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 138
    .line 139
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    .line 144
    .line 145
    .line 146
    move-result v3

    .line 147
    const-class v4, Ljava/lang/Object;

    .line 148
    .line 149
    invoke-virtual {v0, v1, v3, v4}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    array-length v1, v0

    .line 154
    move v3, v2

    .line 155
    :goto_2
    if-ge v3, v1, :cond_7

    .line 156
    .line 157
    aget-object v4, v0, v3

    .line 158
    .line 159
    sget-object v5, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    .line 160
    .line 161
    if-eq v4, v5, :cond_6

    .line 162
    .line 163
    sget-object v5, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    .line 164
    .line 165
    if-ne v4, v5, :cond_5

    .line 166
    .line 167
    goto :goto_3

    .line 168
    :cond_5
    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 169
    .line 170
    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 171
    .line 172
    invoke-virtual {v6, v4}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    .line 173
    .line 174
    .line 175
    move-result v6

    .line 176
    iget-object v7, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 177
    .line 178
    invoke-virtual {v7, v4}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    .line 179
    .line 180
    .line 181
    move-result v7

    .line 182
    iget-object v8, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 183
    .line 184
    invoke-virtual {v8, v4}, Landroid/text/SpannableStringBuilder;->getSpanFlags(Ljava/lang/Object;)I

    .line 185
    .line 186
    .line 187
    move-result v8

    .line 188
    invoke-virtual {v5, v4, v6, v7, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 189
    .line 190
    .line 191
    :cond_6
    :goto_3
    add-int/lit8 v3, v3, 0x1

    .line 192
    .line 193
    goto :goto_2

    .line 194
    :cond_7
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 195
    .line 196
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 197
    .line 198
    .line 199
    move-result v0

    .line 200
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 201
    .line 202
    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 203
    .line 204
    .line 205
    move-result v1

    .line 206
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 207
    .line 208
    invoke-static {v3, v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 209
    .line 210
    .line 211
    if-eqz p1, :cond_9

    .line 212
    .line 213
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onTextChange()V

    .line 214
    .line 215
    .line 216
    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z

    .line 217
    .line 218
    if-nez v3, :cond_8

    .line 219
    .line 220
    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 221
    .line 222
    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 223
    .line 224
    if-eq v3, v4, :cond_9

    .line 225
    .line 226
    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 227
    .line 228
    if-ge v0, v3, :cond_8

    .line 229
    .line 230
    if-lt v1, v3, :cond_9

    .line 231
    .line 232
    :cond_8
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onSelectionChange()V

    .line 233
    .line 234
    .line 235
    :cond_9
    const p1, 0x7fffffff

    .line 236
    .line 237
    .line 238
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    .line 239
    .line 240
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 241
    .line 242
    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    .line 243
    .line 244
    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 245
    .line 246
    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    .line 247
    .line 248
    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 249
    .line 250
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 251
    .line 252
    monitor-exit p0

    .line 253
    return-void

    .line 254
    :goto_4
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 255
    throw p1
.end method
