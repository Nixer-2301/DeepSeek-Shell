.class abstract Lcom/tom_roush/pdfbox/pdmodel/font/CMapManager;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/CMapManager;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 7
    .line 8
    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/tom_roush/fontbox/cmap/CMap;
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/CMapManager;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    check-cast v1, Lcom/tom_roush/fontbox/cmap/CMap;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    return-object v1

    .line 12
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/cmap/CMapParser;

    .line 13
    .line 14
    invoke-direct {v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;-><init>()V

    .line 15
    .line 16
    .line 17
    :try_start_0
    invoke-virtual {v1, p0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->d(Ljava/lang/String;)Ljava/io/BufferedInputStream;

    .line 18
    .line 19
    .line 20
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 21
    const/4 v2, 0x0

    .line 22
    :try_start_1
    iput-boolean v2, v1, Lcom/tom_roush/fontbox/cmap/CMapParser;->b:Z

    .line 23
    .line 24
    invoke-virtual {v1, p0}, Lcom/tom_roush/fontbox/cmap/CMapParser;->h(Ljava/io/FilterInputStream;)Lcom/tom_roush/fontbox/cmap/CMap;

    .line 25
    .line 26
    .line 27
    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 28
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 29
    .line 30
    .line 31
    iget-object p0, v1, Lcom/tom_roush/fontbox/cmap/CMap;->b:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    return-object v1

    .line 37
    :catchall_0
    move-exception v0

    .line 38
    goto :goto_0

    .line 39
    :catchall_1
    move-exception v0

    .line 40
    const/4 p0, 0x0

    .line 41
    :goto_0
    if-eqz p0, :cond_1

    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 44
    .line 45
    .line 46
    :cond_1
    throw v0
.end method
