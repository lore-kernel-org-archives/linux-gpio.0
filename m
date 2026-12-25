Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161441;
	b=hosrh2vcBCLKhbqVDyh9CFMjxSkE/IvQjqv5Puar++R6a1Zpi5TZptDuokrx06b466AC
	 SsxuEFb3O23s/1fYqCHDinJHRmyOOT2lyfbUmoLi7P0AzKPxqub7jQ5rp6Xn4upWFeuXc
	 N9mkQ2el7+PFty/BpMWVzfKb66yIPN4YmtYGGnJ4yhLDzcfuVcAbG1bTZVldBosxBwH/e
	 6w/2YTKYL5WlyNtgCyj7zlDEVp1GGxDUOJVYGZN3LG7l4hs04UWcoldL5Dojt0ji9n2h4
	 CyL1Dc7AZAtcMl9cl600LPZlxayZF9iQdVuFym3e/xP3RL0ixHzSLRYYMtfu24dlx5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fCbOnIbCe25hrVg1eOizQf80g5a3cT6h8Gpx6WfL9pw=;
	b=Uqie2fD/0NIyySb7Pr15el7TzRWDVIS1wmnx9kVjBfXZEtAbrSsuSTv/06jeWXrAZwZL
	 htluxPFn0gGY3AivHPi3FQbwkQfGzaB96erJABWxKCG0/SMo3MxDHMb8b1KtNK+JlYCn5
	 6/JWTTWInkpGkGUJCqqyf06ohnkDZXaliAtF46EK7MAYsTGhmoIcNjoAcA5kQ+ggKbW6q
	 CzT/3IoTC9Z3cNZDEiClqoUlKaVXuy6M0ESezPfxxVHnRR3DETeR99B7NMoPFRCej7PA7
	 LArUekyeumcyLerMIHxvYC53IOnOjJl5+FhMWOK3w0lJoR6sh7/Wy+tQDBG7Y7yAIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ53mp0D;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A61606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 01:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A61606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ53mp0D
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2269182f8f.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161439; x=1798766239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCbOnIbCe25hrVg1eOizQf80g5a3cT6h8Gpx6WfL9pw=;
        b=NJ53mp0DK1dy3///1byOW+WGU/vuFOcfP88HW4pHnNrgGxzrA5jiuZfERApWSSNq8g
         T7RpYnS35M+4aQjpglkRBICf4MthHB/mmgIVXNMqo3jvG4QNYq3yCHsAayksz0PuAsmq
         qLh/BYbZ945GjUvTSJSwmcfS5w8DSg9GxhjRLp8HMa6bv2v6TNM3oJblyVD7NHgqxc3g
         Yz7mplomYyq2GYvlaLRDfgw2DpvFm9MNHxIUObAKQrpJhwc55XZUXnvWuHf5P0DqSwCJ
         XzA/zBTAqm/CS9EU1SRKdDiVXizAmpY6CrOIIKormT/taNlPiMvYm4pGvW8pjFTwr4TS
         FuiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161439; x=1798766239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCbOnIbCe25hrVg1eOizQf80g5a3cT6h8Gpx6WfL9pw=;
        b=sooAsFvs3K0PetM7UZgvYM3y5jCTu3k9A0Af4Qu3RgvAu/c3auZLgNIIP6DeZy5kFe
         znDY9JDXkkHsJqBQTkn7DjKYSDrJ9qus+fIntQj/ofryimhE8fp5sP0UrL61LwriFdRH
         glsWTIIk4R4u99HgLTCDMtpQP1axJjLkKmEJfxG3AW0jyHbquszsESunG+rBRDcxjb/J
         fcBvnPZyFPQuhwrUcFCYd+N0cmtE0HDWRJEfNRpVRRXSL7smCFR0mKKQZkG+MLPECfRB
         EZcZUDuems5K+TJfFPnjfQX7YODjL7Qmo0FNM0AyoNdClaP/9KyYM3D0UUUsRNpu7q4d
         TZtA==
X-Forwarded-Encrypted: i=1; AL+hErHY6S6m9fFoJSlJcxHWhnHeaWEG7XxSRHn5299HzPDzldMQxhfd4/73CJL0RetwWlsMOxy2BcZ/KEHP@vger.kernel.org
X-Gm-Message-State: AB4q+uGsf1p1v8VdpjijV6spgl3wYgCtQmy7rd2Zbj7ROFQ1E4hsDXvt
	eBZPIt3UO8w5F1uEkPc7vmXwODjY8EZK2Q6BQ2TVl/EmywczpUJLVwl4
X-Gm-Gg: AZFdTZfs/S9zwW/Sl+JT6fNthQzjqDLqqsKIPajpHiqRH9xWkTnsNZQ72RIhHjbQP7L
	YzUCjMrBBTEDDQuo8bkoDPve2ee0YR2rsxNAiTgxt8BaokZmul/ckLwa3fqZgQJpXRvlv5Xkp0g
	COIi5fl9hdgv9XjJAXg5uvN7+qiAnMmr9H9nWnYg6N/aNKoCd14nBIGipahAA1ddbXDG+Ocpr0e
	ornZ+lzOklkv0yM1mxYPOx0W8EOuyO8ATQ2bcaNMDHViEmMTqAm59G80uCcFEbM8uRLEDdLUxRA
	lT3u0GMmOisM80yLuFBsmZGXL/d+SKU53mzOxj6u+OezhpE96aLjtJcqfEGk79Ao7c1h2tnaCsg
	CpeuyRhpW2m6AteIKpDXlQc3ln8wW6RbQU1gV9/q3zCpRwYl+O/Qm35juxiDhBL+LwpvHpGoH2B
	1SP+4et7MmJIyiLwvCvrYoDFWF2AWyspy5e+Bp6wlXGC/+NVg6SeAXUzdTvt1+GNUB9UvmQIcBV
	ti2FvivyaXJFkKZi1WXPaO2trfeBQ5cWSG43qXa7aGQDY0Iv4DJe0mGFq7xN1zAirJjLWs5k82o
	eNE5uVsO9fG0JmKnT7v7bXsmwLcrZDlZJr83V23nDxoII+xAdUPT9eDYdCEqKMTXdifCpbUqu5v
	minhKj0liP545gzTNAwtz+rPjC02k/qkI+yM=
X-Received: by 2002:adf:ffc4:0:b0:4ef:f877:a9cf with SMTP id ffacd0b85a97d-4eff877a9ebmr17112208f8f.27.1798161438683;
        Thu, 24 Dec 2026 17:17:18 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:17 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v7 05/10] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Fri, 25 Dec 2026 02:16:54 +0100
Message-ID: <20261225011659.702203-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some boards supply the button ladder from another codec. Allow
the machine driver to provide a readiness check and a settling
interval. Check the supply again after settling. An unavailable
supply leaves keys disabled without losing the jack report.

The switch and supplier can resume in either order. Pause reports
before poweroff and restart once both have resumed. Wait for D0
without polling the switch or consuming the I/O retry budget.
Avoid repeating an unchanged jack report when the timer expires.

Cancel stale timers and reset the retry budget on entry to the
bias wait. Ignore dispatched workers until notified.
Wait for the supplier to notify the switch on DSP release. Queue
work from the notifier so DAPM never waits for the switch lock.

Sashiko raised ordering and lifetime issues. OpenAI Codex assisted
with code, regression tests and descriptions.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 157 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  29 +++++++
 2 files changed, 174 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index e2f50a137a31b..d08df0f651706 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -12,6 +12,7 @@
 #include <linux/input.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/notifier.h>
 #include <linux/regmap.h>
 #include <linux/acpi.h>
 #include <linux/workqueue.h>
@@ -32,13 +33,19 @@ struct ts3a227e {
 	enum {
 		TS3A227E_IDLE,
 		TS3A227E_WAIT_CARD,
+		TS3A227E_WAIT_BIAS,
+		TS3A227E_SETTLING,
 		TS3A227E_ARMED,
 		TS3A227E_RETRY,
 	} phase;
 	unsigned int retries;
+	bool paused;
 	bool suspended;
 	struct snd_card *card;
+	const struct ts3a227e_bias *bias;
 	unsigned int wait_shift;
+	struct notifier_block bias_nb;
+	struct work_struct bias_work;
 	bool retry_queued;
 	bool bound;
 	int reported;
@@ -247,7 +254,7 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 {
 	if (err != -EAGAIN)
 		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
-	if (!ts->jack || !ts->online || ts->suspended)
+	if (!ts->jack || !ts->online || ts->paused || ts->suspended)
 		return;
 
 	ts3a227e_release_buttons(ts);
@@ -297,8 +304,34 @@ static int ts3a227e_enable_keys(struct ts3a227e *ts)
 	return 0;
 }
 
+static int ts3a227e_arm(struct ts3a227e *ts, bool settled)
+{
+	int ret;
+
+	if (ts->bias) {
+		ret = ts->bias->check(ts->bias->component, !settled);
+		if (ret > 0) {
+			/* Only the supplier should restart a bias wait. */
+			cancel_delayed_work(&ts->key_work);
+			ts->retry_queued = false;
+			ts->retries = 0;
+			ts->phase = TS3A227E_WAIT_BIAS;
+			return 0;
+		}
+		if (ret)
+			return ret;
+		if (!settled) {
+			ts->phase = TS3A227E_SETTLING;
+			ts3a227e_queue(ts, ts->bias->settle_ms);
+			return 0;
+		}
+	}
+
+	return ts3a227e_enable_keys(ts);
+}
+
 /* A positive result means the latched keys belong to this accessory. */
-static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
+static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc, bool settled)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
@@ -330,7 +363,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
@@ -373,7 +406,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		return ret;
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts))
@@ -386,7 +419,8 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -440,8 +474,9 @@ static void ts3a227e_key_work(struct work_struct *work)
 	if (delayed_work_pending(&ts->key_work))
 		return;
 	ts->retry_queued = false;
-	if (!ts->online || !ts->jack || ts->suspended ||
-	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended ||
+	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED ||
+	    ts->phase == TS3A227E_WAIT_BIAS)
 		return;
 
 	ret = ts3a227e_process_events(ts, true, &handled);
@@ -462,7 +497,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->reported = -1;
@@ -521,6 +556,37 @@ static int ts3a227e_register(struct snd_device *dev)
 	return 0;
 }
 
+static void ts3a227e_bias_work(struct work_struct *work)
+{
+	struct ts3a227e *ts = container_of(work, struct ts3a227e, bias_work);
+
+	guard(mutex)(&ts->lock);
+	if (ts->phase == TS3A227E_WAIT_BIAS && ts->online && ts->jack &&
+	    !ts->paused && !ts->suspended) {
+		ts->phase = TS3A227E_WAIT_CARD;
+		ts3a227e_queue(ts, 0);
+	}
+}
+
+static int ts3a227e_bias_ready(struct notifier_block *nb,
+			       unsigned long event, void *data)
+{
+	struct ts3a227e *ts = container_of(nb, struct ts3a227e, bias_nb);
+
+	/* The supplier may be completing work awaited by DAPM. */
+	queue_work(system_freezable_wq, &ts->bias_work);
+	return NOTIFY_OK;
+}
+
+static void ts3a227e_unsubscribe(struct ts3a227e *ts)
+{
+	if (!ts->bias)
+		return;
+
+	blocking_notifier_chain_unregister(ts->bias->ready, &ts->bias_nb);
+	ts->bias = NULL;
+}
+
 /* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
 static int ts3a227e_disconnect(struct snd_device *dev)
 {
@@ -529,6 +595,7 @@ static int ts3a227e_disconnect(struct snd_device *dev)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -542,6 +609,7 @@ static int ts3a227e_free(struct snd_device *dev)
 	ts->card = NULL;
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
@@ -552,7 +620,8 @@ static const struct snd_device_ops ts3a227e_jack_ops = {
 	.dev_disconnect = ts3a227e_disconnect,
 };
 
-static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack,
+				const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -568,7 +637,19 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 		ts->card = jack->card->snd_card;
 	}
 
+	ts3a227e_unsubscribe(ts);
+	if (bias) {
+		ts->bias_nb.notifier_call = ts3a227e_bias_ready;
+		ret = blocking_notifier_chain_register(bias->ready, &ts->bias_nb);
+		if (ret) {
+			ts->jack = NULL;
+			ts3a227e_stop(ts);
+			return ret;
+		}
+		ts->bias = bias;
+	}
 	ts->jack = jack;
+	ts->paused = false;
 	ts->buttons_held = 0;
 	ts->reported = -1;
 	ts->wait_shift = 0;
@@ -586,12 +667,13 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	return 0;
 }
 
-static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack,
+			 const struct ts3a227e_bias *bias)
 {
 	int ret;
 
 	scoped_guard(mutex, &ts->lock) {
-		ret = ts3a227e_bind_locked(ts, jack);
+		ret = ts3a227e_bind_locked(ts, jack, bias);
 		if (ret || !jack || ts->online || !ts->card->registered)
 			return ret;
 	}
@@ -600,6 +682,53 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	return snd_device_register(jack->card->snd_card, ts);
 }
 
+/**
+ * ts3a227e_set_bias_jack - register a jack controlling its microphone bias
+ * @component: headset switch
+ * @jack: jack, or NULL to detach
+ * @bias: machine-owned configuration valid until detach
+ *
+ * Return: zero on success or a negative error code.
+ */
+int ts3a227e_set_bias_jack(struct snd_soc_component *component,
+			   struct snd_soc_jack *jack, const struct ts3a227e_bias *bias)
+{
+	if (jack && (!bias || !bias->check || !bias->component ||
+		     !bias->ready || !bias->settle_ms))
+		return -EINVAL;
+
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, jack ? bias : NULL);
+}
+EXPORT_SYMBOL_GPL(ts3a227e_set_bias_jack);
+
+/**
+ * ts3a227e_pause_jack - stop jack reporting while the bias supplier sleeps
+ * @component: headset switch
+ * @pause: true before card suspend, false on card resume
+ *
+ * Return: zero on success or a negative error if the switch cannot stop.
+ */
+int ts3a227e_pause_jack(struct snd_soc_component *component, bool pause)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	int ret = 0;
+
+	guard(mutex)(&ts->lock);
+	if (!ts->jack || ts->paused == pause)
+		return 0;
+
+	if (pause) {
+		ret = ts3a227e_pause(ts);
+		if (!ret)
+			ts->paused = true;
+	} else {
+		ts->paused = false;
+		ts3a227e_restart(ts);
+	}
+	return ret;
+}
+EXPORT_SYMBOL_GPL(ts3a227e_pause_jack);
+
 /**
  * ts3a227e_enable_jack_detect - Specify a jack for event reporting
  *
@@ -613,7 +742,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -760,6 +889,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
+	ret = devm_work_autocancel(dev, &ts3a227e->bias_work, ts3a227e_bias_work);
+	if (ret)
+		return ret;
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
diff --git a/sound/soc/codecs/ts3a227e.h b/sound/soc/codecs/ts3a227e.h
index 3565e5931ca63..16cd2dc461173 100644
--- a/sound/soc/codecs/ts3a227e.h
+++ b/sound/soc/codecs/ts3a227e.h
@@ -8,7 +8,36 @@
 #ifndef _TS3A227E_H
 #define _TS3A227E_H
 
+#include <linux/types.h>
+
+struct blocking_notifier_head;
+struct snd_soc_component;
+struct snd_soc_jack;
+
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack);
 
+/**
+ * struct ts3a227e_bias - machine-owned headset button supply
+ * @component: supplier valid until jack detach
+ * @check: sleepable readiness check under the switch mutex, before and
+ *     after settling. The second argument permits repairs only before
+ *     settling. Return zero when ready, a positive value to wait for the
+ *     supplier, or a negative error for bounded retry. Do not call back
+ *     into the switch.
+ * @ready: supplier notification after a positive check can be retried
+ * @settle_ms: minimum time between successful checks, in milliseconds
+ */
+struct ts3a227e_bias {
+	struct snd_soc_component *component;
+	int (*check)(struct snd_soc_component *component, bool repair);
+	struct blocking_notifier_head *ready;
+	unsigned int settle_ms;
+};
+
+int ts3a227e_set_bias_jack(struct snd_soc_component *component,
+			   struct snd_soc_jack *jack, const struct ts3a227e_bias *bias);
+
+int ts3a227e_pause_jack(struct snd_soc_component *component, bool pause);
+
 #endif
