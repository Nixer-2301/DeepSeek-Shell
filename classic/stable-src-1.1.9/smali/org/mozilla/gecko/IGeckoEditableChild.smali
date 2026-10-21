.class public interface abstract Lorg/mozilla/gecko/IGeckoEditableChild;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract onImeAddCompositionRange(IIIIIZIII)V
.end method

.method public abstract onImeInsertImage([BLjava/lang/String;)V
.end method

.method public abstract onImeReplaceText(IILjava/lang/String;)V
.end method

.method public abstract onImeRequestCommit()V
.end method

.method public abstract onImeRequestCursorUpdates(I)V
.end method

.method public abstract onImeSynchronize()V
.end method

.method public abstract onImeUpdateComposition(III)V
.end method

.method public abstract onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V
.end method

.method public abstract transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
.end method
