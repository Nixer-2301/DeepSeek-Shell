.class Lorg/mozilla/geckoview/GeckoEditable$8;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->onSelectionChange(Landroid/os/IBinder;IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$8;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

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
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$8;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
