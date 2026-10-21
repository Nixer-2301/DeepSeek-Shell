.class public abstract Lpg;
.super Ljava/io/IOException;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final c:Ljava/security/GeneralSecurityException;


# direct methods
.method public constructor <init>(Ljava/security/GeneralSecurityException;)V
    .locals 1

    .line 1
    const-string v0, "Error finalising cipher"

    .line 2
    .line 3
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lpg;->c:Ljava/security/GeneralSecurityException;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final getCause()Ljava/lang/Throwable;
    .locals 0

    .line 1
    iget-object p0, p0, Lpg;->c:Ljava/security/GeneralSecurityException;

    .line 2
    .line 3
    return-object p0
.end method
