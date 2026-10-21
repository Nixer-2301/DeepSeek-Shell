.class public abstract Ltv1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lhv;

.field public static final b:Lhv;

.field public static final c:Lhv;

.field public static final d:[Lhv;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1
    new-instance v0, Lhv;

    .line 2
    .line 3
    const/4 v5, 0x1

    .line 4
    const/4 v2, -0x1

    .line 5
    const-string v1, "commit_to_configuration_v2_api"

    .line 6
    .line 7
    const-wide/16 v3, 0x1

    .line 8
    .line 9
    invoke-direct/range {v0 .. v5}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 10
    .line 11
    .line 12
    sput-object v0, Ltv1;->a:Lhv;

    .line 13
    .line 14
    new-instance v1, Lhv;

    .line 15
    .line 16
    const/4 v6, 0x1

    .line 17
    const/4 v3, -0x1

    .line 18
    const-string v2, "get_serving_version_api"

    .line 19
    .line 20
    const-wide/16 v4, 0x1

    .line 21
    .line 22
    invoke-direct/range {v1 .. v6}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 23
    .line 24
    .line 25
    new-instance v2, Lhv;

    .line 26
    .line 27
    const/4 v7, 0x1

    .line 28
    const/4 v4, -0x1

    .line 29
    const-string v3, "get_experiment_tokens_api"

    .line 30
    .line 31
    const-wide/16 v5, 0x1

    .line 32
    .line 33
    invoke-direct/range {v2 .. v7}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 34
    .line 35
    .line 36
    new-instance v3, Lhv;

    .line 37
    .line 38
    const/4 v8, 0x1

    .line 39
    const/4 v5, -0x1

    .line 40
    const-string v4, "register_flag_update_listener_api"

    .line 41
    .line 42
    const-wide/16 v6, 0x2

    .line 43
    .line 44
    invoke-direct/range {v3 .. v8}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 45
    .line 46
    .line 47
    sput-object v3, Ltv1;->b:Lhv;

    .line 48
    .line 49
    new-instance v4, Lhv;

    .line 50
    .line 51
    const/4 v9, 0x1

    .line 52
    const/4 v6, -0x1

    .line 53
    const-string v5, "sync_after_api"

    .line 54
    .line 55
    const-wide/16 v7, 0x1

    .line 56
    .line 57
    invoke-direct/range {v4 .. v9}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 58
    .line 59
    .line 60
    new-instance v5, Lhv;

    .line 61
    .line 62
    const/4 v10, 0x1

    .line 63
    const/4 v7, -0x1

    .line 64
    const-string v6, "sync_after_for_application_api"

    .line 65
    .line 66
    const-wide/16 v8, 0x1

    .line 67
    .line 68
    invoke-direct/range {v5 .. v10}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 69
    .line 70
    .line 71
    new-instance v6, Lhv;

    .line 72
    .line 73
    const/4 v11, 0x1

    .line 74
    const/4 v8, -0x1

    .line 75
    const-string v7, "set_app_wide_properties_api"

    .line 76
    .line 77
    const-wide/16 v9, 0x1

    .line 78
    .line 79
    invoke-direct/range {v6 .. v11}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 80
    .line 81
    .line 82
    new-instance v7, Lhv;

    .line 83
    .line 84
    const/4 v12, 0x1

    .line 85
    const/4 v9, -0x1

    .line 86
    const-string v8, "set_runtime_properties_api"

    .line 87
    .line 88
    const-wide/16 v10, 0x1

    .line 89
    .line 90
    invoke-direct/range {v7 .. v12}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 91
    .line 92
    .line 93
    new-instance v8, Lhv;

    .line 94
    .line 95
    const/4 v13, 0x1

    .line 96
    const/4 v10, -0x1

    .line 97
    const-string v9, "get_storage_info_api"

    .line 98
    .line 99
    const-wide/16 v11, 0x1

    .line 100
    .line 101
    invoke-direct/range {v8 .. v13}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 102
    .line 103
    .line 104
    sput-object v8, Ltv1;->c:Lhv;

    .line 105
    .line 106
    new-instance v9, Lhv;

    .line 107
    .line 108
    const/4 v14, 0x0

    .line 109
    const/4 v11, -0x1

    .line 110
    const-string v10, "get_registered_packages_api"

    .line 111
    .line 112
    const-wide/16 v12, 0x1

    .line 113
    .line 114
    invoke-direct/range {v9 .. v14}, Lhv;-><init>(Ljava/lang/String;IJZ)V

    .line 115
    .line 116
    .line 117
    filled-new-array/range {v0 .. v9}, [Lhv;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    sput-object v0, Ltv1;->d:[Lhv;

    .line 122
    .line 123
    return-void
.end method
