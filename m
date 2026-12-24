Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148090;
	b=hdf+NKMKN+pZMyd/d6ZGJFM7pdq6FRGpWXdMnJvEUBJWnlZomipiOZ23xbFLDWQoYJLt
	 BiL2I4hBG5/QKJkGsj9gJy/SpsLkgPzWwqYCBkDCKZjxtLpNpAYmxexxAa9ssyoJGkpXc
	 0ciShNpNyRc3hZSnv51LOW47k5jTkRcSKMdVND68gil66Y9k6Dl8g5npSEHERXZQnm315
	 TNs7L6iJmb/s7JAhFeEo/KZHLmKXVQlZTQXru0CQclyYZ/JXmE/IUAAMkA1/PQjWtm0Ux
	 cQf1aUByORevEkg1ehY6AAaAnh7Qcj6eV7X7IxY49gW01wxhZmH2BhhqMGwOQl/0aFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iYpEkr7GIXhPRs3a+utE8czVGDZFJaeRXyCZd9+mN9s=;
	b=r2KNM7sjQocsqDlicp7NUgE/RJsckNcLaURpQZJi/qCuGhwEvguQtU66sZmjBWVhpRTA
	 1ENKJgCL0hJT0P4Pm6Gd3Jf3My0N2ctCJ++B6w0WlPzLVm/c1Ta409phjvcbagICinZkt
	 kOwbQbHwOOqswoWZ5YisTsPu77dVJ+3gW6IOfyVE2PLY+iVZVA2ujHlesOIuYpFZqBYwR
	 Skyk0PfHou7qyH3uyVNi9/NXEGGhNgQfl2OwPvUViOFx0Bad2/amYRZ1bfzTz3uNrMgKH
	 f3PmSelXcCQ7f6385noT3dn4jwDuhH7fGvuxHIm+qXxAsZCylTbElKbxOsauuGFP0Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI73ZA5T;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2ABC606A68B
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2ABC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI73ZA5T
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f154008758so378256f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 13:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148087; x=1798752887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iYpEkr7GIXhPRs3a+utE8czVGDZFJaeRXyCZd9+mN9s=;
        b=SI73ZA5T7ZNm72MNZ9gkbDT4tYEHZKg1XIy9ZKs6EZP039eicHt5IaIw7IvFAistxr
         f8ZXsJJOmo8wz0vB3WGV9qlsEnva/+wJtLq9gZe/F2Mt7pnOk4k06bJ9FG6LL6732IWT
         JuSk9yWzZvl1noXCrYD/y0lITT61YjIcW4TlihIBWiJfUhT1+x62BB93+mwveVJY0C+C
         srbo5Y2ncouREvaKEhBxdjxPJS5eonBi98WMF7Jtljpq0NnzJUZ8rBNdHAKb1xtFk24H
         sW+gPkSNyPknmGS7Y7NyhwDHx0RbVPhIF1FJN58AVtqYX66868T1qyFwEgLqoygsT+8H
         ciUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148087; x=1798752887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iYpEkr7GIXhPRs3a+utE8czVGDZFJaeRXyCZd9+mN9s=;
        b=NDhC/r+ZqlDOfVZMdwlOXbJjOBCwg462aPvJR7RCFzQWKJJJOseQ2FDgifkjEXdIpO
         x9BYf4Ilho5uzuDF69ioNkuAw8SYYwJEb3LkOwQIY7HyWidhVyABk/K8mkZZnjAjAYGB
         heKYc+zgTaCebr15r0uwa77GqqX3a4RwCVTOJjgt1I8rW9tjRfotL5dunV6hPu+Z1tXR
         CoBXHWHe5+DaXyA7KEVX3sfDVFB472jQYRkkybO/V5TCxW30IgiH14oHdT5U5wppnzS2
         oRnrcJSl02v4tsNE6oLJkdZ2dZ2qYH5FCKuXb5yPyEFNBhr3Zux0AXTJNnTVG8CORNSa
         fSnQ==
X-Forwarded-Encrypted: i=1; AL+hErFrBc/yrFs6hqztHWeopsCNH3tS3qEuyyaZ9ODCnd3WogNn5r5xWk8JPCgU2qXVnDGJMra9hWGM/dtN@vger.kernel.org
X-Gm-Message-State: AB4q+uEG8nKAam8WpQafBdpfWZ6vWLtDP7HXAMCpCSHrG35gVAPWW0cq
	BFvruUVVPyDrfg0CBKJz4ZQiYlKZa+EvcZUqn6Uaa2wnBqqCNYD3bRmU
X-Gm-Gg: AZFdTZdLLMTqday2PB9BiiuUghN2qkLFhGN9efdQQp0Z9+/cD88fol4JSHrpSW2DQwM
	bOa/2H2CfmA/rihb5x9Llj8eJnpbrb4r8TfSxUCH2QBTLNFr6TCEOn+C6tQZ0KNsdU2zh8Ot6/G
	c+zjsf5BML5ag8/l6FJ78ThJ+ZOciFFPNiyZLTa0VuKBDAmR8AHU0SOUQfuMv90FcZqP9EyW0Lx
	kFebzJZFRGOYYUbf4lFKMP2UIyShd8tTpqEnSHwF/t76k6kQChZ7BWjYDKnwoVvtgJ2t+wbob9+
	gnklAYREny6ZhRzExmHrVS+XKah4mrh7FLlIPWhU/Ljvt5NeIqRHKy5XkePtlXS7+i0h3Ea6n1K
	j0AjK8GB+y6gPKWFSMJIESFFSWBp9WI0OoU7BkGQNr48b6guXVBikCoA8cREuXIpylyR5YSY+G4
	KhjPRybmLvBBMJL+6P4kv6NZa1SvF2B9lg+bj7cDLg2LMEWTnhKPfh64sDQPhMiwWQEk4xy8v0d
	it4HOPPxErDA9rPk11qdvfPL7aFviG98Cpp3ICKMOGVySiYuc7+jJtnN3kd06dT23M7FIW5vUGD
	iN7jOal8y5l1Q2LeeDDpDRkb5ykeWOinOSuBteWG9sfw8CLR2LqQ+T+CIJD+fMdxi3jXXdEhRly
	sD/Q/bsltYGM0XBZnIYxrYmsn3nlmSKoj9QvD
X-Received: by 2002:a05:600c:4705:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdcf85c81amr181780245e9.4.1798148086887;
        Thu, 24 Dec 2026 13:34:46 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:46 -0800 (PST)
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
Subject: [PATCH v5 6/7] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Thu, 24 Dec 2026 22:34:26 +0100
Message-ID: <20261224213427.405117-7-mauriziocasciano7@gmail.com>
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

The codec and machine driver replace each other's ACPI mappings.
Let the codec own one mapping table on the Yoga Book, including
the external amplifier. Keep other boards' mappings unchanged.

Use a private software node referencing the codec firmware node
for the two remaining outputs. Look up the provider first so
probe defers until its GPIO chip is available. Drop the temporary
properties after acquiring the descriptors. This avoids changing
a live secondary node or rebinding a GPIO provider in use.
Serialize lookup with codec unbind so the ACPI mappings remain
valid until all three descriptors have been acquired.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  20 ++++-
 sound/soc/intel/boards/cht_rt5677.c | 112 ++++++++++++----------------
 2 files changed, 65 insertions(+), 67 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 275c996e816..8370a355e62 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -9,6 +9,7 @@
 #include <linux/cleanup.h>
 #include <linux/bits.h>
 #include <linux/delay.h>
+#include <linux/dmi.h>
 #include <linux/firmware.h>
 #include <linux/fs.h>
 #include <linux/i2c.h>
@@ -5727,6 +5728,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
 	{},
 };
 
+/* Only the Yoga Book describes an external amplifier in GPIO resource 2. */
+static const struct acpi_gpio_params yb1_speaker_enable = { 2, 0, false };
+
+static const struct acpi_gpio_mapping yb1_rt5677_gpios[] = {
+	{ "realtek,reset-gpios", &rt5677_acpi_reset_gpios, 1 },
+	{ "realtek,pow-ldo2-gpios", &rt5677_acpi_ldo2_gpios, 1 },
+	{ "speaker-enable-gpios", &yb1_speaker_enable, 1 },
+	{}
+};
+
+static const struct dmi_system_id rt5677_yoga_book[] = {
+	{ .matches = { DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91") } },
+	{}
+};
+
 static int rt5677_i2c_probe(struct i2c_client *i2c)
 {
 	struct rt5677_priv *rt5677;
@@ -5748,7 +5764,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	if (devm_acpi_dev_add_driver_gpios(rt5677->dev,
+					   dmi_check_system(rt5677_yoga_book) ?
+					   yb1_rt5677_gpios : rt5677_acpi_gpios))
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4dbde8d778b..7bd015d916e 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -11,6 +11,8 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
@@ -528,45 +530,50 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.num_controls = ARRAY_SIZE(cht_rt5677_controls),
 };
 
-static const struct acpi_gpio_params speaker_enable_gpio = { 2, 0, false };
-static const struct acpi_gpio_mapping cht_rt5677_acpi_gpios[] = {
-	{ "speaker-enable-gpios", &speaker_enable_gpio, 1 },
-	{ }
-};
-
 #define SOF_CARD_NAME "cht rt5677"
 #define SOF_DRIVER_NAME "SOF"
 
 #define CARD_NAME "cht-rt5677"
 #define DRIVER_NAME NULL
 
-static void cht_rt5677_gpiod_put(void *data)
-{
-	gpiod_put(data);
-}
-
-static void cht_rt5677_remove_driver_gpios(void *data)
-{
-	acpi_dev_remove_driver_gpios(data);
-}
-
-static int cht_rt5677_get_gpio(struct device *dev, struct device *codec_dev,
-			       const char *con_id, struct gpio_desc **gpio)
+static int cht_rt5677_get_gpios(struct device *dev, struct device *codec_dev,
+				struct cht_rt5677_private *ctx)
 {
-	int ret;
-
-	*gpio = gpiod_get(codec_dev, con_id, GPIOD_OUT_LOW);
-	if (IS_ERR(*gpio)) {
-		ret = PTR_ERR(*gpio);
-		return dev_err_probe(dev, ret, "getting %s GPIO failed\n", con_id);
-	}
-
-	ret = devm_add_action_or_reset(dev, cht_rt5677_gpiod_put, *gpio);
-	if (ret)
-		return dev_err_probe(dev, ret, "registering %s GPIO cleanup failed\n",
-				     con_id);
+	struct fwnode_handle *codec = dev_fwnode(codec_dev);
+	/* RT5677 GPIO3 and GPIO5 use zero-based offsets 2 and 4. */
+	const struct property_entry props[] = {
+		PROPERTY_ENTRY_GPIO("speaker-enable2-gpios", codec, 2, GPIO_ACTIVE_HIGH),
+		PROPERTY_ENTRY_GPIO("headphone-enable-gpios", codec, 4, GPIO_ACTIVE_HIGH),
+		{ }
+	};
+	struct fwnode_handle *node;
+
+	if (!codec)
+		return -ENODEV;
 
-	return 0;
+	/*
+	 * Keep the consumer properties private. The codec's GPIO chip uses
+	 * its existing ACPI node, so there is no need to rebind the codec.
+	 */
+	node = fwnode_create_software_node(props, NULL);
+	if (IS_ERR(node))
+		return PTR_ERR(node);
+
+	ctx->gpio_spk_en2 = devm_fwnode_gpiod_get(dev, node, "speaker-enable2",
+						  GPIOD_OUT_LOW, "speaker-enable2");
+	if (!IS_ERR(ctx->gpio_spk_en2))
+		ctx->gpio_hp_en = devm_fwnode_gpiod_get(dev, node, "headphone-enable",
+							GPIOD_OUT_LOW, "headphone-enable");
+	fwnode_remove_software_node(node);
+	if (IS_ERR(ctx->gpio_spk_en2))
+		return PTR_ERR(ctx->gpio_spk_en2);
+	if (IS_ERR(ctx->gpio_hp_en))
+		return PTR_ERR(ctx->gpio_hp_en);
+
+	/* The codec installed its ACPI mappings before adding the chip. */
+	ctx->gpio_spk_en1 = devm_fwnode_gpiod_get(dev, codec, "speaker-enable",
+						  GPIOD_OUT_LOW, "speaker-enable");
+	return PTR_ERR_OR_ZERO(ctx->gpio_spk_en1);
 }
 
 static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *card)
@@ -671,39 +678,16 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, -EPROBE_DEFER,
 				     "waiting for codec %s\n", ctx->codec_name);
 
-	adev = ACPI_COMPANION(codec_dev);
-	if (adev) {
-		/*
-		 * Firmware describes the external speaker enable in _CRS. The
-		 * x86-android-tablets quirk supplies software-node properties for
-		 * the RT5677 GPIO2 and GPIO4 speaker/headphone enables.
-		 */
-		ret = acpi_dev_add_driver_gpios(adev, cht_rt5677_acpi_gpios);
-		if (ret) {
-			dev_err_probe(dev, ret, "adding codec GPIO mappings failed\n");
-			goto out_put_codec;
-		}
-
-		ret = devm_add_action_or_reset(dev, cht_rt5677_remove_driver_gpios, adev);
-		if (ret) {
-			dev_err_probe(dev, ret, "registering GPIO mapping cleanup failed\n");
-			goto out_put_codec;
-		}
+	/* Keep the codec's ACPI mappings installed throughout lookup. */
+	scoped_guard(device, codec_dev) {
+		if (!device_is_bound(codec_dev))
+			ret = -EPROBE_DEFER;
+		else
+			ret = cht_rt5677_get_gpios(dev, codec_dev, ctx);
 	}
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "speaker-enable", &ctx->gpio_spk_en1);
-	if (ret)
-		goto out_put_codec;
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "speaker-enable2", &ctx->gpio_spk_en2);
-	if (ret)
-		goto out_put_codec;
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "headphone-enable", &ctx->gpio_hp_en);
-	if (ret)
-		goto out_put_codec;
-
 	put_device(codec_dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "getting audio GPIOs failed\n");
 
 	card->dev = dev;
 
@@ -728,10 +712,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
