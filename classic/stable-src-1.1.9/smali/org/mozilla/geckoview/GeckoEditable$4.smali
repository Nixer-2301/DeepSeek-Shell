.class Lorg/mozilla/geckoview/GeckoEditable$4;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$child:Lorg/mozilla/gecko/IGeckoEditableChild;

.field final synthetic val$type:I


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$child:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 4
    .line 5
    iput p3, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$type:I

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$child:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 4
    .line 5
    iget p0, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$type:I

    .line 6
    .line 7
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/geckoview/GeckoEditable;->icNotifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
