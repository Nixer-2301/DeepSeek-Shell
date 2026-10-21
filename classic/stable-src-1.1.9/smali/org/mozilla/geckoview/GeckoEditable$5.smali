.class Lorg/mozilla/geckoview/GeckoEditable$5;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$actionHint:Ljava/lang/String;

.field final synthetic val$autocapitalize:Ljava/lang/String;

.field final synthetic val$autocorrect:Z

.field final synthetic val$flags:I

.field final synthetic val$modeHint:Ljava/lang/String;

.field final synthetic val$state:I

.field final synthetic val$typeHint:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iput p2, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$state:I

    .line 4
    .line 5
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$typeHint:Ljava/lang/String;

    .line 6
    .line 7
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$modeHint:Ljava/lang/String;

    .line 8
    .line 9
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$actionHint:Ljava/lang/String;

    .line 10
    .line 11
    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$autocapitalize:Ljava/lang/String;

    .line 12
    .line 13
    iput-boolean p7, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$autocorrect:Z

    .line 14
    .line 15
    iput p8, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$flags:I

    .line 16
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$state:I

    .line 4
    .line 5
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$typeHint:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$modeHint:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$actionHint:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$autocapitalize:Ljava/lang/String;

    .line 12
    .line 13
    iget-boolean v6, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$autocorrect:Z

    .line 14
    .line 15
    iget v7, p0, Lorg/mozilla/geckoview/GeckoEditable$5;->val$flags:I

    .line 16
    .line 17
    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/geckoview/GeckoEditable;->icNotifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
