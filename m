Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207571;
	b=vUIe9+Co7h1b9XMMdCs9xXQTGdTFBh/wo0oGnkyw1CKJIlurqKTGuaA0CF8kua1B9kll
	 6wRt/Q5WTEpXH0hop/bv3QVeVPE2HYoRiE68wIPRP1psJj3F+82LUJj4kLB/y9PpsAiwr
	 CIPl4SA3mbP+oN8DjR1dGIGbi2iJSiQm2SIgdbD+ZuevUxQRVrtEQLsiLG+M909W86jVM
	 CWdpOJjJ0jJbd4SwIgY8aYOfW0iJZiNQAlF5TvV477mfVey4x01lwSgSX3zsPStcrVKWF
	 4796T6s+YtgOWmfQis8EOKZjlkZZyMLy7vzYqux+Y8S7sUBq5GvmUuWm7Tj1+0azupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AaB9g9nUjWSqrRGy0rwpkI8An4TCExaJxWcnpsXqdbQ=;
	b=Lx/j1kFRrK20gvxoRsvv35vIuZLsQVaUByrSrE5xGFTJVe+PtCOv1d6uLgCbPYAc6QNn
	 BTTEECWQDaOzyRvlr07k9bUALj2s3qLOhTtMTJ2WV4XcXQAqm/GCEYISMltgH/sVJ4nOa
	 Ex/fGBgK7QP01M5U9J4PIMxjWVQd4zPLkhprEWvLCkaADYapl788wH+tCYvgBKtZAjYkS
	 RBp187XAytUavxBYlYNTP5Pm+8i19YqiZGMr7m1hhUDROthQnT2eZV1krsMDEvqJpXaXI
	 4iWrXVvxq9fpLj4kLBhmoYComDAx3bm6ZlWP0UXQmvE6qVZQUW7YO+coruk1lmr/HWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pXth/Orm";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCD7606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pXth/Orm
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f14dee8137so946047f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207569; x=1798812369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaB9g9nUjWSqrRGy0rwpkI8An4TCExaJxWcnpsXqdbQ=;
        b=pXth/OrmRyXJSKuwQicbaOD/QXZ/cgLZpNTOMxNPArUTJ5mnDGec7d4WgwjAcYzD3v
         RPATyMXODMCDkyrUNz+o1kut75xtjnBgHwQPI4b958opSrGlKbiCEkFgfohyoYuoLckE
         OvFJTBpdsJqhK2DloEGxzdch8IyoRk2/L/sSS2U9giAB9maeI7Hu7fjbvhSe/L3RnWfl
         GHp699C9KkseDNjpJup3XFpk4+mjrlS57GQmXRKc8rdTiCqbY8vbh0uWzaoAfdmHLijg
         SVYewEJ6gGYsNT31tE3Z7x55K8HypvDLD/kRuR39yy/+AdIWYkJNpkY+0fGNY30kE480
         RLTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207569; x=1798812369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaB9g9nUjWSqrRGy0rwpkI8An4TCExaJxWcnpsXqdbQ=;
        b=F16m7lS5Bz6gkImP57GnYlZsxkMT7DkSSkh9aengeq3yRss9GVnctvulx3x+dwm2tI
         C3MwZSAqSHX1zwwIcJtN2uSl4hA5UgSNQNxu5vQVIK79QOf1TtKExzoKIiMSJWIdXMAY
         NAUywetiBk6gCWKoy0gu3RDwNv1sjoyifJHaeJ0SWMYuwoT4V7y0eSroZVSk7j1gugWw
         zrB1DH0xDnFvx6XhfwWbhsd2YvNjJR+o3DBzI5SGv0vfxEzY3NNcCqXQutYxcmEVtmwH
         yrYQ4gBmcqNqmgfuGrJGm+/SEXIm20/iqoiuwoCyGHbXYoPJ7UWB5UuuCGdt4mrJxG2B
         aq4Q==
X-Forwarded-Encrypted: i=1; AL+hErGwowfGEU4Vqj4Iia5edMuGS1dupQRKkoP910CFg/YefudVT7st1O4q7EfIQquryLXVc6oTZUEFuQxA@vger.kernel.org
X-Gm-Message-State: AB4q+uG0X1vxML+b3jPs7uqQqpZ9qu9+OwPE22Sg4YvDnke2ncHrs6f3
	bnXg7JZVufL7yFMgzG+psp/mdujwzzIQhq5Yz4kBTQTCGBOnUKuJjqu+
X-Gm-Gg: AZFdTZdJYfZeMRgFhhV9xUgrS10pLMYR3uqJ85NhcpQ0BO6kEZ8t6sKi7BPeSBy1G9V
	+dCF3nMPnqbShA0TLRG3e3RRnH7dJTU/YvkLferbnPz723UO8vFAxm9oLD2md6SU6LCic2/DeQs
	S2NgCYWBQt96n21Ek6uBx2VWNHyHTkYRdI8I/EjdL+8W9mfnDVfRHQrKz/xaQnMbfh96dPBnzCG
	BQe1krboJHByi78zau5nYYmIUhxOBJa7ox/Ron2a+9j9/U7lGlybRCea/a72fyZqh1KMpZ75wo8
	gMT5ulYaNTzLLQ7P+/SfFaYjZQwD6NYA+3ZaKsysjrWZJdR1RSkFkEDpA9dZL2jwohiAo5NRyK4
	GdVdITi+3IapNOUC/9plqjHbMKl9RwK6U0eZ2osK9Vbp30pu225y32Oes/VmWFDwansYDuDdmAV
	H1neOCpyGamCrHxxO05nk4syGV5cwCatg1AyNQ3nYoWGIE2eoXshyZzdr3BwTgrYQVIKBDV3s2g
	p+RjTG8fMa7feuvktY9QK7nURx8woZaQ5Wc79+3o6S9gmmw3zn7asxzGnQDYMiWDmMzQV7IjwLa
	hRliKUtU9cd4rjFJDT/4eZR5RpzKJhx9b3jhcE5Xm9BTCMIYoNsbZ8T7ZWvhYomm+ke1EN7FyxI
	H9V/FNlmGDJjDKXXHQ1LuDJGvB1kKWXI=
X-Received: by 2002:a05:6000:2504:b0:4f1:5356:d8ed with SMTP id ffacd0b85a97d-4f15356d9c3mr5952714f8f.45.1798207568823;
        Fri, 25 Dec 2026 06:06:08 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:08 -0800 (PST)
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
Subject: [PATCH v9 07/10] ASoC: rt5677: Provide a bias path for headset buttons
Date: Fri, 25 Dec 2026 15:05:42 +0100
Message-ID: <20261225140546.445667-8-mauriziocasciano7@gmail.com>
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

A headset button ladder needs MICBIAS1 even when capture is idle.
Provide an optional path that a machine driver can register and
control from its jack notifier.

A jack update can power the codec without a stream start. Run the
existing reference settling callback on the new endpoint as well
so this transition can leave fast charge mode. Sleep during the
20 ms reference delay and propagate errors from the mode change.
Check the uncached physical map and retry missing fast VREF and
MICBIAS1 settings before allowing the switch to use the ladder.
Serialize physical access with DSP mode transitions and defer
button detection while the DSP owns the register interface.

Provide a component accessor and document the callback lock
constraints. Initialize the DSP lock once with the work item.
Include VAD setup in the locked transition. Force the initial VREF
write because a failed bus transaction can leave the cache ahead
of the hardware. Retry once in PREPARE so a successful retry also
powers the core. Limit the global POST callback to PREPARE and
skip the transition if the register cache still needs restoring.
Serialize both reference steps with DSP mode changes and codec
reset. Drain IRQ work before taking the mode lock. Do not retry
a DAPM sync after the card leaves D0.

Propagate errors setting core power and enabling the digital
path. Otherwise DAPM can reach ON with the core off, leaving the
button supply check unable to recover. Force the digital write
on retry because the first attempt may have updated the cache.

After two failed writes the powered widgets can be left in STANDBY.
An unchanged jack report does not restart DAPM. Retry the sync from
the bias repair path before taking the DSP mode lock.

When DAPM retries bias without cycling the output widgets, no new
POST_PMU event completes the reference sequence. Finish it on the
transition to ON if the widget event has not already done so. This
also covers a line output with no headset attached.

Keep headset button bias and DSP startup mutually exclusive.
Unwind failed startup and notify waiters only after successful
DSP shutdown. Keep ownership per codec.

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 396 ++++++++++++++++++++++++++++++--------
 sound/soc/codecs/rt5677.h |   8 +
 2 files changed, 323 insertions(+), 81 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4f13f401f506e..9ea6cae44c641 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -694,26 +694,30 @@ static int rt5677_dsp_mode_i2c_read(
 	return ret;
 }
 
-static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
+static int rt5677_stop_dsp(struct rt5677_priv *rt5677)
 {
-	if (on) {
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-			RT5677_PWR_DSP, RT5677_PWR_DSP);
-		rt5677->is_dsp_mode = true;
-	} else {
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-			RT5677_PWR_DSP, 0x0);
-		rt5677->is_dsp_mode = false;
+	int i, ret;
+
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
+
+	/* Force the write even if a failed transfer updated the cache. */
+	for (i = 0; i < 3; i++) {
+		ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_DSP1,
+					RT5677_PWR_DSP_CPU | RT5677_PWR_DSP,
+					RT5677_PWR_DSP_CPU);
+		if (!ret) {
+			rt5677->is_dsp_mode = false;
+			return 0;
+		}
+		usleep_range(1000, 2000);
 	}
+
+	return ret;
 }
 
-static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
+static int rt5677_set_vad_source(struct rt5677_priv *rt5677)
 {
-	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(rt5677->component);
-	/* Force dapm to sync before we enable the
-	 * DSP to prevent write corruption
-	 */
-	snd_soc_dapm_sync(dapm);
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
 
 	/* DMIC1 power = enabled
 	 * DMIC CLK = 256 * fs / 12
@@ -799,15 +803,13 @@ static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
 	 * DSP = power on
 	 * DSP CPU = stop (will be set to "run" after firmware loaded)
 	 */
-	regmap_write(rt5677->regmap, RT5677_PWR_DSP1,
+	return regmap_write(rt5677->regmap, RT5677_PWR_DSP1,
 		RT5677_PWR_SR7 | RT5677_PWR_SR6 |
 		RT5677_PWR_SR5 | RT5677_PWR_SR4 |
 		RT5677_PWR_SR3 | RT5677_PWR_SR2 |
 		RT5677_PWR_SR1 | RT5677_PWR_SR0 |
 		RT5677_PWR_MLT | RT5677_PWR_DSP |
 		RT5677_PWR_DSP_CPU);
-
-	return 0;
 }
 
 static int rt5677_parse_and_load_dsp(struct rt5677_priv *rt5677, const u8 *buf,
@@ -874,12 +876,13 @@ static int rt5677_load_dsp_from_file(struct rt5677_priv *rt5677)
 static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool on)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
-	rt5677->dsp_vad_en_request = on;
-	rt5677->dsp_vad_en = on;
 
 	if (!IS_ENABLED(CONFIG_SND_SOC_RT5677_SPI))
 		return -ENXIO;
 
+	rt5677->dsp_vad_en_request = on;
+	rt5677->dsp_vad_en = on;
+
 	schedule_delayed_work(&rt5677->dsp_work, 0);
 	return 0;
 }
@@ -888,20 +891,19 @@ static void rt5677_dsp_work(struct work_struct *work)
 {
 	struct rt5677_priv *rt5677 =
 		container_of(work, struct rt5677_priv, dsp_work.work);
-	static bool activity;
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(rt5677->component);
 	bool enable = rt5677->dsp_vad_en;
-	int i, val;
+	unsigned int val;
+	int i, ret;
 
 	/* DAPM may request VAD even after component resume has failed. */
 	if (READ_ONCE(rt5677->cache_restore_pending))
 		return;
 
 	dev_info(rt5677->component->dev, "DSP VAD: enable=%d, activity=%d\n",
-			enable, activity);
-
-	if (enable && !activity) {
-		activity = true;
+			enable, rt5677->is_dsp_mode);
 
+	if (enable && !rt5677->is_dsp_mode) {
 		/* Before a hotword is detected, GPIO1 pin is configured as IRQ
 		 * output so that jack detect works. When a hotword is detected,
 		 * the DSP firmware configures the GPIO1 pin as GPIO1 and
@@ -912,19 +914,37 @@ static void rt5677_dsp_work(struct work_struct *work)
 		 * output if a hotword is detected.
 		 */
 
-		rt5677_set_vad_source(rt5677);
-		rt5677_set_dsp_mode(rt5677, true);
+		/* Do not take the interface from an active button supply. */
+		/* Bias OFF can flush this work with the DAPM mutex held. */
+		if (!mutex_trylock(&rt5677->component->card->dapm_mutex)) {
+			schedule_delayed_work(&rt5677->dsp_work, msecs_to_jiffies(20));
+			return;
+		}
+		ret = snd_soc_dapm_sync_unlocked(dapm);
+		if (ret < 0 || snd_soc_dapm_get_pin_status(dapm, RT5677_HEADSET_BUTTONS)) {
+			snd_soc_dapm_mutex_unlock(dapm);
+			goto cancel;
+		}
+
+		mutex_lock(&rt5677->dsp_mode_lock);
+		snd_soc_dapm_mutex_unlock(dapm);
+		ret = rt5677_set_vad_source(rt5677);
+		if (!ret)
+			rt5677->is_dsp_mode = true;
+		mutex_unlock(&rt5677->dsp_mode_lock);
+		if (ret)
+			goto cancel;
 
 #define RT5677_BOOT_RETRY 20
 		for (i = 0; i < RT5677_BOOT_RETRY; i++) {
-			regmap_read(rt5677->regmap, RT5677_PWR_DSP_ST, &val);
-			if (val == 0x3ff)
+			ret = regmap_read(rt5677->regmap, RT5677_PWR_DSP_ST, &val);
+			if (!ret && val == 0x3ff)
 				break;
 			udelay(500);
 		}
-		if (i == RT5677_BOOT_RETRY && val != 0x3ff) {
-			dev_err(rt5677->component->dev, "DSP Boot Timed Out!");
-			return;
+		if (i == RT5677_BOOT_RETRY) {
+			dev_err(rt5677->component->dev, "DSP Boot Timed Out!\n");
+			goto cancel;
 		}
 
 		/* Boot the firmware from IRAM instead of SRAM0. */
@@ -935,21 +955,28 @@ static void rt5677_dsp_work(struct work_struct *work)
 		rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
 			0x0009, 0x0003);
 
-		rt5677_load_dsp_from_file(rt5677);
+		if (rt5677_load_dsp_from_file(rt5677))
+			goto cancel;
 
-		/* Set DSP CPU to Run */
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-			RT5677_PWR_DSP_CPU, 0x0);
-	} else if (!enable && activity) {
-		activity = false;
+		ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
+					 RT5677_PWR_DSP_CPU, 0);
+		if (!ret)
+			return;
+cancel:
+		rt5677->dsp_vad_en = false;
+		rt5677->dsp_vad_en_request = false;
+	} else if (enable) {
+		return;
+	}
 
-		/* Don't turn off the DSP while handling irqs */
+	if (rt5677->is_dsp_mode) {
 		scoped_guard(mutex, &rt5677->irq_lock) {
-			/* Set DSP CPU to Stop */
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-					   RT5677_PWR_DSP_CPU, RT5677_PWR_DSP_CPU);
-
-			rt5677_set_dsp_mode(rt5677, false);
+			scoped_guard(mutex, &rt5677->dsp_mode_lock)
+				ret = rt5677_stop_dsp(rt5677);
+			if (ret) {
+				dev_err(rt5677->dev, "DSP shutdown failed: %d\n", ret);
+				return;
+			}
 
 			/* Disable and clear VAD interrupt */
 			regmap_write(rt5677->regmap, RT5677_VAD_CTRL1, 0x2184);
@@ -959,6 +986,7 @@ static void rt5677_dsp_work(struct work_struct *work)
 					   RT5677_GPIO1_PIN_MASK, RT5677_GPIO1_PIN_IRQ);
 		}
 	}
+	blocking_notifier_call_chain(&rt5677->bias_ready, 0, NULL);
 }
 
 static const DECLARE_TLV_DB_SCALE(dac_vol_tlv, -6525, 75, 0);
@@ -993,9 +1021,18 @@ static int rt5677_dsp_vad_put(struct snd_kcontrol *kcontrol,
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 
-	rt5677_set_dsp_vad(component, !!ucontrol->value.integer.value[0]);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	bool on = !!ucontrol->value.integer.value[0];
+	int ret;
 
-	return 0;
+	snd_soc_dapm_mutex_lock(dapm);
+	if (on && snd_soc_dapm_get_pin_status(dapm, RT5677_HEADSET_BUTTONS))
+		ret = -EBUSY;
+	else
+		ret = rt5677_set_dsp_vad(component, on);
+	snd_soc_dapm_mutex_unlock(dapm);
+
+	return ret;
 }
 
 static const struct snd_kcontrol_new rt5677_snd_controls[] = {
@@ -2666,23 +2703,19 @@ static int rt5677_set_micbias1_event(struct snd_soc_dapm_widget *w,
 
 	switch (event) {
 	case SND_SOC_DAPM_POST_PMU:
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
+		return regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
 			RT5677_PWR_CLK_MB1 | RT5677_PWR_PP_MB1 |
 			RT5677_PWR_CLK_MB, RT5677_PWR_CLK_MB1 |
 			RT5677_PWR_PP_MB1 | RT5677_PWR_CLK_MB);
-		break;
 
 	case SND_SOC_DAPM_PRE_PMD:
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
+		return regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
 			RT5677_PWR_CLK_MB1 | RT5677_PWR_PP_MB1 |
 			RT5677_PWR_CLK_MB, 0);
-		break;
 
 	default:
 		return 0;
 	}
-
-	return 0;
 }
 
 static int rt5677_if1_adc_tdm_event(struct snd_soc_dapm_widget *w,
@@ -2731,31 +2764,220 @@ static int rt5677_if2_adc_tdm_event(struct snd_soc_dapm_widget *w,
 	return 0;
 }
 
+static int rt5677_start_vref(struct rt5677_priv *rt5677)
+{
+	unsigned int ref = RT5677_PWR_VREF1 | RT5677_PWR_VREF2 |
+			   RT5677_PWR_MB | RT5677_PWR_BG;
+	unsigned int mask = ref | RT5677_PWR_FV1 | RT5677_PWR_FV2;
+	int ret;
+
+	/* Retry before leaving PREPARE. A failed write may already be cached. */
+	ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1, mask, ref);
+	if (!ret)
+		return 0;
+
+	usleep_range(1000, 2000);
+	return regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1, mask, ref);
+}
+
+static int rt5677_finish_vref(struct rt5677_priv *rt5677)
+{
+	unsigned int mask = RT5677_PWR_FV1 | RT5677_PWR_FV2;
+	int ret;
+
+	if (rt5677->is_vref_slow)
+		return 0;
+
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	usleep_range(20000, 21000);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1, mask, mask);
+	if (!ret)
+		rt5677->is_vref_slow = true;
+
+	return ret;
+}
+
 static int rt5677_vref_event(struct snd_soc_dapm_widget *w,
 	struct snd_kcontrol *kcontrol, int event)
 {
 	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+
+	/* The global POST widget also runs for unrelated streams. */
+	if (event != SND_SOC_DAPM_POST_PMU ||
+	    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_PREPARE)
+		return 0;
+
+	return rt5677_finish_vref(snd_soc_component_get_drvdata(component));
+}
+
+/**
+ * rt5677_headset_bias_notifier - DSP release notifications for headset bias
+ * @component: RT5677 supplier
+ *
+ * Subscribers must queue work only. DAPM may flush the DSP worker while
+ * holding its mutex. Do not enter DAPM or check bias from the callback.
+ * Unregister before detaching the supplier.
+ *
+ * Return: the component-owned notifier chain.
+ */
+struct blocking_notifier_head *rt5677_headset_bias_notifier(struct snd_soc_component *component)
+{
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 
-	switch (event) {
-	case SND_SOC_DAPM_POST_PMU:
-		if (snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON &&
-			!rt5677->is_vref_slow) {
-			mdelay(20);
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
-				RT5677_PWR_FV1 | RT5677_PWR_FV2,
-				RT5677_PWR_FV1 | RT5677_PWR_FV2);
-			rt5677->is_vref_slow = true;
+	return &rt5677->bias_ready;
+}
+EXPORT_SYMBOL_GPL(rt5677_headset_bias_notifier);
+
+/**
+ * rt5677_check_headset_bias - verify the button supply after DAPM sync
+ * @component: RT5677 supplying MICBIAS1
+ * @repair: allow restoring missing bits before the settling interval
+ *
+ * Return: zero if powered, one in DSP mode or a negative error code.
+ */
+int rt5677_check_headset_bias(struct snd_soc_component *component, bool repair)
+{
+	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	unsigned int ref = RT5677_PWR_VREF1 | RT5677_PWR_VREF2;
+	unsigned int fast = RT5677_PWR_FV1 | RT5677_PWR_FV2;
+	unsigned int supply = RT5677_PWR_MB1 | RT5677_PWR_CLK_MB1 |
+			      RT5677_PWR_PP_MB1 | RT5677_PWR_CLK_MB;
+	unsigned int val;
+	int ret;
+
+	snd_soc_dapm_mutex_lock(dapm);
+	/* Do not restart DAPM after the card's final suspend sync. */
+	if (snd_power_get_state(component->card->snd_card) != SNDRV_CTL_POWER_D0) {
+		snd_soc_dapm_mutex_unlock(dapm);
+		return -EAGAIN;
+	}
+
+	/*
+	 * A failed bias transition can leave widgets powered. An
+	 * unchanged jack report will not trigger another sync. Retry
+	 * before taking dsp_mode_lock, which PREPARE also needs.
+	 */
+	if (repair && !READ_ONCE(rt5677->cache_restore_pending) &&
+	    (snd_soc_dapm_get_bias_level(dapm) == SND_SOC_BIAS_STANDBY ||
+	     snd_soc_dapm_get_bias_level(dapm) == SND_SOC_BIAS_PREPARE) &&
+	    snd_soc_dapm_get_pin_status(dapm, RT5677_HEADSET_BUTTONS)) {
+		ret = snd_soc_dapm_sync_unlocked(dapm);
+		if (ret < 0) {
+			snd_soc_dapm_mutex_unlock(dapm);
+			return ret;
 		}
-		break;
+	}
 
-	default:
-		return 0;
+	mutex_lock(&rt5677->dsp_mode_lock);
+	if (rt5677->is_dsp_mode) {
+		ret = 1;
+		goto out;
 	}
 
-	return 0;
+	ret = -EAGAIN;
+	if (READ_ONCE(rt5677->cache_restore_pending) ||
+	    !snd_soc_dapm_get_pin_status(dapm, RT5677_HEADSET_BUTTONS) ||
+	    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON)
+		goto out;
+
+	/* Use the uncached physical map so transfer errors reach the caller. */
+	ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG1, &val);
+	if (ret)
+		goto out;
+	if ((val & ref) != ref) {
+		ret = -EAGAIN;
+		goto out;
+	}
+
+	/* A failed write may already be cached. Force it and settle again. */
+	if ((val & fast) != fast) {
+		if (!repair) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		usleep_range(20000, 21000);
+		ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1, fast, fast);
+		if (ret)
+			goto out;
+		ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG1, &val);
+		if (ret)
+			goto out;
+		if ((val & (ref | fast)) != (ref | fast)) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		rt5677->is_vref_slow = true;
+	}
+
+	ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG2, &val);
+	if (ret)
+		goto out;
+	if (!(val & RT5677_PWR_CORE)) {
+		ret = -EAGAIN;
+		goto out;
+	}
+	if ((val & supply) != supply) {
+		if (!repair) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		/* Serialize the volatile register update with VAD setup. */
+		ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2, supply, supply);
+		if (ret)
+			goto out;
+		ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG2, &val);
+		if (ret)
+			goto out;
+		supply |= RT5677_PWR_CORE;
+		if ((val & supply) != supply)
+			ret = -EAGAIN;
+	}
+out:
+	mutex_unlock(&rt5677->dsp_mode_lock);
+	snd_soc_dapm_mutex_unlock(dapm);
+	return ret;
 }
+EXPORT_SYMBOL_GPL(rt5677_check_headset_bias);
+
+/**
+ * rt5677_add_headset_bias - add a jack-controlled button bias path
+ * @component: RT5677 supplying MICBIAS1
+ *
+ * Call during card setup before snd_soc_dapm_new_widgets(). Control
+ * RT5677_HEADSET_BUTTONS from a jack notifier before the jack DAPM sync.
+ * Jack-only power-up needs its own VREF event as it skips stream POST.
+ *
+ * Return: zero on success or a negative error code.
+ */
+int rt5677_add_headset_bias(struct snd_soc_component *component)
+{
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	static const struct snd_soc_dapm_widget widgets[] = {
+		SND_SOC_DAPM_SIGGEN("Headset Ladder"),
+		SND_SOC_DAPM_LINE(RT5677_HEADSET_BUTTONS, rt5677_vref_event),
+	};
+	static const struct snd_soc_dapm_route routes[] = {
+		{ RT5677_HEADSET_BUTTONS, NULL, "Headset Ladder" },
+		{ RT5677_HEADSET_BUTTONS, NULL, "MICBIAS1" },
+	};
+	int ret;
+
+	ret = snd_soc_dapm_new_controls(dapm, widgets, ARRAY_SIZE(widgets));
+	if (ret)
+		return ret;
+
+	ret = snd_soc_dapm_add_routes(dapm, routes, ARRAY_SIZE(routes));
+	if (ret)
+		return ret;
+
+	return snd_soc_dapm_disable_pin(dapm, RT5677_HEADSET_BUTTONS);
+}
+EXPORT_SYMBOL_GPL(rt5677_add_headset_bias);
 
 static int rt5677_filter_power_event(struct snd_soc_dapm_widget *w,
 	struct snd_kcontrol *kcontrol, int event)
@@ -4648,13 +4870,20 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	enum snd_soc_bias_level prev_bias = snd_soc_dapm_get_bias_level(dapm);
+	int ret;
 
 	switch (level) {
 	case SND_SOC_BIAS_ON:
+		/* A bias retry need not power up any new widgets. */
+		if (prev_bias == SND_SOC_BIAS_PREPARE)
+			return rt5677_finish_vref(rt5677);
 		break;
 
 	case SND_SOC_BIAS_PREPARE:
 		if (prev_bias == SND_SOC_BIAS_STANDBY) {
+			guard(mutex)(&rt5677->dsp_mode_lock);
+			if (READ_ONCE(rt5677->cache_restore_pending))
+				return -EBUSY;
 
 			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
 				RT5677_LDO1_SEL_MASK | RT5677_LDO2_SEL_MASK,
@@ -4663,17 +4892,16 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
 			regmap_update_bits(rt5677->regmap,
 				RT5677_PR_BASE + RT5677_BIAS_CUR4,
 				0x0f00, 0x0f00);
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
-				RT5677_PWR_FV1 | RT5677_PWR_FV2 |
-				RT5677_PWR_VREF1 | RT5677_PWR_MB |
-				RT5677_PWR_BG | RT5677_PWR_VREF2,
-				RT5677_PWR_VREF1 | RT5677_PWR_MB |
-				RT5677_PWR_BG | RT5677_PWR_VREF2);
 			rt5677->is_vref_slow = false;
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
-				RT5677_PWR_CORE, RT5677_PWR_CORE);
-			regmap_update_bits(rt5677->regmap, RT5677_DIG_MISC,
-				0x1, 0x1);
+			ret = rt5677_start_vref(rt5677);
+			if (ret)
+				return ret;
+			ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
+						 RT5677_PWR_CORE, RT5677_PWR_CORE);
+			if (ret)
+				return ret;
+
+			return regmap_write_bits(rt5677->regmap, RT5677_DIG_MISC, 0x1, 0x1);
 		}
 		break;
 
@@ -4689,12 +4917,15 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
 		break;
 
 	case SND_SOC_BIAS_OFF:
-		flush_delayed_work(&rt5677->dsp_work);
+		if (current_work() != &rt5677->dsp_work.work)
+			flush_delayed_work(&rt5677->dsp_work);
 		if (rt5677->is_dsp_mode) {
 			/* Turn off the DSP before suspend */
 			rt5677->dsp_vad_en = false;
 			schedule_delayed_work(&rt5677->dsp_work, 0);
 			flush_delayed_work(&rt5677->dsp_work);
+			if (rt5677->is_dsp_mode)
+				return -EIO;
 		}
 
 		regmap_update_bits(rt5677->regmap, RT5677_DIG_MISC, 0x1, 0x0);
@@ -4944,6 +5175,8 @@ static int rt5677_suspend(struct snd_soc_component *component)
 		}
 	}
 
+	/* Drain bias transactions after disabling the IRQ, before reset. */
+	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en) {
 		WRITE_ONCE(rt5677->cache_restore_pending, true);
 		regcache_cache_only(rt5677->regmap, true);
@@ -4959,11 +5192,10 @@ static int rt5677_suspend(struct snd_soc_component *component)
 static int rt5677_resume(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
-	bool restore_cache = !rt5677->dsp_vad_en ||
-			     READ_ONCE(rt5677->cache_restore_pending);
 	int ret;
 
-	if (restore_cache) {
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5520,7 +5752,6 @@ static int rt5677_init_irq(struct i2c_client *i2c)
 		return -EINVAL;
 	}
 
-	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->resume_irq_check, rt5677_resume_irq_check);
 
 	/*
@@ -5593,6 +5824,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
+	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->dsp_mode_lock);
+	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
 	i2c_set_clientdata(i2c, rt5677);
 
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index e6e915453f2ef..6114fd2bd64d2 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -11,6 +11,7 @@
 
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <linux/notifier.h>
 
 /* Info */
 #define RT5677_RESET				0x00
@@ -1802,8 +1803,15 @@ struct rt5677_priv {
 	bool suspend_irq_disabled;
 
 	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
+	struct blocking_notifier_head bias_ready;
+	struct mutex dsp_mode_lock; /* Serialize DSP transitions and bias checks */
 };
 
+#define RT5677_HEADSET_BUTTONS "Headset Buttons"
+
+struct blocking_notifier_head *rt5677_headset_bias_notifier(struct snd_soc_component *component);
+int rt5677_check_headset_bias(struct snd_soc_component *component, bool repair);
+int rt5677_add_headset_bias(struct snd_soc_component *component);
 int rt5677_sel_asrc_clk_src(struct snd_soc_component *component,
 		unsigned int filter_mask, unsigned int clk_src);
 
