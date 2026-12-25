Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207562;
	b=yDkKLDFN7PZhiqCNJ7299KsC/8D8F+BSniu1sJ1QydWDIBxqgcIwuP7SHCV/ma8Q9A2s
	 siD+f2EcUrdJjqN+1k4zh8ak6dAGO8u97Pksn/30IoN6MeR/mI6yzcue/c2K2fg3xpOZ9
	 WuZjKsvs3XIUq5vW2Gj3XfZyrnEn3nBlnZ0yuytDySD+T/iMNHfVQVjYo/uN0maHxfiW+
	 U8Km4tK6Ou3j9gA17ELTFVngRWtPmzbv9ripJnjdc3vvh3llpmTKg+x5rxihkPzB6MKpt
	 0eBTGm7Pjc83qyQFbWgeR3uG4mhBHe/WNpwTTR5420C7SV5J+pmjNsj3eg0s/br6SuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=00VUzItKKcRPRvvOSbxaSEwiVABSkHZOxgOt9Nx+E/s=;
	b=gcKCITnhWkGxqTeE2J+2YGjHikiQypyJm8ILMsOwHMhZIwACOkjPv5/rSfO6djlJKqnm
	 v9qzckRr+3tZG64zVng5nR3Qe5C1M5RBYHUAtbARBI1wJrpXZPBZT2RcQTkco7qs/mBmE
	 hTHiLShgJNBXKbVFL7zWBAv9Lf9jwuEECWZjzUm7iPxqEsX4W17kz/hTa7h5+o2HWSDi0
	 xTsBf+jPSKBEgJZKJGxWS/xT/WFHWtRufIc+3AoDCT4jgJteORnUkDvLcjgD6pLf3XSC+
	 BthcwnkBfSXHujxLO3KPtnZCeYc2f1ifQEm2/1S96MDTA15MyBgW54AyUa3lRxUSffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAc+gzHE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94F9606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAc+gzHE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so28621465e9.2
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207560; x=1798812360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00VUzItKKcRPRvvOSbxaSEwiVABSkHZOxgOt9Nx+E/s=;
        b=aAc+gzHEaNjkr1vNZr8m+bKGzKJGuS5hF4u0JxmsUTT3p8qpMmnTdW7YRF++aodarA
         7kodM49nhFjrTaibO/VdYRWnI2x0oF4jX8ZfpZMnOgz4qRitwICyTqdrXnU0zmBC/oGo
         P7AInF6yDtQ8Meh96Zi4pO+mbiaiJV2STJ4itxAKCQyOpCZN2wwBvEHwxW4HTcPitFx7
         AuuS6O3AoF1k+j+38QpQ4Mxkz9uwC3xAErL7h5PTlc3Yq76OKbfrR+Ymw3VLW/29NmcP
         4l99q2umokC1M+DRPbSS00czDKF10g68BYPI6gBoUZa/j93vLmfAp4vOhKdIucZlZWFk
         C58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207560; x=1798812360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=00VUzItKKcRPRvvOSbxaSEwiVABSkHZOxgOt9Nx+E/s=;
        b=jNLqWPHKc/AnHo1yhFk61/7cECOIIsYUQNruinilkgkiDRypX+Cwrl0AVHJgBIK/uZ
         pG7172veqnOFu/bkGuZp+lkXrTuasygUGLivAgme8meYW7SIrGOdl1ytENdtm5vFdElE
         AiqAKXPfyRo7LfeQOT1YC4+Ay1PDdBS/NIfzofeRP02V8H8n8BFJTNcMtIYwJq5nEMLg
         OvN/KaV3yVjDwBXyL+xZZJE8o1jH/iZLhiVG+vhtfAX7eBWqQDBB2tSN85Fr9TT4Trxh
         eaXyacqJdCynXqgM8xENBhdjP9grQVKks6xjJL3xhfnr33dulgwcdCJpVUX7EDq4Slba
         KXig==
X-Forwarded-Encrypted: i=1; AL+hErEhJqUkHw+bn2HPaHgk2KvsDHIxCpcR0XngUVKBeKCZTM6hesypPSr5IXKtZ/p7efrLRcUa7rIIEq1X@vger.kernel.org
X-Gm-Message-State: AB4q+uGsS7G8dMJYbuTebWY+mjH83YEsh1p4nLSEoq+rCeSum8A7MqFq
	FwP1fIHKU8JqkD2+fktOR2AJyGGpJimjPiUHKvK/kK1r8ZIOuKGHs7eY
X-Gm-Gg: AZFdTZdwa7A3entkFsrt5yMEYWmatVyH7nPBGON+AoaV3c1yX3H7FLPB0O9tP1P/G+3
	FTYh9KbTAqU6k2mDPYYnDnhaa4xj8eFlsjBQUrUcoY3Py8m2IP+sAnG73ZLdgin4Werx3lP/+pn
	p182f8JjqrPQ2wha8cUxJ8vo+ID9/0ATbNAlm+w7nj+Cfcsbucg++jDstjRYJYbLxmJDcvxO8JH
	1hWnGTlMZ/PiEvDfjWb58y6/w5lcOpmdblA3aexEpIbh6r4lUX2HLSAY3J9TAUerXmespi0ToPm
	H8h1tU7bOQsf7g7T+4NrfTf4fAy5sgsz0WaFR7STrYyo0pmP+d0wRqpZp/tp6+xljWdj3/C0S0S
	CzO4byHv6js3A5InCpWNw3ULw70aSzqCdde+axk9UgfA6gmWkCekSnikbQlxQD3Ccy6oNKoFTEn
	AXEDnzpU80yBCiZxnr3PF5rlU9ElCoy0HvGVxwiMfB/nJeRjeL8MNmDedt38X98zWnY9kJTzfQx
	p33z/mj4hi8n8j0esZKrxGOQgixrg+LU0eOAcjjV7+IQ3PtNm3kH9yG7qEgGX7gpXUXvQ1u/QVh
	8gZO54CxnwvNtzZe7cEy9By+i8P+vT8BJjdEH1ryX3laZB+33an2Dqvs+4k50Pon1YJTwZblV++
	uEMTSvU35QCqaDrAMWWGagCA5BIVo7Zo=
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdcf8be5cemr206176045e9.10.1798207559935;
        Fri, 25 Dec 2026 06:05:59 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:05:59 -0800 (PST)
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
Subject: [PATCH v9 03/10] ASoC: ts3a227e: Recover jack state after failed register reads
Date: Fri, 25 Dec 2026 15:05:38 +0100
Message-ID: <20261225140546.445667-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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
Report removal even if disabling keys fails. Give a failed pause
a fresh recovery budget when suspend aborts.
Keep the jack registered on transient I/O errors. Report microphone
presence before enabling buttons so a failed enable cannot suppress
the insertion or prevent the machine notifier from supplying bias.

Start a new retry budget when acknowledging an accessory change.
Only charge a retry when the card is ready for register I/O. If a
new interrupt fails after exhaustion, allow one resample at maximum
backoff even if the failure occurred after reading either latch.

If the card leaves D0 after both latches have been read or
before the jack report, reset the retry count and wait for D0.
Otherwise a transient read error after an aborted suspend can
leave a removal unreported if the last retry consumed the latch.
Keep the count unchanged while waiting before any I/O.

Use ALSA registration and disconnect callbacks to keep recovery
within the lifetime of the card's DAPM widgets.
Retry key disable synchronously before suspend.

Clear the card pointer on ALSA free even if registration failed.
Use the core bind check once per registration. Cap the wait,
since the final D0 transition need not generate an interrupt.
Keep the input capabilities of a registered jack on late attach.
Release held keys before detaching or replacing an online jack.

Release held buttons even when the card enters D3hot before the
switch suspends. Use the jack helper to avoid waking board
notifiers during suspend.
Check the last reported button state because a sampled release may
have raced with suspend. Use the D0-only helper for full reports.

Sashiko reported lost events and error handling problems. OpenAI
Codex assisted with the code, regression tests and message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 571 +++++++++++++++++++++++++++++++-----
 1 file changed, 493 insertions(+), 78 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19469f..eacc9da2feac2 100644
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
@@ -24,6 +28,22 @@ struct ts3a227e {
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
+	bool bound;
+	int reported;
+	bool online;
+	struct delayed_work key_work;
 	unsigned int buttons_held;
 	int irq;
 };
@@ -37,12 +57,10 @@ static const int ts3a227e_buttons[] = {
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
@@ -150,14 +168,74 @@ static bool ts3a227e_volatile_reg(struct device *dev, unsigned int reg)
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
+		if (!snd_soc_card_bind_ready(card))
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
+		return;
+
+	ts->reported &= ~TS3A227E_BUTTON_MASK;
+	snd_soc_jack_release_buttons(ts->jack, TS3A227E_BUTTON_MASK);
+}
+
+static void ts3a227e_wait_card(struct ts3a227e *ts)
+{
+	ts3a227e_release_buttons(ts);
+	ts->phase = TS3A227E_WAIT_CARD;
+	if (delayed_work_pending(&ts->key_work))
 		return;
 
+	ts3a227e_queue(ts, 20 << ts->wait_shift);
+	if (ts->wait_shift < 6)
+		ts->wait_shift++;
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
@@ -166,67 +244,382 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 		if (ts3a227e->buttons_held & (1 << i))
 			report |= ts3a227e_buttons[i];
 	}
-	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
+	if (report == ts3a227e->reported)
+		return true;
+
+	if (!snd_soc_jack_report_if_active(ts3a227e->jack, report, TS3A227E_JACK_MASK)) {
+		/* The read succeeded but the card left D0 before the report. */
+		ts3a227e->retries = 0;
+		ts3a227e_wait_card(ts3a227e);
+		return false;
+	}
+
+	ts3a227e->reported = report;
+	return true;
+}
+
+/* No subsequent interrupt is guaranteed after a read-to-clear access. */
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	if (!ts->jack || !ts->online || ts->suspended)
+		return;
+
+	ts3a227e_release_buttons(ts);
+	ts->phase = TS3A227E_RETRY;
+	if (!ts->retry_queued && ts->retries < 3)
+		ts3a227e_queue(ts, 20 << ts->retries);
+
+	/* Keep bias until keys stop, but never lose a confirmed removal. */
+	if (ts->retries == 3 && !ts->mic_present && ts->reported >= 0 &&
+	    (ts->reported & SND_JACK_MICROPHONE))
+		ts3a227e_jack_report(ts);
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+static int ts3a227e_enable_keys(struct ts3a227e *ts)
 {
-	bool plugged, mic_present;
+	unsigned int events;
+	int ret;
 
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
+	/* Jack notification and bias checks may sleep across a swap. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret)
+		return ret;
+	if (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))
+		goto resample;
 
-	ts3a227e->plugged = plugged;
+	ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+				 KP_ENABLE, KP_ENABLE);
+	if (ret)
+		return ret;
 
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
-		}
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
+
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
+	if (ret && mic)
+		return ret;
+
+	/* Run bias notifiers even if the subsequent key enable fails. */
+	ts->plugged = plugged;
+	ts->mic_present = mic;
+	ts->buttons_held = 0;
+	if (ret)
+		return ret;
+	if (!ts3a227e_jack_report(ts))
+		return 0;
+	if (!mic) {
+		ts->retries = 0;
+		return 0;
+	}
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
+	/* Waiting for the card must not consume an I/O retry. */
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
+	if (!ts3a227e_card_ready(ts)) {
+		/* Both latches were read. Give the D0 resample a fresh budget. */
+		ts->retries = 0;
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
+		/* A failed suspend has no matching resume to restart detection. */
+		ts->retries = 0;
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
 	}
+	return 0;
+}
+
+/* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
+static int ts3a227e_disconnect(struct snd_device *dev)
+{
+	struct ts3a227e *ts = dev->device_data;
 
-	ts3a227e_jack_report(ts3a227e);
+	guard(mutex)(&ts->lock);
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
 
-	return IRQ_HANDLED;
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
+	if (ts->online && ts->jack)
+		ts3a227e_release_buttons(ts);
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
@@ -242,26 +635,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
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
 
@@ -270,7 +650,20 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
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
@@ -361,6 +754,7 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	mutex_init(&ts3a227e->lock);
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -372,6 +766,22 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
@@ -386,35 +796,40 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
 
