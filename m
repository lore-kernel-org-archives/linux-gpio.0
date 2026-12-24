Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156325;
	b=WXOlqgsw8htnxTHa6rEGnDRePglhBB+Px0L6jsDzFsx875GPxI+i+bSDGiCQbzkw/BLX
	 W/X7wQ1DseJUeOSObzEaPXovLCfbMqjmv6ocIuncMjAWOs+diZaF7J3kKSKn56Cj1yKk4
	 QTKutjI9Y1SG0xt4A0HWyyNyLWnBADN2kW8dobn+o7xyRp9lStiKhES9lNfgqmgknSY5q
	 Bf+h3MmbvTFl2H9yyWWvMR3u+N3E75mxpO4oVDDyeMPv6DtGRaMRs52yGpq2Z2Oqisg5Q
	 fT4cydYLN33I7IeWkj/pDJQ2ITcYydyIp52BA4OTc3SFJqMANAyZLUczT9/6NdHeVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hyJz+TBjG2g+4Fye6ReQ33Ur4OafI1GfXZemZpNo1zI=;
	b=5GhwxaI/wcy29NLDRhVj/bpMX8/ELBPBvy4xxGYCXU6SpqLmMJQ1tzBcQE316W8InZub
	 zfTJQdE3R0v25l3FGaI0CniuVskW4iu61zUY5cF4Cdlm9gPLPLlGIYqWSDjnBKOJUBcSj
	 hoZUSQi+ty1/oyPwc1yjN+d5eNYtq/0k+I8MlnXES6VQoG/Bz4wdL+E4Utuxo5bSBge/C
	 VYVNHuGx8WXkU1RM8iG/N0PnKV/YRVtJjb9R8/OY1V+MQGEGGH0Q2HemZikMYn9vqoIS2
	 6P0U3F9W9vvbfNjS8dZXyJWcbrGnThTGiLuWulGliU1bx9RXbPPuKA29302KG/7y68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2UOA0Ba;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDC0606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2UOA0Ba
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso27937175e9.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156323; x=1798761123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hyJz+TBjG2g+4Fye6ReQ33Ur4OafI1GfXZemZpNo1zI=;
        b=m2UOA0BacRP+Ka9OP36cF97TSmkQd88lgSjZRUA4AGTyuFwyNgYjm1DEzlOj9pCphy
         64MoZv3mpXUx1YFFc7ksIuVTZnGSveyGnrysosi8wswD5uJLsHKIA9G2fqkG44RhRKCz
         Tp/9bZgyzLRlmNdvUmdotlLEcDX0VyAnRwyuLmg572ZsXmN2ryBnYs4t2ZtfTRpUYVni
         DH3JrgxqOYSDNr10jfjaHRpGV1XxzLiSC2AzUEL7+qOeTTDDQtAvZwuv8YMr0sOROrEj
         Jl3J+BXWORedVd8bm/JctPhD1SKF2nffi8/a/qpNkMatjYZURCL8+ST7FARaxPX24H4c
         IifQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156323; x=1798761123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hyJz+TBjG2g+4Fye6ReQ33Ur4OafI1GfXZemZpNo1zI=;
        b=w0CxatrDoCAuEqmsUe3ppT9DTI//yxLYrU+y1kWv2nDpubA2uKuxJp392vgFkv2GLj
         Wo9hoDD1t0AY7PXmXKFr8pJT8xvpKiNtjyYUBBJkNU1pJsRGgkYUfce2Cn6BUgtd8zTQ
         Loa7oyWFTQwa/9iP+AWA4mVV+NwG3OWdv4XdW/0IbY6CGo1IdJFuA4m9eJ+4DRqb5+hX
         fsHvUo5tixpMDT6ucXrVDjUhJXVKuy+0S+1HAW8jZljZtk4+498QkdWzEjWdYJ12qT0O
         CeRXtpNlxFiIjxU1KhvS2RGyLVvIJA5p+iNDLYRJ2RfqShJl2LlwGHIWbn0emTk95+aM
         Q6tQ==
X-Forwarded-Encrypted: i=1; AL+hErH3YfP8D353bxuojqpp2SpL6NeQ+ycr9fuxFSe+GvRmAF+zFUH2AkLnkCG1ONhoOA5+2uV4JCrG8HGt@vger.kernel.org
X-Gm-Message-State: AB4q+uH+WQ2B5ejewh3nje0BCtAWXzAAy1wEe5oOoa/MtRoIpGpkQxg5
	cKznnCNF8KUH0cz2I3jhkgVV/fj+MtRIg1oVF73x3HVioSXnJgGSW/sv
X-Gm-Gg: AZFdTZeJzx9Q7oGtalbf5TBbJeLMU2aSIfwf4aBx54o8Pi6ZB5KV+Da32TS+xoB96Qc
	3KEoscvu0FRzulWZiqubE75nSWF9DEP628XbBEBFioEx+64W5S/Pp0i24JehiwPYQk1dCNb57jf
	uMYusInCnTdM8bVZskaHCNoSdyDZNZICf3o34jLm63aBDPx+RE22G0Qn11eXaEIBsYfhVhBQu0h
	m+kwBD7kJH9vm4IeJ4gFWy1pklW2VosfJl6hr77wY8Du9f/JgOZYKVqGQdDZ//Hhoq5XVrljSB9
	0DJydXOUB5EWPBgmffBviIQCmWtHf6AgLsw7RDv1uGexv4FispQwA/16feh25GcZL59LiIxgmx4
	uCQkkdQ7Tg32+FtUAt3It3msTkYtENLYvECtqadd3sS+Ib805+5XVIr7/KMYKPqitF0fwRESeDD
	LlukxGkgTRYKtRNXVec4grZGPzh6VOaSiKQgp9CSmu61t8JPVunLY0STuhtJ0Ncm1FVy+sBOE6r
	CtoNrh/AgkaFo29F2tVtqH2G8w8L+PC4iBPBWAWqxD5ZIfeYvxdMQGikHk80KFWvx4292nHspj3
	E7UNcp3VMc+lssmXx4cWXPtirvsSXX7vv6V1OjCigjTKrf8iQzX8y+ha1lZzCvk3+egX3Py+XN4
	4mDPtSKQBZVVm+S8Js1GTibvPEpgw4LgOF8aZWNMvMpn/I8IPQfMjrxXp
X-Received: by 2002:a05:600c:1489:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdccf54b92mr164788315e9.7.1798156322840;
        Thu, 24 Dec 2026 15:52:02 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:52:01 -0800 (PST)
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
Subject: [PATCH v6 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Fri, 25 Dec 2026 00:51:29 +0100
Message-ID: <20261224235131.607267-10-mauriziocasciano7@gmail.com>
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
index 4cd71cd31ecee..98f7b533a11de 100644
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
@@ -5770,6 +5771,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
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
@@ -5791,7 +5807,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	if (devm_acpi_dev_add_driver_gpios(rt5677->dev,
+					   dmi_check_system(rt5677_yoga_book) ?
+					   yb1_rt5677_gpios : rt5677_acpi_gpios))
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4dbde8d778b0e..7bd015d916e83 100644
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
