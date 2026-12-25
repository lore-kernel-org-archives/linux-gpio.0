Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234043;
	b=hk9rATuZPzWj8psW81QHtMNl29JIwrsNqhcE9d/sj+B8qLoTOvB4sJrSg9wLRfSMbH6O
	 VZs3LllJ8mSKSerazOHRk4Th8Y3L3AQHbsmPAjRF+D2l19ZcGJCpifMsteb0v43za6oJS
	 v9PnuHZj5+KSYSok7hTd04qbehxhvQVfDYfYJlN6G4JWWKP1p0riRKu7Sj/bv0MyNoj0Z
	 tnDwz+76gZMK3Grz+YIyh6HloIrWWpakF7rPihDDPUdrwGqhjMPuTFg4VP8v+QYpXNgPb
	 +0UNjAjtuxFfi1fNEofVVFBkf9h9x4Xk5km+D9ECQ0kXHDgr9wF9q6ZY48F1oodpqWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fNFlk34YWs8LmQMOnvye543rMwaEBzTQs6/VfnBS+RQ=;
	b=Em/di90D3lq1WbPePYuvTWZUjScN+VXW9HtSV/YKO7AkdR5SSsYvAviDVjtxwK+62dNr
	 6KCoGZNF8B7mMsvIoDLSPhQEPIxPju6uN+p47G1bIyCj8j/bReKNZ+u1f0LdTTkmsC9wL
	 LtkUn9N3x17YPgC181czc7ySN/b/E28Kz4E6byZKroNVQIKPlFSYog7ZA7UUalcrCCnyy
	 dTYpKu+HvAeNQzzqYZilBrt7QML65h9o42nFX3LPVwxVKD9iKTXApj2bVxO/H3tywWiyt
	 eLJdPTIxW9lScCXDIHpA37Tf/HCYOay3bPFIlukYZBEw7pXv4tOUUavdnBQqIaZcwwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/7+vUyz";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E27606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 21:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/7+vUyz
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso25951955e9.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 13:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234041; x=1798838841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNFlk34YWs8LmQMOnvye543rMwaEBzTQs6/VfnBS+RQ=;
        b=P/7+vUyzcUFDY5ETPho1H+u7RhVtDmgLjPoqIWYCtgah4kq1veh2O1Kg1LCQ1df7PA
         X+nXr6hPVt1JDfvfFuhRJSqp1AZKNaX8sg+PiCeJrjy7UomXFqzBgEJfTRQa/gOvBso5
         AbI8AYxQe7fupWyHLySSZscZaOWa7uwMIJEZfmPMsLq3O7Cgd4xwe8Lgka9HnNmodFoQ
         MsSdDEZ97K/SYBlntR7/GhVi/L0mRJo1XzMDhNacKfKPs2oSRhH2zMK8x1gYTSOWbxsv
         Zkao06sNHFJDCTM4Ezyt4xzGya4Ln9jI33MZKUMlDcxD+WXgOpDMg+o4KITxvhf5D0aB
         13PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234041; x=1798838841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fNFlk34YWs8LmQMOnvye543rMwaEBzTQs6/VfnBS+RQ=;
        b=pOCXZg+SUMHY6fcj2hOVzeyThkjvezKfwEwVMTp8TlMZBlDXsbzzCBkpyxvxoZKEFP
         JwvmEToYdAy7bCxZ6kMire4qRDGMe/FzI39D2Z2xsatbhV4tQcMHfVWm1vFinVE3Iluo
         syTNtdT7K/+KUhVEaW5+Q53SIcbJe1apqPuAhkGmwsKu/pr5vsqFdAR+JedJMnYZh2d4
         4mmDBARd5xdIbmfUnfiLjX5bTj6LB1UOQw7uHRQEwmjPHyCQwVscN5FZRYhJXXcO2xby
         rV54SizAw5HnTVd7EqwueJj4kIcXl8JEd+IdkQ51f3WBoV7VESGyRTueS1aaWUB8PFxB
         5dMA==
X-Forwarded-Encrypted: i=1; AL+hErEGndffhdTJtlbTognU/lzMhnhaVKwNYEHQvUy5+7ttZjwwFCvMbnE2foxfN4D6a4ViqdItdvHdLDih@vger.kernel.org
X-Gm-Message-State: AB4q+uEXrvLZRWUfMf3JjmDxveuPmwwqzQ4oyrOLFJy+z7YHkkOp85fN
	kYfNMXFBGwl4VgeUhs6N4xhQQTe6SJ/9Ooi2UiFIC+odD9LLmmMprth/
X-Gm-Gg: AZFdTZfQt11x90rAxeR+CzeegKeNCjui8z2rI7jIicEVNzwsB5ZV5NwhOoB8ytPZ+ts
	gtpbF96agm/ZGDTtss1FugjRUEXUMx2Nw+R+DZqTJcDs7XYmimyjOaEAD9XhtNLY6cyJL0PjPeL
	6CMfUg8K8RLLkD4VG39g2vp21eRt2CRpkzphgh4qqUtq5pcScP8ovxeNzysgU340FrVGvWzaFMV
	I6ExiIXIehgdSMvljSAzyMEezwM/rVlRpno2coBS54OBcKR4zmV1ncXPgtaZVCwUt4XvIAHqCzP
	1ABsOKSY649acSOfz4znll1BTond+LgHkWeojdRtawyoAzAcELYqSu3fY1b5D8VsmgmVmoZsYyF
	wZn6NsHXtP4AEsIH4bdhXZXVz2/ZwByBl+FAH9vyRUE1GGwOkrjq+kFzYcXUnARraTfxxv+bHCO
	Fkp8qamMwL7YrPL6y7RZ8KLT2+XH5p0OHe5DDqU6JGNzM4Arv85cM73zDcQ2lNcaT3LbsYZ99Jx
	N2Pc3qPmDb9TTxBPW/JPu+kaUSbTTWy6LS9fg2quikO8fR78kghKVOTOYZffIj7XYerczFlp3qL
	TiVkWGDlg/zJmmGLK7GdWdMvnsjAlz9kAJIc1J+NbqjCApcdmb/YtxckWOdi7nLjEgudB7t7w4d
	7spoxsGQGScK27DcOIK19vYnp9gowtTF3ZuQ=
X-Received: by 2002:a05:600c:e543:b0:4bd:8bad:b53a with SMTP id 5b1f17b1804b1-4bdcf85bd3amr159796795e9.2.1798234040939;
        Fri, 25 Dec 2026 13:27:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:19 -0800 (PST)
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
Subject: [PATCH v11 03/10] ASoC: ts3a227e: Recover jack state after failed register reads
Date: Fri, 25 Dec 2026 22:26:58 +0100
Message-ID: <20261225212705.67862-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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

Check accessory status before publishing the component. An error
would otherwise pass an undefined value to the jack state handler.

Reading the interrupt registers acknowledges events. There may be
no further interrupt after an I/O failure. Retry non-destructive
reads once and schedule up to three delayed recovery attempts.
Return IRQ_NONE if the key latch read failed and no accessory
change was acknowledged.

Serialize recovery with the IRQ thread, jack registration and PM.
Release held buttons on errors and discard uncertain key events.
Publish the last sample if key disable retries run out. Give a failed pause
a fresh recovery budget when suspend aborts.
Keep the jack registered on transient I/O errors. Report microphone
presence before enabling buttons so a failed enable cannot suppress
the insertion or prevent the machine notifier from supplying bias.

Start a new retry budget when acknowledging an accessory change.
Only charge a retry when the card is ready for register I/O. If a
new interrupt fails after exhaustion, allow one resample at maximum
backoff even if the failure occurred after reading either latch.

If the card leaves D0 during a successful read, wait for the card
rather than charging an I/O failure. This also covers loss of D0
on the final retry and lets the driver log I2C -EAGAIN errors.

Use ALSA registration and disconnect callbacks to keep recovery
within the lifetime of the card's DAPM widgets.
Retry key disable synchronously before suspend.

Clear the card pointer on ALSA free even if registration failed.
Use the core bind check once per registration. Cap the wait,
since the final D0 transition need not generate an interrupt.
Keep the input capabilities of a registered jack on late attach.
Release held keys before detaching or replacing an online jack.

Release held buttons even when the card enters D3hot before the
switch suspends. Release through
the jack helper to avoid waking board notifiers during suspend.
Check the last reported button state because a sampled release may
have raced with suspend. Use the D0-only helper for full reports.

Discard a deferred sample across a new accessory event or a PM
restart. Never report a previous attachment on retry exhaustion.

Sashiko reported lost events and error handling problems. OpenAI
Codex assisted with the code, regression tests and message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 609 +++++++++++++++++++++++++++++++-----
 1 file changed, 532 insertions(+), 77 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19469f..e54320cc4cca5 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -5,12 +5,16 @@
  * Copyright (C) 2014 Google, Inc.
  */
 
+#include <linux/devm-helpers.h>
+#include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/input.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/acpi.h>
+#include <linux/workqueue.h>
 
 #include <sound/core.h>
 #include <sound/jack.h>
@@ -24,6 +28,24 @@ struct ts3a227e {
 	struct snd_soc_jack *jack;
 	bool plugged;
 	bool mic_present;
+	struct mutex lock; /* Serializes IRQ, work, PM and jack registration. */
+	enum {
+		TS3A227E_IDLE,
+		TS3A227E_WAIT_CARD,
+		TS3A227E_ARMED,
+		TS3A227E_RETRY,
+	} phase;
+	unsigned int retries;
+	bool suspended;
+	struct snd_card *card;
+	unsigned int wait_shift;
+	bool retry_queued;
+	bool pending_report;
+	bool resampled;
+	bool bound;
+	int reported;
+	bool online;
+	struct delayed_work key_work;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -37,12 +59,10 @@ static const int ts3a227e_buttons[] = {
 };
 
 #define TS3A227E_NUM_BUTTONS 4
-#define TS3A227E_JACK_MASK (SND_JACK_HEADPHONE | \
-			    SND_JACK_MICROPHONE | \
-			    SND_JACK_BTN_0 | \
-			    SND_JACK_BTN_1 | \
-			    SND_JACK_BTN_2 | \
-			    SND_JACK_BTN_3)
+#define TS3A227E_BUTTON_MASK (SND_JACK_BTN_0 | SND_JACK_BTN_1 | \
+			      SND_JACK_BTN_2 | SND_JACK_BTN_3)
+#define TS3A227E_JACK_MASK (SND_JACK_HEADPHONE | SND_JACK_MICROPHONE | \
+			    TS3A227E_BUTTON_MASK)
 
 /* TS3A227E registers */
 #define TS3A227E_REG_DEVICE_ID		0x00
@@ -150,14 +170,81 @@ static bool ts3a227e_volatile_reg(struct device *dev, unsigned int reg)
 	}
 }
 
-static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
+/* Only retry non-destructive reads after acknowledging a jack interrupt. */
+static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
+			       unsigned int *val)
 {
-	unsigned int i;
-	int report = 0;
+	int ret;
+
+	ret = regmap_read(ts->regmap, reg, val);
+	if (ret)
+		ret = regmap_read(ts->regmap, reg, val);
+
+	return ret;
+}
+
+/* Serialize jack reports, PM and all switch transactions with ts->lock. */
+static void ts3a227e_queue(struct ts3a227e *ts, unsigned int delay_ms)
+{
+	ts->retry_queued = ts->phase == TS3A227E_RETRY;
+	mod_delayed_work(system_freezable_wq, &ts->key_work,
+			 msecs_to_jiffies(delay_ms) + 1);
+}
+
+static int ts3a227e_disable_keys(struct ts3a227e *ts)
+{
+	ts->phase = TS3A227E_IDLE;
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+}
 
-	if (!ts3a227e->jack)
+static bool ts3a227e_card_ready(struct ts3a227e *ts)
+{
+	struct snd_soc_card *card = ts->jack->card;
+
+	if (!ts->bound) {
+		if (!snd_soc_card_is_bound(card))
+			return false;
+		ts->bound = true;
+	}
+
+	return snd_power_get_state(card->snd_card) == SNDRV_CTL_POWER_D0;
+}
+
+static void ts3a227e_release_buttons(struct ts3a227e *ts)
+{
+	/* A release sampled just as the card left D0 may not have reached ALSA. */
+	ts->buttons_held = 0;
+	if (ts->reported == -1 || !(ts->reported & TS3A227E_BUTTON_MASK))
 		return;
 
+	ts->reported &= ~TS3A227E_BUTTON_MASK;
+	snd_soc_jack_release_buttons(ts->jack, TS3A227E_BUTTON_MASK);
+}
+
+static void ts3a227e_wait_card(struct ts3a227e *ts)
+{
+	ts3a227e_release_buttons(ts);
+	ts->pending_report = false;
+	ts->phase = TS3A227E_WAIT_CARD;
+	if (delayed_work_pending(&ts->key_work))
+		return;
+
+	ts3a227e_queue(ts, 20 << ts->wait_shift);
+	if (ts->wait_shift < 6)
+		ts->wait_shift++;
+}
+
+static void ts3a227e_reset_retries(struct ts3a227e *ts)
+{
+	ts->retries = 0;
+	ts->resampled = false;
+}
+
+static bool ts3a227e_jack_report(struct ts3a227e *ts3a227e)
+{
+	unsigned int i;
+	int report = 0;
+
 	if (ts3a227e->plugged)
 		report = SND_JACK_HEADPHONE;
 	if (ts3a227e->mic_present)
@@ -166,67 +253,413 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 		if (ts3a227e->buttons_held & (1 << i))
 			report |= ts3a227e_buttons[i];
 	}
-	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
+	if (report == ts3a227e->reported)
+		return true;
+
+	if (!snd_soc_jack_report_if_active(ts3a227e->jack, report, TS3A227E_JACK_MASK)) {
+		/* The read succeeded but the card left D0 before the report. */
+		ts3a227e_reset_retries(ts3a227e);
+		ts3a227e_wait_card(ts3a227e);
+		return false;
+	}
+
+	ts3a227e->reported = report;
+	return true;
+}
+
+/* One last resample if a read-to-clear access lost a new event. */
+static void ts3a227e_reserve_retry(struct ts3a227e *ts)
+{
+	if (ts->retries == 3 && !ts->resampled) {
+		ts->resampled = true;
+		ts->retries--;
+	}
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+static void ts3a227e_done(struct ts3a227e *ts)
 {
-	bool plugged, mic_present;
+	cancel_delayed_work(&ts->key_work);
+	ts->retry_queued = false;
+	ts3a227e_reset_retries(ts);
+}
 
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
+/* No subsequent interrupt is guaranteed after a read-to-clear access. */
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	if (!ts->jack || !ts->online || ts->suspended)
+		return;
 
-	ts3a227e->plugged = plugged;
+	ts3a227e_release_buttons(ts);
+	ts->phase = TS3A227E_RETRY;
+	if (!ts->retry_queued && ts->retries < 3)
+		ts3a227e_queue(ts, 20 << ts->retries);
+
+	/* Preserve bias while retrying, even on the first sample after wake. */
+	if (ts->retries == 3 && ts->pending_report) {
+		ts->pending_report = false;
+		ts3a227e_jack_report(ts);
+	}
+}
+
+static int ts3a227e_enable_keys(struct ts3a227e *ts)
+{
+	unsigned int events;
+	int ret;
 
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
+	/* Jack notification and bias checks may sleep across a swap. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret) {
+		ts3a227e_reserve_retry(ts);
+		return ret;
+	}
+	if (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))
+		goto resample;
+
+	ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+				 KP_ENABLE, KP_ENABLE);
+	if (ret)
+		return ret;
+
+	/* A replacement may have arrived after we sampled the accessory. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret || (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))) {
+		int disable = ts3a227e_disable_keys(ts);
+
+		if (ret) {
+			ts3a227e_reserve_retry(ts);
+			return ret;
 		}
+		ts3a227e_reset_retries(ts);
+		if (disable)
+			return disable;
+		goto resample;
+	}
+
+	ts->phase = TS3A227E_ARMED;
+	ts3a227e_done(ts);
+	return 0;
+
+resample:
+	ts3a227e_reset_retries(ts);
+	ts->phase = TS3A227E_WAIT_CARD;
+	ts3a227e_queue(ts, 0);
+	return 0;
+}
+
+/* A positive result means the latched keys belong to this accessory. */
+static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
+{
+	bool plugged = acc & JACK_INSERTED;
+	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	int ret;
+
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
+		return 1;
+
+	ret = ts3a227e_disable_keys(ts);
+
+	/* Run bias notifiers even if the subsequent key enable fails. */
+	ts->plugged = plugged;
+	ts->mic_present = mic;
+	ts->buttons_held = 0;
+	ts->pending_report = !!ret;
+	if (ret)
+		return ret;
+	if (!ts3a227e_jack_report(ts))
+		return 0;
+	if (!mic) {
+		ts3a227e_done(ts);
+		return 0;
 	}
+
+	return ts3a227e_enable_keys(ts);
+}
+
+static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
+{
+	unsigned int events, keys, acc, i;
+	bool changed;
+	int ret;
+
+	/* Do not poll read-to-clear latches while waiting for the card. */
+	if (work && !ts3a227e_card_ready(ts))
+		goto wait_card;
+
+	/*
+	 * Leave the counter untouched in D3. The first D0 sample starts
+	 * a new recovery window even if suspend was aborted before PM
+	 * could restart this switch.
+	 */
+	if (work && ts->phase == TS3A227E_WAIT_CARD)
+		ts3a227e_reset_retries(ts);
+
+	if (work && ts->phase == TS3A227E_RETRY) {
+		if (ts->retries >= 3)
+			return 0;
+		ts->retries++;
+	}
+
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret)
+		return ret;
+
+	changed = events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
+	*handled = changed;
+	if (changed) {
+		ts->pending_report = false;
+		ts3a227e_reset_retries(ts);
+	}
+
+	ret = regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &keys);
+	if (ret)
+		return ret;
+
+	*handled = true;
+	if (!ts->online || !ts->jack)
+		return 0;
+
+	if (!ts3a227e_card_ready(ts)) {
+		/* Both latches were read. Give the D0 resample a fresh budget. */
+		ts3a227e_reset_retries(ts);
+		goto wait_card;
+	}
+
+	ts->wait_shift = 0;
+	if (work || changed || ts->phase == TS3A227E_RETRY ||
+	    ts->phase == TS3A227E_WAIT_CARD) {
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
+		if (ret)
+			return ret;
+
+		ret = ts3a227e_update_state(ts, acc);
+		if (ret <= 0)
+			return ret;
+	}
+
+	if (ts->phase != TS3A227E_ARMED || !keys)
+		return 0;
+
+	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
+		if (keys & PRESS_MASK(i))
+			ts->buttons_held |= BIT(i);
+		if (keys & RELEASE_MASK(i))
+			ts->buttons_held &= ~BIT(i);
+	}
+	ts3a227e_jack_report(ts);
+	return 0;
+
+wait_card:
+	ts3a227e_wait_card(ts);
+	return 0;
 }
 
 static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 {
-	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
-	struct regmap *regmap = ts3a227e->regmap;
-	unsigned int int_reg, kp_int_reg, acc_reg, i;
-	struct device *dev = ts3a227e->dev;
+	struct ts3a227e *ts = data;
+	bool handled = false;
 	int ret;
 
-	/* Check for plug/unplug. */
-	ret = regmap_read(regmap, TS3A227E_REG_INTERRUPT, &int_reg);
-	if (ret) {
-		dev_err(dev, "failed to clear interrupt ret=%d\n", ret);
+	guard(mutex)(&ts->lock);
+	if (ts->suspended)
 		return IRQ_NONE;
+
+	ret = ts3a227e_process_events(ts, false, &handled);
+	if (ret) {
+		/*
+		 * Either latch may have cleared before this IRQ failed.
+		 * After exhaustion allow one resample at maximum backoff.
+		 * Retriggers share the pending timer.
+		 */
+		if (ts->retries == 3)
+			ts->retries = 2;
+		ts3a227e_recover(ts, ret);
 	}
 
-	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
-		regmap_read(regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-		ts3a227e_new_jack_state(ts3a227e, acc_reg);
+	return handled ? IRQ_HANDLED : IRQ_NONE;
+}
+
+static void ts3a227e_key_work(struct work_struct *work)
+{
+	struct ts3a227e *ts = container_of(work, struct ts3a227e, key_work.work);
+	bool handled;
+	int ret;
+
+	guard(mutex)(&ts->lock);
+	/* A newer IRQ can replace a timer while this worker waits for the lock. */
+	if (delayed_work_pending(&ts->key_work))
+		return;
+	ts->retry_queued = false;
+	if (!ts->online || !ts->jack || ts->suspended ||
+	    ts->phase == TS3A227E_IDLE || ts->phase == TS3A227E_ARMED)
+		return;
+
+	ret = ts3a227e_process_events(ts, true, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+}
+
+static void ts3a227e_map_keys(struct snd_soc_jack *jack)
+{
+	/* A late attachment must keep the registered input capabilities. */
+	if (!jack->jack || jack->jack->registered)
+		return;
+
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
+	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
+}
+
+static void ts3a227e_restart(struct ts3a227e *ts)
+{
+	bool handled;
+	int ret;
+
+	if (!ts->online || !ts->jack || ts->suspended)
+		return;
+
+	ts->pending_report = false;
+	ts->reported = -1;
+	ts->wait_shift = 0;
+	ts3a227e_reset_retries(ts);
+	ret = ts3a227e_process_events(ts, true, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+}
+
+/* Suspend and disconnect cannot rely on another IRQ or on freezable work. */
+static int ts3a227e_stop(struct ts3a227e *ts)
+{
+	int i, ret;
+
+	ts->retry_queued = false;
+	cancel_delayed_work(&ts->key_work);
+	if (ts->suspended)
+		return 0;
+
+	for (i = 0; i < 3; i++) {
+		ret = ts3a227e_disable_keys(ts);
+		if (!ret)
+			return 0;
+		usleep_range(1000, 2000);
 	}
 
-	/* Report any key events. */
-	ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
+	dev_err_ratelimited(ts->dev, "cannot disable keys: %d\n", ret);
+	return ret;
+}
+
+static int ts3a227e_pause(struct ts3a227e *ts)
+{
+	int ret = ts3a227e_stop(ts);
+
+	if (ts->online && ts->jack)
+		ts3a227e_release_buttons(ts);
 	if (ret) {
-		dev_err(dev, "failed to clear key interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+		/* No resume callback follows a failed suspend. */
+		ts3a227e_reset_retries(ts);
+		ts3a227e_recover(ts, ret);
 	}
 
-	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
-		if (kp_int_reg & PRESS_MASK(i))
-			ts3a227e->buttons_held |= (1 << i);
-		if (kp_int_reg & RELEASE_MASK(i))
-			ts3a227e->buttons_held &= ~(1 << i);
+	return ret;
+}
+
+static int ts3a227e_register(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
+
+	guard(mutex)(&ts->lock);
+	ts->bound = false;
+	ts->online = true;
+	/* Run after the machine driver has installed its jack notifiers. */
+	if (ts->jack) {
+		ts->phase = TS3A227E_WAIT_CARD;
+		ts3a227e_queue(ts, 10);
+	}
+	return 0;
+}
+
+/* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
+static int ts3a227e_disconnect(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
+
+	guard(mutex)(&ts->lock);
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
+
+/* A failed bind may free a BUILD device without ever disconnecting it. */
+static int ts3a227e_free(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
+
+	guard(mutex)(&ts->lock);
+	ts->card = NULL;
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
+
+static const struct snd_device_ops ts3a227e_jack_ops = {
+	.dev_free = ts3a227e_free,
+	.dev_register = ts3a227e_register,
+	.dev_disconnect = ts3a227e_disconnect,
+};
+
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+{
+	int ret;
+
+	lockdep_assert_held(&ts->lock);
+
+	if (jack && ts->card && ts->card != jack->card->snd_card)
+		return -EINVAL;
+	if (jack && !ts->card) {
+		ret = snd_device_new(jack->card->snd_card, SNDRV_DEV_JACK, ts,
+				     &ts3a227e_jack_ops);
+		if (ret)
+			return ret;
+		ts->card = jack->card->snd_card;
 	}
 
-	ts3a227e_jack_report(ts3a227e);
+	if (ts->online && ts->jack)
+		ts3a227e_release_buttons(ts);
+
+	ts->jack = jack;
+	ts->pending_report = false;
+	ts->buttons_held = 0;
+	ts->reported = -1;
+	ts->wait_shift = 0;
+	ts3a227e_reset_retries(ts);
+	ret = ts3a227e_stop(ts);
+	if (!jack)
+		return ret;
+
+	ts3a227e_map_keys(jack);
+	/* A transient transfer failure must not prevent card registration. */
+	if (ret)
+		ts3a227e_recover(ts, ret);
+	else
+		ts3a227e_restart(ts);
+	return 0;
+}
+
+static int ts3a227e_bind(struct ts3a227e *ts, struct snd_soc_jack *jack)
+{
+	int ret;
+
+	scoped_guard(mutex, &ts->lock) {
+		ret = ts3a227e_bind_locked(ts, jack);
+		if (ret || !jack || ts->online || !ts->card->registered)
+			return ret;
+	}
 
-	return IRQ_HANDLED;
+	/* Late attachment. The registration callback takes ts->lock. */
+	return snd_device_register(jack->card->snd_card, ts);
 }
 
 /**
@@ -242,26 +675,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 int ts3a227e_enable_jack_detect(struct snd_soc_component *component,
 				struct snd_soc_jack *jack)
 {
-	struct ts3a227e *ts3a227e = snd_soc_component_get_drvdata(component);
-
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
-	snd_jack_set_key(jack->jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
-
-	ts3a227e->jack = jack;
-	ts3a227e_jack_report(ts3a227e);
-
-	return 0;
+	return ts3a227e_bind(snd_soc_component_get_drvdata(component), jack);
 }
 EXPORT_SYMBOL_GPL(ts3a227e_enable_jack_detect);
 
 static int ts3a227e_set_jack(struct snd_soc_component *component,
 			     struct snd_soc_jack *jack, void *data)
 {
-	if (jack == NULL)
-		return -EINVAL;
-
 	return ts3a227e_enable_jack_detect(component, jack);
 }
 
@@ -270,7 +690,20 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
 	return SND_JACK_HEADSET;
 }
 
+static void ts3a227e_component_remove(struct snd_soc_component *component)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+	struct snd_card *card;
+
+	/* ALSA invokes our callbacks synchronously, outside ts->lock. */
+	scoped_guard(mutex, &ts->lock)
+		card = ts->card;
+	if (card)
+		snd_device_free(card, ts);
+}
+
 static const struct snd_soc_component_driver ts3a227e_soc_driver = {
+	.remove = ts3a227e_component_remove,
 	.name = "ti,ts3a227e",
 	.set_jack = ts3a227e_set_jack,
 	.get_jack_type = ts3a227e_get_jack_type,
@@ -361,6 +794,7 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	mutex_init(&ts3a227e->lock);
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -372,6 +806,22 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Wait for the sound card to select its bias policy. */
+	ret = regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+	if (ret)
+		return ret;
+
+	/* Read jack status because chip might not trigger interrupt at boot. */
+	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
+	if (ret)
+		return ret;
+	ts3a227e->plugged = acc_reg & JACK_INSERTED;
+	ts3a227e->mic_present = ts3a227e->plugged && (acc_reg & EITHER_MIC_MASK);
+
+	ret = devm_delayed_work_autocancel(dev, &ts3a227e->key_work, ts3a227e_key_work);
+	if (ret)
+		return ret;
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
@@ -386,35 +836,40 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 
 	/* Enable interrupts except for ADC complete. */
-	regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_INTERRUPT_DISABLE,
-			   INTB_DISABLE | ADC_COMPLETE_INT_DISABLE,
-			   ADC_COMPLETE_INT_DISABLE);
-
-	/* Read jack status because chip might not trigger interrupt at boot. */
-	regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-	ts3a227e_new_jack_state(ts3a227e, acc_reg);
-	ts3a227e_jack_report(ts3a227e);
-
-	return 0;
+	return regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_INTERRUPT_DISABLE,
+				  INTB_DISABLE | ADC_COMPLETE_INT_DISABLE,
+				  ADC_COMPLETE_INT_DISABLE);
 }
 
 static int ts3a227e_suspend(struct device *dev)
 {
-	struct ts3a227e *ts3a227e = dev_get_drvdata(dev);
+	struct ts3a227e *ts = dev_get_drvdata(dev);
+	int ret;
 
-	dev_dbg(ts3a227e->dev, "suspend disable irq\n");
-	disable_irq(ts3a227e->irq);
+	disable_irq(ts->irq);
+	scoped_guard(mutex, &ts->lock) {
+		ret = ts3a227e_pause(ts);
+		if (!ret)
+			ts->suspended = true;
+	}
+	if (ret) {
+		enable_irq(ts->irq);
+		return ret;
+	}
 
+	cancel_delayed_work_sync(&ts->key_work);
 	return 0;
 }
 
 static int ts3a227e_resume(struct device *dev)
 {
-	struct ts3a227e *ts3a227e = dev_get_drvdata(dev);
-
-	dev_dbg(ts3a227e->dev, "resume enable irq\n");
-	enable_irq(ts3a227e->irq);
+	struct ts3a227e *ts = dev_get_drvdata(dev);
 
+	scoped_guard(mutex, &ts->lock) {
+		ts->suspended = false;
+		ts3a227e_restart(ts);
+	}
+	enable_irq(ts->irq);
 	return 0;
 }
 
