.class public final Lapp/elaina/wordbook/SystemSpeechBridge;
.super Ljava/lang/Object;
.source "SystemSpeechBridge.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;
    }
.end annotation


# static fields
.field private static final CONNECTION_ERROR:Ljava/lang/String; = "\u672a\u80fd\u8fde\u63a5\u624b\u673a\u7684\u6717\u8bfb\u670d\u52a1\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

.field private static final HOME:Ljava/lang/String; = "https://appassets.androidplatform.net/index.html"

.field private static final INIT_TIMEOUT_MS:J = 0x1f40L

.field private static final TAG:Ljava/lang/String; = "WordbookSpeech"

.field private static final TTS_SETTINGS:Ljava/lang/String; = "com.android.settings.TTS_SETTINGS"


# instance fields
.field private active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

.field private final context:Landroid/content/Context;

.field private engine:Landroid/speech/tts/TextToSpeech;

.field private generation:I

.field private final initTimeout:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field private pendingText:Ljava/lang/String;

.field private ready:Z

.field private usedAlternateVoice:Z

.field private utteranceNumber:J

.field private final web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$2CWz5PGUXEHTEglp3NoQZ4ccTM0(Lapp/elaina/wordbook/SystemSpeechBridge;)V
    .locals 0

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->connectionFailed()V

    return-void
.end method

.method public static synthetic $r8$lambda$O5eD9WWHgUkOyaAQhxStKWDOshs(Lapp/elaina/wordbook/SystemSpeechBridge;)V
    .locals 0

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->disconnect()V

    return-void
.end method

.method private constructor <init>(Landroid/webkit/WebView;)V
    .locals 2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    .line 33
    new-instance v0, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda3;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;)V

    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->initTimeout:Ljava/lang/Runnable;

    .line 56
    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->web:Landroid/webkit/WebView;

    .line 57
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->context:Landroid/content/Context;

    .line 58
    return-void
.end method

.method static synthetic access$0(Lapp/elaina/wordbook/SystemSpeechBridge;)Landroid/os/Handler;
    .locals 0

    .line 30
    iget-object p0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1(Lapp/elaina/wordbook/SystemSpeechBridge;)Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;
    .locals 0

    .line 36
    iget-object p0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    return-object p0
.end method

.method static synthetic access$2(Lapp/elaina/wordbook/SystemSpeechBridge;Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    return-void
.end method

.method static synthetic access$3(Lapp/elaina/wordbook/SystemSpeechBridge;Ljava/lang/String;I)V
    .locals 0

    .line 225
    invoke-direct {p0, p1, p2}, Lapp/elaina/wordbook/SystemSpeechBridge;->speechFailed(Ljava/lang/String;I)V

    return-void
.end method

.method private canUsePage()Z
    .locals 2

    .line 107
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://appassets.androidplatform.net/index.html"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private connect()V
    .locals 4

    .line 111
    iget v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->generation:I

    .line 112
    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda0;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;I)V

    .line 114
    :try_start_0
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "tts_default_synth"

    invoke-static {v0, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 115
    iget-object v2, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 116
    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->isPreviousPreview(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 117
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->findPhoneEngine()Ljava/lang/String;

    move-result-object v0

    .line 118
    if-nez v0, :cond_0

    .line 119
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->connectionFailed()V

    .line 120
    return-void

    .line 122
    :cond_0
    new-instance v3, Landroid/speech/tts/TextToSpeech;

    invoke-direct {v3, v2, v1, v0}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;Ljava/lang/String;)V

    iput-object v3, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    .line 123
    goto :goto_0

    .line 124
    :cond_1
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    invoke-direct {v0, v2, v1}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    .line 126
    :goto_0
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->initTimeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    goto :goto_1

    :catch_0
    move-exception v0

    .line 128
    const-string v1, "WordbookSpeech"

    const-string v2, "Could not start system speech"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->connectionFailed()V

    .line 131
    :goto_1
    return-void
.end method

.method private connectionFailed()V
    .locals 1

    .line 292
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->pendingText:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 293
    :goto_0
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->disconnect()V

    .line 294
    if-eqz v0, :cond_1

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->canUsePage()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u672a\u80fd\u8fde\u63a5\u624b\u673a\u7684\u6717\u8bfb\u670d\u52a1\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {p0, v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->show(Ljava/lang/String;)V

    .line 295
    :cond_1
    return-void
.end method

.method private disconnect()V
    .locals 2

    .line 298
    iget v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->generation:I

    .line 299
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->initTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 300
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->ready:Z

    .line 301
    iput-boolean v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->usedAlternateVoice:Z

    .line 302
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->pendingText:Ljava/lang/String;

    .line 303
    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    .line 304
    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    if-eqz v1, :cond_0

    .line 305
    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 306
    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    .line 307
    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    .line 309
    :cond_0
    return-void
.end method

.method private findPhoneEngine()Ljava/lang/String;
    .locals 3

    .line 134
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.TTS_SERVICE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 135
    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 142
    const/4 v0, 0x0

    return-object v0

    .line 135
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 136
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-static {v2}, Lapp/elaina/wordbook/SystemSpeechBridge;->isPreviousPreview(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 137
    :cond_2
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 138
    and-int/lit16 v2, v2, 0x81

    if-eqz v2, :cond_0

    .line 139
    iget-object v0, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public static install(Landroid/webkit/WebView;)V
    .locals 2

    .line 61
    new-instance v0, Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-direct {v0, p0}, Lapp/elaina/wordbook/SystemSpeechBridge;-><init>(Landroid/webkit/WebView;)V

    .line 62
    const-string v1, "ElainaSystemSpeech"

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 64
    return-void
.end method

.method private static isEnglish(Landroid/speech/tts/Voice;)Z
    .locals 2

    .line 201
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {p0}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    .line 203
    const-string v1, "en"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "eng"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0

    .line 201
    :cond_2
    :goto_0
    return v0
.end method

.method private static isPreviousPreview(Ljava/lang/String;)Z
    .locals 1

    .line 146
    const-string v0, "app.elaina.voicepreview"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 147
    const-string v0, "app.elaina.voicepreview.prosody"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 146
    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static mayUseAlternateVoice(I)Z
    .locals 0

    .line 241
    packed-switch p0, :pswitch_data_0

    .line 249
    :pswitch_0
    const/4 p0, 0x0

    return p0

    .line 247
    :pswitch_1
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch -0x9
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static messageFor(I)Ljava/lang/String;
    .locals 0

    .line 276
    packed-switch p0, :pswitch_data_0

    .line 287
    :pswitch_0
    const-string p0, "\u7cfb\u7edf\u6717\u8bfb\u672a\u80fd\u64ad\u653e\u8fd9\u6bb5\u6587\u5b57\uff0c\u8bf7\u91cd\u8bd5"

    return-object p0

    .line 285
    :pswitch_1
    const-string p0, "\u672a\u80fd\u8fde\u63a5\u624b\u673a\u7684\u6717\u8bfb\u670d\u52a1\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    return-object p0

    .line 283
    :pswitch_2
    const-string p0, "\u7cfb\u7edf\u6717\u8bfb\u7684\u97f3\u9891\u8f93\u51fa\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u5a92\u4f53\u97f3\u91cf\u6216\u84dd\u7259\u8bbe\u5907"

    return-object p0

    .line 281
    :pswitch_3
    const-string p0, "\u5f53\u524d\u8bed\u97f3\u8fde\u63a5\u5931\u8d25\uff0c\u53ef\u91cd\u8bd5\u6216\u5728\u7cfb\u7edf\u6717\u8bfb\u8bbe\u7f6e\u4e2d\u9009\u79bb\u7ebf\u97f3\u8272"

    return-object p0

    .line 278
    :pswitch_4
    const-string p0, "\u5f53\u524d\u8bed\u97f3\u6570\u636e\u8fd8\u6ca1\u4e0b\u8f7d\u5b8c\u6210\uff0c\u53ef\u5728\u7cfb\u7edf\u6717\u8bfb\u8bbe\u7f6e\u4e2d\u4e0b\u8f7d"

    return-object p0

    :pswitch_data_0
    .packed-switch -0x9
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private onInitialized(II)V
    .locals 1

    .line 151
    iget v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->generation:I

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    if-nez p1, :cond_0

    goto :goto_0

    .line 152
    :cond_0
    iget-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->initTimeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 153
    if-eqz p2, :cond_1

    .line 154
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "System speech initialization returned "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WordbookSpeech"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->connectionFailed()V

    .line 156
    return-void

    .line 158
    :cond_1
    iget-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    new-instance p2, Lapp/elaina/wordbook/SystemSpeechBridge$1;

    invoke-direct {p2, p0}, Lapp/elaina/wordbook/SystemSpeechBridge$1;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;)V

    invoke-virtual {p1, p2}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 181
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->preferEnglish()V

    .line 182
    const/4 p1, 0x1

    iput-boolean p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->ready:Z

    .line 183
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->speakPending()V

    .line 184
    return-void

    .line 151
    :cond_2
    :goto_0
    return-void
.end method

.method private preferEnglish()V
    .locals 4

    .line 188
    :try_start_0
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getVoice()Landroid/speech/tts/Voice;

    move-result-object v0

    .line 189
    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->isEnglish(Landroid/speech/tts/Voice;)Z

    move-result v1

    if-nez v1, :cond_3

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getDefaultVoice()Landroid/speech/tts/Voice;

    move-result-object v0

    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->isEnglish(Landroid/speech/tts/Voice;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 190
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    sget-object v1, Ljava/util/Locale;->UK:Ljava/util/Locale;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    filled-new-array {v0, v1, v2}, [Ljava/util/Locale;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 193
    goto :goto_2

    .line 190
    :cond_1
    aget-object v2, v0, v1

    .line 191
    iget-object v3, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v3, v2}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz v2, :cond_2

    return-void

    .line 190
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 189
    :cond_3
    :goto_1
    return-void

    .line 193
    :catch_0
    move-exception v0

    .line 194
    const-string v1, "WordbookSpeech"

    const-string v2, "Could not inspect the system voice language"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    :goto_2
    return-void
.end method

.method private show(Ljava/lang/String;)V
    .locals 2

    .line 312
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 313
    return-void
.end method

.method private speak(Ljava/lang/String;Z)V
    .locals 5

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wordbook-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->utteranceNumber:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->utteranceNumber:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 214
    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    invoke-direct {v1, v0, p1, p2}, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    .line 217
    :try_start_0
    iget-object p2, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2, v0}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 218
    goto :goto_0

    :catch_0
    move-exception p1

    .line 219
    const-string p2, "WordbookSpeech"

    const-string v1, "System speech rejected the request"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    const/4 p1, -0x1

    .line 222
    :goto_0
    if-eqz p1, :cond_0

    invoke-direct {p0, v0, p1}, Lapp/elaina/wordbook/SystemSpeechBridge;->speechFailed(Ljava/lang/String;I)V

    .line 223
    :cond_0
    return-void
.end method

.method private speakPending()V
    .locals 2

    .line 207
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->pendingText:Ljava/lang/String;

    .line 208
    const/4 v1, 0x0

    iput-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->pendingText:Ljava/lang/String;

    .line 209
    if-eqz v0, :cond_0

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->canUsePage()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lapp/elaina/wordbook/SystemSpeechBridge;->speak(Ljava/lang/String;Z)V

    .line 210
    :cond_0
    return-void
.end method

.method private speechFailed(Ljava/lang/String;I)V
    .locals 2

    .line 226
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    .line 227
    if-eqz v0, :cond_4

    iget-object v1, v0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    .line 229
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->canUsePage()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 230
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "System speech returned "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "WordbookSpeech"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    iget-boolean p1, v0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->hasAudio:Z

    if-nez p1, :cond_2

    iget-boolean p1, v0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->retry:Z

    if-nez p1, :cond_2

    invoke-static {p2}, Lapp/elaina/wordbook/SystemSpeechBridge;->mayUseAlternateVoice(I)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->useAvailableEnglishVoice()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 232
    const/4 p1, 0x1

    iput-boolean p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->usedAlternateVoice:Z

    .line 233
    iget-object p2, v0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->text:Ljava/lang/String;

    invoke-direct {p0, p2, p1}, Lapp/elaina/wordbook/SystemSpeechBridge;->speak(Ljava/lang/String;Z)V

    .line 234
    return-void

    .line 236
    :cond_2
    const/4 p1, -0x4

    if-ne p2, p1, :cond_3

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->disconnect()V

    .line 237
    :cond_3
    invoke-static {p2}, Lapp/elaina/wordbook/SystemSpeechBridge;->messageFor(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lapp/elaina/wordbook/SystemSpeechBridge;->show(Ljava/lang/String;)V

    .line 238
    return-void

    .line 227
    :cond_4
    :goto_0
    return-void
.end method

.method private useAvailableEnglishVoice()Z
    .locals 7

    .line 255
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->getVoice()Landroid/speech/tts/Voice;

    move-result-object v1

    .line 256
    iget-object v2, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2}, Landroid/speech/tts/TextToSpeech;->getVoices()Ljava/util/Set;

    move-result-object v2

    .line 257
    if-nez v2, :cond_0

    return v0

    .line 258
    :cond_0
    nop

    .line 259
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    .line 268
    if-eqz v3, :cond_2

    iget-object v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1, v3}, Landroid/speech/tts/TextToSpeech;->setVoice(Landroid/speech/tts/Voice;)I

    move-result v1

    if-nez v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 259
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/speech/tts/Voice;

    .line 260
    invoke-static {v4}, Lapp/elaina/wordbook/SystemSpeechBridge;->isEnglish(Landroid/speech/tts/Voice;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4, v1}, Landroid/speech/tts/Voice;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Landroid/speech/tts/Voice;->isNetworkConnectionRequired()Z

    move-result v5

    if-nez v5, :cond_1

    .line 261
    invoke-virtual {v4}, Landroid/speech/tts/Voice;->getFeatures()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 262
    invoke-virtual {v4}, Landroid/speech/tts/Voice;->getFeatures()Ljava/util/Set;

    move-result-object v5

    const-string v6, "notInstalled"

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_0

    .line 263
    :cond_4
    if-eqz v3, :cond_5

    invoke-virtual {v4}, Landroid/speech/tts/Voice;->getQuality()I

    move-result v5

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getQuality()I

    move-result v6

    if-gt v5, v6, :cond_5

    .line 264
    invoke-virtual {v4}, Landroid/speech/tts/Voice;->getQuality()I

    move-result v5

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getQuality()I

    move-result v6

    if-ne v5, v6, :cond_1

    invoke-virtual {v4}, Landroid/speech/tts/Voice;->getLatency()I

    move-result v5

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLatency()I

    move-result v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-ge v5, v6, :cond_1

    .line 265
    :cond_5
    move-object v3, v4

    goto :goto_0

    .line 269
    :catch_0
    move-exception v1

    .line 270
    const-string v2, "WordbookSpeech"

    const-string v3, "Could not use an installed English voice"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    return v0
.end method


# virtual methods
.method synthetic lambda$1$app-elaina-wordbook-SystemSpeechBridge(Ljava/lang/String;)V
    .locals 2

    .line 69
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->canUsePage()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 70
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {}, Landroid/speech/tts/TextToSpeech;->getMaxSpeechInputLength()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 71
    const-string p1, "\u8fd9\u6bb5\u6587\u5b57\u8d85\u8fc7\u7cfb\u7edf\u5355\u6b21\u6717\u8bfb\u957f\u5ea6\uff0c\u8bf7\u5206\u6bb5\u64ad\u653e"

    invoke-direct {p0, p1}, Lapp/elaina/wordbook/SystemSpeechBridge;->show(Ljava/lang/String;)V

    .line 72
    return-void

    .line 74
    :cond_1
    iget-boolean v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->usedAlternateVoice:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->disconnect()V

    .line 75
    :cond_2
    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->pendingText:Ljava/lang/String;

    .line 76
    iget-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    if-nez p1, :cond_3

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->connect()V

    goto :goto_0

    .line 77
    :cond_3
    iget-boolean p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->ready:Z

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->speakPending()V

    .line 78
    :cond_4
    :goto_0
    return-void
.end method

.method synthetic lambda$2$app-elaina-wordbook-SystemSpeechBridge()V
    .locals 1

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->pendingText:Ljava/lang/String;

    .line 84
    iput-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->active:Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    .line 85
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->engine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 86
    :cond_0
    return-void
.end method

.method synthetic lambda$4$app-elaina-wordbook-SystemSpeechBridge()V
    .locals 3

    .line 95
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->canUsePage()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 96
    :cond_0
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->disconnect()V

    .line 98
    :try_start_0
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.settings.TTS_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 100
    :goto_0
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 101
    const-string v0, "\u5728\u624b\u673a\u8bbe\u7f6e\u4e2d\u641c\u7d22\u300c\u6587\u5b57\u8f6c\u8bed\u97f3\u300d"

    invoke-direct {p0, v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->show(Ljava/lang/String;)V

    .line 103
    :goto_1
    return-void
.end method

.method synthetic lambda$5$app-elaina-wordbook-SystemSpeechBridge(II)V
    .locals 2

    .line 112
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda5;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$6$app-elaina-wordbook-SystemSpeechBridge(II)V
    .locals 0

    .line 112
    invoke-direct {p0, p1, p2}, Lapp/elaina/wordbook/SystemSpeechBridge;->onInitialized(II)V

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 315
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 316
    invoke-direct {p0}, Lapp/elaina/wordbook/SystemSpeechBridge;->disconnect()V

    return-void
.end method

.method public openSettings()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 94
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda2;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 104
    return-void
.end method

.method public play(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 67
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda1;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 79
    return-void

    .line 67
    :cond_1
    :goto_0
    return-void
.end method

.method public release()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 90
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda6;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 91
    return-void
.end method

.method public stop()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 82
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge;->main:Landroid/os/Handler;

    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda4;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 87
    return-void
.end method
