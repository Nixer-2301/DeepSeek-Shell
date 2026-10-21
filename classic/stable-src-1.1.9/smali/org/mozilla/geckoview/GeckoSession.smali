.class public Lorg/mozilla/geckoview/GeckoSession;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;,
        Lorg/mozilla/geckoview/GeckoSession$Compositor;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$State;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;,
        Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Listener;,
        Lorg/mozilla/geckoview/GeckoSession$SessionState;,
        Lorg/mozilla/geckoview/GeckoSession$Window;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;,
        Lorg/mozilla/geckoview/GeckoSession$Loader;,
        Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Owner;,
        Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$VisitFlags;,
        Lorg/mozilla/geckoview/GeckoSession$RestartReason;,
        Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Permission;,
        Lorg/mozilla/geckoview/GeckoSession$TargetWindow;,
        Lorg/mozilla/geckoview/GeckoSession$ClipboardPermissionType;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateHideReason;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateFlag;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateAction;,
        Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;,
        Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderDisplayFlags;,
        Lorg/mozilla/geckoview/GeckoSession$FinderFindFlags;,
        Lorg/mozilla/geckoview/GeckoSession$AppLinkLaunchType;,
        Lorg/mozilla/geckoview/GeckoSession$HeaderFilter;,
        Lorg/mozilla/geckoview/GeckoSession$LoadFlags;,
        Lorg/mozilla/geckoview/GeckoSession$Priority;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;
    }
.end annotation


# static fields
.field public static final APP_LINK_LAUNCH_TYPE_COLD:I = 0x1

.field public static final APP_LINK_LAUNCH_TYPE_HOT:I = 0x3

.field public static final APP_LINK_LAUNCH_TYPE_UNKNOWN:I = 0x0

.field public static final APP_LINK_LAUNCH_TYPE_WARM:I = 0x2

.field static final COMPOSITOR_CONTROLLER_OPEN:I = 0x2

.field private static final DATA_URI_MAX_LENGTH:I = 0x200000

.field private static final DEBUG:Z = false

.field public static final FINDER_DISPLAY_DIM_PAGE:I = 0x2

.field public static final FINDER_DISPLAY_DRAW_LINK_OUTLINE:I = 0x4

.field public static final FINDER_DISPLAY_HIGHLIGHT_ALL:I = 0x1

.field public static final FINDER_FIND_BACKWARDS:I = 0x1

.field public static final FINDER_FIND_FORWARD:I = 0x0

.field public static final FINDER_FIND_LINKS_ONLY:I = 0x8

.field public static final FINDER_FIND_MATCH_CASE:I = 0x2

.field public static final FINDER_FIND_WHOLE_WORD:I = 0x4

.field static final FIRST_PAINT:I = 0x0

.field public static final HEADER_FILTER_CORS_SAFELISTED:I = 0x1

.field public static final HEADER_FILTER_UNRESTRICTED_UNSAFE:I = 0x2

.field static final IS_COMPOSITOR_CONTROLLER_OPEN:I = 0x3

.field static final LAYERS_UPDATED:I = 0x1

.field public static final LOAD_FLAGS_ALLOW_POPUPS:I = 0x8

.field public static final LOAD_FLAGS_BYPASS_CACHE:I = 0x1

.field public static final LOAD_FLAGS_BYPASS_CLASSIFIER:I = 0x10

.field public static final LOAD_FLAGS_BYPASS_LOAD_URI_DELEGATE:I = 0x80

.field public static final LOAD_FLAGS_BYPASS_PROXY:I = 0x2

.field public static final LOAD_FLAGS_EXTERNAL:I = 0x4

.field public static final LOAD_FLAGS_FORCE_ALLOW_DATA_URI:I = 0x20

.field public static final LOAD_FLAGS_NONE:I = 0x0

.field public static final LOAD_FLAGS_REPLACE_HISTORY:I = 0x40

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSession"

.field private static final NOTIFY_MEMORY_PRESSURE_DELAY_MS:I = 0x2710

.field private static final NO_OWNER:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field public static final PRIORITY_DEFAULT:I = 0x0

.field public static final PRIORITY_HIGH:I = 0x1

.field private static final WINDOW_CLOSE:I = 0x0

.field private static final WINDOW_OPEN:I = 0x1

.field private static final WINDOW_TRANSFER_IN:I = 0x3

.field private static final WINDOW_TRANSFER_OUT:I = 0x2


# instance fields
.field handlersCount:I

.field private mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

.field private mAttachedCompositor:Z

.field private mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

.field private mClientHeight:I

.field private mClientTop:I

.field final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mCompositorReady:Z

.field private mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

.field private final mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ContentBlocking$Delegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mController:Lorg/mozilla/geckoview/CompositorController;

.field private mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

.field private mDynamicToolbarMaxHeight:I

.field private final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private final mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ExperimentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mFinder:Lorg/mozilla/geckoview/SessionFinder;

.field private mFixedBottomOffset:I

.field private final mHapticFeedbackController:Ly00;

.field private mHeight:I

.field private final mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mId:Ljava/lang/String;

.field private mKeyboardHeight:I

.field private mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

.field private mLeft:I

.field private final mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

.field private mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

.field private final mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

.field private final mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private final mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field private final mNotifyMemoryPressure:Ljava/lang/Runnable;

.field private mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

.field private mOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field private mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

.field private mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

.field private mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

.field private final mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPromptController:Lorg/mozilla/geckoview/PromptController;

.field private mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

.field private final mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "*>;"
        }
    .end annotation
.end field

.field private mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

.field private mShouldPinOnScreen:Z

.field private mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

.field private mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

.field private final mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

.field private mTop:I

.field private mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

.field private final mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

.field private mViewportLeft:F

.field private mViewportTop:F

.field private mViewportZoom:F

.field private final mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

.field private mWidth:I

.field protected mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 463
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 27

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$1;

    .line 7
    .line 8
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$1;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    .line 12
    .line 13
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    .line 14
    .line 15
    sget-object v2, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 16
    .line 17
    sget-object v3, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 18
    .line 19
    invoke-direct {v0, v2, v3}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lch0;Lch0;)V

    .line 20
    .line 21
    .line 22
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 23
    .line 24
    new-instance v2, Lorg/mozilla/gecko/EventDispatcher;

    .line 25
    .line 26
    invoke-direct {v2, v0}, Lorg/mozilla/gecko/EventDispatcher;-><init>(Lorg/mozilla/gecko/NativeQueue;)V

    .line 27
    .line 28
    .line 29
    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 30
    .line 31
    new-instance v2, Lorg/mozilla/geckoview/SessionTextInput;

    .line 32
    .line 33
    invoke-direct {v2, v1, v0}, Lorg/mozilla/geckoview/SessionTextInput;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    .line 34
    .line 35
    .line 36
    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    .line 37
    .line 38
    new-instance v0, Ly00;

    .line 39
    .line 40
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mHapticFeedbackController:Ly00;

    .line 44
    .line 45
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 46
    .line 47
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 48
    .line 49
    .line 50
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 51
    .line 52
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController;

    .line 53
    .line 54
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 55
    .line 56
    .line 57
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    .line 58
    .line 59
    const/4 v6, 0x0

    .line 60
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 61
    .line 62
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 63
    .line 64
    const/high16 v0, 0x3f800000    # 1.0f

    .line 65
    .line 66
    iput v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 67
    .line 68
    const/4 v7, 0x0

    .line 69
    iput-object v7, v1, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 70
    .line 71
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 72
    .line 73
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 74
    .line 75
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 76
    .line 77
    .line 78
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 79
    .line 80
    new-instance v8, Lorg/mozilla/geckoview/GeckoSession$2;

    .line 81
    .line 82
    const-string v0, "GeckoView:OnVisited"

    .line 83
    .line 84
    const-string v2, "GeckoView:GetVisited"

    .line 85
    .line 86
    const-string v3, "GeckoView:GetHostVisitedSince"

    .line 87
    .line 88
    const-string v9, "GeckoView:StateUpdated"

    .line 89
    .line 90
    filled-new-array {v0, v2, v3, v9}, [Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    const-string v2, "GeckoViewHistory"

    .line 95
    .line 96
    invoke-direct {v8, v1, v2, v1, v0}, Lorg/mozilla/geckoview/GeckoSession$2;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    iput-object v8, v1, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 100
    .line 101
    new-instance v10, Lorg/mozilla/geckoview/GeckoSession$3;

    .line 102
    .line 103
    const-string v25, "GeckoView:SavePdf"

    .line 104
    .line 105
    const-string v26, "GeckoView:GetNimbusFeature"

    .line 106
    .line 107
    const-string v11, "GeckoView:ContentCrash"

    .line 108
    .line 109
    const-string v12, "GeckoView:ContentKill"

    .line 110
    .line 111
    const-string v13, "GeckoView:ContextMenu"

    .line 112
    .line 113
    const-string v14, "GeckoView:DOMMetaViewportFit"

    .line 114
    .line 115
    const-string v15, "GeckoView:PageTitleChanged"

    .line 116
    .line 117
    const-string v16, "GeckoView:DOMWindowClose"

    .line 118
    .line 119
    const-string v17, "GeckoView:ExternalResponse"

    .line 120
    .line 121
    const-string v18, "GeckoView:FocusRequest"

    .line 122
    .line 123
    const-string v19, "GeckoView:FullScreenEnter"

    .line 124
    .line 125
    const-string v20, "GeckoView:FullScreenExit"

    .line 126
    .line 127
    const-string v21, "GeckoView:WebAppManifest"

    .line 128
    .line 129
    const-string v22, "GeckoView:FirstContentfulPaint"

    .line 130
    .line 131
    const-string v23, "GeckoView:PaintStatusReset"

    .line 132
    .line 133
    const-string v24, "GeckoView:PreviewImage"

    .line 134
    .line 135
    filled-new-array/range {v11 .. v26}, [Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    const-string v2, "GeckoViewContent"

    .line 140
    .line 141
    invoke-direct {v10, v1, v2, v1, v0}, Lorg/mozilla/geckoview/GeckoSession$3;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    iput-object v10, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 145
    .line 146
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$4;

    .line 147
    .line 148
    const-string v2, "GeckoView:LocationChange"

    .line 149
    .line 150
    const-string v3, "GeckoView:OnNewSession"

    .line 151
    .line 152
    filled-new-array {v2, v3}, [Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    const-string v2, "GeckoView:OnLoadError"

    .line 157
    .line 158
    const-string v3, "GeckoView:OnLoadRequest"

    .line 159
    .line 160
    filled-new-array {v2, v3}, [Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v5

    .line 164
    const-string v2, "GeckoViewNavigation"

    .line 165
    .line 166
    move-object/from16 v3, p0

    .line 167
    .line 168
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession$4;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 172
    .line 173
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$5;

    .line 174
    .line 175
    const-string v3, "GeckoView:DotPrintRequest"

    .line 176
    .line 177
    filled-new-array {v3}, [Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v3

    .line 181
    const-string v4, "GeckoViewPrint"

    .line 182
    .line 183
    invoke-direct {v2, v1, v4, v1, v3}, Lorg/mozilla/geckoview/GeckoSession$5;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 187
    .line 188
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$6;

    .line 189
    .line 190
    const-string v4, "GeckoView:RecordExperimentExposure"

    .line 191
    .line 192
    const-string v5, "GeckoView:RecordMalformedConfig"

    .line 193
    .line 194
    const-string v11, "GeckoView:GetExperimentFeature"

    .line 195
    .line 196
    const-string v12, "GeckoView:RecordExposure"

    .line 197
    .line 198
    filled-new-array {v11, v12, v4, v5}, [Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v4

    .line 202
    const-string v5, "GeckoViewExperiment"

    .line 203
    .line 204
    invoke-direct {v3, v1, v5, v1, v4}, Lorg/mozilla/geckoview/GeckoSession$6;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    iput-object v3, v1, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 208
    .line 209
    new-instance v4, Lorg/mozilla/geckoview/GeckoSession$7;

    .line 210
    .line 211
    const-string v5, "GeckoView:HangReport"

    .line 212
    .line 213
    filled-new-array {v5}, [Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    const-string v11, "GeckoViewProcessHangMonitor"

    .line 218
    .line 219
    invoke-direct {v4, v1, v11, v1, v5}, Lorg/mozilla/geckoview/GeckoSession$7;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 220
    .line 221
    .line 222
    iput-object v4, v1, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 223
    .line 224
    new-instance v5, Lorg/mozilla/geckoview/GeckoSession$8;

    .line 225
    .line 226
    const-string v11, "GeckoView:ProgressChanged"

    .line 227
    .line 228
    const-string v12, "GeckoView:SecurityChanged"

    .line 229
    .line 230
    const-string v13, "GeckoView:PageStart"

    .line 231
    .line 232
    const-string v14, "GeckoView:PageStop"

    .line 233
    .line 234
    filled-new-array {v13, v14, v11, v12, v9}, [Ljava/lang/String;

    .line 235
    .line 236
    .line 237
    move-result-object v9

    .line 238
    const-string v11, "GeckoViewProgress"

    .line 239
    .line 240
    invoke-direct {v5, v1, v11, v1, v9}, Lorg/mozilla/geckoview/GeckoSession$8;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    iput-object v5, v1, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 244
    .line 245
    new-instance v9, Lorg/mozilla/geckoview/GeckoSession$9;

    .line 246
    .line 247
    const-string v11, "GeckoView:ScrollChanged"

    .line 248
    .line 249
    filled-new-array {v11}, [Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v11

    .line 253
    const-string v12, "GeckoViewScroll"

    .line 254
    .line 255
    invoke-direct {v9, v1, v12, v1, v11}, Lorg/mozilla/geckoview/GeckoSession$9;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 256
    .line 257
    .line 258
    iput-object v9, v1, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 259
    .line 260
    iput-object v7, v1, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 261
    .line 262
    new-instance v7, Lorg/mozilla/geckoview/GeckoSession$10;

    .line 263
    .line 264
    const-string v11, "GeckoView:ContentBlockingEvent"

    .line 265
    .line 266
    filled-new-array {v11}, [Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v11

    .line 270
    const-string v12, "GeckoViewContentBlocking"

    .line 271
    .line 272
    invoke-direct {v7, v1, v12, v1, v11}, Lorg/mozilla/geckoview/GeckoSession$10;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 273
    .line 274
    .line 275
    iput-object v7, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 276
    .line 277
    new-instance v11, Lorg/mozilla/geckoview/GeckoSession$11;

    .line 278
    .line 279
    const-string v12, "GeckoView:ContentPermission"

    .line 280
    .line 281
    const-string v13, "GeckoView:MediaPermission"

    .line 282
    .line 283
    const-string v14, "GeckoView:AndroidPermission"

    .line 284
    .line 285
    filled-new-array {v14, v12, v13}, [Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v12

    .line 289
    const-string v13, "GeckoViewPermission"

    .line 290
    .line 291
    invoke-direct {v11, v1, v13, v1, v12}, Lorg/mozilla/geckoview/GeckoSession$11;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    iput-object v11, v1, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 295
    .line 296
    new-instance v12, Lorg/mozilla/geckoview/GeckoSession$12;

    .line 297
    .line 298
    const-string v17, "GeckoView:ClipboardPermissionRequest"

    .line 299
    .line 300
    const-string v18, "GeckoView:DismissClipboardPermissionRequest"

    .line 301
    .line 302
    const-string v13, "GeckoView:HideSelectionAction"

    .line 303
    .line 304
    const-string v14, "GeckoView:ShowSelectionAction"

    .line 305
    .line 306
    const-string v15, "GeckoView:HideMagnifier"

    .line 307
    .line 308
    const-string v16, "GeckoView:ShowMagnifier"

    .line 309
    .line 310
    filled-new-array/range {v13 .. v18}, [Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v13

    .line 314
    const-string v14, "GeckoViewSelectionAction"

    .line 315
    .line 316
    invoke-direct {v12, v1, v14, v1, v13}, Lorg/mozilla/geckoview/GeckoSession$12;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    iput-object v12, v1, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 320
    .line 321
    new-instance v13, Lorg/mozilla/geckoview/GeckoSession$13;

    .line 322
    .line 323
    const-string v14, "GeckoView:MediaRecordingStatusChanged"

    .line 324
    .line 325
    filled-new-array {v14}, [Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v14

    .line 329
    const-string v15, "GeckoViewMedia"

    .line 330
    .line 331
    invoke-direct {v13, v1, v15, v1, v14}, Lorg/mozilla/geckoview/GeckoSession$13;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    iput-object v13, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 335
    .line 336
    new-instance v14, Lorg/mozilla/geckoview/MediaSession$Handler;

    .line 337
    .line 338
    invoke-direct {v14, v1}, Lorg/mozilla/geckoview/MediaSession$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 339
    .line 340
    .line 341
    iput-object v14, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    .line 342
    .line 343
    iget-object v15, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 344
    .line 345
    invoke-virtual {v15}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->getHandler()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 346
    .line 347
    .line 348
    move-result-object v15

    .line 349
    iput-object v15, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 350
    .line 351
    move/from16 v16, v6

    .line 352
    .line 353
    const/16 v6, 0xe

    .line 354
    .line 355
    new-array v6, v6, [Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 356
    .line 357
    aput-object v10, v6, v16

    .line 358
    .line 359
    const/4 v10, 0x1

    .line 360
    aput-object v8, v6, v10

    .line 361
    .line 362
    const/4 v8, 0x2

    .line 363
    aput-object v13, v6, v8

    .line 364
    .line 365
    const/4 v8, 0x3

    .line 366
    aput-object v0, v6, v8

    .line 367
    .line 368
    const/4 v0, 0x4

    .line 369
    aput-object v11, v6, v0

    .line 370
    .line 371
    const/4 v0, 0x5

    .line 372
    aput-object v2, v6, v0

    .line 373
    .line 374
    const/4 v0, 0x6

    .line 375
    aput-object v4, v6, v0

    .line 376
    .line 377
    const/4 v0, 0x7

    .line 378
    aput-object v5, v6, v0

    .line 379
    .line 380
    const/16 v0, 0x8

    .line 381
    .line 382
    aput-object v9, v6, v0

    .line 383
    .line 384
    const/16 v0, 0x9

    .line 385
    .line 386
    aput-object v12, v6, v0

    .line 387
    .line 388
    const/16 v0, 0xa

    .line 389
    .line 390
    aput-object v15, v6, v0

    .line 391
    .line 392
    const/16 v0, 0xb

    .line 393
    .line 394
    aput-object v7, v6, v0

    .line 395
    .line 396
    const/16 v0, 0xc

    .line 397
    .line 398
    aput-object v14, v6, v0

    .line 399
    .line 400
    const/16 v0, 0xd

    .line 401
    .line 402
    aput-object v3, v6, v0

    .line 403
    .line 404
    iput-object v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 405
    .line 406
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Listener;

    .line 407
    .line 408
    move/from16 v2, v16

    .line 409
    .line 410
    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 411
    .line 412
    .line 413
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

    .line 414
    .line 415
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 416
    .line 417
    invoke-direct {v3, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(I)V

    .line 418
    .line 419
    .line 420
    iput-object v3, v1, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 421
    .line 422
    sget-object v2, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    .line 423
    .line 424
    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 425
    .line 426
    new-instance v2, Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 427
    .line 428
    move-object/from16 v3, p1

    .line 429
    .line 430
    invoke-direct {v2, v3, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 431
    .line 432
    .line 433
    iput-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 434
    .line 435
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Listener;->registerListeners()V

    .line 436
    .line 437
    .line 438
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 439
    .line 440
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/WebExtension$SessionController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 441
    .line 442
    .line 443
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 444
    .line 445
    new-instance v0, Lorg/mozilla/geckoview/PromptController;

    .line 446
    .line 447
    invoke-direct {v0}, Lorg/mozilla/geckoview/PromptController;-><init>()V

    .line 448
    .line 449
    .line 450
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    .line 451
    .line 452
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Support;

    .line 453
    .line 454
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/Autofill$Support;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 455
    .line 456
    .line 457
    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    .line 458
    .line 459
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->registerListeners()V

    .line 460
    .line 461
    .line 462
    return-void
.end method

.method public static synthetic a(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->lambda$getBrokenSiteReport$7(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Ljava/lang/String;)Ljava/security/cert/X509Certificate;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->lambda$qwacStatus$5(Ljava/lang/String;)Ljava/security/cert/X509Certificate;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$setActive$6(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private createInitData()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 6

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 8
    .line 9
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const-string v2, "settings"

    .line 14
    .line 15
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 16
    .line 17
    .line 18
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 21
    .line 22
    array-length v2, v2

    .line 23
    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 27
    .line 28
    array-length v2, p0

    .line 29
    const/4 v3, 0x0

    .line 30
    :goto_0
    if-ge v3, v2, :cond_0

    .line 31
    .line 32
    aget-object v4, p0, v3

    .line 33
    .line 34
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoSessionHandler;->isEnabled()Z

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    invoke-virtual {v1, v5, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 43
    .line 44
    .line 45
    add-int/lit8 v3, v3, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    const-string p0, "modules"

    .line 49
    .line 50
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 51
    .line 52
    .line 53
    return-object v0
.end method

.method public static synthetic d(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$shouldLoadUri$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$1(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$didPrintPageContent$9(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private static fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3

    .line 1
    :try_start_0
    const-string v0, "theme_color"

    .line 2
    .line 3
    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "background_color"

    .line 7
    .line 8
    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    .line 10
    .line 11
    return-object p0

    .line 12
    :catch_0
    move-exception v0

    .line 13
    const-string v1, "GeckoSession"

    .line 14
    .line 15
    const-string v2, "Failed to fixup web app manifest"

    .line 16
    .line 17
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    .line 19
    .line 20
    return-object p0
.end method

.method public static synthetic g(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$shouldLoadUri$2(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/AllowOrDeny;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    .line 2
    .line 3
    return-object p0
.end method

.method private getCompositorFromNative()Ljava/lang/Object;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    const/4 p0, 0x0

    .line 9
    return-object p0
.end method

.method public static getDefaultUserAgent()Ljava/lang/String;
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    const-string v0, "Mozilla/5.0 (Android 10; Mobile; rv:155.0) Gecko/155.0 Firefox/155.0"

    .line 8
    .line 9
    return-object v0

    .line 10
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/BuildConfig;->USER_AGENT_GECKOVIEW_MOBILE:Ljava/lang/String;

    .line 11
    .line 12
    return-object v0
.end method

.method private getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :cond_0
    const-string p0, "GeckoSession"

    .line 19
    .line 20
    const-string v0, "Could not retrieve experiment delegate from runtime."

    .line 21
    .line 22
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    return-object p0
.end method

.method public static synthetic h(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic i(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession;->lambda$shouldLoadUri$4(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic j(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->lambda$getWebCompatInfo$8(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static bridge synthetic k(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic l(Lorg/mozilla/geckoview/GeckoSession;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 2
    .line 3
    return p0
.end method

.method private static synthetic lambda$didPrintPageContent$9(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$getBrokenSiteReport$7(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    new-instance v0, Lorg/json/JSONObject;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_0
    const-string p0, "Unable to get broken site report"

    .line 10
    .line 11
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return-object p0
.end method

.method private static synthetic lambda$getWebCompatInfo$8(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    new-instance v0, Lorg/json/JSONObject;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_0
    const-string p0, "Unable to get web compat info"

    .line 10
    .line 11
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return-object p0
.end method

.method private synthetic lambda$load$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 4

    .line 1
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->j(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    new-instance v0, Lorg/mozilla/geckoview/WebRequestError;

    .line 6
    .line 7
    const/4 v1, 0x5

    .line 8
    const/4 v2, 0x0

    .line 9
    const/16 v3, 0x75

    .line 10
    .line 11
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    .line 12
    .line 13
    .line 14
    invoke-interface {p1, p0, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method private synthetic lambda$load$1(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    if-ne p5, v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    if-eqz p1, :cond_1

    .line 7
    .line 8
    new-instance p1, Ls9;

    .line 9
    .line 10
    const/4 p4, 0x5

    .line 11
    invoke-direct {p1, p0, p2, p3, p4}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 12
    .line 13
    .line 14
    invoke-static {p1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_1
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 21
    .line 22
    .line 23
    const-string p2, "uri"

    .line 24
    .line 25
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->j(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p5

    .line 29
    invoke-virtual {p1, p2, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    const-string p2, "flags"

    .line 33
    .line 34
    invoke-virtual {p1, p4, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 35
    .line 36
    .line 37
    const-string p2, "headerFilter"

    .line 38
    .line 39
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->b(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    .line 40
    .line 41
    .line 42
    move-result p4

    .line 43
    invoke-virtual {p1, p4, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const-string p2, "textDirectiveUserActivation"

    .line 47
    .line 48
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->i(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    .line 49
    .line 50
    .line 51
    move-result p4

    .line 52
    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 53
    .line 54
    .line 55
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->h(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    if-eqz p2, :cond_2

    .line 60
    .line 61
    const-string p2, "referrerUri"

    .line 62
    .line 63
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->h(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p4

    .line 67
    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    :cond_2
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->g(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    if-eqz p2, :cond_3

    .line 75
    .line 76
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->g(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 81
    .line 82
    const-string p4, "referrerSessionId"

    .line 83
    .line 84
    invoke-virtual {p1, p4, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    :cond_3
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->c(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 88
    .line 89
    .line 90
    move-result-object p2

    .line 91
    if-eqz p2, :cond_4

    .line 92
    .line 93
    const-string p2, "headers"

    .line 94
    .line 95
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->c(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 96
    .line 97
    .line 98
    move-result-object p4

    .line 99
    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 100
    .line 101
    .line 102
    :cond_4
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->f(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p2

    .line 106
    if-eqz p2, :cond_5

    .line 107
    .line 108
    const-string p2, "originalInput"

    .line 109
    .line 110
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->f(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p4

    .line 114
    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    :cond_5
    const-string p2, "appLinkLaunchType"

    .line 118
    .line 119
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->a(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    .line 120
    .line 121
    .line 122
    move-result p3

    .line 123
    invoke-virtual {p1, p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 124
    .line 125
    .line 126
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 127
    .line 128
    const-string p2, "GeckoView:LoadUri"

    .line 129
    .line 130
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 131
    .line 132
    .line 133
    return-void
.end method

.method private static synthetic lambda$qwacStatus$5(Ljava/lang/String;)Ljava/security/cert/X509Certificate;
    .locals 2

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    :try_start_0
    const-string v0, "X.509"

    .line 4
    .line 5
    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const/4 v1, 0x2

    .line 10
    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 15
    .line 16
    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    check-cast p0, Ljava/security/cert/X509Certificate;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    .line 25
    return-object p0

    .line 26
    :catch_0
    move-exception p0

    .line 27
    const-string v0, "GeckoSession"

    .line 28
    .line 29
    const-string v1, "Failed to decode certificate"

    .line 30
    .line 31
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 32
    .line 33
    .line 34
    :cond_0
    const/4 p0, 0x0

    .line 35
    return-object p0
.end method

.method private synthetic lambda$setActive$6(Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->onActiveChanged(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private static synthetic lambda$shouldLoadUri$2(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$shouldLoadUri$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$shouldLoadUri$4(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 1
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    sget-object p0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 8
    .line 9
    invoke-virtual {p3, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    new-instance p1, Lqy;

    .line 14
    .line 15
    const/4 p2, 0x4

    .line 16
    invoke-direct {p1, p3, p2}, Lqy;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 17
    .line 18
    .line 19
    new-instance p2, Lqy;

    .line 20
    .line 21
    const/4 v0, 0x5

    .line 22
    invoke-direct {p2, p3, v0}, Lqy;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public static bridge synthetic m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    return-object p0
.end method

.method private static maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 2

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->d(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->j(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    const/high16 v0, 0x200000

    .line 18
    .line 19
    if-gt p0, v0, :cond_1

    .line 20
    .line 21
    return v1

    .line 22
    :cond_1
    const/4 p0, 0x0

    .line 23
    return p0
.end method

.method public static bridge synthetic n(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic o(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    return-object p0
.end method

.method private onWindowChanged(IZ)V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p1, v0, :cond_0

    .line 3
    .line 4
    const/4 v0, 0x3

    .line 5
    if-ne p1, v0, :cond_1

    .line 6
    .line 7
    :cond_0
    if-nez p2, :cond_1

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    .line 10
    .line 11
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput;->onWindowChanged(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    .line 14
    .line 15
    .line 16
    :cond_1
    if-eqz p1, :cond_2

    .line 17
    .line 18
    const/4 v0, 0x2

    .line 19
    if-ne p1, v0, :cond_3

    .line 20
    .line 21
    :cond_2
    if-nez p2, :cond_3

    .line 22
    .line 23
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->clear()V

    .line 28
    .line 29
    .line 30
    :cond_3
    return-void
.end method

.method public static bridge synthetic p(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic q(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic r(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 2
    .line 3
    return-object p0
.end method

.method private static rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x9

    .line 6
    .line 7
    if-ne v0, v1, :cond_0

    .line 8
    .line 9
    const-string v0, "#"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    const/4 v0, 0x7

    .line 23
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const/4 v2, 0x1

    .line 31
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0

    .line 43
    :cond_0
    const-string p0, "Invalid color format"

    .line 44
    .line 45
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const/4 p0, 0x0

    .line 49
    return-object p0
.end method

.method public static bridge synthetic s(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 7
    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->printToPdf(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 18
    .line 19
    .line 20
    return-object v0

    .line 21
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 24
    .line 25
    .line 26
    move-result-wide v1

    .line 27
    invoke-static {p0, v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$Window;->O(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoResult;J)V

    .line 28
    .line 29
    .line 30
    return-object v0
.end method

.method private shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    and-int/lit16 p2, p2, 0x80

    .line 12
    .line 13
    if-eqz p2, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoResult;

    .line 17
    .line 18
    sget-object v1, Lux0;->b:Landroid/os/Handler;

    .line 19
    .line 20
    invoke-direct {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>(Landroid/os/Handler;)V

    .line 21
    .line 22
    .line 23
    new-instance v1, Lzy;

    .line 24
    .line 25
    invoke-direct {v1, p0, v0, p1, p2}, Lzy;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 26
    .line 27
    .line 28
    invoke-static {v1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 29
    .line 30
    .line 31
    return-object p2

    .line 32
    :cond_1
    :goto_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->allow()Lorg/mozilla/geckoview/GeckoResult;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    return-object p0
.end method

.method public static bridge synthetic t(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method


# virtual methods
.method public declared-synchronized abandonWindow()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v0, 0x1

    .line 9
    const/4 v1, 0x2

    .line 10
    :try_start_1
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    .line 19
    .line 20
    monitor-exit p0

    .line 21
    return-void

    .line 22
    :catchall_0
    move-exception v0

    .line 23
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 24
    throw v0
.end method

.method public acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoDisplay;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    const-string p0, "Display already acquired"

    .line 17
    .line 18
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public close()V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const-string p0, "GeckoSession"

    .line 11
    .line 12
    const-string v0, "Attempted to close a GeckoSession that was already closed."

    .line 13
    .line 14
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    const/4 v0, 0x1

    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 27
    .line 28
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->close()V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 32
    .line 33
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->disposeNative()V

    .line 34
    .line 35
    .line 36
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 40
    .line 41
    invoke-direct {p0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public containsFormData()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    const-string v0, "GeckoView:ContainsFormData"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public didPrintPageContent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 11
    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    .line 16
    .line 17
    const/4 v0, -0x6

    .line 18
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 22
    .line 23
    .line 24
    return-object v1

    .line 25
    :cond_0
    const/4 v1, 0x0

    .line 26
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    new-instance v1, Laa;

    .line 31
    .line 32
    const/16 v2, 0x13

    .line 33
    .line 34
    invoke-direct {v1, v0, v2}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0
.end method

.method public exitFullScreen()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoViewContent:ExitFullScreen"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public flushSessionState()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoView:FlushSessionState"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;
    .locals 4

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 15
    .line 16
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 17
    .line 18
    if-eqz v0, :cond_2

    .line 19
    .line 20
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 21
    .line 22
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 27
    .line 28
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 29
    .line 30
    if-eqz v1, :cond_1

    .line 31
    .line 32
    iget-object v0, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 33
    .line 34
    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->attachAccessibility(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    const-class v1, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 39
    .line 40
    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 41
    .line 42
    filled-new-array {v1, v3}, [Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-string v3, "attachAccessibility"

    .line 47
    .line 48
    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->i(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    :cond_2
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 52
    .line 53
    return-object p0
.end method

.method public getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public getBrokenSiteReport()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    const-string v0, "GeckoView:GetBrokenSiteReport"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    new-instance v0, Loy;

    .line 13
    .line 14
    const/16 v1, 0x8

    .line 15
    .line 16
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public getClientBounds(Landroid/graphics/RectF;)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 5
    .line 6
    int-to-float v0, v0

    .line 7
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 8
    .line 9
    div-float/2addr v0, v1

    .line 10
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    .line 11
    .line 12
    int-to-float p0, p0

    .line 13
    div-float/2addr p0, v1

    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {p1, v1, v1, v0, p0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public getClientToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 5
    .line 6
    .line 7
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 8
    .line 9
    int-to-float v0, v0

    .line 10
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 11
    .line 12
    int-to-float p0, p0

    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public getClientToScreenOffsetMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 5
    .line 6
    int-to-float v0, v0

    .line 7
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 8
    .line 9
    int-to-float p0, p0

    .line 10
    invoke-virtual {p1, v0, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 5
    .line 6
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 7
    .line 8
    .line 9
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 10
    .line 11
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 12
    .line 13
    if-eq v0, p0, :cond_0

    .line 14
    .line 15
    sub-int/2addr v0, p0

    .line 16
    int-to-float p0, v0

    .line 17
    const/4 v0, 0x0

    .line 18
    invoke-virtual {p1, v0, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 19
    .line 20
    .line 21
    :cond_0
    return-void
.end method

.method public getCompositorController()Lorg/mozilla/geckoview/CompositorController;
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/CompositorController;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/CompositorController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 14
    .line 15
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 16
    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 20
    .line 21
    .line 22
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 23
    .line 24
    return-object p0
.end method

.method public getCompositorScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 5
    .line 6
    return-object p0
.end method

.method public getContentBlockingDelegate()Lorg/mozilla/geckoview/ContentBlocking$Delegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/ContentBlocking$Delegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 11
    .line 12
    return-object p0
.end method

.method public getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 2
    .line 3
    return-object p0
.end method

.method public getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    return-object p0
.end method

.method public getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getFinder()Lorg/mozilla/geckoview/SessionFinder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/geckoview/SessionFinder;

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/SessionFinder;-><init>(Lorg/mozilla/gecko/EventDispatcher;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    .line 15
    .line 16
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    .line 17
    .line 18
    return-object p0
.end method

.method public getHapticFeedbackController()Ly00;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHapticFeedbackController:Ly00;

    .line 2
    .line 3
    return-object p0
.end method

.method public getHistoryDelegate()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getId()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;
    .locals 3

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 9
    .line 10
    const/16 v1, 0x1c

    .line 11
    .line 12
    if-lt v0, v1, :cond_0

    .line 13
    .line 14
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;

    .line 15
    .line 16
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;I)V

    .line 20
    .line 21
    .line 22
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$14;

    .line 26
    .line 27
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$14;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 31
    .line 32
    :cond_1
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 33
    .line 34
    return-object p0
.end method

.method public getMediaDelegate()Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getMediaSessionDelegate()Lorg/mozilla/geckoview/MediaSession$Delegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/MediaSession$Delegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getNavigationDelegate()Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 11
    .line 12
    return-object p0
.end method

.method public getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 9
    .line 10
    invoke-direct {v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 14
    .line 15
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 16
    .line 17
    return-object p0
.end method

.method public getPageToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 5
    .line 6
    .line 7
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 8
    .line 9
    int-to-float v0, v0

    .line 10
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 11
    .line 12
    int-to-float p0, p0

    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 5
    .line 6
    .line 7
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    .line 8
    .line 9
    neg-float v0, v0

    .line 10
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    .line 11
    .line 12
    neg-float p0, p0

    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    .line 5
    .line 6
    return-object p0
.end method

.method public getPdfFileSaver()Lorg/mozilla/geckoview/SessionPdfFileSaver;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionPdfFileSaver;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 11
    .line 12
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 13
    .line 14
    return-object p0
.end method

.method public getPermissionDelegate()Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;

    .line 11
    .line 12
    return-object p0
.end method

.method public getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getProgressDelegate()Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    .line 11
    .line 12
    return-object p0
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return-object p0

    .line 7
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 8
    .line 9
    return-object p0
.end method

.method public getScreenToWindowManagerOffsetMatrix(Landroid/app/Activity;Landroid/graphics/Matrix;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "BlockedPrivateApi"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 5
    .line 6
    const/16 v0, 0x1e

    .line 7
    .line 8
    if-lt p0, v0, :cond_0

    .line 9
    .line 10
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    const-string p1, "window"

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    check-cast p0, Landroid/view/WindowManager;

    .line 21
    .line 22
    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    iget p1, p0, Landroid/graphics/Rect;->left:I

    .line 31
    .line 32
    neg-int p1, p1

    .line 33
    int-to-float p1, p1

    .line 34
    iget p0, p0, Landroid/graphics/Rect;->top:I

    .line 35
    .line 36
    neg-int p0, p0

    .line 37
    int-to-float p0, p0

    .line 38
    invoke-virtual {p2, p1, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_0
    const/16 v0, 0x1c

    .line 43
    .line 44
    if-lt p0, v0, :cond_2

    .line 45
    .line 46
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    const-class v0, Landroid/content/res/Configuration;

    .line 55
    .line 56
    const-string v1, "windowConfiguration"

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    const/4 v1, 0x1

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-virtual {p1}, Landroid/app/Activity;->isInMultiWindowMode()Z

    .line 71
    .line 72
    .line 73
    move-result p1

    .line 74
    const/4 v0, 0x0

    .line 75
    if-eqz p1, :cond_1

    .line 76
    .line 77
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    const-string v1, "getBounds"

    .line 82
    .line 83
    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    goto :goto_0

    .line 88
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    const-string v1, "getAppBounds"

    .line 93
    .line 94
    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    :goto_0
    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Landroid/graphics/Rect;

    .line 103
    .line 104
    iget p1, p0, Landroid/graphics/Rect;->left:I

    .line 105
    .line 106
    neg-int p1, p1

    .line 107
    int-to-float p1, p1

    .line 108
    iget p0, p0, Landroid/graphics/Rect;->top:I

    .line 109
    .line 110
    neg-int p0, p0

    .line 111
    int-to-float p0, p0

    .line 112
    invoke-virtual {p2, p1, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :catch_0
    move-exception p0

    .line 117
    const-string p1, "GeckoSession"

    .line 118
    .line 119
    const-string p2, "Could not convert from screen coordinate to window manager coordinate"

    .line 120
    .line 121
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    .line 123
    .line 124
    :cond_2
    return-void
.end method

.method public getScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;

    .line 11
    .line 12
    return-object p0
.end method

.method public getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getSessionPageExtractor()Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    .line 11
    .line 12
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    .line 13
    .line 14
    return-object p0
.end method

.method public getSessionTranslation()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSurfaceBounds(Landroid/graphics/Rect;)V
    .locals 3

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 5
    .line 6
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 7
    .line 8
    sub-int/2addr v0, v1

    .line 9
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 10
    .line 11
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-virtual {p1, v2, v0, v1, p0}, Landroid/graphics/Rect;->set(IIII)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public getTextInput()Lorg/mozilla/geckoview/SessionTextInput;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    .line 2
    .line 3
    return-object p0
.end method

.method public getTranslationsSessionDelegate()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public getUserAgent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    const-string v0, "GeckoView:GetUserAgent"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public getWebCompatInfo()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    const-string v0, "GeckoView:GetWebCompatInfo"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    new-instance v0, Loy;

    .line 13
    .line 14
    const/4 v1, 0x7

    .line 15
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method

.method public getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 2
    .line 3
    return-object p0
.end method

.method public goBack()V
    .locals 1

    const/4 v0, 0x1

    .line 20
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack(Z)V

    return-void
.end method

.method public goBack(Z)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "userInteraction"

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    const-string p1, "GeckoView:GoBack"

    .line 15
    .line 16
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public goForward()V
    .locals 1

    const/4 v0, 0x1

    .line 20
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goForward(Z)V

    return-void
.end method

.method public goForward(Z)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "userInteraction"

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    const-string p1, "GeckoView:GoForward"

    .line 15
    .line 16
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public gotoHistoryIndex(I)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "index"

    .line 8
    .line 9
    invoke-virtual {v0, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    const-string p1, "GeckoView:GotoHistoryIndex"

    .line 15
    .line 16
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public handleCompositorMessage(I)V
    .locals 1

    .line 1
    if-eqz p1, :cond_3

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p1, v0, :cond_2

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-eq p1, v0, :cond_0

    .line 8
    .line 9
    new-instance p0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v0, "Unexpected message: "

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    const-string p1, "GeckoSession"

    .line 24
    .line 25
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    new-instance p1, Lx2;

    .line 37
    .line 38
    const/16 v0, 0x15

    .line 39
    .line 40
    invoke-direct {p1, p0, v0}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 41
    .line 42
    .line 43
    sget-object p0, Lux0;->b:Landroid/os/Handler;

    .line 44
    .line 45
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 50
    .line 51
    if-eqz p0, :cond_5

    .line 52
    .line 53
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CompositorController;->notifyDrawCallbacks()V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 58
    .line 59
    if-eqz p1, :cond_4

    .line 60
    .line 61
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CompositorController;->onFirstPaint()V

    .line 62
    .line 63
    .line 64
    :cond_4
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 65
    .line 66
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 71
    .line 72
    if-eqz p1, :cond_5

    .line 73
    .line 74
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFirstComposite(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 75
    .line 76
    .line 77
    :cond_5
    :goto_0
    return-void
.end method

.method public isCompositorReady()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 2
    .line 3
    return p0
.end method

.method public isOpen()Z
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_0
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public isPdfJs()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    const-string v0, "GeckoView:IsPdfJs"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public isReady()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    iget-object v0, p0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 6
    .line 7
    invoke-interface {v0, p0}, Lch0;->isAtLeast(Lch0;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 14
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->j(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_5

    .line 6
    .line 7
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->h(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->g(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const-string p0, "Cannot specify both a referrer session and a referrer URI."

    .line 21
    .line 22
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 27
    .line 28
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    move-object v4, v0

    .line 33
    check-cast v4, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 34
    .line 35
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    xor-int/lit8 v3, v0, 0x1

    .line 40
    .line 41
    if-nez v4, :cond_3

    .line 42
    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_2
    const-string p0, "data URI is too long"

    .line 47
    .line 48
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_3
    :goto_1
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->d(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_4

    .line 57
    .line 58
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->e(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    or-int/lit8 v0, v0, 0x20

    .line 63
    .line 64
    :goto_2
    move v6, v0

    .line 65
    goto :goto_3

    .line 66
    :cond_4
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->e(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    goto :goto_2

    .line 71
    :goto_3
    new-instance v7, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    .line 72
    .line 73
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->j(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    const/4 v12, 0x0

    .line 78
    const/4 v13, 0x1

    .line 79
    const/4 v9, 0x0

    .line 80
    const/4 v10, 0x1

    .line 81
    const/4 v11, 0x0

    .line 82
    invoke-direct/range {v7 .. v13}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 83
    .line 84
    .line 85
    invoke-direct {p0, v7, v6}, Lorg/mozilla/geckoview/GeckoSession;->shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    new-instance v1, Liz;

    .line 90
    .line 91
    move-object v2, p0

    .line 92
    move-object v5, p1

    .line 93
    invoke-direct/range {v1 .. v6}, Liz;-><init>(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;I)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :cond_5
    const-string p0, "You need to specify at least one between `uri` and `data`."

    .line 101
    .line 102
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    return-void
.end method

.method public loadUri(Ljava/lang/String;)V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$Loader;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public onCompositorAttached()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 5
    .line 6
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    .line 7
    .line 8
    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->attachNPZC(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 21
    .line 22
    const/4 v1, 0x3

    .line 23
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->sendToolbarAnimatorMessage(I)V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 27
    .line 28
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 29
    .line 30
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public onCompositorDetached()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorDetached()V

    .line 6
    .line 7
    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 10
    .line 11
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 12
    .line 13
    return-void
.end method

.method public onCompositorReady()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 14
    .line 15
    .line 16
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 17
    .line 18
    if-eqz v0, :cond_2

    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 21
    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 25
    .line 26
    :cond_2
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 27
    .line 28
    if-eqz v0, :cond_3

    .line 29
    .line 30
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    .line 33
    .line 34
    .line 35
    :cond_3
    :goto_0
    return-void
.end method

.method public onCompositorScrollUpdate(FFFI)V
    .locals 7

    .line 1
    mul-float v0, p1, p3

    .line 2
    .line 3
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    .line 4
    .line 5
    mul-float v0, p2, p3

    .line 6
    .line 7
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    .line 8
    .line 9
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 10
    .line 11
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 12
    .line 13
    move-object v2, p0

    .line 14
    move v3, p1

    .line 15
    move v4, p2

    .line 16
    move v5, p3

    .line 17
    move v6, p4

    .line 18
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;-><init>(Lorg/mozilla/geckoview/GeckoSession;FFFI)V

    .line 19
    .line 20
    .line 21
    iput-object v1, v2, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 22
    .line 23
    iget-object p0, v2, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 24
    .line 25
    if-eqz p0, :cond_0

    .line 26
    .line 27
    invoke-interface {p0, v2, v1}, Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;->onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    .line 28
    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public onKeyboardHeight(I)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 5
    .line 6
    if-ne v0, p1, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 10
    .line 11
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    .line 18
    .line 19
    .line 20
    :cond_1
    :goto_0
    return-void
.end method

.method public onSafeAreaInsetsChanged(IIII)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 9
    .line 10
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onSafeAreaInsetsChanged(IIII)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public onScreenOriginChanged(II)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 5
    .line 6
    if-ne v0, p1, :cond_0

    .line 7
    .line 8
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 9
    .line 10
    if-ne v0, p2, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 14
    .line 15
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 16
    .line 17
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 7

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget v3, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    .line 5
    .line 6
    iput v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 7
    .line 8
    iget v4, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    .line 9
    .line 10
    iput v4, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 11
    .line 12
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 15
    .line 16
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 21
    .line 22
    iget v1, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mLeft:I

    .line 23
    .line 24
    iget v2, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mTop:I

    .line 25
    .line 26
    iget-object v5, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurface:Landroid/view/Surface;

    .line 27
    .line 28
    iget-object v6, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 29
    .line 30
    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncResumeResizeCompositor(IIIILjava/lang/Object;Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 38
    .line 39
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public onSurfaceDestroyed()V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 6
    .line 7
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 12
    .line 13
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncPauseCompositor()V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 18
    .line 19
    return-void
.end method

.method public onWindowBoundsChanged()V
    .locals 5

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    if-ge v0, v1, :cond_0

    .line 10
    .line 11
    new-instance v0, Ljava/lang/AssertionError;

    .line 12
    .line 13
    new-instance v1, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v2, "The maximum height of the dynamic toolbar ("

    .line 16
    .line 17
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 21
    .line 22
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string v2, ") should be smaller than GeckoView height ("

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 31
    .line 32
    const-string v3, ")"

    .line 33
    .line 34
    invoke-static {v1, v2, v3}, Lyh;->k(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    const-string v1, "GeckoSession"

    .line 42
    .line 43
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    .line 45
    .line 46
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 47
    .line 48
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 49
    .line 50
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 51
    .line 52
    const/4 v1, 0x0

    .line 53
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    .line 58
    .line 59
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 60
    .line 61
    if-eqz v1, :cond_1

    .line 62
    .line 63
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 64
    .line 65
    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 66
    .line 67
    iget v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 68
    .line 69
    iget v4, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 70
    .line 71
    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onBoundsChanged(IIII)V

    .line 72
    .line 73
    .line 74
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 75
    .line 76
    if-eqz v0, :cond_2

    .line 77
    .line 78
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 79
    .line 80
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    .line 81
    .line 82
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSize(II)V

    .line 83
    .line 84
    .line 85
    :cond_2
    return-void
.end method

.method public open(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 3

    .line 165
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    return-void
.end method

.method public open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-static {}, Lux0;->c()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-nez v2, :cond_3

    .line 13
    .line 14
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 15
    .line 16
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getChromeUri()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v18

    .line 20
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 21
    .line 22
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getUsePrivateMode()Z

    .line 23
    .line 24
    .line 25
    move-result v11

    .line 26
    move-object/from16 v2, p2

    .line 27
    .line 28
    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 29
    .line 30
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 31
    .line 32
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 33
    .line 34
    invoke-direct {v2, v1, v0, v3}, Lorg/mozilla/geckoview/GeckoSession$Window;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    .line 35
    .line 36
    .line 37
    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 38
    .line 39
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 40
    .line 41
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->setRuntime(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 42
    .line 43
    .line 44
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 45
    .line 46
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 51
    .line 52
    .line 53
    const/4 v1, 0x1

    .line 54
    invoke-direct {v0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 55
    .line 56
    .line 57
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 58
    .line 59
    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 64
    .line 65
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 66
    .line 67
    const/4 v5, 0x0

    .line 68
    if-eqz v3, :cond_1

    .line 69
    .line 70
    move-object v3, v5

    .line 71
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 72
    .line 73
    move-object v7, v3

    .line 74
    move-object v3, v4

    .line 75
    move-object v4, v6

    .line 76
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 77
    .line 78
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 79
    .line 80
    if-eqz v2, :cond_0

    .line 81
    .line 82
    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 83
    .line 84
    move-object v7, v2

    .line 85
    :cond_0
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 86
    .line 87
    .line 88
    move-result-object v8

    .line 89
    iget-object v9, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 90
    .line 91
    move-object/from16 v10, v18

    .line 92
    .line 93
    invoke-static/range {v3 .. v11}, Lorg/mozilla/geckoview/GeckoSession$Window;->open(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 94
    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_1
    move-object v3, v4

    .line 98
    move-object v7, v5

    .line 99
    move-object v4, v6

    .line 100
    iget-object v8, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 101
    .line 102
    iget-object v10, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 103
    .line 104
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 105
    .line 106
    if-eqz v5, :cond_2

    .line 107
    .line 108
    iget-object v5, v5, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 109
    .line 110
    move-object v12, v5

    .line 111
    goto :goto_0

    .line 112
    :cond_2
    move-object v12, v7

    .line 113
    :goto_0
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 114
    .line 115
    .line 116
    move-result-object v14

    .line 117
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 118
    .line 119
    const-class v17, Ljava/lang/String;

    .line 120
    .line 121
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 122
    .line 123
    .line 124
    move-result-object v19

    .line 125
    move-object v6, v4

    .line 126
    move-object v4, v3

    .line 127
    const-class v3, Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 128
    .line 129
    move-object/from16 v16, v5

    .line 130
    .line 131
    const-class v5, Lorg/mozilla/gecko/NativeQueue;

    .line 132
    .line 133
    const-class v7, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 134
    .line 135
    const-class v9, Lorg/mozilla/gecko/EventDispatcher;

    .line 136
    .line 137
    const-class v11, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 138
    .line 139
    const-class v13, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 140
    .line 141
    const-class v15, Ljava/lang/String;

    .line 142
    .line 143
    filled-new-array/range {v3 .. v19}, [Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    const-class v4, Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 148
    .line 149
    const-string v5, "open"

    .line 150
    .line 151
    invoke-static {v2, v4, v5, v3}, Lorg/mozilla/gecko/GeckoThread;->h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 152
    .line 153
    .line 154
    :goto_1
    const/4 v2, 0x0

    .line 155
    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 156
    .line 157
    .line 158
    return-void

    .line 159
    :cond_3
    const-string v0, "Session is open"

    .line 160
    .line 161
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    return-void
.end method

.method public printPageContent()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrint(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string p0, "GeckoSession"

    .line 12
    .line 13
    const-string v0, "Print delegate required for printing."

    .line 14
    .line 15
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public processBackPressed()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoView:ProcessBackPressed"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public purgeHistory()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoView:PurgeHistory"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public qwacStatus()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoView:GetQWACStatus"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v0, Loy;

    .line 10
    .line 11
    const/4 v1, 0x6

    .line 12
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method

.method public releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 5
    .line 6
    if-ne p1, v0, :cond_0

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    const-string p0, "Display not attached"

    .line 13
    .line 14
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public releaseOwner()V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    .line 5
    .line 6
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 7
    .line 8
    return-void
.end method

.method public reload()V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->reload(I)V

    return-void
.end method

.method public reload(I)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "flags"

    .line 7
    .line 8
    invoke-virtual {v0, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 12
    .line 13
    const-string p1, "GeckoView:Reload"

    .line 14
    .line 15
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public restoreState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoView:RestoreState"

    .line 4
    .line 5
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->a(Lorg/mozilla/geckoview/GeckoSession$SessionState;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public saveAsPdf()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public sendGleanBrokenSiteReport(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x6

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    :try_start_0
    const-string v1, "details"

    .line 13
    .line 14
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->b(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    .line 20
    .line 21
    goto :goto_0

    .line 22
    :catch_0
    move-exception p1

    .line 23
    const-string v1, "GeckoSession"

    .line 24
    .line 25
    const-string v2, "Failed to send broken site report details; invalid JSONObject."

    .line 26
    .line 27
    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 28
    .line 29
    .line 30
    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 31
    .line 32
    const-string p1, "description"

    .line 33
    .line 34
    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    :cond_1
    const-string p1, "reason"

    .line 42
    .line 43
    invoke-virtual {p3}, Ljava/lang/String;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    const-string p1, "url"

    .line 51
    .line 52
    invoke-virtual {p4}, Ljava/lang/String;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    iget-object p1, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 63
    .line 64
    const-string p2, "sendTabSpecificInfo"

    .line 65
    .line 66
    invoke-virtual {p1, p2, p5}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    const-string p2, "sendBlockedUrls"

    .line 73
    .line 74
    invoke-virtual {p1, p2, p6}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 78
    .line 79
    const-string p1, "GeckoView:SendGleanBrokenSiteReport"

    .line 80
    .line 81
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    return-object p0
.end method

.method public sendMoreWebCompatInfo(Lorg/json/JSONObject;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 7
    .line 8
    .line 9
    const-string v1, "info"

    .line 10
    .line 11
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 19
    .line 20
    const-string p1, "GeckoView:SendMoreWebCompatInfo"

    .line 21
    .line 22
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public setActive(Z)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "active"

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    const-string v2, "GeckoView:SetActive"

    .line 15
    .line 16
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    if-nez p1, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->flushSessionState()V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    .line 25
    .line 26
    const-wide/16 v1, 0x2710

    .line 27
    .line 28
    sget-object v3, Lux0;->b:Landroid/os/Handler;

    .line 29
    .line 30
    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    .line 35
    .line 36
    sget-object v1, Lux0;->b:Landroid/os/Handler;

    .line 37
    .line 38
    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 39
    .line 40
    .line 41
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 42
    .line 43
    if-eqz v0, :cond_1

    .line 44
    .line 45
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 46
    .line 47
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 48
    .line 49
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    .line 50
    .line 51
    .line 52
    :cond_1
    :goto_0
    new-instance v0, Lh9;

    .line 53
    .line 54
    const/4 v1, 0x1

    .line 55
    invoke-direct {v0, p0, p1, v1}, Lh9;-><init>(Ljava/lang/Object;ZI)V

    .line 56
    .line 57
    .line 58
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 59
    .line 60
    .line 61
    return-void
.end method

.method public setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->setDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public setCompositorScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 5
    .line 6
    if-ne v0, p1, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 10
    .line 11
    if-eqz p1, :cond_1

    .line 12
    .line 13
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    invoke-interface {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;->onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    .line 18
    .line 19
    .line 20
    :cond_1
    :goto_0
    return-void
.end method

.method public setContentBlockingDelegate(Lorg/mozilla/geckoview/ContentBlocking$Delegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 10
    .line 11
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 4

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    if-eqz p1, :cond_1

    .line 11
    .line 12
    if-ge v0, p1, :cond_1

    .line 13
    .line 14
    new-instance v0, Ljava/lang/AssertionError;

    .line 15
    .line 16
    const-string v1, "The maximum height of the dynamic toolbar ("

    .line 17
    .line 18
    const-string v2, ") should be smaller than GeckoView height ("

    .line 19
    .line 20
    invoke-static {p1, v1, v2}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 25
    .line 26
    const-string v3, ")"

    .line 27
    .line 28
    invoke-static {v1, v2, v3}, Lyh;->k(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    const-string v1, "GeckoSession"

    .line 36
    .line 37
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    .line 39
    .line 40
    :cond_1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 41
    .line 42
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 43
    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    .line 49
    .line 50
    .line 51
    :cond_2
    :goto_0
    return-void
.end method

.method public setExperimentDelegate(Lorg/mozilla/geckoview/ExperimentDelegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setFixedBottomOffset(I)V
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 7
    .line 8
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    .line 15
    .line 16
    .line 17
    :cond_1
    :goto_0
    return-void
.end method

.method public setFocused(Z)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v1, "GeckoView:DismissClipboardPermissionRequest"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7
    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 13
    .line 14
    .line 15
    const-string v1, "focused"

    .line 16
    .line 17
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 21
    .line 22
    const-string p1, "GeckoView:SetFocused"

    .line 23
    .line 24
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public setHistoryDelegate(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setMediaDelegate(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setMediaSessionDelegate(Lorg/mozilla/geckoview/MediaSession$Delegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setOwner(Lorg/mozilla/geckoview/GeckoSession$Owner;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    if-eq p1, v0, :cond_0

    .line 15
    .line 16
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$Owner;->onRelease()V

    .line 17
    .line 18
    .line 19
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 20
    .line 21
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 25
    .line 26
    return-void
.end method

.method public setPermissionDelegate(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setPointerIcon(ILandroid/graphics/Bitmap;FF)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    if-eqz p2, :cond_0

    .line 5
    .line 6
    :try_start_0
    invoke-static {p2, p3, p4}, Landroid/view/PointerIcon;->create(Landroid/graphics/Bitmap;FF)Landroid/view/PointerIcon;

    .line 7
    .line 8
    .line 9
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    goto :goto_0

    .line 11
    :catch_0
    return-void

    .line 12
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    invoke-static {p2, p1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    if-eqz p2, :cond_1

    .line 25
    .line 26
    invoke-interface {p2, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPointerIconChange(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/PointerIcon;)V

    .line 27
    .line 28
    .line 29
    :cond_1
    return-void
.end method

.method public setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setPriorityHint(I)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "priorityHint"

    .line 8
    .line 9
    invoke-virtual {v0, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    const-string p1, "GeckoView:SetPriorityHint"

    .line 15
    .line 16
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    .line 2
    .line 3
    return-void
.end method

.method public setScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 5
    .line 6
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-interface {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 16
    .line 17
    .line 18
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 22
    .line 23
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public setShouldPinOnScreen(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    .line 2
    .line 3
    return-void
.end method

.method public setTranslationsSessionDelegate(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    .line 5
    .line 6
    return p0
.end method

.method public startDragAndDrop(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-nez p0, :cond_0

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->b:Landroid/content/ClipData;

    .line 16
    .line 17
    new-instance v1, Lmx;

    .line 18
    .line 19
    invoke-direct {v1, p1}, Lmx;-><init>(Landroid/graphics/Bitmap;)V

    .line 20
    .line 21
    .line 22
    const/16 p1, 0x100

    .line 23
    .line 24
    const/4 v2, 0x0

    .line 25
    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    .line 26
    .line 27
    .line 28
    sput-object v2, Lorg/mozilla/gecko/GeckoDragAndDrop;->b:Landroid/content/ClipData;

    .line 29
    .line 30
    return-void
.end method

.method public stop()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    const-string v0, "GeckoView:Stop"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public updateDragImage(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-nez p0, :cond_0

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance v0, Lmx;

    .line 16
    .line 17
    invoke-direct {v0, p1}, Lmx;-><init>(Landroid/graphics/Bitmap;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Landroid/view/View;->updateDragShadow(Landroid/view/View$DragShadowBuilder;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public updateOverscrollOffset(FF)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, p1, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 11
    .line 12
    const/4 p1, 0x1

    .line 13
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public updateOverscrollVelocity(FF)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/high16 v1, 0x447a0000    # 1000.0f

    .line 7
    .line 8
    mul-float/2addr p1, v1

    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-virtual {v0, p1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 14
    .line 15
    mul-float/2addr p2, v1

    .line 16
    const/4 p1, 0x1

    .line 17
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
