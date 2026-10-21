.class public interface abstract Lorg/mozilla/gecko/IGeckoEditableParent;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
.end method

.method public abstract notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
.end method

.method public abstract onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
.end method

.method public abstract onSelectionChange(Landroid/os/IBinder;IIZ)V
.end method

.method public abstract onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V
.end method

.method public abstract setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V
.end method

.method public abstract updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
.end method
