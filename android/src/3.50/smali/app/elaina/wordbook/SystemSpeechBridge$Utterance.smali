.class final Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;
.super Ljava/lang/Object;
.source "SystemSpeechBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/elaina/wordbook/SystemSpeechBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Utterance"
.end annotation


# instance fields
.field hasAudio:Z

.field final id:Ljava/lang/String;

.field final retry:Z

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->id:Ljava/lang/String;

    .line 50
    iput-object p2, p0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->text:Ljava/lang/String;

    .line 51
    iput-boolean p3, p0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->retry:Z

    .line 52
    return-void
.end method
