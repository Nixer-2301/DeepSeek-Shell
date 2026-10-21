.class public abstract Lpv1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lhv;

.field public static final b:Lhv;

.field public static final c:Lhv;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 1
    new-instance v0, Lhv;

    .line 2
    .line 3
    const/4 v5, 0x1

    .line 4
    const/4 v2, -0x1

    .line 5
    const-string v1, "is_user_verifying_platform_authenticator_available"

    .line 6
    .line 7
    const-wide/16 v3, 0x1

    .line 8
    .line 9
    invoke-direct/range {v0 .. v5}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 10
    .line 11
    .line 12
    sput-object v0, Lpv1;->a:Lhv;

    .line 13
    .line 14
    new-instance v1, Lhv;

    .line 15
    .line 16
    const/4 v6, 0x1

    .line 17
    const/4 v3, -0x1

    .line 18
    const-string v2, "privileged_api_list_credentials"

    .line 19
    .line 20
    const-wide/16 v4, 0x2

    .line 21
    .line 22
    invoke-direct/range {v1 .. v6}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 23
    .line 24
    .line 25
    sput-object v1, Lpv1;->b:Lhv;

    .line 26
    .line 27
    new-instance v2, Lhv;

    .line 28
    .line 29
    const/4 v7, 0x1

    .line 30
    const/4 v4, -0x1

    .line 31
    const-string v3, "get_browser_hybrid_client_sign_pending_intent"

    .line 32
    .line 33
    const-wide/16 v5, 0x1

    .line 34
    .line 35
    invoke-direct/range {v2 .. v7}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 36
    .line 37
    .line 38
    sput-object v2, Lpv1;->c:Lhv;

    .line 39
    .line 40
    return-void
.end method
