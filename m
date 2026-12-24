Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148092;
	b=xrE6eByiNMe06GH0OWQGnX1q73Z/Dkkzt3jLFOJo8H5zMyy6S2gbetHHTsLpI0tusIfo
	 ppIm1T0gvyu1kevFFRpU6CtH+2WCUyv1m38KsJSa1wSr/opMO5q6a1QgRvgZAoy7blDRh
	 kvVZvB/CfU6VgBuQ/As9XUHVji98fjHzxrV8+Q5svy019KwOSUwjxfLXKBYQpstCFD+9M
	 4Rm1tIliNUeyE/JlhmgckDIrl+5JcRRMWDLVV+OK/CJupfBnZlDtHPCeIcoT/+MQC3qVx
	 mPropQ7ckimEj7Xw6yf9fVn9KA4mQcEViU+uMtXuTric8VxeLQ14uNrqevJFiMoNWSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/yVczJJ/RAv4bzRP89Cb+lwO+rum5CndQGxXEEOminE=;
	b=Atpi3ghzLJeI5h/PbKdLzkrJL5oWEaotq9dBGSzYpSEuyue7Sj4FGz6LAA4J5ePeOeT1
	 kQOqDPGMWKJKcbrpel4R176iIjPYD+9XJvTEUinXugKULwRBvvlyV0QdjMyJE3nOLaQgG
	 din0wjtSJ/iPGTaOlDg4anDbfQFOw39YYvrNc4pJ2ulaTHhZs6wyhvIjZI9YUyAaQZj41
	 Iymn4mjwV5kkPUOn1wIJNEOmjhl8QX8ZV/nA2lfA6AkWw8gT/Ks0tX5Ze5tUhd5vhRUgg
	 qjiblcblm36IrE0jWwf3lUeYxX47do5gB8jO7ZdrNbK6H8pWlyqYd+geMV2CRFhe2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOXoaIny;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AB7606A333
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOXoaIny
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so28722365e9.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 13:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148090; x=1798752890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yVczJJ/RAv4bzRP89Cb+lwO+rum5CndQGxXEEOminE=;
        b=GOXoaInyFWUOnq/aPE8r51VX0j+RJLLVdLHkw+n2rRioEmXZfg+6mFmRJwLWfmGi3Y
         DHRmGim6Sx/BNftPqJPcCDgcu+0G9stvHxsBO/FM1DlVndjfQ08e4m/j3GIYa/zeF8fR
         qZn3GYyqbMFo+bZXqelV7sdGARwlGpHMIhx/QcyZdUTnUdxz7nPxSrom15S/XH81/gKR
         FzC06tQiozCU2x7uPRvI2yIPMMj/f1I9j5o0ialJPpRriGzbnT9ZnqO+pel3RBI3K7NG
         t9cpJKgO29uFvspMiMxac9eRHRjpw5+UU6fssMt9BTvJpEMekRLdyC4cQMW/MvW6hXqh
         ur5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148090; x=1798752890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/yVczJJ/RAv4bzRP89Cb+lwO+rum5CndQGxXEEOminE=;
        b=gT6BRYUhSlPYs9beeR8yRuBsymGtB/pPYbD7YukbI33OLPdhlwPfwq086DZ/8vvHCE
         C86+wq0Tf4iBImjmVXR4Piw6U8c6qil1N2GvvAw6hwdU1pzkv9Jj68h8sI8Mv9gNB7Ik
         rwnA++6wVEjLDb83Mz4yE7WcMg3yQAKHfgl4t2vBzkq0qNMoWFWKNC1tTMLb69Wt2GXg
         NarQa8fZucb69UuO2Qe65MO1zlks7+HGLk95X9Db+sid5ovbcNWWm/smPDp51/OJ/OCd
         h4yAS/y1xxjtj6oly5RYQkkyLD3/8tRDQXme9Xs1InivisSfAXYDeRw+hXavA309s8KX
         6nRA==
X-Forwarded-Encrypted: i=1; AL+hErGjHoi2SdPJL+pvMrTIQdX0X8z2dRipMWf5NrbMm+IuT4E9BnkNrz3JhSHLm5e0eJBI0C/iJDnRrQr9@vger.kernel.org
X-Gm-Message-State: AB4q+uH9Ueh08Y6p3HyQoGG2k8oQpGfqQy64fViX/WT9tqw/Hpb4FNk1
	LmLNodZefWaOOzDZ9wFomshK6H8us4TrQpdHT8yCGChSRgFIU4cnwoyL
X-Gm-Gg: AZFdTZfB0bCZxEBE/Us4eK9EGuuqwzMpAv1NLMqC3yiVagB70OJdqkKpnuBpailGgQd
	eZ1uc/p/uQVkjnST9WAUFppoKeYM8wnEfBO21AlcLcVcnyhCIItE3YsTc+Pv5NYmqsG/jSCEfrt
	zl6g/7Di9iZYum9WfB6VGgQVPC1MXsW75dD356S8LIubQGMnXctm/LX1FNU1xC1GtwJLisA1jfM
	PRQ8LKB2rU+O2al6qAn640uNFW91ooHsUsp25QbK2o8eBlYGRJ2JRFWQspWWpAbpvR41XcWJ9c/
	NieGCpn7KUzENFb1SSX1sCaa2JCdgavaV/Y3coXGDy38rDxzy9/RVRq4ahEPvqa7IgH+EQSa9V8
	3fg8fRfIrwvdo8P4xAx1s92p2BI/EiaC8SDb7gdRBpfezT4xw+ZNfEHaHLX32AXcxUgXNSkIT9h
	+sxTSVnjGc3Xa0TpGV9DXS7idPTEs6RRRMTLABEckBhO0eRFr6cLL8gX0cUKveZvgQhPHODcJEY
	3Pvbcavv7KMHkOzJPJTNQSTRdugLQVpcYULuMciWsLels0iOb7W+8Gv9jOnd8E9paG6D4hz84ve
	qitYtcFZfTOweo36Tw2vJ+00k1QuwkhbdnDMInH8tXBPcyNSolsEvGIgq14oIM9LOjmmZTMZowp
	ykSI/crQATaCL5vX/BOtT1x1S73AsfCYgpUk=
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdcf895cacmr170649435e9.9.1798148090075;
        Thu, 24 Dec 2026 13:34:50 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:49 -0800 (PST)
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
Subject: [PATCH v5 7/7] ASoC: rt5677: Restore GPIO outputs on resume
Date: Thu, 24 Dec 2026 22:34:27 +0100
Message-ID: <20261224213427.405117-8-mauriziocasciano7@gmail.com>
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

This relies on rt5677_read() propagating physical bus errors so
a failed read of GPIO_CTRL2 stops the read-modify-write sequence.

OpenAI Codex assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
In QEMU, I injected read and write errors into the physical bus
behind the codec regmap. All 32 failed reads stopped before any
write to GPIO_CTRL2. The subsequent failed writes were reported
and a retry restored the requested outputs in each case. I did
not test hotword detection on hardware.

 sound/soc/codecs/rt5677.c | 68 +++++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt5677.h |  2 ++
 2 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 8370a355e62..96e3064f5be 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -4870,6 +4870,41 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
@@ -4877,7 +4912,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -4888,7 +4923,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -4909,7 +4944,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -4920,6 +4955,10 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
 	int ret;
 
+	/* Do not report the reset direction while resume is in progress. */
+	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
@@ -4994,6 +5033,7 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5008,6 +5048,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5074,6 +5115,25 @@ static void rt5677_remove(struct snd_soc_component *component)
 }
 
 #ifdef CONFIG_PM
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
@@ -5116,6 +5176,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret)
+			ret = rt5677_restore_gpio_outputs(rt5677);
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 6114fd2bd64..39210845499 100644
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
