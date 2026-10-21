.class Lorg/mozilla/geckoview/GeckoResult$2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoResult;->nativeThen(Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoResult;

.field final synthetic val$reject:Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$2;->this$0:Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoResult$2;->val$reject:Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult$2;->val$reject:Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;->i(Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x0

    .line 7
    return-object p0
.end method
