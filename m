Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322074;
	b=fWc08nHihfwkbFBXEO+o5A1FriGBsmZ8mAJ36UCLbp6bYGeDrQZeoQlXko5JnU4Bedw2
	 RcO94NNAa4l8dkF0+9JaQVM1GBW7k0ku9Gm4uuwvy00+tZOOv/sEz3x3vW+r9gC20A4Mk
	 SDx2dJfvjSGfBofOwb7CoFjK14HUdjRBz0bfaf2PYr+5jxF5sp4SPVZ6W/nSMBJS6qfU9
	 Vx73zT8RtroLKGJI3kXwi8AISz+dEffJjnWzvBOluIjBp9uxJ2GezwBw8FOdLaehCpErL
	 XmGDKBxvVeDn3g+AD46O62qOM/SRmDbPSm1oil66GfFXjlBLsYOvzSZTlynE37SihrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nlM9AXNAQZ1EYqVYj4tz1gmFeY7LgHa8WucdktWBGEY=;
	b=AUNbqAQfOLFCx6cbgjvD1BNqL+KQn81+BDyDp/axqwU9CJjdQI1WGhEEqpGUChy51zQZ
	 sgiyIp6MM1TR0s2rg3f+c/zgXbbSbbCitsEdl9VvDYtFs6eYz63Odh3nPM/WHmT8aAKVq
	 uO9aICpK7adoeQC7NPMEilBhi4DgS2z3xaMkAMhpTQGu+O97HDEflcOyH4MGvnTj+L65v
	 8nVWU4TxFKP+X5qUpxc0nKfA7exIp2EiZ2oSCAqTtpnoBvEO1byzHV3j1PLxuhbld2oGB
	 im8P0PBq3BKjNdU3vL0WprtjrV1FKfSUlrHC+nZvbwicrvV+sgvbgqkvpPka7sOzw4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqNwUy9;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6162C606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 21:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6162C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpqNwUy9
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2690369f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 13:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322072; x=1798926872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlM9AXNAQZ1EYqVYj4tz1gmFeY7LgHa8WucdktWBGEY=;
        b=cpqNwUy9xEpw4xVFKN4IXind9wMVT3J78NbFgJV4YyZrbYeSJDaflL9kWXSjmnO5i5
         diFtLLbVx6FlfcG2C+4UkCaTF9+oSRSz2lzQnb2nk2khayzRYbB661wnEH/gFGxej3Xk
         BTW/SSBUhxPOQrukCfLrvCIQOKEsq+MPomQ+HpQgisWTX3Du5vTniktiEQ1YCTpSQzB0
         RrS3+9c8CLRQMZoH0y9J2snBhW5vH72SGRFcvxLJ9AlKeecfMnPQTF48bz2N3JdcTFXj
         N/PdwPW4L2x/A1Qa/ZtFx585pTNiWjHn0sJ2y2fRZJU0mTx12jViQkwOUChFqw4OgkRV
         VeWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322072; x=1798926872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nlM9AXNAQZ1EYqVYj4tz1gmFeY7LgHa8WucdktWBGEY=;
        b=rlY3p3Az41J4TH+Kk210IxutPmARKc6rXEBODpfUabRGTRB0wj+kqBEbJsEZw9Wbhu
         PSIcaNdnMWKeVY4gzW0ZV9Rbwaz71vBKJDhkbetkKXzWZX5ifNi74yZLnHXtsZe4IiWZ
         F3Yd52AQguB9jemHWdumYSbGL9t6GWylcLmznEnzLDCG1GDxEex8epIdfLLw8JC60gu7
         WrrPLMu9RixTWpH5ofkGH6wE5XCv0xrO4zByl+wpNPKdjpKbwlsbF0cZ/1sJYPnZtlCu
         dAnC0KvfBSvBG86dLDymLqebJnSM6pU8PBjBuWp/eQYzX77yuSR5/asSEMXtmHsco7rC
         om8A==
X-Forwarded-Encrypted: i=1; AL+hErGvDCAGWyRugWlbW1HXuJ0BQn0gRK5H7JCumIQzcDJJHi8Jug0D4z/+P5uY4wJjnD1hSwRR369E5dew@vger.kernel.org
X-Gm-Message-State: AB4q+uHlxs0hPyRr8q/jtFQmgbpZ9hfRP3whEcSbe8KZ+W7HeHuUgkC2
	DThMg/rv1pnCn/AfWuYbd41xOW9SuSP4A4bnn3pgfrmLc2Q0pfx/fRN1
X-Gm-Gg: AZFdTZdhZYmXutZw3IRsHoByvUc2ISik6eoPm1Mme7sAdtuh69NSB4lsYHVshQOUw+d
	EeBQHwVI5TmzvssXlcM3B0w8kUe07E1jmo07YxmnKlymZP5hnB7T9SL0Wowih6H+BjfRePtvffW
	1d6sa+yAMVT/n0yLiXwt5VB0hH4Tg41kP6MqoqVG+QBl9QAgkDUM5Z/AFgKEGKbxKEM4Pu2QfUk
	GwDNrNbIpT1Z7BtASwcJHDj8zF9NFWwoKO8Ty7m1pvPhosQ3av376oa1FjSbaoDaK9yfbsENRhw
	V1dhs6tUBqlv8ZXdpLkd0UQ6QYJEpCPfMNsQD6j5G/7y8wZNdO7l9vrSJ8On7lESNPravYAdzsj
	CpT6kdh3J99bHNNqrMKXo41zrv66HE4trWj3x+7EAq+cc/FGB0kypt39BLUJqsqIMBfTY3xLej7
	YDJl6AzoLp80VOt4EDskv1ADm7DreqNFMDSv1VLp7HGusZyxXiGgo1LQR+OFLOhSY1DqKxq+5xv
	tx4LZUMTTkTLucVWIe41uiqH1/R27Y1M2jjiWUpgecwb506updDBMpkKUi0VQgW4/M6JsiQnl06
	3pnQgD3xKggEd2Epj6be2aQ1/u++YqateHCw1LL2/hfQjz7pJDt1xinhKQsf8od57Rwp17jrtvD
	c16pW/cu/bpiRKPSaTYHf+LcYefG9aVG3ktA/Z6ToVUTSIeiLrGrwfVxr
X-Received: by 2002:a05:6000:1788:b0:4f1:5ee8:632f with SMTP id ffacd0b85a97d-4f15ee8dd8emr6150787f8f.16.1798322071661;
        Sat, 26 Dec 2026 13:54:31 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:30 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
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
Subject: [PATCH v20 06/12] ASoC: ts3a227e: Check microphone bias before arming headset keys
Date: Sat, 26 Dec 2026 22:53:58 +0100
Message-ID: <20261226215405.1641970-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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

Reserve one bounded resample for settling after the final retry.

Cover bias errors and failed key writes with the final settling
retry. Let IRQ recovery handle a supplier returning -EAGAIN.

Sashiko raised ordering and lifetime issues. OpenAI Codex assisted
with code, regression tests and descriptions.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 171 +++++++++++++++++++++++++++++++++---
 sound/soc/codecs/ts3a227e.h |  29 ++++++
 2 files changed, 186 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index c65fe1a7353bc3cb4743ee95a87dcd5a32b054ed..097c7049ad251bfdc8b52b58ed5e5706176a7bf1 100644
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
@@ -32,12 +33,18 @@ struct ts3a227e {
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
 	struct snd_soc_jack_detector detector;
+	const struct ts3a227e_bias *bias;
+	struct notifier_block bias_nb;
+	struct work_struct bias_work;
 	/* A dequeued worker may still be waiting for the lock. */
 	enum {
 		TS3A227E_RETRY_NONE,
@@ -296,13 +303,14 @@ static void ts3a227e_done(struct ts3a227e *ts)
 }
 
 /* No subsequent interrupt is guaranteed after a read-to-clear access. */
-static void ts3a227e_recover(struct ts3a227e *ts, int err)
+static void ts3a227e_retry(struct ts3a227e *ts)
 {
-	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
-	if (!ts->jack || !ts->online || ts->suspended)
+	if (!ts->jack || !ts->online || ts->paused || ts->suspended)
 		return;
 
 	ts3a227e_release_buttons(ts);
+	if (ts->phase == TS3A227E_SETTLING)
+		ts3a227e_reserve_retry(ts, false);
 	ts->phase = TS3A227E_RETRY;
 	if (ts->retry == TS3A227E_RETRY_QUEUED)
 		return;
@@ -322,6 +330,13 @@ static void ts3a227e_recover(struct ts3a227e *ts, int err)
 	}
 }
 
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	if (err != -EAGAIN)
+		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	ts3a227e_retry(ts);
+}
+
 static int ts3a227e_enable_keys(struct ts3a227e *ts)
 {
 	unsigned int events;
@@ -374,8 +389,34 @@ resample:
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
+			ts->retry = TS3A227E_RETRY_NONE;
+			ts3a227e_reset_retries(ts);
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
@@ -391,6 +432,9 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 			return 1;
 	}
 
+	/* Cover every failure through the final bias and enable checks. */
+	if (settled)
+		ts3a227e_reserve_retry(ts, false);
 	ret = ts3a227e_disable_keys(ts);
 
 	/* Run bias notifiers even if the subsequent key enable fails. */
@@ -407,7 +451,7 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 		return 0;
 	}
 
-	return ts3a227e_enable_keys(ts);
+	return ts3a227e_arm(ts, settled);
 }
 
 /* Both latches are read-to-clear. Never replay a partial key sample. */
@@ -503,7 +547,7 @@ static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled
 	}
 
 	*handled = true;
-	if (!ts->online || !ts->jack)
+	if (!ts->online || !ts->jack || ts->paused)
 		return 0;
 
 	if (!ts3a227e_card_ready(ts)) {
@@ -521,7 +565,8 @@ sample:
 		if (ret)
 			return ret;
 
-		ret = ts3a227e_update_state(ts, acc);
+		ret = ts3a227e_update_state(ts, acc, work && !changed &&
+					    ts->phase == TS3A227E_SETTLING);
 		if (ret <= 0)
 			return ret;
 	}
@@ -579,8 +624,9 @@ static void ts3a227e_key_work(struct work_struct *work)
 		return;
 	if (ts->retry == TS3A227E_RETRY_QUEUED)
 		ts->retry = TS3A227E_RETRY_NONE;
-	if (!ts->online || !ts->jack || ts->suspended ||
-	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended ||
+	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED ||
+	    ts->phase == TS3A227E_WAIT_BIAS)
 		return;
 
 	ret = ts3a227e_process_events(ts, true, &handled);
@@ -593,7 +639,7 @@ static void ts3a227e_restart(struct ts3a227e *ts)
 	bool handled;
 	int ret;
 
-	if (!ts->online || !ts->jack || ts->suspended)
+	if (!ts->online || !ts->jack || ts->paused || ts->suspended)
 		return;
 
 	ts->pending_report = false;
@@ -654,6 +700,37 @@ static void ts3a227e_ready(struct snd_soc_jack_detector *detector)
 	}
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
 static int ts3a227e_disconnect(struct snd_soc_jack_detector *detector)
 {
@@ -662,11 +739,13 @@ static int ts3a227e_disconnect(struct snd_soc_jack_detector *detector)
 	guard(mutex)(&ts->lock);
 	ts->online = false;
 	ts->jack = NULL;
+	ts3a227e_unsubscribe(ts);
 	ts->buttons_held = 0;
 	return ts3a227e_stop(ts);
 }
 
-static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack,
+				const struct ts3a227e_bias *bias)
 {
 	int ret;
 
@@ -685,8 +764,20 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	if (ts->online && ts->jack)
 		ts3a227e_release_buttons(ts);
 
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
 	ts->pending_report = false;
+	ts->paused = false;
 	ts->buttons_held = 0;
 	ts->reported = -1;
 	ts3a227e_reset_retries(ts);
@@ -702,11 +793,59 @@ static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
 	return 0;
 }
 
-static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack,
+			 const struct ts3a227e_bias *bias)
+{
+	guard(mutex)(&ts->lock);
+	return ts3a227e_bind_locked(ts, jack, bias);
+}
+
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
 {
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	int ret = 0;
+
 	guard(mutex)(&ts->lock);
-	return ts3a227e_bind_locked(ts, jack);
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
 }
+EXPORT_SYMBOL_GPL(ts3a227e_pause_jack);
 
 /**
  * ts3a227e_enable_jack_detect - Specify a jack for event reporting
@@ -721,7 +860,7 @@ static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack, NULL);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
@@ -858,6 +997,10 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
index 3565e5931ca633890177d7a858ffd7ac8199a2b5..16cd2dc4611737b0a2048b8e5a548c7bd58f7b43 100644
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
