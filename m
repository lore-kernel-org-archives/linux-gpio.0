Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313597;
	b=XqVydA0FfFN1RN7dTbu/XhIi8nvuZrRX+WLBmhWiFz91tJcYOT+zcXC+TnujcRs2dakZ
	 nZj1DPF/10cfmU8U/gJoHDjTVelVR9sgFtXocfyel4h+71D/jwGfUai9SrwD2g15FgGKS
	 x3Fc20DWLE1833O8xFZ9CDvP8Z2KNCWd5Kjp4uFMN2yhPtFBSoIyWD3yvgrBBiux6EArp
	 CAU2gUWTkGP4z7eXe/rnVUB0zQWjy60LCBEYolYSULqg/6h0wNPrt4DugK2IhIwb877re
	 9pdqtxconL6ti1eHsgj+N6sjcvaT3KFWJGGBbIJBJBjfE7Bqn1e6fB7BjsmeUkQ99Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KhFwihxMuFMJmE0Q+HpY1771DnpWYC/0GhzxXLbFjPc=;
	b=xczLGoYF4ChguEbHfeEzb4eOjLlXBcHb/DsvcuPsKScw6fYNjU9s76JRsG33VtZAAt2B
	 ev5L90xgKM+WGRRl3cJUooEGr5CQZhyafvzzAAQk9ExJl6gPkslv7/3iRkG9FuZa/jBGI
	 GQzF115Sw0BKP2xVNXgmxiSl5JehS1rEzonWnIZyx+XfZTkYGAel0P5D4DbhrkiIJSz1U
	 eCUhdw8hUtf2h3lpL/G+QIuxKL6OVnQ2EJ/11gjjv1mlq4FLbjeJlM1fX+OJeFB+SC198
	 uws3kbqhyMBQZ5GUIBSLBt9omopEAIb+h8D56OQh1vbwRrUdUxxKGaQnxp5rgHCUJRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qc9W9WQi;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF9E606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 19:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF9E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qc9W9WQi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1660980f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313594; x=1798918394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhFwihxMuFMJmE0Q+HpY1771DnpWYC/0GhzxXLbFjPc=;
        b=qc9W9WQiPj2s8zu/B4bBnAqAsTq5TXXkQ7LKd35Bd3BMmEe2bXzgKSlN77OD3THmPU
         ANf9gLBYMA/iNr7IB83vIaVx21nwzL/d2mXAB2XG0hhmXretlgulg3AKalBILXPeeRrg
         H5ecmZHo/5TEi+8S9r0Z58att/vvtJJplulqtJG2RqAQ3g9n3KWmPaXygFge6Ldponur
         P/sVLU5iS/t3L5STaEydfIhZYeJY4/WSNEEqWmuO34SSQjqu3p+waM3AVskhs3Ad+L64
         VsVJGRT8fDGMfy0w5mwOEXh6J39YSfgoa4JEVKee5mFNy0JnOHM7FkZOv31zGHqrP3GV
         JQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313594; x=1798918394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KhFwihxMuFMJmE0Q+HpY1771DnpWYC/0GhzxXLbFjPc=;
        b=2HOtQizkz+PKGfgIGF9ZcJPJBXP1Q0U43+laWP4fYq7EkNUMBiLH+htXiGaBPgXGh4
         EHtqj2C7CLg0Q5iBaDf5gYEvYuwQEAWMH08i2+6Wvi2b9+Flt2qizvEOHSICnrUps4A2
         8hcXpG27eXFVxg8UKFHZXNk3L2TZFUqsqHBfJxdjftsZsYLbA/VdYXMs5k7GGapAwUYJ
         qQqtbdFnidee6tFM1auPevjgAC5di3U4RWBUl8ycBglugS8n3e9MHWWZ2jTNbqwdD8N8
         c4mykwASF8rGBHQQ83rSZdkn8piCIlBq8Oug7XJaqXqkUcIylulhFitsaVrpzMgLijWZ
         q6Ew==
X-Forwarded-Encrypted: i=1; AL+hErGwMS9DSMIPqv4XCVIyQpanHl8nbKf5r1+HrDy1bWjYT2LTxt8OXxs1xDDTXiCUzy1jxLLQ5XnZWW4t@vger.kernel.org
X-Gm-Message-State: AB4q+uGl9YJx77HVnbjqcAwYFREEPl0DN2GKDXbX1EePvq+h1cWWTu7p
	qxls8hB2aTBqT3kpgLC9S8BArsQ9WIeWUJHhOAoeC0PvvGcBZeH9BoS8
X-Gm-Gg: AZFdTZfl+TBaqWSiEKZ7mxU+hFUlLq2ECnZtbVXzSQjPP5d3am5/A+qG1iee19Fg12Z
	p73sDdLQScx3jZyA5o3RC6Z29NmE2SiJLbPe/Ll3RWbeb9X3v6LEWq0UhvzKfWCROaeRkOHAISk
	GO6nzvRGNR+i/2WSWLiuOoLXsnL43ITzULle4vrz3cyzauAHRTfg/jH/apweQdinth0EYGspKtT
	sM7O6Vu0r2nNjWveSIImzOJZxahxvYdJr2tlu6CJe3X14V1/0JjqY8wJ9TEuPITm6msreqL2YUY
	SzsNNIUFjHhjteKLwQIIuKOTCz3+7fWrxWFm/GToqggjh1m9igi9vYISuU38Iy26iyKs+Ip4EWP
	ziCTJ0U1XgA73pnws33ETpoQMoExHHUVTwTdsKAp/OIh4ace27P3x+0vtXYFhtbcZGipoB+1Gcw
	ge/uM6rESDxQ+4ibupstzyvqPC09Mvhk6u/Iro57LXEpSGBI91eAaD/KilN0Gsu0gQ358NEg6bE
	avKVaL0ySZDDyvJeaVbC7mi7GNJUmycuZUUFhN/FQZ4I2yQs7VGJz1o7Cu1xbN0J4efUg9tShM1
	XXNDh8d/atayDvUCxyJh6B6qNjio+YcHHmypyXd+NjHlc1HOD1/oNs+YtqXhjbmG9BYFfvruYDn
	3Ny68Su8413c8F1D+kPBP54SxzjUFGp1G1OUGRDxkixXw17MVeXjSvhqs
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr22658475f8f.41.1798313594059;
        Sat, 26 Dec 2026 11:33:14 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:12 -0800 (PST)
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
Subject: [PATCH v18 07/11] ASoC: rt5677: Provide a bias path for headset buttons
Date: Sat, 26 Dec 2026 20:31:20 +0100
Message-ID: <20261226193124.1454905-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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
Exclude DSP VAD while the headset bias path is registered. Return
VAD setup errors to the SPI PCM caller before resetting offsets.
Finish an interrupted DSP shutdown in PREPARE even if it did not
originate from a bias OFF transition.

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
Unwind failed startup. Keep ownership per codec. Boards that register
the button ladder reserve the bias setting and cannot use SPI
hotword capture. The Yoga Book has no SPI audio link.

Check the supply and VAD writes. Serialize DSP transitions with
DAPM and stop the DSP synchronously before removing bias. Cancel
delayed startup during suspend. Keep the register checks in a
guarded helper after the optional DAPM sync. Allow jack IRQs
during the SPI transfer once the command interface is ready.

Force cached VAD writes on retry. Let a newly queued request
own startup after an OFF to STANDBY transition. Release the mode
lock between groups of four SPI bursts. Include a leading 32-bit
word when needed to align the next chunk. Check for cancellation
before each transfer and before starting the CPU.
Retry incomplete shutdown before cache replay on wake.

Halt the CPU before cutting DSP power. Serialize cancellation
with mode changes and require a successful firmware transfer in
the same loading state before starting the CPU. Finish deferred
bias shutdown before replaying the register cache. Leave the
DAPM-owned digital and line output bits alone on retry.

Headset bias excludes hotword mode. Let the switch wait for the
codec to restore its cache and notify it on successful resume.

If deferred shutdown still fails, let DAPM enter STANDBY and
retry shutdown before powering up in PREPARE. Otherwise DAPM
can advance straight from OFF to PREPARE without powering the
core, or acquire another runtime PM reference on each retry.

Serialize cache replay and DSP shutdown with child IRQ mask
updates by taking the IRQ mutex before the DSP mode mutex.

Use a local guard for the DAPM lock in the VAD request and
headset bias checks, as suggested by Markus Elfring. Keep the
ASoC lockdep subclass and acquire the DSP mode lock after sync.

A second enable from SPI prepare must not advance the MCLK timer
or queue a competing firmware load. Leave an existing enable
alone under the DSP mode lock. Disable still cancels startup.

Sashiko pointed out the missing reference transition. OpenAI Codex
assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677-spi.c |   6 +-
 sound/soc/codecs/rt5677.c     | 835 +++++++++++++++++++++++++---------
 sound/soc/codecs/rt5677.h     |  16 +
 3 files changed, 652 insertions(+), 205 deletions(-)

diff --git a/sound/soc/codecs/rt5677-spi.c b/sound/soc/codecs/rt5677-spi.c
index 0b2166082437d457d777a93f61a14fa82d27b429..5cf1bc76fed4fcbb1040ed909e1d740b5e11d74c 100644
--- a/sound/soc/codecs/rt5677-spi.c
+++ b/sound/soc/codecs/rt5677-spi.c
@@ -166,8 +166,12 @@ static int rt5677_spi_prepare(
 			snd_soc_component_get_drvdata(rt5677_component);
 	struct rt5677_dsp *rt5677_dsp =
 			snd_soc_component_get_drvdata(component);
+	int ret;
+
+	ret = rt5677->set_dsp_vad(rt5677_component, true);
+	if (ret)
+		return ret;
 
-	rt5677->set_dsp_vad(rt5677_component, true);
 	rt5677_dsp->dma_offset = 0;
 	rt5677_dsp->avail_bytes = 0;
 	return 0;
diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4f13f401f506e2c501af708f7f0d6d6986f4d5b9..fe2eef45715c9ece54445185b4ae24025f7cc913 100644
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
@@ -694,52 +695,72 @@ static int rt5677_dsp_mode_i2c_read(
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
+	/* Halt the CPU before cutting power to the DSP. */
+	for (i = 0; i < 3; i++) {
+		ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
+					 RT5677_PWR_DSP_CPU, RT5677_PWR_DSP_CPU);
+		if (!ret)
+			ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
+						 RT5677_PWR_DSP, 0);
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
+	int ret;
+
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
 
 	/* DMIC1 power = enabled
 	 * DMIC CLK = 256 * fs / 12
 	 */
-	regmap_update_bits(rt5677->regmap, RT5677_DMIC_CTRL1,
-		RT5677_DMIC_CLK_MASK, 5 << RT5677_DMIC_CLK_SFT);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_DMIC_CTRL1,
+				RT5677_DMIC_CLK_MASK, 5 << RT5677_DMIC_CLK_SFT);
+	if (ret)
+		return ret;
 
 	/* I2S pre divide 2 = /6 (clk_sys2) */
-	regmap_update_bits(rt5677->regmap, RT5677_CLK_TREE_CTRL1,
-		RT5677_I2S_PD2_MASK, RT5677_I2S_PD2_6);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_CLK_TREE_CTRL1,
+				RT5677_I2S_PD2_MASK, RT5677_I2S_PD2_6);
+	if (ret)
+		return ret;
 
 	/* DSP Clock = MCLK1 (bypassed PLL2) */
-	regmap_write(rt5677->regmap, RT5677_GLB_CLK2,
-		RT5677_DSP_CLK_SRC_BYPASS);
+	ret = regmap_write(rt5677->regmap, RT5677_GLB_CLK2,
+			   RT5677_DSP_CLK_SRC_BYPASS);
+	if (ret)
+		return ret;
 
 	/* SAD Threshold1 */
-	regmap_write(rt5677->regmap, RT5677_VAD_CTRL2, 0x013f);
+	ret = regmap_write(rt5677->regmap, RT5677_VAD_CTRL2, 0x013f);
+	if (ret)
+		return ret;
 	/* SAD Threshold2 */
-	regmap_write(rt5677->regmap, RT5677_VAD_CTRL3, 0x0ae5);
+	ret = regmap_write(rt5677->regmap, RT5677_VAD_CTRL3, 0x0ae5);
+	if (ret)
+		return ret;
 	/* SAD Sample Rate Converter = Up 6 (8K to 48K)
 	 * SAD Output Sample Rate = Same as I2S
 	 * SAD Threshold3
 	 */
-	regmap_update_bits(rt5677->regmap, RT5677_VAD_CTRL4,
-		RT5677_VAD_OUT_SRC_RATE_MASK | RT5677_VAD_OUT_SRC_MASK |
-		RT5677_VAD_LV_DIFF_MASK, 0x7f << RT5677_VAD_LV_DIFF_SFT);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_VAD_CTRL4,
+				RT5677_VAD_OUT_SRC_RATE_MASK | RT5677_VAD_OUT_SRC_MASK |
+				RT5677_VAD_LV_DIFF_MASK, 0x7f << RT5677_VAD_LV_DIFF_SFT);
+	if (ret)
+		return ret;
 	/* Minimum frame level within a pre-determined duration = 32 frames
 	 * Bypass ADPCM Encoder/Decoder = Bypass ADPCM
 	 * Automatic Push Data to SAD Buffer Once SAD Flag is triggered = enable
@@ -750,11 +771,13 @@ static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
 	 * SAD Function Control = enable
 	 * SAD Function Reset = normal
 	 */
-	regmap_write(rt5677->regmap, RT5677_VAD_CTRL1,
-		RT5677_VAD_FUNC_RESET | RT5677_VAD_FUNC_ENABLE |
-		RT5677_VAD_DET_ENABLE | RT5677_VAD_BUF_PUSH |
-		RT5677_VAD_BUF_OW | RT5677_VAD_FG2ENC |
-		RT5677_VAD_ADPCM_BYPASS | 1 << RT5677_VAD_MIN_DUR_SFT);
+	ret = regmap_write(rt5677->regmap, RT5677_VAD_CTRL1,
+			   RT5677_VAD_FUNC_RESET | RT5677_VAD_FUNC_ENABLE |
+			   RT5677_VAD_DET_ENABLE | RT5677_VAD_BUF_PUSH |
+			   RT5677_VAD_BUF_OW | RT5677_VAD_FG2ENC |
+			   RT5677_VAD_ADPCM_BYPASS | 1 << RT5677_VAD_MIN_DUR_SFT);
+	if (ret)
+		return ret;
 
 	/* VAD/SAD is not routed to the IRQ output (i.e. MX-BE[14] = 0), but it
 	 * is routed to DSP_IRQ_0, so DSP firmware may use it to sleep and save
@@ -763,22 +786,28 @@ static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
 	 */
 
 	/* Private register, no doc */
-	regmap_update_bits(rt5677->regmap, RT5677_PR_BASE + RT5677_BIAS_CUR4,
-		0x0f00, 0x0100);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_PR_BASE + RT5677_BIAS_CUR4,
+				0x0f00, 0x0100);
+	if (ret)
+		return ret;
 
 	/* LDO2 output = 1.2V
 	 * LDO1 output = 1.2V (LDO_IN = 1.8V)
 	 */
-	regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
-		RT5677_LDO1_SEL_MASK | RT5677_LDO2_SEL_MASK,
-		5 << RT5677_LDO1_SEL_SFT | 5 << RT5677_LDO2_SEL_SFT);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1,
+				RT5677_LDO1_SEL_MASK | RT5677_LDO2_SEL_MASK,
+				5 << RT5677_LDO1_SEL_SFT | 5 << RT5677_LDO2_SEL_SFT);
+	if (ret)
+		return ret;
 
 	/* Codec core power =  power on
 	 * LDO1 power = power on
 	 */
-	regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
-		RT5677_PWR_CORE | RT5677_PWR_LDO1,
-		RT5677_PWR_CORE | RT5677_PWR_LDO1);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG2,
+				RT5677_PWR_CORE | RT5677_PWR_LDO1,
+				RT5677_PWR_CORE | RT5677_PWR_LDO1);
+	if (ret)
+		return ret;
 
 	/* Isolation for DCVDD4 = normal (set during probe)
 	 * Isolation for DCVDD2 = normal (set during probe)
@@ -786,27 +815,51 @@ static unsigned int rt5677_set_vad_source(struct rt5677_priv *rt5677)
 	 * Isolation for Band 0~7 = disable
 	 * Isolation for InBound 4~10 and OutBound 4~10 = disable
 	 */
-	regmap_write(rt5677->regmap, RT5677_PWR_DSP2,
-		RT5677_PWR_CORE_ISO | RT5677_PWR_DSP_ISO |
-		RT5677_PWR_SR7_ISO | RT5677_PWR_SR6_ISO |
-		RT5677_PWR_SR5_ISO | RT5677_PWR_SR4_ISO |
-		RT5677_PWR_SR3_ISO | RT5677_PWR_SR2_ISO |
-		RT5677_PWR_SR1_ISO | RT5677_PWR_SR0_ISO |
-		RT5677_PWR_MLT_ISO);
+	ret = regmap_write(rt5677->regmap, RT5677_PWR_DSP2,
+			   RT5677_PWR_CORE_ISO | RT5677_PWR_DSP_ISO |
+			   RT5677_PWR_SR7_ISO | RT5677_PWR_SR6_ISO |
+			   RT5677_PWR_SR5_ISO | RT5677_PWR_SR4_ISO |
+			   RT5677_PWR_SR3_ISO | RT5677_PWR_SR2_ISO |
+			   RT5677_PWR_SR1_ISO | RT5677_PWR_SR0_ISO |
+			   RT5677_PWR_MLT_ISO);
+	if (ret)
+		return ret;
 
 	/* System Band 0~7 = power on
 	 * InBound 4~10 and OutBound 4~10 = power on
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
+}
 
+/* Let bias changes cancel a download between bounded SPI transfers. */
+static int rt5677_load_segment(struct rt5677_priv *rt5677, u32 addr, const u8 *data,
+			       size_t len)
+{
+	while (len) {
+		/* Allow a leading word before four 240-byte SPI bursts. */
+		size_t count = min_t(size_t, len, 960 + (addr & 4));
+		int ret;
+
+		guard(mutex)(&rt5677->dsp_mode_lock);
+		if (rt5677->dsp_state != RT5677_DSP_LOADING || !rt5677->is_dsp_mode ||
+		    !rt5677->dsp_vad_en || delayed_work_pending(&rt5677->dsp_work))
+			return -ECANCELED;
+
+		ret = rt5677_spi_write(addr, data, count);
+		if (ret)
+			return ret;
+		addr += count;
+		data += count;
+		len -= count;
+	}
 	return 0;
 }
 
@@ -817,7 +870,7 @@ static int rt5677_parse_and_load_dsp(struct rt5677_priv *rt5677, const u8 *buf,
 	Elf32_Ehdr *elf_hdr;
 	Elf32_Phdr *pr_hdr;
 	Elf32_Half i;
-	int ret = 0;
+	int ret = -EINVAL;
 
 	if (!buf || (len < sizeof(Elf32_Ehdr)))
 		return -ENOMEM;
@@ -842,123 +895,255 @@ static int rt5677_parse_and_load_dsp(struct rt5677_priv *rt5677, const u8 *buf,
 			dev_info(component->dev, "Load 0x%x bytes to 0x%x\n",
 					pr_hdr->p_filesz, pr_hdr->p_paddr);
 
-			ret = rt5677_spi_write(pr_hdr->p_paddr,
-					buf + pr_hdr->p_offset,
-					pr_hdr->p_filesz);
+			ret = rt5677_load_segment(rt5677, pr_hdr->p_paddr,
+						  buf + pr_hdr->p_offset, pr_hdr->p_filesz);
 			if (ret)
-				dev_err(component->dev, "Load firmware failed %d\n",
-						ret);
+				return ret;
 		}
 		pr_hdr++;
 	}
 	return ret;
 }
 
-static int rt5677_load_dsp_from_file(struct rt5677_priv *rt5677)
+DEFINE_GUARD(rt5677_dapm_mutex, struct snd_soc_dapm_context *,
+	     snd_soc_dapm_mutex_lock(_T), snd_soc_dapm_mutex_unlock(_T))
+
+static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool on)
 {
-	struct device *dev = rt5677->component->dev;
+	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	int ret;
 
-	/* Load dsp firmware from rt5677_elf_vad file */
-	const struct firmware *fwp __free(firmware) = NULL;
-	ret = request_firmware(&fwp, "rt5677_elf_vad", dev);
-	if (ret) {
-		dev_err(dev, "Request rt5677_elf_vad failed %d\n", ret);
-		return ret;
+	if (!IS_ENABLED(CONFIG_SND_SOC_RT5677_SPI))
+		return on ? -ENXIO : 0;
+
+	/* The headset ladder and SPI hotword paths require different BIAS_CUR4. */
+	if (rt5677->headset_bias)
+		return on ? -EBUSY : 0;
+
+	/* Complete outstanding DAPM changes before requesting VAD. */
+	guard(rt5677_dapm_mutex)(dapm);
+	if (on) {
+		ret = snd_soc_dapm_sync_unlocked(dapm);
+		if (ret < 0)
+			return ret;
 	}
-	dev_info(dev, "Requested rt5677_elf_vad (%zu)\n", fwp->size);
+	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
+		/* Preserve the MCLK delay and any upload already in progress. */
+		if (on && rt5677->dsp_vad_en)
+			return 0;
 
-	return rt5677_parse_and_load_dsp(rt5677, fwp->data, fwp->size);
+		rt5677->dsp_vad_en_request = on;
+		rt5677->dsp_vad_en = on;
+		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
+	}
+	return 0;
 }
 
-static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool on)
+static int rt5677_prepare_dsp(struct rt5677_priv *rt5677)
 {
-	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
-	rt5677->dsp_vad_en_request = on;
-	rt5677->dsp_vad_en = on;
+	static const u16 boot[] = { 0x0009, 0x0019, 0x0009 };
+	unsigned int val, i;
+	int ret;
 
-	if (!IS_ENABLED(CONFIG_SND_SOC_RT5677_SPI))
-		return -ENXIO;
+	ret = rt5677_set_vad_source(rt5677);
+	if (ret)
+		return ret;
+	rt5677->is_dsp_mode = true;
+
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
 
-	schedule_delayed_work(&rt5677->dsp_work, 0);
 	return 0;
 }
 
-static void rt5677_dsp_work(struct work_struct *work)
+static int rt5677_bias_off(struct rt5677_priv *rt5677)
 {
-	struct rt5677_priv *rt5677 =
-		container_of(work, struct rt5677_priv, dsp_work.work);
-	static bool activity;
-	bool enable = rt5677->dsp_vad_en;
-	int i, val;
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
+	lockdep_assert_held(&rt5677->dsp_mode_lock);
 
-		rt5677_set_vad_source(rt5677);
-		rt5677_set_dsp_mode(rt5677, true);
+	ret = regmap_write_bits(rt5677->regmap, RT5677_DIG_MISC, 0x1, 0);
+	if (ret)
+		return ret;
+	/* A deferred OFF may run after DAPM has powered widgets again. */
+	ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1,
+				RT5677_PWR_VREF1 | RT5677_PWR_VREF2 | RT5677_PWR_MB |
+				RT5677_PWR_BG | RT5677_PWR_FV1 | RT5677_PWR_FV2 |
+				RT5677_LDO1_SEL_MASK | RT5677_LDO2_SEL_MASK,
+				2 << RT5677_LDO1_SEL_SFT | 2 << RT5677_LDO2_SEL_SFT);
+	if (ret)
+		return ret;
+	ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG2, RT5677_PWR_CORE, 0);
+	if (ret)
+		return ret;
 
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
+	return regmap_write_bits(rt5677->regmap, RT5677_PR_BASE + RT5677_BIAS_CUR4,
+				 0x0f00, 0);
+}
+
+static int rt5677_release_dsp(struct rt5677_priv *rt5677)
+{
+	int ret;
+
+	if (rt5677->dsp_state == RT5677_DSP_IDLE)
+		goto bias_off;
+
+	rt5677->dsp_state = RT5677_DSP_STOPPING;
+	if (rt5677->is_dsp_mode) {
+		ret = rt5677_stop_dsp(rt5677);
+		if (ret)
+			return ret;
+	}
+
+	/* VAD is programmed even if the final DSP power write fails. */
+	ret = regmap_write(rt5677->regmap, RT5677_VAD_CTRL1, 0x2184);
+	if (ret)
+		return ret;
+	ret = regmap_write_bits(rt5677->regmap, RT5677_GPIO_CTRL1,
+				RT5677_GPIO1_PIN_MASK, RT5677_GPIO1_PIN_IRQ);
+	if (ret)
+		return ret;
+
+	rt5677->dsp_state = RT5677_DSP_IDLE;
+bias_off:
+	/* Complete a deferred OFF before resume syncs the register cache. */
+	if (rt5677->bias_off_pending) {
+		ret = rt5677_bias_off(rt5677);
+		if (ret)
+			return ret;
+		rt5677->bias_off_pending = false;
+	}
+	return 0;
+}
+
+static void rt5677_report_dsp_failure(struct rt5677_priv *rt5677, int error, bool *failed)
+{
+	dev_err(rt5677->dev, "DSP startup failed: %d\n", error);
+	rt5677->dsp_vad_en = false;
+	rt5677->dsp_vad_en_request = false;
+	*failed = true;
+}
 
-		/* Boot the firmware from IRAM instead of SRAM0. */
-		rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
-			0x0009, 0x0003);
-		rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
-			0x0019, 0x0003);
-		rt5677_dsp_mode_i2c_write_addr(rt5677, RT5677_DSP_BOOT_VECTOR,
-			0x0009, 0x0003);
+static int rt5677_dsp_failure(struct rt5677_priv *rt5677, int error, bool *failed)
+{
+	rt5677_report_dsp_failure(rt5677, error, failed);
+	if (rt5677->dsp_state == RT5677_DSP_IDLE)
+		return 0;
 
-		rt5677_load_dsp_from_file(rt5677);
+	return rt5677_release_dsp(rt5677);
+}
 
-		/* Set DSP CPU to Run */
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-			RT5677_PWR_DSP_CPU, 0x0);
-	} else if (!enable && activity) {
-		activity = false;
+static int rt5677_apply_dsp(struct rt5677_priv *rt5677, const struct firmware *fw,
+			    int ret, bool *failed)
+{
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(rt5677->component);
 
-		/* Don't turn off the DSP while handling irqs */
-		scoped_guard(mutex, &rt5677->irq_lock) {
-			/* Set DSP CPU to Stop */
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
-					   RT5677_PWR_DSP_CPU, RT5677_PWR_DSP_CPU);
+	/* Jack IRQs use the same registers while their transport changes. */
+	scoped_guard(mutex, &rt5677->irq_lock) {
+		guard(mutex)(&rt5677->dsp_mode_lock);
+		if (rt5677->cache_restore_pending)
+			return -EBUSY;
 
-			rt5677_set_dsp_mode(rt5677, false);
+		/* A new request may be waiting for MCLK after bias OFF. */
+		if (delayed_work_pending(&rt5677->dsp_work))
+			return 0;
 
-			/* Disable and clear VAD interrupt */
-			regmap_write(rt5677->regmap, RT5677_VAD_CTRL1, 0x2184);
+		if (rt5677->bias_off_pending ||
+		    rt5677->dsp_state == RT5677_DSP_STOPPING ||
+		    rt5677->dsp_state == RT5677_DSP_LOADING ||
+		    (!rt5677->dsp_vad_en && rt5677->dsp_state == RT5677_DSP_RUNNING)) {
+			int err = rt5677_release_dsp(rt5677);
 
-			/* Set GPIO1 pin back to be IRQ output for jack detect */
-			regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL1,
-					   RT5677_GPIO1_PIN_MASK, RT5677_GPIO1_PIN_IRQ);
+			if (err) {
+				if (rt5677->dsp_vad_en)
+					rt5677_report_dsp_failure(rt5677, err, failed);
+				return err;
+			}
 		}
+		if (!rt5677->dsp_vad_en)
+			return 0;
+		/* A request arriving after the snapshot queues its own work. */
+		if (rt5677->dsp_state == RT5677_DSP_RUNNING || (!fw && !ret))
+			return 0;
+		if (ret)
+			return rt5677_dsp_failure(rt5677, ret, failed);
+
+		rt5677->dsp_state = RT5677_DSP_STOPPING;
+		ret = rt5677_prepare_dsp(rt5677);
+		if (ret)
+			return rt5677_dsp_failure(rt5677, ret, failed);
+		rt5677->dsp_state = RT5677_DSP_LOADING;
+	}
+
+	/* The segment writer checks ownership after every lock handoff. */
+	snd_soc_dapm_mutex_unlock(dapm);
+	ret = rt5677_parse_and_load_dsp(rt5677, fw->data, fw->size);
+	snd_soc_dapm_mutex_lock(dapm);
+
+	guard(mutex)(&rt5677->irq_lock);
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	if (rt5677->dsp_state != RT5677_DSP_LOADING || !rt5677->is_dsp_mode ||
+	    !rt5677->dsp_vad_en || delayed_work_pending(&rt5677->dsp_work))
+		return 0;
+	if (!ret)
+		ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_DSP1,
+					 RT5677_PWR_DSP_CPU, 0);
+	if (ret)
+		return rt5677_dsp_failure(rt5677, ret, failed);
+
+	rt5677->dsp_state = RT5677_DSP_RUNNING;
+	return 0;
+}
+
+static int rt5677_update_dsp(struct rt5677_priv *rt5677, bool *failed)
+{
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(rt5677->component);
+	const struct firmware *fw __free(firmware) = NULL;
+	bool load;
+	int ret = 0;
+
+	/* Firmware lookup can sleep for seconds. Leave jack IRQs unblocked. */
+	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
+		if (rt5677->cache_restore_pending)
+			return -EBUSY;
+		load = rt5677->dsp_vad_en && rt5677->dsp_state != RT5677_DSP_RUNNING;
 	}
+	if (load)
+		ret = request_firmware(&fw, "rt5677_elf_vad", rt5677->dev);
+
+	/* Serialize the actual mode change with DAPM widget writes. */
+	snd_soc_dapm_mutex_lock(dapm);
+	ret = rt5677_apply_dsp(rt5677, fw, ret, failed);
+	snd_soc_dapm_mutex_unlock(dapm);
+	return ret;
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
+	if (ret < 0)
+		dev_err(rt5677->dev, "DSP transition failed: %d\n", ret);
 }
 
 static const DECLARE_TLV_DB_SCALE(dac_vol_tlv, -6525, 75, 0);
@@ -983,6 +1168,7 @@ static int rt5677_dsp_vad_get(struct snd_kcontrol *kcontrol,
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 
+	guard(mutex)(&rt5677->dsp_mode_lock);
 	ucontrol->value.integer.value[0] = rt5677->dsp_vad_en_request;
 
 	return 0;
@@ -993,9 +1179,7 @@ static int rt5677_dsp_vad_put(struct snd_kcontrol *kcontrol,
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 
-	rt5677_set_dsp_vad(component, !!ucontrol->value.integer.value[0]);
-
-	return 0;
+	return rt5677_set_dsp_vad(component, !!ucontrol->value.integer.value[0]);
 }
 
 static const struct snd_kcontrol_new rt5677_snd_controls[] = {
@@ -2666,23 +2850,19 @@ static int rt5677_set_micbias1_event(struct snd_soc_dapm_widget *w,
 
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
@@ -2731,31 +2911,212 @@ static int rt5677_if2_adc_tdm_event(struct snd_soc_dapm_widget *w,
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
+ * rt5677_headset_bias_notifier - cache restore notifications for headset bias
+ * @component: RT5677 supplier
+ *
+ * Subscribers must queue work only. Do not enter DAPM or check bias
+ * synchronously from the resume notification.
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
-		}
-		break;
+	return &rt5677->bias_ready;
+}
+EXPORT_SYMBOL_GPL(rt5677_headset_bias_notifier);
 
-	default:
-		return 0;
+static int rt5677_check_bias_regs(struct rt5677_priv *rt5677,
+				  struct snd_soc_dapm_context *dapm, bool repair)
+{
+	unsigned int ref = RT5677_PWR_VREF1 | RT5677_PWR_VREF2;
+	unsigned int fast = RT5677_PWR_FV1 | RT5677_PWR_FV2;
+	unsigned int supply = RT5677_PWR_MB1 | RT5677_PWR_CLK_MB1 |
+			      RT5677_PWR_PP_MB1 | RT5677_PWR_CLK_MB;
+	unsigned int val;
+	int ret;
+
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	if (rt5677->cache_restore_pending)
+		return 1;
+
+	if (!snd_soc_dapm_get_pin_status(dapm, RT5677_HEADSET_BUTTONS) ||
+	    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON)
+		return -EAGAIN;
+
+	/* Use the uncached physical map so transfer errors reach the caller. */
+	ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG1, &val);
+	if (ret)
+		return ret;
+	if ((val & ref) != ref)
+		return -EAGAIN;
+
+	/* A failed write may already be cached. Force it and settle again. */
+	if ((val & fast) != fast) {
+		if (!repair)
+			return -EAGAIN;
+		usleep_range(20000, 21000);
+		ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1, fast, fast);
+		if (ret)
+			return ret;
+		ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG1, &val);
+		if (ret)
+			return ret;
+		if ((val & (ref | fast)) != (ref | fast))
+			return -EAGAIN;
+		rt5677->is_vref_slow = true;
 	}
 
-	return 0;
+	ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG2, &val);
+	if (ret)
+		return ret;
+	if (!(val & RT5677_PWR_CORE))
+		return -EAGAIN;
+	if ((val & supply) != supply) {
+		if (!repair)
+			return -EAGAIN;
+		ret = regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2, supply, supply);
+		if (ret)
+			return ret;
+		ret = regmap_read(rt5677->regmap_physical, RT5677_PWR_ANLG2, &val);
+		if (ret)
+			return ret;
+		supply |= RT5677_PWR_CORE;
+		if ((val & supply) != supply)
+			ret = -EAGAIN;
+	}
+	return ret;
+}
+
+/**
+ * rt5677_check_headset_bias - verify the button supply after DAPM sync
+ * @component: RT5677 supplying MICBIAS1
+ * @repair: allow restoring missing bits before the settling interval
+ *
+ * Return: zero if powered, one while waiting for cache restore or a negative error code.
+ */
+int rt5677_check_headset_bias(struct snd_soc_component *component, bool repair)
+{
+	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
+	int ret;
+
+	guard(rt5677_dapm_mutex)(dapm);
+	/* Do not restart DAPM after the card's final suspend sync. */
+	if (snd_power_get_state(component->card->snd_card) != SNDRV_CTL_POWER_D0)
+		return -EAGAIN;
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
+		if (ret < 0)
+			return ret;
+	}
+
+	return rt5677_check_bias_regs(rt5677, dapm, repair);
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
 }
+EXPORT_SYMBOL_GPL(rt5677_add_headset_bias);
 
 static int rt5677_filter_power_event(struct snd_soc_dapm_widget *w,
 	struct snd_kcontrol *kcontrol, int event)
@@ -4648,68 +5009,92 @@ static int rt5677_set_bias_level(struct snd_soc_component *component,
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
+			guard(mutex)(&rt5677->irq_lock);
+			guard(mutex)(&rt5677->dsp_mode_lock);
+			if (rt5677->cache_restore_pending)
+				return -EBUSY;
+			if (rt5677->bias_off_pending ||
+			    rt5677->dsp_state == RT5677_DSP_STOPPING) {
+				ret = rt5677_release_dsp(rt5677);
+				if (ret)
+					return ret;
+			}
 
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
-				RT5677_LDO1_SEL_MASK | RT5677_LDO2_SEL_MASK,
-				5 << RT5677_LDO1_SEL_SFT |
-				5 << RT5677_LDO2_SEL_SFT);
-			regmap_update_bits(rt5677->regmap,
-				RT5677_PR_BASE + RT5677_BIAS_CUR4,
-				0x0f00, 0x0f00);
-			regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG1,
-				RT5677_PWR_FV1 | RT5677_PWR_FV2 |
-				RT5677_PWR_VREF1 | RT5677_PWR_MB |
-				RT5677_PWR_BG | RT5677_PWR_VREF2,
-				RT5677_PWR_VREF1 | RT5677_PWR_MB |
-				RT5677_PWR_BG | RT5677_PWR_VREF2);
+			ret = regmap_write_bits(rt5677->regmap, RT5677_PWR_ANLG1,
+						RT5677_LDO1_SEL_MASK | RT5677_LDO2_SEL_MASK,
+						5 << RT5677_LDO1_SEL_SFT |
+						5 << RT5677_LDO2_SEL_SFT);
+			if (ret)
+				return ret;
+			ret = regmap_update_bits(rt5677->regmap,
+						 RT5677_PR_BASE + RT5677_BIAS_CUR4,
+						 0x0f00, 0x0f00);
+			if (ret)
+				return ret;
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
+			guard(mutex)(&rt5677->irq_lock);
+			guard(mutex)(&rt5677->dsp_mode_lock);
+			if (rt5677->bias_off_pending && !rt5677->cache_restore_pending) {
+				ret = rt5677_release_dsp(rt5677);
+				/* Keep DAPM in STANDBY and retry before power-up. */
+				if (ret)
+					dev_err(rt5677->dev, "Bias shutdown retry: %d\n", ret);
+			}
+			if (!rt5677->dsp_vad_en_request || rt5677->headset_bias) {
+				if (rt5677->dsp_state == RT5677_DSP_STOPPING)
+					mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
+				break;
+			}
+
 			/* Re-enable the DSP if it was turned off at suspend */
 			rt5677->dsp_vad_en = true;
 			/* The delay is to wait for MCLK */
-			schedule_delayed_work(&rt5677->dsp_work,
-					msecs_to_jiffies(1000));
+			mod_delayed_work(system_percpu_wq, &rt5677->dsp_work,
+					 msecs_to_jiffies(1000));
 		}
 		break;
 
-	case SND_SOC_BIAS_OFF:
-		flush_delayed_work(&rt5677->dsp_work);
-		if (rt5677->is_dsp_mode) {
-			/* Turn off the DSP before suspend */
-			rt5677->dsp_vad_en = false;
-			schedule_delayed_work(&rt5677->dsp_work, 0);
-			flush_delayed_work(&rt5677->dsp_work);
-		}
-
-		regmap_update_bits(rt5677->regmap, RT5677_DIG_MISC, 0x1, 0x0);
-		regmap_write(rt5677->regmap, RT5677_PWR_DIG1, 0x0000);
-		regmap_write(rt5677->regmap, RT5677_PWR_ANLG1,
-			2 << RT5677_LDO1_SEL_SFT |
-			2 << RT5677_LDO2_SEL_SFT);
-		regmap_update_bits(rt5677->regmap, RT5677_PWR_ANLG2,
-			RT5677_PWR_CORE, 0);
-		regmap_update_bits(rt5677->regmap,
-			RT5677_PR_BASE + RT5677_BIAS_CUR4, 0x0f00, 0x0000);
+	case SND_SOC_BIAS_OFF: {
+		/* The worker also takes the DAPM mutex. Never wait for it here. */
+		guard(mutex)(&rt5677->irq_lock);
+		guard(mutex)(&rt5677->dsp_mode_lock);
+		rt5677->dsp_vad_en = false;
+		cancel_delayed_work(&rt5677->dsp_work);
+		rt5677->bias_off_pending = true;
+		if (rt5677->cache_restore_pending)
+			return 0;
 
-		if (rt5677->dsp_vad_en)
-			rt5677_set_dsp_vad(component, true);
-		break;
+		ret = rt5677_release_dsp(rt5677);
+		if (ret)
+			dev_err(rt5677->dev, "Bias shutdown deferred: %d\n", ret);
+		/* Let component suspend retry without removing power here. */
+		return 0;
+	}
 
 	default:
 		break;
@@ -4923,12 +5308,28 @@ static int rt5677_probe(struct snd_soc_component *component)
 static void rt5677_remove(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
+	int ret;
 
 	cancel_delayed_work_sync(&rt5677->dsp_work);
+	guard(mutex)(&rt5677->irq_lock);
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	rt5677->dsp_vad_en = false;
+	rt5677->dsp_vad_en_request = false;
+	rt5677->headset_bias = false;
+	if (rt5677->dsp_state != RT5677_DSP_IDLE && !rt5677->cache_restore_pending) {
+		ret = rt5677_release_dsp(rt5677);
+		if (ret)
+			dev_err(rt5677->dev, "DSP shutdown failed: %d\n", ret);
+	}
 
-	regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
+	ret = regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
 	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
 	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
+	if ((!ret && !rt5677->cache_restore_pending) ||
+	    rt5677->pow_ldo2 || rt5677->reset_pin) {
+		rt5677->is_dsp_mode = false;
+		rt5677->dsp_state = RT5677_DSP_IDLE;
+	}
 }
 
 #ifdef CONFIG_PM
@@ -4944,13 +5345,29 @@ static int rt5677_suspend(struct snd_soc_component *component)
 		}
 	}
 
-	if (!rt5677->dsp_vad_en) {
+	/* Do not force a delayed firmware load during suspend. */
+	cancel_delayed_work_sync(&rt5677->dsp_work);
+	guard(mutex)(&rt5677->irq_lock);
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	if (rt5677->dsp_vad_en && rt5677->dsp_state == RT5677_DSP_RUNNING)
+		return 0;
+
+	if (!rt5677->cache_restore_pending) {
+		if (rt5677->bias_off_pending || rt5677->dsp_state != RT5677_DSP_IDLE) {
+			int ret = rt5677_release_dsp(rt5677);
+
+			if (ret)
+				dev_err(rt5677->dev, "Retry DSP shutdown on resume: %d\n",
+					ret);
+		}
 		WRITE_ONCE(rt5677->cache_restore_pending, true);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
 		gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
 		gpiod_set_value_cansleep(rt5677->reset_pin, 1);
+		if (rt5677->pow_ldo2 || rt5677->reset_pin)
+			rt5677->is_dsp_mode = false;
 	}
 
 	return 0;
@@ -4959,11 +5376,12 @@ static int rt5677_suspend(struct snd_soc_component *component)
 static int rt5677_resume(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
-	bool restore_cache = !rt5677->dsp_vad_en ||
-			     READ_ONCE(rt5677->cache_restore_pending);
 	int ret;
 
-	if (restore_cache) {
+	/* Child IRQ mask updates also access the codec during resume. */
+	guard(mutex)(&rt5677->irq_lock);
+	guard(mutex)(&rt5677->dsp_mode_lock);
+	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -4973,7 +5391,12 @@ static int rt5677_resume(struct snd_soc_component *component)
 			msleep(10);
 
 		regcache_cache_only(rt5677->regmap, false);
-		ret = regcache_sync(rt5677->regmap);
+		/* Finish shutdown before replaying cached VAD settings. */
+		ret = 0;
+		if (rt5677->bias_off_pending || rt5677->dsp_state == RT5677_DSP_STOPPING)
+			ret = rt5677_release_dsp(rt5677);
+		if (!ret)
+			ret = regcache_sync(rt5677->regmap);
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
@@ -4988,6 +5411,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 			schedule_delayed_work(&rt5677->dsp_work,
 					     msecs_to_jiffies(1000));
 		}
+		if (rt5677->headset_bias)
+			blocking_notifier_call_chain(&rt5677->bias_ready, 0, NULL);
 	}
 
 	if (rt5677->irq) {
@@ -5520,7 +5945,6 @@ static int rt5677_init_irq(struct i2c_client *i2c)
 		return -EINVAL;
 	}
 
-	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->resume_irq_check, rt5677_resume_irq_check);
 
 	/*
@@ -5593,6 +6017,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
+	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->dsp_mode_lock);
+	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
 	i2c_set_clientdata(i2c, rt5677);
 
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index e6e915453f2efbe78c9d2dd3e909397d9ad715ca..3296416ba776531d835836662662093dbe9c7367 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -11,6 +11,7 @@
 
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
+#include <linux/notifier.h>
 
 /* Info */
 #define RT5677_RESET				0x00
@@ -1789,6 +1790,14 @@ struct rt5677_priv {
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
 	bool cache_restore_pending;
+	bool headset_bias;
+	bool bias_off_pending;
+	enum {
+		RT5677_DSP_IDLE,
+		RT5677_DSP_LOADING,
+		RT5677_DSP_RUNNING,
+		RT5677_DSP_STOPPING,
+	} dsp_state;
 	bool is_dsp_mode;
 	bool is_vref_slow;
 	struct delayed_work dsp_work;
@@ -1802,8 +1811,15 @@ struct rt5677_priv {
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
 
