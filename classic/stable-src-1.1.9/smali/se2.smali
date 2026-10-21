.class public final Lse2;
.super Lye2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lyd2;


# instance fields
.field public final c:Ljava/io/FileOutputStream;

.field public final j:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/FileOutputStream;Ljava/io/File;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lse2;->c:Ljava/io/FileOutputStream;

    .line 5
    .line 6
    iput-object p2, p0, Lse2;->j:Ljava/io/File;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final zza()Ljava/io/File;
    .locals 0

    .line 1
    iget-object p0, p0, Lse2;->j:Ljava/io/File;

    .line 2
    .line 3
    return-object p0
.end method
