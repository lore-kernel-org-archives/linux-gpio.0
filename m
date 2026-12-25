Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223875;
	b=V5tnEP12c9ieln1bzMrbjVAvFmNbDgHpq3+3i3RkEeEj1J5n+wASnWwwVyXokoLrgdVL
	 jdvVZTOtD7VofqHaogU6wod55os8D2vmgYdZYKTQuBaj+oyiv9I401mjTrUgIbAFfkFEo
	 Vj4HuFddg5CTrM7Kl6tVzHdbbL76vVxoGMfBQj2ihOkhhhwWlrGalcsCKU54xQmEoWdDS
	 6a+CkR0+zoChWODNNDPI7yBmTzgScdNNP/ZknRksJV9QiAMc1Q0VDEPMVtBJl2fiL0a4W
	 Dqst73lBt0oS91CDWCI8nq9sZxUdIADuJ7wpEl+EtOj6lwTsshAaeY/p+jwaGuZxksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f0CwKjyyFv2qW+MfIMNISrBSLK5sgU1Bvo/ob2XpdAs=;
	b=t3Ajl0xgGx86tWN4AL+8i9DUmdO7uAq2N53qNf6nmEMH3Zacsyrc851KZyL5xpZmcf1V
	 S/MI0i7PU8F/jqyazVQTrTIGRm2DqFf8SibRgC9H9xyk1yAE4dT6KVfWbpWtcaBNR8raU
	 KTgwyeYb1Z0YhVlOK1QKNt1kuYsat2QalvNbl7uLneIeQPIUqmBXSffWC/XSzAF4at77c
	 sRZMc4f8X3X8TJ7YrJMvmcdDjFXv8gHgffzAeCnMSGqcbleQIYqjHMPjp6VcEYrJsg5g9
	 P4QFk4mW4Y9an6vSlGfdx8pSX3niWCjjUMcoEOLL5w7kFHnkv35w86SwrGKq9Ff+KYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGnfOEcQ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016FF606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 18:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGnfOEcQ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so33955895e9.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 10:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223872; x=1798828672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0CwKjyyFv2qW+MfIMNISrBSLK5sgU1Bvo/ob2XpdAs=;
        b=uGnfOEcQM991cojZnUlLHcGDRaU9otfj7lz7kSzOp54d7QVzCrEmeZcvad2MzDHbBv
         j/eXPsl3WaaQo6YCSPBBCIf5N5/W+CnuES7JJL0mA8IdSl7rpT0WF4noTcVi1WVbFZnW
         WG+IKRxbbsSIwlWqY5OBBHudBmo7vXS1pFN5SpDQtgp+IyIcHNyB9MqgtB3IM+DpcxLW
         RHozhX6rtYSFWR4hNso67LP2PJUUR2luCgdkHAtKpqLQQPQh7GRW+TJBvpVyP9CbbScv
         adAKOMSEj5d0tAZxa4lGLjnPc7FUG5Akf64VnFicgWtGu5aOA5gdeICNVCTAbaXVr7QN
         zCXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223872; x=1798828672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f0CwKjyyFv2qW+MfIMNISrBSLK5sgU1Bvo/ob2XpdAs=;
        b=MDCK6wgZenXi1MNPzT8DSSt+hHIeisi0mAzBQaQAy1wY+cmEnISN954ZyoWpddN0S8
         OEvpTOGk64mGdyUALWeH6KlFPaTFbsCnTqQv1igfXWCAONPodP7OoimjYpqjqpOwi4B4
         CdpZFvXm2dwFIJirswNPv3UnBRNGbMqHVKGptuYuu9v0q9s9rUPS45/+zN10jPbq6q0k
         0+9JRZobTux34aXttHyACr9vTdTmGsvo8GJgtlpQlZDxGq0Aq7Ys5yuFnwQbLX2IWwUP
         Bk/tCt8fFSHH4mreYsMwmJTpE0QEU7FDBynQQ/gAacCQIHX5XDF52EkcSRg4ys+5hR82
         D0QQ==
X-Forwarded-Encrypted: i=1; AL+hErEH5R3laLj12fXdkeD3PQHscwy1aogHa/mDy/KxKiNTIW4ePNWrZtuIsVY997Hz3LcWAur6BYlW0I62@vger.kernel.org
X-Gm-Message-State: AB4q+uGXDdOg9T3HtRCN+65BXWuM91MJGu61fW93c7D+EAujKSfgamNJ
	p79Qw9HxWqJPYL+cLVXFM8FmlqFoULZxMsx+ydfS2heajv7oQtOaSjkx
X-Gm-Gg: AZFdTZfFZeSiiFJ8TTLdcTmuy+jFtaVFoXUpuguW5XMEHuSIUpTAcb4NsPmdr6gphzQ
	RIIzpc9ui3qTL2/dEqvNsWoyV6MZwzLl5AdzQiBKFHXejFv0HJpIopg3ZaQvz5zrfy3hviL20VB
	UUDuk6gZ3KltpDz5qC5pFMvaO4/ewP9uhuU+/KY38FZC5caguF8g+bDv0m4k8WsoNvNFxzmjNVE
	IB8Zd8vhV8zhrEPhVY7STydWMeJk6LHRm977EB+8jfK2pWFromOiakUIipWvPgiv0BWxjke3QBm
	SJhQMHsbo2LLKEKhS70azRvacZ9BpSKqjbP/4MLAL3c+zZ1GUdKF9wtozbwHQOGc93izN9frhpy
	7Js7rR3xBWe+1fOPNHvXmEoDHNrCYunr4QThlxRlr0tZVSAVYHkJ+tjGFL2pTUYIUGafMBpOocG
	ggH1n58mVAmmGyk8skCFuLLFteDo21cRE5XhVrXnBJpjaofz4J/zLk9Lx+l9okn3kwjbRA/fh9E
	2S5XwTSN1rZNGk1/Q7h/RtV3dDMNs/Rc98yX/2eLiSWKebk2r0BnuuClEn/yv5ET+AqLsOk9A75
	Babv3WhqpMxuyL6Nno88pW+aUAuZDTp0MRrmvAMiTn2SOYKDlRDoCzWAxRCkTcTJIYYBfmtBG1v
	KG9Jw7H4XTmjC5s9bv0safjlK9Ub3N8ZRVCk=
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr147277795e9.14.1798223872171;
        Fri, 25 Dec 2026 10:37:52 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:51 -0800 (PST)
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
Subject: [PATCH v10 07/10] ASoC: rt5677: Provide a bias path for headset buttons
Date: Fri, 25 Dec 2026 19:37:25 +0100
Message-ID: <20261225183728.805928-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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
DSP shutdown. Keep ownership per codec. Boards that register
the button ladder reserve the bias setting and cannot use SPI
hotword capture. The Yoga Book has no SPI audio link.

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 544 ++++++++++++++++++++++++++++----------
 sound/soc/codecs/rt5677.h |  14 +
 2 files changed, 416 insertions(+), 142 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4f13f401f506e..4f94ea6ede851 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -303,6 +303,7 @@ static bool rt5677_volatile_register(struct device *dev, unsigned int reg)
 	case RT5677_I2C_MASTER_CTRL8:
 	case RT5677_HAP_GENE_CTRL2:
 	case RT5677_PWR_ANLG2: /* Modified by DSP firmware */
+	case RT5677_PWR_DSP1: /* Never replay a DSP power request on reset. */
 	case RT5677_PWR_DSP_ST:
 	case RT5677_PRIV_DATA:
 	case RT5677_ASRC_22:
@@ -694,26 +695,30 @@ static int rt5677_dsp_mode_i2c_read(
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
@@ -799,15 +804,13 @@ static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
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
@@ -854,111 +857,156 @@ static int rt5677_parse_and_load_dsp(struct rt5677_priv *rt5677, const u8 *buf,
 	return ret;
 }
 
-static int rt5677_load_dsp_from_file(struct rt5677_priv *rt5677)
-{
-	struct device *dev = rt5677->component->dev;
-	int ret;
-
-	/* Load dsp firmware from rt5677_elf_vad file */
-	const struct firmware *fwp __free(firmware) = NULL;
-	ret = request_firmware(&fwp, "rt5677_elf_vad", dev);
-	if (ret) {
-		dev_err(dev, "Request rt5677_elf_vad failed %d\n", ret);
-		return ret;
-	}
-	dev_info(dev, "Requested rt5677_elf_vad (%zu)\n", fwp->size);
-
-	return rt5677_parse_and_load_dsp(rt5677, fwp->data, fwp->size);
-}
-
 static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool on)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
-	rt5677->dsp_vad_en_request = on;
-	rt5677->dsp_vad_en = on;
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	int ret;
 
 	if (!IS_ENABLED(CONFIG_SND_SOC_RT5677_SPI))
-		return -ENXIO;
+		return on ? -ENXIO : 0;
+
+	/* The headset ladder and SPI hotword paths require different BIAS_CUR4. */
+	if (rt5677->headset_bias)
+		return on ? -EBUSY : 0;
 
-	schedule_delayed_work(&rt5677->dsp_work, 0);
+	/* Bias OFF flushes dsp_work, so only the requester may sync DAPM. */
+	snd_soc_dapm_mutex_lock(dapm);
+	if (on) {
+		ret = snd_soc_dapm_sync_unlocked(dapm);
+		if (ret < 0) {
+			snd_soc_dapm_mutex_unlock(dapm);
+			return ret;
+		}
+	}
+	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
+		rt5677->dsp_vad_en_request = on;
+		rt5677->dsp_vad_en = on;
+		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
+	}
+	snd_soc_dapm_mutex_unlock(dapm);
 	return 0;
 }
 
-static void rt5677_dsp_work(struct work_struct *work)
+static int rt5677_start_dsp(struct rt5677_priv *rt5677, const struct firmware *fw)
 {
-	struct rt5677_priv *rt5677 =
-		container_of(work, struct rt5677_priv, dsp_work.work);
-	static bool activity;
-	bool enable = rt5677->dsp_vad_en;
-	int i, val;
+	static const u16 boot[] = { 0x0009, 0x0019, 0x0009 };
+	unsigned int val, i;
+	int ret;
 
-	/* DAPM may request VAD even after component resume has failed. */
-	if (READ_ONCE(rt5677->cache_restore_pending))
-		return;
-
-	dev_info(rt5677->component->dev, "DSP VAD: enable=%d, activity=%d\n",
-			enable, activity);
-
-	if (enable && !activity) {
-		activity = true;
-
-		/* Before a hotword is detected, GPIO1 pin is configured as IRQ
-		 * output so that jack detect works. When a hotword is detected,
-		 * the DSP firmware configures the GPIO1 pin as GPIO1 and
-		 * drives a 1. rt5677_irq() is called after a rising edge on
-		 * the GPIO1 pin, due to either jack detect event or hotword
-		 * event, or both. All possible events are checked and handled
-		 * in rt5677_irq() where GPIO1 pin is configured back to IRQ
-		 * output if a hotword is detected.
-		 */
+	ret = rt5677_set_vad_source(rt5677);
+	if (ret)
+		return ret;
+	rt5677->is_dsp_mode = true;
 
-		rt5677_set_vad_source(rt5677);
-		rt5677_set_dsp_mode(rt5677, true);
+	for (i = 0; i < 20; i++) {
+		ret = regmap_read(rt5677->regmap, RT5677_PWR_DSP_ST, &val);
+		if (!ret && val == 0x3ff)
+			break;
+		usleep_range(500, 600);
+	}
+	if (i == 20)
+		return -ETIMEDOUT;
+
+	/* Boot from IRAM instead of SRAM0. */
+	for (i = 0; i < ARRAY_SIZE(boot); i++) {
+		ret = rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
+						     boot[i], 0x0003);
+		if (ret)
+			return ret;
+	}
 
-#define RT5677_BOOT_RETRY 20
-		for (i = 0; i < RT5677_BOOT_RETRY; i++) {
-			regmap_read(rt5677->regmap, RT5677_PWR_DSP_ST, &val);
-			if (val == 0x3ff)
-				break;
-			udelay(500);
-		}
-		if (i == RT5677_BOOT_RETRY && val != 0x3ff) {
-			dev_err(rt5677->component->dev, "DSP Boot Timed Out!");
-			return;
-		}
+	ret = rt5677_parse_and_load_dsp(rt5677, fw->data, fw->size);
+	if (ret)
+		return ret;
 
-		/* Boot the firmware from IRAM instead of SRAM0. */
-		rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
-			0x0009, 0x0003);
-		rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
-			0x0019, 0x0003);
-		rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
-			0x0009, 0x0003);
+	return regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1, RT5677_PWR_DSP_CPU, 0);
+}
 
-		rt5677_load_dsp_from_file(rt5677);
+static int rt5677_release_dsp(struct rt5677_priv *rt5677)
+{
+	int ret;
 
-		/* Set DSP CPU to Run */
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-			RT5677_PWR_DSP_CPU, 0x0);
-	} else if (!enable && activity) {
-		activity = false;
+	rt5677->dsp_state = RT5677_DSP_STOPPING;
+	if (rt5677->is_dsp_mode) {
+		ret = rt5677_stop_dsp(rt5677);
+		if (ret)
+			return ret;
+	}
 
-		/* Don't turn off the DSP while handling irqs */
-		scoped_guard(mutex, &rt5677->irq_lock) {
-			/* Set DSP CPU to Stop */
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-					   RT5677_PWR_DSP_CPU, RT5677_PWR_DSP_CPU);
+	/* VAD is programmed even if the final DSP power write fails. */
+	ret = regmap_write(rt5677->regmap, RT5677_VAD_CTRL1, 0x2184);
+	if (ret)
+		return ret;
+	ret = regmap_write_bits(rt5677->regmap, RT5677_GPIO_CTRL1,
+				RT5677_GPIO1_PIN_MASK, RT5677_GPIO1_PIN_IRQ);
+	if (!ret)
+		rt5677->dsp_state = RT5677_DSP_IDLE;
+	return ret;
+}
 
-			rt5677_set_dsp_mode(rt5677, false);
+static int rt5677_update_dsp(struct rt5677_priv *rt5677, bool *failed)
+{
+	const struct firmware *fw __free(firmware) = NULL;
+	bool load;
+	int ret = 0;
+
+	/* Firmware lookup can sleep for seconds. Leave jack IRQs unblocked. */
+	scoped_guard(mutex, &rt5677->dsp_mode_lock)
+		load = rt5677->dsp_vad_en && rt5677->dsp_state != RT5677_DSP_RUNNING;
+	if (load)
+		ret = request_firmware(&fw, "rt5677_elf_vad", rt5677->dev);
+
+	guard(mutex)(&rt5677->irq_lock);
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	if (rt5677->cache_restore_pending)
+		return -EBUSY;
 
-			/* Disable and clear VAD interrupt */
-			regmap_write(rt5677->regmap, RT5677_VAD_CTRL1, 0x2184);
+	if (rt5677->dsp_state == RT5677_DSP_STOPPING) {
+		int err = rt5677_release_dsp(rt5677);
 
-			/* Set GPIO1 pin back to be IRQ output for jack detect */
-			regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL1,
-					   RT5677_GPIO1_PIN_MASK, RT5677_GPIO1_PIN_IRQ);
+		if (err)
+			return err;
+	}
+	if (rt5677->dsp_vad_en) {
+		/* A request arriving after the snapshot queues its own work. */
+		if (rt5677->dsp_state == RT5677_DSP_RUNNING || (!fw && !ret))
+			return 0;
+		if (!ret) {
+			rt5677->dsp_state = RT5677_DSP_STOPPING;
+			ret = rt5677_start_dsp(rt5677, fw);
 		}
+		if (!ret) {
+			rt5677->dsp_state = RT5677_DSP_RUNNING;
+			return 0;
+		}
+		dev_err(rt5677->dev, "DSP startup failed: %d\n", ret);
+		rt5677->dsp_vad_en = false;
+		rt5677->dsp_vad_en_request = false;
+		*failed = true;
+	}
+
+	if (rt5677->dsp_state != RT5677_DSP_IDLE) {
+		ret = rt5677_release_dsp(rt5677);
+		if (ret)
+			return ret;
 	}
+	return 1;
+}
+
+static void rt5677_dsp_work(struct work_struct *work)
+{
+	struct rt5677_priv *rt5677 =
+		container_of(work, struct rt5677_priv, dsp_work.work);
+	bool failed = false;
+	int ret = rt5677_update_dsp(rt5677, &failed);
+
+	if (failed)
+		snd_soc_component_notify_control(rt5677->component, "DSP VAD Switch");
+	if (ret > 0)
+		blocking_notifier_call_chain(&rt5677->bias_ready, 0, NULL);
+	else if (ret < 0)
+		dev_err(rt5677->dev, "DSP transition failed: %d\n", ret);
 }
 
 static const DECLARE_TLV_DB_SCALE(dac_vol_tlv, -6525, 75, 0);
@@ -983,6 +1031,7 @@ static int rt5677_dsp_vad_get(struct snd_kcontrol *kcontrol,
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 
+	guard(mutex)(&rt5677->dsp_mode_lock);
 	ucontrol->value.integer.value[0] = rt5677->dsp_vad_en_request;
 
 	return 0;
@@ -993,9 +1042,7 @@ static int rt5677_dsp_vad_put(struct snd_kcontrol *kcontrol,
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 
-	rt5677_set_dsp_vad(component, !!ucontrol->value.integer.value[0]);
-
-	return 0;
+	return rt5677_set_dsp_vad(component, !!ucontrol->value.integer.value[0]);
 }
 
 static const struct snd_kcontrol_new rt5677_snd_controls[] = {
@@ -2666,23 +2713,19 @@ static int rt5677_set_micbias1_event(struct snd_soc_dapm_widget *w,
 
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
@@ -2731,31 +2774,227 @@ static int rt5677_if2_adc_tdm_event(struct snd_soc_dapm_widget *w,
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
+	if (rt5677->is_dsp_mode || rt5677->dsp_vad_en ||
+	    rt5677->dsp_state != RT5677_DSP_IDLE) {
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
+ * Only use on cards without an SPI hotword path. Registering this route
+ * reserves BIAS_CUR4 for headset detection for the lifetime of the card.
+ *
+ * Return: zero on success or a negative error code.
+ */
+int rt5677_add_headset_bias(struct snd_soc_component *component)
+{
+	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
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
+	ret = snd_soc_dapm_disable_pin(dapm, RT5677_HEADSET_BUTTONS);
+	if (!ret)
+		rt5677->headset_bias = true;
+	return ret;
+}
+EXPORT_SYMBOL_GPL(rt5677_add_headset_bias);
 
 static int rt5677_filter_power_event(struct snd_soc_dapm_widget *w,
 	struct snd_kcontrol *kcontrol, int event)
@@ -4648,13 +4887,20 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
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
@@ -4663,23 +4909,25 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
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
 
 	case SND_SOC_BIAS_STANDBY:
-		if (prev_bias == SND_SOC_BIAS_OFF &&
-				rt5677->dsp_vad_en_request) {
+		if (prev_bias == SND_SOC_BIAS_OFF) {
+			guard(mutex)(&rt5677->dsp_mode_lock);
+			if (!rt5677->dsp_vad_en_request || rt5677->headset_bias)
+				break;
+
 			/* Re-enable the DSP if it was turned off at suspend */
 			rt5677->dsp_vad_en = true;
 			/* The delay is to wait for MCLK */
@@ -4690,7 +4938,7 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
 
 	case SND_SOC_BIAS_OFF:
 		flush_delayed_work(&rt5677->dsp_work);
-		if (rt5677->is_dsp_mode) {
+		if (rt5677->dsp_state != RT5677_DSP_IDLE) {
 			/* Turn off the DSP before suspend */
 			rt5677->dsp_vad_en = false;
 			schedule_delayed_work(&rt5677->dsp_work, 0);
@@ -4707,8 +4955,6 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
 		regmap_update_bits(rt5677->regmap,
 			RT5677_PR_BASE + RT5677_BIAS_CUR4, 0x0f00, 0x0000);
 
-		if (rt5677->dsp_vad_en)
-			rt5677_set_dsp_vad(component, true);
 		break;
 
 	default:
@@ -4925,6 +5171,14 @@ static void rt5677_remove(struct snd_soc_component *component)
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 
 	cancel_delayed_work_sync(&rt5677->dsp_work);
+	rt5677->dsp_vad_en = false;
+	rt5677->dsp_vad_en_request = false;
+	rt5677->headset_bias = false;
+	if (rt5677->dsp_state != RT5677_DSP_IDLE) {
+		bool failed = false;
+
+		rt5677_update_dsp(rt5677, &failed);
+	}
 
 	regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
 	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
@@ -4944,6 +5198,9 @@ static int rt5677_suspend(struct snd_soc_component *component)
 		}
 	}
 
+	flush_delayed_work(&rt5677->dsp_work);
+	/* Drain bias transactions after disabling the IRQ, before reset. */
+	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en) {
 		WRITE_ONCE(rt5677->cache_restore_pending, true);
 		regcache_cache_only(rt5677->regmap, true);
@@ -4951,6 +5208,8 @@ static int rt5677_suspend(struct snd_soc_component *component)
 
 		gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
 		gpiod_set_value_cansleep(rt5677->reset_pin, 1);
+		rt5677->is_dsp_mode = false;
+		rt5677->dsp_state = RT5677_DSP_IDLE;
 	}
 
 	return 0;
@@ -4959,11 +5218,10 @@ static int rt5677_suspend(struct snd_soc_component *component)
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
@@ -5520,7 +5778,6 @@ static int rt5677_init_irq(struct i2c_client *i2c)
 		return -EINVAL;
 	}
 
-	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->resume_irq_check, rt5677_resume_irq_check);
 
 	/*
@@ -5593,6 +5850,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
+	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->dsp_mode_lock);
+	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
 	i2c_set_clientdata(i2c, rt5677);
 
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index e6e915453f2ef..607d1a4a7fbbe 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -11,6 +11,7 @@
 
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <linux/notifier.h>
 
 /* Info */
 #define RT5677_RESET				0x00
@@ -1789,6 +1790,12 @@ struct rt5677_priv {
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
 	bool cache_restore_pending;
+	bool headset_bias;
+	enum {
+		RT5677_DSP_IDLE,
+		RT5677_DSP_RUNNING,
+		RT5677_DSP_STOPPING,
+	} dsp_state;
 	bool is_dsp_mode;
 	bool is_vref_slow;
 	struct delayed_work dsp_work;
@@ -1802,8 +1809,15 @@ struct rt5677_priv {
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
 
