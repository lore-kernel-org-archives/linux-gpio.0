Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148077;
	b=KIew4eOk55kxFjWIG0cnVABrMRyNMMM/znDd+K0tEJkrK8S4TtXhNagA9EcmgGv/ISW9
	 a/XhGJX+KLSn9qB/keeHhO8WszfvxcsssPeKTTHb2HWw6ZHhWGoAyS5KlhzH3vR0jDJhQ
	 Kb2ZNh2eJy8bGdIaO6vw4HS+1x3x+OLCJ5zDk3kWnJVVlcJbBTMiqur+TYPj4aaCNDkp8
	 AFDqQVaudfnHDi7gPBFE6x1UvHcXL6qqziajrs07sF25pGUHPB4H7NUOIK/HFZ1BdtsNr
	 jJwrKfcY0Ft52mIyQ2CWL/pY13M7oNAaZODSZecm2lEmtUmicoJNdjyYQO3S+d0Iczg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1h5Na36UgRrZY+olFnAE4SdoCC7WsbUBU+IZrcM1SXI=;
	b=IqOuXjnacNADf8aRhdRP0KioZQh3/Fr1Bv5d0K4B3Fp2vISfDGSzkDx7Ue9dmRn8fbT/
	 biXly18iUO51lmi0Enw0vLclEazwnrdW0xMgJ9101EbBNzla/W/lhJztixE1sfZnN3xcQ
	 LUJozRhDD0r2YjumAnDIE8ybrK91iK1Ajett5m4JbLtMifNyE2EJiQX4ctWTqYvy1uV7r
	 5PhZRGUke4WCUNEPwnmNW8RHi/9lDkZv85VYJgFyQix58ROyncClrDCjD43NRrQ9IQNel
	 1qj09EmY+f5j6G6O/P/XmK6zhkl7iApse/EnEhLB82ARYqqPoG1pbixZfu8B7yORyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHX5ZpwD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDAC606A33C
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDAC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHX5ZpwD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso23952145e9.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 13:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148075; x=1798752875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1h5Na36UgRrZY+olFnAE4SdoCC7WsbUBU+IZrcM1SXI=;
        b=ZHX5ZpwDRR9DMum4p+0PK6x4xrZ7hvhRw+Mc3Q9d1BmpXiRi5pa6Z6fD6a65+sahG1
         UF+vAvZ6scrdpVc8zgOCefLbunjoFNcO26E1FuszYCfhBpI2RRMhUTTqs1lXRUzZTpXj
         c17xIn6IQm8CeETExT4BdwFXaWrm90oGFEm14yPKer6qcZwY7Th5P97qUt/UOWssoBTc
         iqY7V0TskJkf9LMTN1z88l0/iJtVxMip30EkPd01lQe4DhjUnJQQjE58gVAFofCcVDLA
         ProKOFC4sP9MxrPZlycv2Y34Htb7I6841OwWWdOnHa6b0n1ltiX+JCc1VKfeHlAYqJ2m
         1o/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148075; x=1798752875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1h5Na36UgRrZY+olFnAE4SdoCC7WsbUBU+IZrcM1SXI=;
        b=OlODC32AdUyeqV1UxPuFr5/PbVhrjsic7SwQzJJZ09dv8MTB9XzCDXl4hYigMhS6SW
         SFNuBKAjrtI7LGe1cXCjy+haUzyrJQqvUL2zK1rTVJQ9g2ituHXZnVmmrdLFV39bWNZY
         YkfG+1ZlJqC8d9H8RsGy+Webt747Ote8oevz+np2RB0Y6yvCm1hfZdwmeCafnHsLTTmD
         Xl0BI1Fs+rVldxQ6Hykimw+m3oztQ6UrH87LIVhL3oxpAaq6C+wzKK28LSmb+TpyIzdt
         AiXlEemsnlk4UBdzW4DPOuPbbO5bAdxRuTTQRoBWafzQSkQZF2F9hrNAJ7gmHjbHXSCq
         aEIg==
X-Forwarded-Encrypted: i=1; AL+hErF5JHx4WTTfgjg68FwbcD7eUBHSKAwS3AGMG/wpxbpr0i1ukXrFn/TQkg1If+dgM91teSmJkxKByW2H@vger.kernel.org
X-Gm-Message-State: AB4q+uHTDbMYFFhtBF/tD45q8AEA4kIipGbdQr0ZoEGVaGdfafYbojDs
	DFZ0o94R5nKroCY1+ElohA+zaxXoO9xGJ0tQ4GD8gkrgJPlykHiAqfo1
X-Gm-Gg: AZFdTZdn/dEbQK5bSgG/4GcVmiPelV/s0OG02GYr8C+8cxQlitrisdn+yYreFZBKgbC
	mJsSl44evfebpQfpLsfB0SD9Y0zQNJFp2YazMYG6SE7sjGe4lUHKAMIXcAmG64giUI2m0GZ5WfD
	Yt8cklwt8IpspzusVYcja1VqfujNVJmH/VxDqRxixo7KzBWSO4u7iW8dKaHpF1Si9n3eTjfVhRi
	EyCw+XxLJTGornsYyANlcOaFvg8Jf4eDinls79LN+R9H4dFXa/YpLJ1vWzXhAN69Gmpf7WHF2wr
	NcNYaYsBOjA75krmnC8xNzHYfInN4Om4qVQBPinqTFtJ01F8SzEuRSk+ZF+wekucHVFDiJFwme/
	xZUTlPrze0QMrMq44s/2DBnoilnyU5ADZiaUVbcnQu/kyrMCxgrW2CWzesL3mv4zlvptH6eNhFN
	IQITpIPvbGTp8zYAeureP1yAoahhRLY86/yohdQCKpPKhr+HvIuoSEUzoYGlNVxtN6H/6Ds29Fi
	f5B0wf+aB/oM83jWEkmRB7uWXzaZJgjsg+goK0mcyy40fVxGt/abKGvJpMnY8hxQ7MgfcRzWImE
	2TpCQHnjI+LzV82YfOZ0yu6GaD8cU7B3COMIsLFAyQFgWyP7ItLi42FaJxp64E3VwlPtx1a3mj6
	jcX3cxohTP2MTqpqK2rlmQ+ej01kfIRyaDhk=
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id 5b1f17b1804b1-4bdcf85c88dmr183209455e9.2.1798148075054;
        Thu, 24 Dec 2026 13:34:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:33 -0800 (PST)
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
Subject: [PATCH v5 1/7] ASoC: ts3a227e: Recover jack state after failed register reads
Date: Thu, 24 Dec 2026 22:34:21 +0100
Message-ID: <20261224213427.405117-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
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
Keep the last reported microphone state if disabling keys fails.
Keep the jack registered on transient I/O errors. Report microphone
presence before enabling buttons so a failed enable cannot suppress
the insertion or prevent the machine notifier from supplying bias.

Start a new retry budget when acknowledging an accessory change.
Charge retries when work runs, since an interrupt can replace a
dispatched timer. Use ALSA registration and disconnect callbacks
to keep recovery within the lifetime of the card's DAPM widgets.
Retry key disable synchronously before suspend.

Clear the card pointer on ALSA free even if registration failed.
Wait for bind once per registration. Cap the polling interval,
since the final D0 transition need not generate an interrupt.
Register a late jack explicitly. Release held buttons even when
the card enters D3hot before the switch suspends.

Sashiko reported lost events and error handling problems. OpenAI
Codex assisted with the code, regression tests and message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 529 +++++++++++++++++++++++++++++++-----
 1 file changed, 458 insertions(+), 71 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac1946..3dd5a274c24 100644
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
@@ -24,6 +28,23 @@ struct ts3a227e {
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
+	bool latch_failed;
+	bool retry_queued;
+	bool bound;
+	int reported;
+	bool online;
+	struct delayed_work key_work;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -166,67 +187,411 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 		if (ts3a227e->buttons_held & (1 << i))
 			report |= ts3a227e_buttons[i];
 	}
+	if (report == ts3a227e->reported)
+		return;
+
+	ts3a227e->reported = report;
 	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+/* Only retry non-destructive reads after acknowledging a jack interrupt. */
+static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
+			       unsigned int *val)
+{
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
 {
-	bool plugged, mic_present;
-
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
-
-	ts3a227e->plugged = plugged;
-
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
-		}
+	ts->phase = TS3A227E_IDLE;
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+}
+
+static bool ts3a227e_card_ready(struct ts3a227e *ts)
+{
+	struct snd_soc_card *card = ts->jack->card;
+
+	/*
+	 * Registration runs inside card bind. Wait for its final DAPM sync.
+	 * Disconnect can take our lock during teardown, so never block here.
+	 */
+	if (!ts->bound) {
+		if (!mutex_trylock(&card->mutex))
+			return false;
+		mutex_unlock(&card->mutex);
+		ts->bound = true;
 	}
+
+	return snd_power_get_state(card->snd_card) == SNDRV_CTL_POWER_D0;
 }
 
-static irqreturn_t ts3a227e_interrupt(int irq, void *data)
+/* No subsequent interrupt is guaranteed after a read-to-clear access. */
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	if (err != -EAGAIN)
+		dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	if (!ts->jack || !ts->online || ts->suspended)
+		return;
+
+	if (ts->buttons_held && ts3a227e_card_ready(ts)) {
+		ts->buttons_held = 0;
+		ts3a227e_jack_report(ts);
+	}
+	ts->phase = TS3A227E_RETRY;
+	if (!ts->retry_queued && ts->retries < 3)
+		ts3a227e_queue(ts, 20 << ts->retries);
+}
+
+static int ts3a227e_enable_keys(struct ts3a227e *ts)
 {
-	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
-	struct regmap *regmap = ts3a227e->regmap;
-	unsigned int int_reg, kp_int_reg, acc_reg, i;
-	struct device *dev = ts3a227e->dev;
+	unsigned int events;
 	int ret;
 
-	/* Check for plug/unplug. */
-	ret = regmap_read(regmap, TS3A227E_REG_INTERRUPT, &int_reg);
-	if (ret) {
-		dev_err(dev, "failed to clear interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+	/* Jack notification and bias checks may sleep across a swap. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret)
+		return ret;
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
+		if (ret)
+			return ret;
+		ts->retries = 0;
+		if (disable)
+			return disable;
+		goto resample;
 	}
 
-	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
-		regmap_read(regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-		ts3a227e_new_jack_state(ts3a227e, acc_reg);
+	ts->phase = TS3A227E_ARMED;
+	ts->retries = 0;
+	return 0;
+
+resample:
+	ts->retries = 0;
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
+	if (ret)
+		return ret;
+
+	/* Run bias notifiers even if the subsequent key enable fails. */
+	ts->plugged = plugged;
+	ts->mic_present = mic;
+	ts->buttons_held = 0;
+	ts3a227e_jack_report(ts);
+	if (!mic) {
+		ts->retries = 0;
+		return 0;
 	}
 
-	/* Report any key events. */
-	ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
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
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
 	if (ret) {
-		dev_err(dev, "failed to clear key interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+		/*
+		 * A failed read can clear an event. Do not replenish retries
+		 * on each retrigger of the same asserted level interrupt.
+		 */
+		if (!work && !ts->latch_failed && ts->retries == 3)
+			ts->retries = 0;
+		ts->latch_failed = true;
+		return ret;
+	}
+
+	ts->latch_failed = false;
+	changed = events & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT);
+	*handled = changed;
+	if (changed)
+		ts->retries = 0;
+
+	ret = regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &keys);
+	if (ret)
+		return ret;
+
+	*handled = true;
+	if (!ts->online || !ts->jack)
+		return 0;
+
+	if (!ts3a227e_card_ready(ts))
+		goto wait_card;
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
 	}
 
+	if (ts->phase != TS3A227E_ARMED || !keys)
+		return 0;
+
 	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
-		if (kp_int_reg & PRESS_MASK(i))
-			ts3a227e->buttons_held |= (1 << i);
-		if (kp_int_reg & RELEASE_MASK(i))
-			ts3a227e->buttons_held &= ~(1 << i);
+		if (keys & PRESS_MASK(i))
+			ts->buttons_held |= BIT(i);
+		if (keys & RELEASE_MASK(i))
+			ts->buttons_held &= ~BIT(i);
+	}
+	ts3a227e_jack_report(ts);
+	return 0;
+
+wait_card:
+	ts->phase = TS3A227E_WAIT_CARD;
+	if (!work && delayed_work_pending(&ts->key_work))
+		return 0;
+	ts3a227e_queue(ts, 20 << ts->wait_shift);
+	if (ts->wait_shift < 6)
+		ts->wait_shift++;
+	return 0;
+}
+
+static irqreturn_t ts3a227e_interrupt(int irq, void *data)
+{
+	struct ts3a227e *ts = data;
+	bool handled = false;
+	int ret;
+
+	guard(mutex)(&ts->lock);
+	if (ts->suspended)
+		return IRQ_NONE;
+
+	ret = ts3a227e_process_events(ts, false, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+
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
+	if (ts->phase == TS3A227E_RETRY) {
+		if (ts->retries >= 3)
+			return;
+		ts->retries++;
+	}
+
+	ret = ts3a227e_process_events(ts, true, &handled);
+	if (ret)
+		ts3a227e_recover(ts, ret);
+}
+
+static void ts3a227e_map_keys(struct snd_soc_jack *jack)
+{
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
+	ts->reported = -1;
+	ts->wait_shift = 0;
+	ts->retries = 0;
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
 
-	ts3a227e_jack_report(ts3a227e);
+	dev_err_ratelimited(ts->dev, "cannot disable keys: %d\n", ret);
+	return ret;
+}
+
+static int ts3a227e_pause(struct ts3a227e *ts)
+{
+	int ret = ts3a227e_stop(ts);
 
-	return IRQ_HANDLED;
+	/* suspend_pre runs after the card has already entered D3hot. */
+	if (ts->buttons_held && ts->online && ts->jack) {
+		ts->buttons_held = 0;
+		ts3a227e_jack_report(ts);
+	}
+	if (ret)
+		ts3a227e_recover(ts, ret);
+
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
+	}
+
+	ts->jack = jack;
+	ts->buttons_held = 0;
+	ts->reported = -1;
+	ts->wait_shift = 0;
+	ts->retries = 0;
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
+
+	/* Late attachment. The registration callback takes ts->lock. */
+	return snd_device_register(jack->card->snd_card, ts);
 }
 
 /**
@@ -242,26 +607,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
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
 
@@ -270,7 +622,20 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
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
@@ -361,6 +726,7 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	mutex_init(&ts3a227e->lock);
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -372,6 +738,22 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
@@ -386,35 +768,40 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
 
