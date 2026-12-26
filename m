Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305452;
	b=wSmef1P5r/U51pup0ljaoOwIedYVXb8z7nbxa/ILLQAaE7SOJwKy26SfKW6ji/gJLZvE
	 KsSfJWTnowxl0UwRWxjxn0CBCrEqXm5flOAGp8/rir4FeRSYPYHqcw66KHkfLZb0EFszv
	 zOi+nc4ci1UGCQQjk7Zarf024yB+pcFUxTn/w1OkibAHIXABpSk548XwX5yr8MiugicCN
	 IfcLvlI+V2nxiTJ3m4jDjCd8Pbe2J+CFXxMBNC+qTJ/wE1TeF0w108faXnt05TFPGCXKC
	 fVXoWAMB4uICZ87BcgIN5HSbWyqAB8d+m5WekeOMyRUAE6c5jvRYKyxUulkJupKlV8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QUucc3ET1Wxe9kGFTUtr7JDWG9ZUsRXTBorJMCmgQ5o=;
	b=2gX4Vzjsz6RvamT30an7l9e/lLKanTEII0ta3V0e8E6kCvMQC5sQKPe6byDCFg6MRtt/
	 Tpn2vevTONdFgnKQ0mriDWXWyFDlMmrNsi5KQC1PrggKwGEpfoLexeIvLHLYfbMZoz/9o
	 FsnOs4gMI2miC2vp7gptjG0yQauADDMfVeCWoJRPm6tDGCzx0f7LZdZItFOuiSdZHxfHC
	 mCUyEOWRZHBdRMW6Y595Jcq5iKhRAgnsYNdhpRFMkSRHu0EDqoPSDCnd0gQeEk+ZceuqC
	 1Dv1F1PDfhj9zOKHDWjziEwuvkvaitT9riy+VGdapSm3Lf1y1B7q+mF3QcIQneeLang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h9J/9Gsp";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756D2606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9J/9Gsp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so30080855e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305450; x=1798910250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUucc3ET1Wxe9kGFTUtr7JDWG9ZUsRXTBorJMCmgQ5o=;
        b=h9J/9GspsmhpMGV2gyfZ96CoKAiaspaysSe6tNil97mvAHTEny8cBqv1zgD3xsoKSp
         a2v5K5cvERpgHCKWytI19c4uijbsVs7bM1/97dNHREGq1G6/xoC0dWNlQyUAWhF+skff
         5MRen5vtKAEDS0bA4JfeOaKu4WSIAy2iLeA4FMC4Kdn5IpwiV+qX8ZqtKItmmXjIEl8x
         slgiR0cjcvLjPbEET/0FovqqkbMdi2RRjHmbUp206tp3Reo1im6lfNt8Ii00wwZOUCg7
         ZZjvky1A9F3Dnbj6CdCBbJ/DnFAjQhgkYLPNd3v32aRwK/lSwzs88mHTyqpHT4ASWd2P
         VOOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305450; x=1798910250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QUucc3ET1Wxe9kGFTUtr7JDWG9ZUsRXTBorJMCmgQ5o=;
        b=BThdueqd1bsmId8RVd0rb2eGReNwmSvd5dG8XSDAXMeFwcGrVaqLEgPqetGcBOIbSB
         fI5bk6wpG+buzCtuw5a/kVMefGhxNr+fQNyIytpK0z3gECPaXj2xxS7PPLQU9gB9tYn6
         3BEfdAShOb1+Iak7Lt0FpxgXbk899lXqSkQ0073TvhXIMwqHkQjoGiVRVf/8WDvUL62d
         1zjfmfO271v+GeiBh0FzPiz0L+104efOfis0ddUbU55SaN27yWfQk2EXM1WVUp9MGGDt
         YNJEg6BQWGMKLkV+gFpnvMN4W/DU4fva9alyQL1cfHlDmGveGI5AtV3ufo1Z6JBFfsIJ
         jXHA==
X-Forwarded-Encrypted: i=1; AL+hErHC6FdqRpsov2xcT5r+mfpA4kR1YiN4BIJB9oFMiNw6p0vku5YqTdCQ13skReaiQHbD5ilerH6ZnSM6@vger.kernel.org
X-Gm-Message-State: AB4q+uFJLnG7Egd16y9V5g/t7dVm1L98H84ZYcpDsUcN/yeQZR470P/a
	dabrQx1tl89tAy505mtBGIwr60p0wEV127BRUe8pLjk8cHbvuMReh3Hj
X-Gm-Gg: AZFdTZeMBU01PLoS0oeenzN4LppiRj3/zGmpFTGOiGk2eQQep/6IVoKBhv3oc5k9lkp
	8KYKc4GnijAEvJHNyiECjm/xuOiKqtbTPH9XxXtMXQY17li2nEkpalpI4yG4ASHtfPl0GkI/08T
	H7I5kQfHvPlMddHzT9zHwnscmThqQaE5zVdJ7+KdganbzcyGRn+xX17PZ9S9C5I4ntk6cYEZytM
	VR+l3Bv8HxKlmxmMCebwqWLLghqEpg2mQ0uWsLF3H8Tfm98YZIdJoXZldYBsRfixcmIQewSROQD
	ZN891Ng5nJRC8MkH767RVITw34+sdPqTUWBWI7ijrdcaPo4pLAjrE3MfbRLb40u1l8zvrtpVeRU
	OYh+K7D9jCif5crMaN046Tna2rxIWLngKae+/Iay+knJdcCUXZNyPPCaoSqLyoAXCM1KWgDl/tF
	0c/twfZ6bWNXIb2lw/VoBCbWVL80/H+nftbRfVSpnbtet1r10pWwIwsZNF5OVfZi9nn0mueaOIW
	dxjDyppgPp/xlSiCfaOey9qxBnUHW7KRd1GJ64lH7u+8M9keB1qbh2/7kbyLvIqI8y3eSVumFkM
	qD95nGaNryfA5Tx9HfoHGlF41kdUmIyZur+MT1BBShafSY2/gh1X09lErc2r3ubnFdvDXh9Eorq
	wtMGxOzPoQ3j4mA2fAEMpVInbBcTfjI9YBouERoiJwPr2so9LxOMhxhM=
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr235260625e9.11.1798305449646;
        Sat, 26 Dec 2026 09:17:29 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:29 -0800 (PST)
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
Subject: [PATCH v17 03/11] ASoC: ts3a227e: Recover jack state after failed register reads
Date: Sat, 26 Dec 2026 18:17:09 +0100
Message-ID: <20261226171717.1271512-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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

Sample accessory status when the jack is ready, even if the switch
never raised an interrupt. A separate read at probe can fail before
the recovery worker exists and prevent the card from binding.

Reading the interrupt registers acknowledges events. There may be
no further interrupt after an I/O failure. Retry non-destructive
reads once and schedule up to three delayed recovery attempts.
On the last failed interrupt read, sample the live accessory state
without consuming another interrupt. Only a change of state starts
a new recovery window. If the headset type is unchanged but key
detection is off, use the single reserved resample.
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

Let ASoC manage detector lifetime and key mapping. Order the
detector after jacks so ALSA disconnects it before even a later
replacement jack. Leave registered input capabilities alone.
Validate every key code before adding the detector or setting
any mapping. Reject zero and values above KEY_MAX so a bad
entry cannot leave a partially configured jack.

Queue detector work when bind completes or the card returns to
D0. Recheck readiness under the switch lock before sampling.
This avoids polling while the card is unavailable and keeps
driver callbacks outside the card's jack PM mutex. Remove the
detector from the wake list before draining its work.
Retry key disable synchronously before suspend.

Release held buttons even when the card enters D3hot before the
switch suspends. Release through
the jack helper to avoid waking board notifiers during suspend.
Check the last reported button state because a sampled release may
have raced with suspend. Use the D0-only helper for full reports.

Discard a deferred sample across a new accessory event or a PM
restart. Never report a previous attachment on retry exhaustion.

Drain the key latch with detection disabled before rearming.
A press can arrive after the initial latch read and lose its
release while detection is off. Leave keys disabled and retry
if the drain fails.

Sashiko reported lost events and error handling problems. OpenAI
Codex assisted with the code, regression tests and message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/core.h        |   1 +
 include/sound/soc-jack.h    |  16 +
 include/sound/soc.h         |   1 +
 sound/soc/codecs/ts3a227e.c | 581 +++++++++++++++++++++++++++++++-----
 sound/soc/soc-card.c        |  13 +
 sound/soc/soc-jack.c        | 113 +++++++
 6 files changed, 647 insertions(+), 78 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd491bc7047ade577e29fe35aa2bf975..04e43d6d31da62585d0a6d50b2ca44d9720170d4 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -47,6 +47,7 @@ enum snd_device_type {
 	SNDRV_DEV_SEQUENCER,
 	SNDRV_DEV_HWDEP,
 	SNDRV_DEV_JACK,
+	SNDRV_DEV_JACK_DETECT,	/* Disconnect detectors before their jacks */
 	SNDRV_DEV_CONTROL,	/* NOTE: this must be the last one */
 };
 
diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index afcf464278615d3319ba91f34de805dc8d8b48b5..ec41231b6550aa0447f8e122f7392fab75f98979 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -87,6 +87,22 @@ struct snd_soc_jack {
 	struct list_head jack_zones;
 };
 
+/* Embedded in the detector driver. ASoC owns the registration state. */
+struct snd_soc_jack_detector {
+	void (*ready)(struct snd_soc_jack_detector *detector);
+	int (*stop)(struct snd_soc_jack_detector *detector);
+
+	/* private */
+	struct snd_soc_card *card;
+	struct list_head list;
+	struct work_struct work;
+};
+
+int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
+			      struct snd_soc_jack_detector *detector,
+			      const unsigned int *keys, size_t count);
+void snd_soc_jack_remove_detector(struct snd_soc_jack_detector *detector);
+
 /* Jack reporting */
 void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask);
 bool snd_soc_jack_report_if_active(struct snd_soc_jack *jack, int status, int mask);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index a45f34a41cdf948df9cd7e5985aa4145763941c1..9ab76d87062bdcdd2536d1ae0c60573a2f64deab 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -968,6 +968,7 @@ struct snd_soc_card {
 
 	/* Serialize opt-in jack reports with the D0 boundary. */
 	struct mutex jack_pm_mutex;
+	struct list_head jack_detectors;
 
 	int (*probe)(struct snd_soc_card *card);
 	int (*late_probe)(struct snd_soc_card *card);
diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19469fc1347ad82ab8495b5bd382672a0..0d41e7b8e790b54eb93caa1490b811bdd94036a4 100644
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
+	struct snd_soc_jack_detector detector;
+	bool retry_queued;
+	bool pending_report;
+	bool resampled;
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
@@ -150,14 +168,71 @@ static bool ts3a227e_volatile_reg(struct device *dev, unsigned int reg)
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
 
-	if (!ts3a227e->jack)
+static int ts3a227e_disable_keys(struct ts3a227e *ts)
+{
+	ts->phase = TS3A227E_IDLE;
+	return regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+}
+
+static bool ts3a227e_card_ready(struct ts3a227e *ts)
+{
+	struct snd_soc_card *card = ts->jack->card;
+
+	return snd_soc_card_is_bound(card) &&
+	       snd_power_get_state(card->snd_card) == SNDRV_CTL_POWER_D0;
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
+	/* Card bind and D0 completion schedule the next sample. */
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
@@ -166,67 +241,405 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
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
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+/* One last resample if a read-to-clear access lost a new event. */
+static void ts3a227e_reserve_retry(struct ts3a227e *ts)
 {
-	bool plugged, mic_present;
+	if (ts->retries == 3 && !ts->resampled) {
+		ts->resampled = true;
+		ts->retries--;
+	}
+}
 
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
+static void ts3a227e_done(struct ts3a227e *ts)
+{
+	cancel_delayed_work(&ts->key_work);
+	ts->retry_queued = false;
+	ts3a227e_reset_retries(ts);
+}
 
-	ts3a227e->plugged = plugged;
+/* No subsequent interrupt is guaranteed after a read-to-clear access. */
+static void ts3a227e_recover(struct ts3a227e *ts, int err)
+{
+	dev_err_ratelimited(ts->dev, "jack I/O failed: %d\n", err);
+	if (!ts->jack || !ts->online || ts->suspended)
+		return;
 
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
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
+
+	/* Jack notification and bias checks may sleep across a swap. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_INTERRUPT, &events);
+	if (ret) {
+		ts3a227e_reserve_retry(ts);
+		return ret;
+	}
+	if (events & (INS_REM_EVENT | DETECTION_COMPLETE_EVENT))
+		goto resample;
+
+	/* Discard a press whose release could be lost while keys were off. */
+	ret = regmap_read(ts->regmap, TS3A227E_REG_KP_INTERRUPT, &events);
+	if (ret) {
+		ts3a227e_reserve_retry(ts);
+		return ret;
+	}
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
 	}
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
 }
 
-static irqreturn_t ts3a227e_interrupt(int irq, void *data)
+/* A positive result means the latched keys belong to this accessory. */
+static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 {
-	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
-	struct regmap *regmap = ts3a227e->regmap;
-	unsigned int int_reg, kp_int_reg, acc_reg, i;
-	struct device *dev = ts3a227e->dev;
+	bool plugged = acc & JACK_INSERTED;
+	bool mic = plugged && (acc & EITHER_MIC_MASK);
 	int ret;
 
-	/* Check for plug/unplug. */
-	ret = regmap_read(regmap, TS3A227E_REG_INTERRUPT, &int_reg);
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
+	}
+
+	return ts3a227e_enable_keys(ts);
+}
+
+static int ts3a227e_process_events(struct ts3a227e *ts, bool work, bool *handled)
+{
+	unsigned int events, keys, acc, i;
+	bool changed;
+	int latch_err = 0;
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
 	if (ret) {
-		dev_err(dev, "failed to clear interrupt ret=%d\n", ret);
+		/*
+		 * A failed read can still acknowledge a change. On the last
+		 * attempt check the live state without consuming another
+		 * interrupt or extending retries for an unchanged jack.
+		 */
+		if (!work || ts->retries != 3)
+			return ret;
+		latch_err = ret;
+		changed = true;
+		keys = 0;
+		goto sample;
+	}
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
+sample:
+	if (work || changed || ts->phase == TS3A227E_RETRY ||
+	    ts->phase == TS3A227E_WAIT_CARD) {
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_ACCESSORY_STATUS, &acc);
+		if (!ret && latch_err) {
+			bool plugged = acc & JACK_INSERTED;
+			bool mic = plugged && (acc & EITHER_MIC_MASK);
+
+			if (plugged == ts->plugged && mic == ts->mic_present) {
+				unsigned int setting;
+
+				/* A same-type replacement clears key detection. */
+				if (mic && !ts->resampled && ts->phase == TS3A227E_RETRY &&
+				    !ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting) &&
+				    !(setting & KP_ENABLE))
+					ts3a227e_reserve_retry(ts);
+				return latch_err;
+			}
+			ts3a227e_reset_retries(ts);
+		}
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
+static void ts3a227e_ready(struct snd_soc_jack_detector *detector)
+{
+	struct ts3a227e *ts = container_of(detector, struct ts3a227e, detector);
+
+	guard(mutex)(&ts->lock);
+	if (ts->online && ts->phase != TS3A227E_WAIT_CARD)
+		return;
+	ts->online = true;
+	if (ts->jack && !ts->suspended) {
+		ts->phase = TS3A227E_WAIT_CARD;
+		ts3a227e_queue(ts, 0);
 	}
+}
 
-	ts3a227e_jack_report(ts3a227e);
+/* ALSA disconnect precedes DAPM shutdown, link exit and widget removal. */
+static int ts3a227e_disconnect(struct snd_soc_jack_detector *detector)
+{
+	struct ts3a227e *ts = container_of(detector, struct ts3a227e, detector);
 
-	return IRQ_HANDLED;
+	guard(mutex)(&ts->lock);
+	ts->online = false;
+	ts->jack = NULL;
+	ts->buttons_held = 0;
+	return ts3a227e_stop(ts);
+}
+
+static int ts3a227e_bind_locked(struct ts3a227e *ts, struct snd_soc_jack *jack)
+{
+	int ret;
+
+	lockdep_assert_held(&ts->lock);
+
+	if (jack) {
+		static const unsigned int keys[] = {
+			KEY_PLAYPAUSE, KEY_VOICECOMMAND, KEY_VOLUMEUP, KEY_VOLUMEDOWN,
+		};
+
+		ret = snd_soc_jack_add_detector(jack, &ts->detector, keys, ARRAY_SIZE(keys));
+		if (ret)
+			return ret;
+	}
+
+	if (ts->online && ts->jack)
+		ts3a227e_release_buttons(ts);
+
+	ts->jack = jack;
+	ts->pending_report = false;
+	ts->buttons_held = 0;
+	ts->reported = -1;
+	ts3a227e_reset_retries(ts);
+	ret = ts3a227e_stop(ts);
+	if (!jack)
+		return ret;
+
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
+	guard(mutex)(&ts->lock);
+	return ts3a227e_bind_locked(ts, jack);
 }
 
 /**
@@ -242,26 +655,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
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
 
@@ -270,7 +670,15 @@ static int ts3a227e_get_jack_type(struct snd_soc_component *component)
 	return SND_JACK_HEADSET;
 }
 
+static void ts3a227e_component_remove(struct snd_soc_component *component)
+{
+	struct ts3a227e *ts = snd_soc_component_get_drvdata(component);
+
+	snd_soc_jack_remove_detector(&ts->detector);
+}
+
 static const struct snd_soc_component_driver ts3a227e_soc_driver = {
+	.remove = ts3a227e_component_remove,
 	.name = "ti,ts3a227e",
 	.set_jack = ts3a227e_set_jack,
 	.get_jack_type = ts3a227e_get_jack_type,
@@ -352,7 +760,6 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	struct ts3a227e *ts3a227e;
 	struct device *dev = &i2c->dev;
 	int ret;
-	unsigned int acc_reg;
 
 	ts3a227e = devm_kzalloc_obj(&i2c->dev, *ts3a227e);
 	if (ts3a227e == NULL)
@@ -361,6 +768,9 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 	i2c_set_clientdata(i2c, ts3a227e);
 	ts3a227e->dev = dev;
 	ts3a227e->irq = i2c->irq;
+	mutex_init(&ts3a227e->lock);
+	ts3a227e->detector.ready = ts3a227e_ready;
+	ts3a227e->detector.stop = ts3a227e_disconnect;
 
 	ts3a227e->regmap = devm_regmap_init_i2c(i2c, &ts3a227e_regmap_config);
 	if (IS_ERR(ts3a227e->regmap))
@@ -372,6 +782,16 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	/* Wait for the sound card to select its bias policy. */
+	ret = regmap_update_bits(ts3a227e->regmap, TS3A227E_REG_SETTING_2, KP_ENABLE, 0);
+	if (ret)
+		return ret;
+
+	/* The detector samples the accessory on bind even without an IRQ. */
+	ret = devm_delayed_work_autocancel(dev, &ts3a227e->key_work, ts3a227e_key_work);
+	if (ret)
+		return ret;
+
 	ret = devm_request_threaded_irq(dev, i2c->irq, NULL, ts3a227e_interrupt,
 					IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 					"TS3A227E", ts3a227e);
@@ -386,35 +806,40 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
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
 
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 1f4b7a6d114b5e2b151b0b0f9c2805fa8c32628d..4122a23b7f1fbfacc8c31453d594c905f1225a12 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -19,6 +19,16 @@
 
 static LIST_HEAD(unbound_list_head);
 
+/* Never take a detector lock under jack_pm_mutex. */
+static void snd_soc_card_wake_detectors(struct snd_soc_card *card)
+{
+	struct snd_soc_jack_detector *detector;
+
+	guard(mutex)(&card->jack_pm_mutex);
+	list_for_each_entry(detector, &card->jack_detectors, list)
+		queue_work(system_freezable_wq, &detector->work);
+}
+
 #define soc_card_ret(dai, ret) _soc_card_ret(dai, __func__, ret)
 static inline int _soc_card_ret(struct snd_soc_card *card,
 				const char *func, int ret)
@@ -125,6 +135,7 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	/* userspace can access us now we are back as we were before */
 	scoped_guard(mutex, &card->jack_pm_mutex)
 		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
+	snd_soc_card_wake_detectors(card);
 }
 
 static void snd_soc_card_resume_init(struct snd_soc_card *card)
@@ -1112,6 +1123,7 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 
 	/* Publish bind-time setup to workers in snd_soc_card_is_bound(). */
 	smp_store_release(&card->bind_complete, true);
+	snd_soc_card_wake_detectors(card);
 
 probe_end:
 	if (ret < 0) {
@@ -1330,6 +1342,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
 	mutex_init(&card->jack_pm_mutex);
+	INIT_LIST_HEAD(&card->jack_detectors);
 
 	guard(mutex)(&client_mutex);
 
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 78910c634300919c2a8ac187b04182245802bb8d..3e9468c7b5562753dcd37d952a3a03a94c02336a 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -9,6 +9,7 @@
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <linux/gpio/consumer.h>
+#include <linux/input-event-codes.h>
 #include <linux/interrupt.h>
 #include <linux/workqueue.h>
 #include <linux/delay.h>
@@ -16,6 +17,118 @@
 #include <linux/suspend.h>
 #include <trace/events/asoc.h>
 
+static void detector_work(struct work_struct *work)
+{
+	struct snd_soc_jack_detector *detector;
+
+	detector = container_of(work, struct snd_soc_jack_detector, work);
+	detector->ready(detector);
+}
+
+static int detector_register(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+	struct snd_soc_card *card = detector->card;
+
+	guard(mutex)(&card->jack_pm_mutex);
+	list_add_tail(&detector->list, &card->jack_detectors);
+	if (snd_soc_card_is_bound(card))
+		queue_work(system_freezable_wq, &detector->work);
+	return 0;
+}
+
+static int detector_disconnect(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+
+	scoped_guard(mutex, &detector->card->jack_pm_mutex)
+		list_del_init(&detector->list);
+
+	cancel_work_sync(&detector->work);
+	return detector->stop(detector);
+}
+
+static int detector_free(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+
+	/* Registration may have failed before disconnect was possible. */
+	detector->card = NULL;
+	return dev->state == SNDRV_DEV_BUILD ? detector->stop(detector) : 0;
+}
+
+static const struct snd_device_ops detector_ops = {
+	.dev_register = detector_register,
+	.dev_disconnect = detector_disconnect,
+	.dev_free = detector_free,
+};
+
+/**
+ * snd_soc_jack_add_detector - Track a jack detector across bind and resume
+ * @jack: Jack to configure
+ * @detector: Zero-initialized storage with ready and stop callbacks
+ * @keys: Nonzero input key codes in descending ALSA button bit order
+ * @count: Number of key codes
+ *
+ * Serialize attachment and removal with card setup and teardown. A detector
+ * can be reused for another jack on the same card. Its ready callback runs
+ * asynchronously and must recheck card power before reporting. Stop runs
+ * synchronously before jack disconnect or on failed card setup.
+ *
+ * Return: Zero on success or a negative error code.
+ */
+int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
+			      struct snd_soc_jack_detector *detector,
+			      const unsigned int *keys, size_t count)
+{
+	struct snd_card *card = jack->card->snd_card;
+	size_t i;
+	int ret;
+
+	if (count > 6 || (count && !keys) || !detector->ready || !detector->stop)
+		return -EINVAL;
+	if (detector->card && detector->card != jack->card)
+		return -EINVAL;
+
+	/* Validate the whole map before registering or changing any keys. */
+	for (i = 0; i < count; i++)
+		if (!keys[i] || keys[i] > KEY_MAX)
+			return -EINVAL;
+
+	if (!detector->card) {
+		ret = snd_device_new(card, SNDRV_DEV_JACK_DETECT, detector, &detector_ops);
+		if (ret)
+			return ret;
+		detector->card = jack->card;
+		INIT_WORK(&detector->work, detector_work);
+		if (card->registered) {
+			ret = snd_device_register(card, detector);
+			if (ret)
+				return ret;
+		}
+	}
+
+	/* A late attachment must keep the registered input capabilities. */
+	if (jack->jack && !jack->jack->registered)
+		for (i = 0; i < count; i++)
+			snd_jack_set_key(jack->jack, SND_JACK_BTN_0 >> i, keys[i]);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_add_detector);
+
+/**
+ * snd_soc_jack_remove_detector - Disconnect and release a jack detector
+ * @detector: Detector passed to snd_soc_jack_add_detector()
+ *
+ * Call during component removal without holding locks needed by callbacks.
+ */
+void snd_soc_jack_remove_detector(struct snd_soc_jack_detector *detector)
+{
+	if (detector->card)
+		snd_device_free(detector->card->snd_card, detector);
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_remove_detector);
+
 /**
  * snd_soc_jack_report - Report the current status for a jack
  *
