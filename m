Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166834;
	b=bkBu24fNfYTX7P2Y8ylu0llgL/F9sn53li+0SfBR8Bzn+T7v+vg8gsQsQOWrhLctPEih
	 CmFH3iMP4+OBRKMZbhTdkL3C7sSTtvFpsBgFaARgaitZRvAy05eEB+Gf/hv4CBJFz8QX3
	 EE4bAwt8uclRJaNgSSn6g7O1oOOX8gfAOnhdbx1kMqULevqEG/pPpis1d248SRRRLLX+k
	 Ehj2bcl2supiXxTTmFodRFMw/r6mROjAoJkPIPExI7LTl5nJw5rSej+TxgZ8hVbUFJlYl
	 LJRIcpT6mM+0QCYl0MqkLGE9MdjpixhNnpEPylZgrOpuUbiTzpy8+75t5bGcFopRyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6VXt2dbBrW+enOtvJsVA1P94a4ds+WPZTU5AcdsUPB8=;
	b=SNtSYTT8FKTgP+UYogjGcRm9A66/uQiuB8pnwR9SUrjUxG2ImEIosNvm2reaSMCw7OsC
	 38I+EELnlvCm+deAmubQmPVvipiRpwRh6Tjymaj7lx3GGE59m0AOvUYSyFWEMMT6xFzdk
	 tBjCyaQ930/FTU406U+TjSH9eDlqs6jtxsMXTKLp6w02IN0ZANC20aIqhBk4nKJVA5ket
	 n8rewAppPbuW++MgQttGGp3IKKFeuY7+WfiBjLuy3HebNoB32MeM0AWxV9AJLlVjI5d3z
	 PP9mb1YRAwT0AVkdS6NpY2tgpq8X78osyBZySDc/ExdGZDvthU5HFftJNQt+VcMFfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQGMOjSN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502BE606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 502BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQGMOjSN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1386053f8f.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 18:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166832; x=1798771632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VXt2dbBrW+enOtvJsVA1P94a4ds+WPZTU5AcdsUPB8=;
        b=fQGMOjSN5kww4wIM0SJbGEpKuO717RuZyId4k33XIRvk+DqzbnFADEN77mJa2pUR1k
         40TZb3YRVIADC00Md5w+zXMhorjiFtzHt67Lm6Mo1Q7srbH9vhXpB+mYPRhllKDVAdJs
         /0/dM0amiB0ZeZueJThnNw9ZnE4GJVE0eWpWqEbgtCAE88CAxu5ET6jU5pDn1M+Wq07A
         Aiv/hhQwuLbS6jOTFTFeaTYg+Qxx+ySlV5HVRrgP+89rXTy2A60XMTIP3lqVsgIqoR89
         9hoNFY7Pp4RYRG8zuArf8lJGEe4LVlvK228xphvJKCKpztFCoMmqY5VJmWALco8tmcS2
         TsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166832; x=1798771632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VXt2dbBrW+enOtvJsVA1P94a4ds+WPZTU5AcdsUPB8=;
        b=RUek5lXE/03hUV5OD1r++9f8BJcb7zzD16YSOYZJ50De0zz6hWVTrvprxERNEDVs7E
         3oBkgrD9R4fDQHRK+4bNPlX+8sudw0sVrLdOOARKsi+AkI8flH6KKFabsOB5SxkXl6A9
         aYC52lJV7Bt8/Lf00sXzOA4vSYiB+cdIfQyoJ4a5U660eg7GyXgE1YShFuR/6XhQC2eu
         iSi66ryEXEKV6/RFeeGDMjVhE5ou2ifSbLPuzNCzaSbg1CvUMKhs83jfWcltrLai9i6G
         agYtZdQa+UOW0E8qBXjnRxgI4H6LAFfBeEuRytkGN+LZAhE9wfRvyuvXzcYoPhR6xn6n
         XdQw==
X-Forwarded-Encrypted: i=1; AL+hErG7ob5XJzISJ1cf9N3Ri9Abs8aGwJAsRKVg2NE4qogc9L1fmbKmwNUH8xc/XO+cSpgXSapHAqHUiR2W@vger.kernel.org
X-Gm-Message-State: AB4q+uF6fQ/dwoqL+26pl4bsDsoaCOjaJ3q6rHvWg/jIih6p2x6bZ3Zo
	v0iHy8ZXE7ptpkJJTHmNA+y+ELAvH8HKb5gz+O4kAAErORJLXSiCsTAo
X-Gm-Gg: AZFdTZcjq6jakWtvfEeYP4uyEbJZRBncpq1yLyRtjCWLwVmcjR7k/b8iYIIvJ03N2KD
	Zoz4oAacYOGrvb7+/aPOKmssrQqxXAgKYXaJgIqzgNO7GFOEoBIaSjvLJP435cqUy3S27keisbF
	QV9orbAgPzERgOdrkPURz70cMcY6I62TO12Zn8ruhpmCcipAVL3M82XUgAJn46sVjEQsZ6owz8H
	kVLRDC5Rd0xlLjAt/amY5zJcR4YFTZmaHz24sbYLUJN8kBhDO46qaoHRzbBtsarfvmqFyowEagJ
	rQIxhc4Z5lrX75jly7pLy4JomOumS9awyKEXeoqvN1XcRzsL/WmK6oO10dhdVJaiQdbz03M9tNh
	D26Yq/YBEYdCiCZKjpfG6teoKzVQ9zOf3E1XGzt/HLM6qJ5x9vTh6pGrQyKT8j/G+d9t87VRqKS
	ySa75EnrJ7nPvRIK1fZf/oiqoBom0qY3nQsTN6GGaopnZ6HsmDuULt+q0DnbAB0F+cUr6SGNF8q
	mGhpH7/A32iwIwMCFTmEafQ9xa1FhBMviqpB0tXUwyTV9bCcll27YDoWXCC6j2AKMmRNV55ZQM1
	PfcYo92rTZHDBeezwsdgsUROM6V+ZOKug19hzIGZ3KMHOiR4TUv5V47dY2BHWYqoftKshY6D4N1
	k8e/NcrY9feCCil5VCVRpiFUSGpG6UkWWeNQ=
X-Received: by 2002:a05:6000:184f:b0:4f1:4ee7:4310 with SMTP id ffacd0b85a97d-4f14ee7436bmr6234705f8f.12.1798166831447;
        Thu, 24 Dec 2026 18:47:11 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:10 -0800 (PST)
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
Subject: [PATCH v8 07/10] ASoC: rt5677: Provide a bias path for headset buttons
Date: Fri, 25 Dec 2026 03:46:38 +0100
Message-ID: <20261225024641.786815-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 280 ++++++++++++++++++++++++++++++++------
 sound/soc/codecs/rt5677.h |   8 ++
 2 files changed, 248 insertions(+), 40 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4f13f401f506e..7c4fee07d59a6 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -696,6 +696,8 @@ static int rt5677_dsp_mode_i2c_read(
 
 static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
 {
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
+
 	if (on) {
 		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
 			RT5677_PWR_DSP, RT5677_PWR_DSP);
@@ -709,11 +711,7 @@ static void rt5677_set_dsp_mode(struct rt5677_priv *rt5677, bool on)
 
 static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
 {
-	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(rt5677->component);
-	/* Force dapm to sync before we enable the
-	 * DSP to prevent write corruption
-	 */
-	snd_soc_dapm_sync(dapm);
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
 
 	/* DMIC1 power = enabled
 	 * DMIC CLK = 256 * fs / 12
@@ -912,8 +910,14 @@ static void rt5677_dsp_work(struct work_struct *work)
 		 * output if a hotword is detected.
 		 */
 
-		rt5677_set_vad_source(rt5677);
-		rt5677_set_dsp_mode(rt5677, true);
+		/* Bias checks take the DAPM mutex before dsp_mode_lock. */
+		snd_soc_dapm_sync(snd_soc_component_to_dapm(rt5677->component));
+
+		/* VAD setup already powers the DSP before the mode flag changes. */
+		scoped_guard(mutex, &rt5677->dsp_mode_lock) {
+			rt5677_set_vad_source(rt5677);
+			rt5677_set_dsp_mode(rt5677, true);
+		}
 
 #define RT5677_BOOT_RETRY 20
 		for (i = 0; i < RT5677_BOOT_RETRY; i++) {
@@ -949,7 +953,8 @@ static void rt5677_dsp_work(struct work_struct *work)
 			regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
 					   RT5677_PWR_DSP_CPU, RT5677_PWR_DSP_CPU);
 
-			rt5677_set_dsp_mode(rt5677, false);
+			scoped_guard(mutex, &rt5677->dsp_mode_lock)
+				rt5677_set_dsp_mode(rt5677, false);
 
 			/* Disable and clear VAD interrupt */
 			regmap_write(rt5677->regmap, RT5677_VAD_CTRL1, 0x2184);
@@ -958,6 +963,7 @@ static void rt5677_dsp_work(struct work_struct *work)
 			regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL1,
 					   RT5677_GPIO1_PIN_MASK, RT5677_GPIO1_PIN_IRQ);
 		}
+		blocking_notifier_call_chain(&rt5677->bias_ready, 0, NULL);
 	}
 }
 
@@ -2666,23 +2672,19 @@ static int rt5677_set_micbias1_event(struct snd_soc_dapm_widget *w,
 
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
@@ -2731,31 +2733,220 @@ static int rt5677_if2_adc_tdm_event(struct snd_soc_dapm_widget *w,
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
+}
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
 }
+EXPORT_SYMBOL_GPL(rt5677_add_headset_bias);
 
 static int rt5677_filter_power_event(struct snd_soc_dapm_widget *w,
 	struct snd_kcontrol *kcontrol, int event)
@@ -4648,13 +4839,20 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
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
@@ -4663,17 +4861,16 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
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
 
@@ -4944,6 +5141,8 @@ static int rt5677_suspend(struct snd_soc_component *component)
 		}
 	}
 
+	/* Drain bias transactions after disabling the IRQ, before reset. */
+	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en) {
 		WRITE_ONCE(rt5677->cache_restore_pending, true);
 		regcache_cache_only(rt5677->regmap, true);
@@ -4959,11 +5158,10 @@ static int rt5677_suspend(struct snd_soc_component *component)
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
@@ -5593,6 +5791,8 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
+	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->dsp_mode_lock);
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
 
