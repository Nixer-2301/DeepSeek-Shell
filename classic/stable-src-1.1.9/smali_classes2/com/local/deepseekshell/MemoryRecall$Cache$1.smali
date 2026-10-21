.class Lcom/local/deepseekshell/MemoryRecall$Cache$1;
.super Ljava/util/LinkedHashMap;
.source "MemoryRecall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemoryRecall$Cache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "[F>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/MemoryRecall$Cache;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/MemoryRecall$Cache;IFZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lcom/local/deepseekshell/MemoryRecall$Cache$1;->this$0:Lcom/local/deepseekshell/MemoryRecall$Cache;

    invoke-direct {p0, p2, p3, p4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "[F>;)Z"
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryRecall$Cache$1;->size()I

    move-result p1

    const/16 v0, 0x100

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
