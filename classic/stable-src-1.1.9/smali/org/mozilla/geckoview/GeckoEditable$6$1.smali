.class Lorg/mozilla/geckoview/GeckoEditable$6$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/mozilla/geckoview/GeckoEditable$6;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable$6;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 4
    .line 5
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->i(Lorg/mozilla/geckoview/GeckoEditable;)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    .line 10
    .line 11
    iget v2, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    const/4 v4, 0x1

    .line 15
    if-ne v2, v4, :cond_0

    .line 16
    .line 17
    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 18
    .line 19
    iget-object v2, v2, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 20
    .line 21
    if-nez v2, :cond_0

    .line 22
    .line 23
    move v0, v3

    .line 24
    :cond_0
    if-eqz v0, :cond_1

    .line 25
    .line 26
    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 27
    .line 28
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoEditable;->M(Lorg/mozilla/geckoview/GeckoEditable;)Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-eqz v1, :cond_1

    .line 33
    .line 34
    return-void

    .line 35
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    .line 36
    .line 37
    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 38
    .line 39
    invoke-static {v1, v4}, Lorg/mozilla/geckoview/GeckoEditable;->P(Lorg/mozilla/geckoview/GeckoEditable;Z)V

    .line 40
    .line 41
    .line 42
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    .line 43
    .line 44
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    .line 45
    .line 46
    if-ne v1, v4, :cond_2

    .line 47
    .line 48
    if-nez v0, :cond_2

    .line 49
    .line 50
    move v3, v4

    .line 51
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 52
    .line 53
    invoke-virtual {p0, v3, v0}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 54
    .line 55
    .line 56
    return-void
.end method
