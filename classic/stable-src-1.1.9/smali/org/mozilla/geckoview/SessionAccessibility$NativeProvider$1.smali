.class Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->sendEventNative(IIILorg/mozilla/gecko/util/GeckoBundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

.field final synthetic val$className:I

.field final synthetic val$eventData:Lorg/mozilla/gecko/util/GeckoBundle;

.field final synthetic val$eventType:I

.field final synthetic val$sourceId:I


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;IIILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->this$1:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 2
    .line 3
    iput p2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventType:I

    .line 4
    .line 5
    iput p3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$sourceId:I

    .line 6
    .line 7
    iput p4, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$className:I

    .line 8
    .line 9
    iput-object p5, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventData:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->this$1:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 4
    .line 5
    iget v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventType:I

    .line 6
    .line 7
    iget v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$sourceId:I

    .line 8
    .line 9
    iget v3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$className:I

    .line 10
    .line 11
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventData:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    invoke-virtual {v0, v1, v2, v3, p0}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
