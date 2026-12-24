Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156327;
	b=ynghVcDKhWRL4K8mlj7lnms+nCo2jiJqz/sI3dmIcZuQpc/LlpjkNQ3xmxygTRDC0g9e
	 KUQT1dvoitmM5hK9XCRBHNuPlp9USiN4udziSE1MepyiNauMIKmzVGK6uxtlDSkOcti0f
	 3wJYAjQ1jD4XXLH+t2flJIvOjAB9hCay2EsK8bBpRK/GHLOZlTE2XaWfQgEFRZUAsmrnu
	 URXh9S2MGceQtRDbzSFT7t7viDxIAXaLmCC4AZqtO3H32LsjmLPcOz4QMpTCprZcHwgIu
	 eFmN9A4WpafSUkDps1UQiau46oh4J97omI5/hgbwQ/6qQiBxmRLW+luKI1Yc3JDwNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=954wM0iwANJXnHADl8p7B47BfcBSdBB9u5SMaGKXkXM=;
	b=k1jXCf8KgRmDY7O/3dYNuK/jmioyNxWGKfYARNqOVmmV/IWZDanb2uRlprz9yHZlsjtg
	 HdjJKBvPN5DLAPwS3IUZEKxFYs734I1GaRpawGHmUtvLNqcEc/UE1LF9dk5ec+DEzf1Xp
	 TLk0jhiXWmDmw57JBAJ7IOrozbtxAGVb9sJQbAIt4Lg+lHv/QEg9XR//fpqRMwLLp1cpI
	 sy1a3PaFk1o0GjlvBy0m1WCabNcWo2CmvzhtOAvh6stVVfU+WSI7zcmDebrfZXgUcs0bf
	 2oA4bdIxRwSkYRhWMDvDWb3V7HgXWOcviSPd5sAwn/sNSQYQbW0U5aAyaiX9TJHgT4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IT0kG1r4;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDA7606A324
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDA7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IT0kG1r4
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4679153so2521617f8f.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156325; x=1798761125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=954wM0iwANJXnHADl8p7B47BfcBSdBB9u5SMaGKXkXM=;
        b=IT0kG1r4ED5jwhY4hbMqaNye1zUE0/EJVW+R661ttbhJMoxWtY/Nl9z4NOnILZ4usu
         EIxsfJLIYExCULORipqvqq+EHOhBWDetSZcy2I77teIpslYZIPk1gmPR/kwIJxiXAd9+
         ruwwsY0G/VoSLv5gHSTB2euzef+XFSiTJBhpj9FKSG4y1Uakn8IU6w64mlCgSAbm0sO+
         ghwGh9WziZFd37irHqJN8W0AEzQLYD0QKGZiX4xHbO81YCAfp+l74aNPU3O+Sy3Cvzjx
         3RSVtJmseDitHwj1yNPou/IdET/4UVFTOrsmmxh4Y6WVR/RklkDQQV5wnwq8XOABPeYV
         KDhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156325; x=1798761125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=954wM0iwANJXnHADl8p7B47BfcBSdBB9u5SMaGKXkXM=;
        b=FJKhVFNIqYWmCjN+2SP+jvaNVe8tvNMVbEBCaMiL34TEbJXN6m5amaVgw1y9rGwfvU
         ES6WF9a/Ml7oEmGTOP/rDA93GuzScXRBCh+CQshuA1nMiCHXJTlJDv1+Ufgcv2DGqEYa
         KGlhjITMAeVRGq1M17oT537UssjrAOEMhaC1WAEHAaq7vFWRT4gGn/9hWDO1xsvgh9Wk
         SwqgMbKec6y+qoQ3YPFGwPX6bf32Fb17TsXRzDlVy7+IRAdQTjQfEnC/CKCnie31Gfs7
         CK9gcJnlo851O6D28eopqI74SJArEsKJ+bpCGoQPJQotyVWFoz8IcqfBIo2Qolxhvm6S
         OnXg==
X-Forwarded-Encrypted: i=1; AL+hErEhhI7SSW2jzvI22yaa98f6CaGwYl8wiREethKzgFfaGjuWhYj33oZ7+gUqdpHw50CZAKB8fc6RXPFL@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ7xjBLRO9q2O1vTfhVJACQNmoob/a2HCWVM0XzrsC0OfRtaxU
	9/CpJLpatlRTYaPkHgFAIT3Gn/FiehGF2PxG4dJZFRbUlIMwOhRyWbuO3+Sr+g==
X-Gm-Gg: AZFdTZfnPmrRTthPxS7hPSI2ymd4i0bQomN74yyvjFAFHdSCV1VXRke181rSIQ1TeNu
	i99BnunzaZ+LX3yKEOY+4tYGLGoVHXIngom6S32Q1ayYoxztJ9d7UNXhgl+NEaWVzZ+cpGwaks0
	LbKbSIML7WQmk4Gglt2H6WGa3Mp0Huz/BB4ruyNmgkXk6HsJ5RcO4yenReBEx4XJoV1TVfgp3JS
	p3QjGEmVjyy+xpxGw6zcqP0VlS86ZLGKVpAJO5RbFVdQq+3HebEjhICX3hj9DX9EIR2fCrE6rjq
	/pIKIqnPmUaUBg0UShgZEcTJk3pQQ9tdDbDbPXHoVo9jfmPDOBvQzBkDFDteJ8zV4eOEJ+LXhQO
	I+Hph3iNJdJCiNWu9wHozzMEyMH6hJpOBgiDaDydKRagezcr+FvScXlRMtm88NrnHXtkt4aSNCb
	Lbp6Otg6lslj47k7m4c8bz8riPrsbhbE8GHCwaUf8stqyAElzdxEy/BahXUgSTx/bqQwH0q34lz
	O3PGgZxzufpkxG+u41YwBnQ32XF2mYcJ8PSF6diIIg7N3ad3pFVc5+/b1O31IfabHvPbY3obr6B
	UUWQPadEtzqe2poBUj8d20i078aL5hecW7n9DyjHUILP0DLkTLDCPE/PMzYK7UY8UCOFqNs+BJB
	aSS6jHUimJU4gHUtAvQXhNM28f9W6Z2Prcj4=
X-Received: by 2002:a05:6000:2301:b0:4f1:4e90:4d24 with SMTP id ffacd0b85a97d-4f14e904db0mr6031966f8f.37.1798156324652;
        Thu, 24 Dec 2026 15:52:04 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:52:04 -0800 (PST)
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
Subject: [PATCH v6 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Date: Fri, 25 Dec 2026 00:51:30 +0100
Message-ID: <20261224235131.607267-11-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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

GPIO_CTRL2 is volatile because the DSP changes it during hotword
detection. When suspend resets the codec, regcache_sync() therefore
leaves GPIO1 through GPIO5 configured as inputs.

On a Lenovo Yoga Book YB1-X91L, GPIO3 and GPIO5 enable the speaker
and headphone amplifiers. With both outputs low, GPIO_CTRL2 reads
0x4100 before s2idle and 0x0000 after resume, even before playback.
Setting a level alone does not turn an input back into an output.
Reading the direction can also clear gpiolib's output flag and
cause the next set operation to fail with -EPERM.

Track successful direction and level changes under a mutex. Restore
only the direction and level of outputs still owned by gpiolib,
after the register cache has been synchronized. Forget freed lines
and leave the DSP's other bits and the cached GPIO6 bank alone.
Avoid reporting transient reset directions during cache recovery.
Use the existing resume error path if restoring the outputs fails.

Sample the direction and level when a consumer requests a line.
GPIOD_ASIS can inherit an output without a direction callback.
Drain direction reads and updates before starting the reset and
reject new requests and writes until the restore has finished.

This relies on rt5677_read() propagating physical bus errors so
a failed read of GPIO_CTRL2 stops the read-modify-write sequence.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 109 ++++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt5677.h |   2 +
 2 files changed, 107 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 98f7b533a11de..76245f2f0dd7b 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -4918,6 +4918,69 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
 }
 
 #ifdef CONFIG_GPIOLIB
+/*
+ * GPIO_CTRL2 is volatile because the DSP also writes it. Remember only
+ * outputs configured through gpiolib, leaving all other pins alone.
+ */
+static int rt5677_gpio_update(struct rt5677_priv *rt5677, unsigned int offset,
+			      int mask, int val)
+{
+	unsigned int shift = offset * 3;
+	int ret;
+
+	if (offset >= RT5677_GPIO6)
+		return rt5677_update_gpio_bits(rt5677, offset, mask, val);
+
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	ret = rt5677_update_gpio_bits(rt5677, offset, mask, val);
+	if (ret)
+		return ret;
+
+	rt5677->gpio_ctrl2_val &= ~(mask << shift);
+	rt5677->gpio_ctrl2_val |= val << shift;
+
+	return 0;
+}
+
+static int rt5677_gpio_request(struct gpio_chip *chip, unsigned int offset)
+{
+	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
+	unsigned int mask, val;
+	int ret;
+
+	if (offset >= RT5677_GPIO6)
+		return 0;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	/* GPIOD_ASIS adopts the existing direction without a direction callback. */
+	ret = regmap_read(rt5677->regmap, RT5677_GPIO_CTRL2, &val);
+	if (ret)
+		return ret;
+
+	mask = (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (offset * 3);
+	rt5677->gpio_ctrl2_val &= ~mask;
+	rt5677->gpio_ctrl2_val |= val & mask;
+
+	return 0;
+}
+
+static void rt5677_gpio_free(struct gpio_chip *chip, unsigned int offset)
+{
+	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
+
+	if (offset >= RT5677_GPIO6)
+		return;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_DIR_MASK << (offset * 3));
+}
+
 static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 			   int value)
 {
@@ -4925,7 +4988,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -4936,7 +4999,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -4957,7 +5020,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -4968,6 +5031,11 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
 	int ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	/* Do not report the reset direction while resume is in progress. */
+	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
@@ -5042,6 +5110,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5056,6 +5126,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5122,6 +5193,34 @@ static void rt5677_remove(struct snd_soc_component *component)
 }
 
 #ifdef CONFIG_PM
+static void rt5677_gpio_block(struct rt5677_priv *rt5677)
+{
+#ifdef CONFIG_GPIOLIB
+	/* Drain in-flight direction reads and updates before resetting the codec. */
+	guard(mutex)(&rt5677->gpio_lock);
+#endif
+	WRITE_ONCE(rt5677->cache_restore_pending, true);
+}
+
+static int rt5677_restore_gpio_outputs(struct rt5677_priv *rt5677)
+{
+#ifdef CONFIG_GPIOLIB
+	unsigned int mask = 0;
+	unsigned int i;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	for (i = 0; i < RT5677_GPIO6; i++) {
+		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i)))
+			mask |= (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
+	}
+
+	if (mask)
+		return regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+					  mask, rt5677->gpio_ctrl2_val);
+#endif
+	return 0;
+}
+
 static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
@@ -5135,7 +5234,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 	}
 
 	if (!rt5677->dsp_vad_en) {
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5164,6 +5263,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret)
+			ret = rt5677_restore_gpio_outputs(rt5677);
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 6114fd2bd64d2..3921084549934 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1786,6 +1786,8 @@ struct rt5677_priv {
 	enum rt5677_type type;
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip gpio_chip;
+	struct mutex gpio_lock; /* Protect GPIO_CTRL2 output state */
+	u16 gpio_ctrl2_val;
 #endif
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
