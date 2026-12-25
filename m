Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161451;
	b=haVxoMwPlXLCpwossY6o9UxIzEP+czhLAk7TdMlP3Uz54uZW1fyBzPN67T6juUTxsYJS
	 7tZgoYI7nqXWH80HcZe8CuXpJ3JhGjLvYqkK/lalkNvOLm7vId/GoezqVBGUDvehEu4Ap
	 rLCCnt8Iea2AOtKdgIam2mKKYF/v2xOeVsWVrpgi+bqGEzVsspUVQ22GUCaaAFQe2MQA6
	 Kzq0KvdYMBy+M8H9vaEGsGS1sdT3w1XSJFFZO6H1JyEltUe/0iHpHE7FmV/USQ+VIHZDt
	 xpBCFjmqTaCVgNORS+pJ6D6KrvissjROTgq5WgBGQyy5LsBPL5nxl9kctYsnZ/1toDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dvN6WSfEYAiIH6VC80G9ZZn2invdKaVNFBawh1ecfHQ=;
	b=1y0RTMVTbntv21SsHEZ0Sbw/TKUYeCnWFzlKXkWnmh8+sicKohP3WJgYNXab67X6WhIG
	 IG6dBFr2+dmAgZmDeXRqe9a02oS7oXiTAE0FuhPGfy10mCkH5Aqw+6eXSm5ZkYG19EKvs
	 7Y8QYQ2Sz32Bdl28AxhlYUac+RRDXxUEYpsWwmNNneB5ulqK1xt2nP+y/fKn0jzy/jfkM
	 FXU0zk5vhxpBnje4sH1iFFLf4RDarhJssKlLurQjpRvQcrysviVYXCz8JPNAwSisb1Emt
	 //PRON7Hl/nQsLhQ5ER6BjLwiM4e4x8QZk9t8JlaeNipZXHO3m4lBqMRPw0OYN3ECpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzvnZ5zY;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4BB606A324
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 01:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4BB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzvnZ5zY
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so25439965e9.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161449; x=1798766249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dvN6WSfEYAiIH6VC80G9ZZn2invdKaVNFBawh1ecfHQ=;
        b=dzvnZ5zYNOJaaP+BA1rzCG09ewthoOghve/GJgVMFh8ANC6OMpzva+WjSCLNObxaiQ
         arIWPLMXxA5LwQjwVRyaoOJUjYOGA4dZWfV0sQKWw4zmPG7kGmjZbXemi42li2FkHe05
         A0q7o8AxzxpSrlMXi7sUxzrrwkxfTdviwuF4NR1kEdLhUdhp4NGdNvAhHRWTOvccbgfn
         T7Z6l/IWInoAqYY4csq7KF1vMoOMJ+eFA3IkStjXfJR6b/GwE1Kzh0/nEobmZprzVn3k
         67HSAeTPqdU6NrvBNRXhMtnrJE3LaHekvPvhdQc83hyZNvStvT5DNndrsM8JTIuNC9Xb
         SPag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161449; x=1798766249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dvN6WSfEYAiIH6VC80G9ZZn2invdKaVNFBawh1ecfHQ=;
        b=RD+2DuxgJUdtKoxVCPsxO46c4GXm11FK/ga/9dhZi/CysQdeRyRfcrxN6VppVbxcOv
         yRnAfrLs5czmtkRItEmfVftN63zwTdkHwMQd+KeBTb9edl8y35pGI8ayC6nz+VgAaD0R
         YcssmhddZ97ZcnYgx0LgurwW0ZjZpbkNBatMFxVzt9gE51G41uoUKffiu5cUJDWHwF5P
         TsxA/zVZCxcbS5JszgZb6ZAsA7CvLeuxqdB2svOWtk90EuAneaorADjf7oOeijay6oJD
         9VDYI/3lj0xhB2+i2WoBRP6LksYrTinxmYUgpWqlIsjb/0kwpHRBd29PV78ZTIWuH70f
         jlng==
X-Forwarded-Encrypted: i=1; AL+hErFTwbh5Yd+lCWbt2tA3kPRtzr09kiegwnU+8EWGUaafK6cI67T8L1jPZqoGZJ8Vtw5tvyo1cTPcqs8t@vger.kernel.org
X-Gm-Message-State: AB4q+uGmcWg7sJFMkRhU3IV1SCNIfQCjfqQThb2VDnRe4WgqE9g2aGKT
	mYUXiolAOfexoLOJsDuO2GHLqtefKSWCtgrggLRlQYGjUoaCoWW07GIc
X-Gm-Gg: AZFdTZdSVIpnKuhrEjMkHnpnwC7kJGYU0f48NA/K4wZfiTIUu6OGvgbBA3XmDqnfyhU
	7uixkqE3ukCKt/+keefrNJ88TB6g4PGRABuIDy6xfijaCpcJc/GeltCbmaTMANo5HbiF04z14zw
	fSOL9p5eZXjav/RbFoJvGfZWbnyB79jItIc4fys1Ez2K0ObCCroVcY8TevDn4omKj4mKi+IRS/1
	t8qFI5OEwNtjkmdF8keIjefTRbkZdQU/fQO5sLcwv7QejkII++sG8COB6poW9KWFKt/oJbDbfDI
	0CeFtgCyFvj5MjAFLSn5bTx61FKOD96xTXqK+wT3hLfwUldP72rFWVilr+OKU+1TKEpDpl9fLmC
	KmNPhxw2iYOSZ4DK27XTAeSWSq/aX/GxUbde1t6r8I9LeUH7FhhPWjW2pX6lpPpw7e2100d5beD
	OAgk8AGXPxMvX4sL5vzyrMrARIMwXh+pgIXNE/MCTAW3HeWidseZcVn0NLNI9dGj+3GM3M9w7ds
	mhhEk+aEHtvNlh4C/o0aIkzyocmBwcLLRxwi3HByziTfIBVwQyA0R6IC6LyZvu3GeTbpQw11PVN
	YkhunzfpPGRlfJ3a5etQlYIdjjoNiT2a3dufV9sRTRNVMiCOzK/q9bbU77kZ6i0fQd+8zUVdHMG
	NvqpmLzHasDKMTs6EgGoejnbytHkkHhOa5cM=
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr156491685e9.21.1798161449248;
        Thu, 24 Dec 2026 17:17:29 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:28 -0800 (PST)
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
Subject: [PATCH v7 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Fri, 25 Dec 2026 02:16:58 +0100
Message-ID: <20261225011659.702203-10-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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
for the two remaining outputs. Get the descriptors from the bound
codec at link initialization and attach them to the PCM runtime
device. Card teardown unregisters the runtime before the codec
GPIO chip disappears. A later bind gets a fresh set even when
the machine platform device has stayed bound throughout.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  20 ++++-
 sound/soc/intel/boards/cht_rt5677.c | 127 ++++++++++------------------
 2 files changed, 64 insertions(+), 83 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 7c4fee07d59a6..4b5b7ce8ff394 100644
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
@@ -5779,6 +5780,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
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
@@ -5800,7 +5816,9 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	if (devm_acpi_dev_add_driver_gpios(rt5677->dev,
+					   dmi_check_system(rt5677_yoga_book) ?
+					   yb1_rt5677_gpios : rt5677_acpi_gpios))
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4dbde8d778b0e..e8e577c5ac5f0 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -8,10 +8,12 @@
  *  cht_bl_dpcm_rt5677.c Android driver.
  */
 
+#include <linux/acpi.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
-#include <linux/i2c.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
 #include <linux/input.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -258,6 +260,46 @@ static int cht_rt5677_aif1_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int cht_rt5677_get_gpios(struct device *dev, struct device *codec_dev,
+				struct cht_rt5677_private *ctx)
+{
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
+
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
+}
+
 static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 {
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(runtime, 0);
@@ -299,7 +341,8 @@ static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 		return ret;
 	}
 
-	return 0;
+	/* The runtime and its GPIOs are recreated on every card bind. */
+	return cht_rt5677_get_gpios(runtime->dev, component->dev, ctx);
 }
 
 static int cht_rt5677_codec_fixup(struct snd_soc_pcm_runtime *rtd,
@@ -528,47 +571,12 @@ static const struct snd_soc_card cht_rt5677_card = {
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
-{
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
-
-	return 0;
-}
-
 static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link_component *components;
@@ -620,7 +628,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	struct snd_soc_dai_link *dai_links;
 	struct snd_soc_card *card;
 	struct acpi_device *adev;
-	struct device *codec_dev;
 	bool sof_parent;
 	int ret;
 	int i;
@@ -665,46 +672,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		}
 	}
 
-	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL,
-					    ctx->codec_name);
-	if (!codec_dev)
-		return dev_err_probe(dev, -EPROBE_DEFER,
-				     "waiting for codec %s\n", ctx->codec_name);
-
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
-	}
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
-	put_device(codec_dev);
-
 	card->dev = dev;
 
 	ctx->mclk = devm_clk_get(dev, "pmc_plt_clk_3");
@@ -728,10 +695,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
