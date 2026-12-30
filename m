Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654619;
	b=4RmKGbml3CgLKqnakzKpeRhk4dAiOtnOSbgF1V97ze08/E00MN3Akm/2yDjBxobyqySV
	 WWCIwSDhMyfOCBc2BRryp2lXEfa2ParLwqSKLvL51TL/du0J1VqScHMFs9iEiHud+FcrY
	 n2txsccLoJb9bN/OCe/3pAZ4VSHNwYWJOWfPyC9x5Hy3B0tAaCRfjt6Z5UkpQwPNPs1WN
	 kucSkEl7Yhi7CePDfGr8lEnaAk48DbQEEW/mr8gdUXfH/1LFBY7kstVDczEOnCrpWvjK/
	 ghCTc6H+qqwRG3EssKF0eXVkRLoWY8EhUbcPTwdpNoSsXDSwntq5s4Oxc/njUYfMOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654619;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ydw5WAopqjEdwyiYKg8wj/4rkZmzhOTqWarnpwsDbWM=;
	b=1MKZmQ24kDrXuo8W7NAHpUGRghpJAiQy/EIMJSusoFAG/k/TM3mTVfW48nco4Dff85LN
	 s7ae/wrVEN8c2nx6SCBVpdwQPxxFbLvYBI9oWUhnP5KIofxfFjpqcED3bErQvoXgiIAlH
	 qjedLXrRVWqeKTtZSQS6fHHpKpGXbKMl9hRy7JIW/S2eSlP3QHxrMd2jxTIFztt4xuX5P
	 2Q20NEYFW1nqP+PF9PSvitFj5R5ahFZShO3NleQfHFwgtJQpYK/X/6/SqOOwnDfhplgFa
	 IUDMUYabKHebHuyAKIHJqTOh+caCGnXdS5ZS1GL94mkwf5XCPtIDbaxaP7yrhcf+Hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=akWxy4Jp;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=EtNubzX6;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F7F606A31F;
	Wed, 30 Dec 2026 18:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=akWxy4Jp;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=EtNubzX6
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654610; bh=ydw5WAopqjEdwyiYKg8wj/4
	rkZmzhOTqWarnpwsDbWM=; b=akWxy4Jp7VQECZjJ49PC1a9aXQiA/V8pnQT/wsp7qnQMZkqn8W
	lPDQ2zdP6ePpipI6hFUkUX/FCpZiqlv26zBA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654610; bh=ydw5WAopqjEdwyiYKg8wj/4
	rkZmzhOTqWarnpwsDbWM=; b=EtNubzX61+ns1NATkRNNVPxAiuLBKX8R3HgRAIgrzIRwLZ3Bup
	o18atCv+tkrbKL72uf8U+WrWbB4V69MVFCWkVnvSEbXRzFN7rQd8pAodgUF/BQr0/dzQmUw5Vlq
	ChS0U9fLMii5B4tenJU7gp4zrUGOZ2Y0JAoylb1JuuEc3CSL2fI0/KzptVnrXOdgdY4+Kt34xRF
	UzGANLcaelG/4CLEq1oBsfr6ATRFTzIjVH3ntBo0Er7clUwFb7HHwORsh0NpXxRBqVL/90pWOi9
	9nFaPY4QIY8liOguzD4/wTSZdJhgjTAWaWQ/rEPNDXZGMGNM6XmOc9gBoYO06T8MtBQ==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 6/7] regulator: bd9576: Fix double put of the VOUT1 enable GPIO
Date: Thu, 31 Dec 2026 03:16:10 +0900
Message-ID: <20261230181612.669-7-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230181612.669-1-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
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

The driver gets the VOUT1 enable GPIO with devm_fwnode_gpiod_get() and
hands it to the regulator core in config.ena_gpiod. The core takes over
the descriptor and puts it when the regulator is unregistered, and
devres then puts it a second time. Each unbind drops one reference too
many on the GPIO device.

With the GPIO on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in __device_links_no_driver+0x182/0x279

Get the GPIO without devm instead. If probe fails before the regulators
are registered, the descriptor is put when probe returns. From the call
of devm_regulator_register() for VOUT1 on, the regulator core puts it,
also when the registration fails. The GPIO is requested at the same
point of probe as before.

Reproduced and tested on User Mode Linux with an emulated BD9576, not on
hardware.

Fixes: b014e9fae7e7 ("regulator: Support ROHM BD9576MUF and BD9573MUF")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---

Notes:
    Changes in v2:
    - Do not add a caller of devm_gpiod_unhinge(), which is deprecated. Get
      the GPIO without devm and hold it with __free(gpiod_put) until it is
      handed to the regulator core.
    - Also tested: registration of VOUT1 failing. The error returns between
      getting the GPIO and registering VOUT1 cannot be reached from a
      devicetree and were not run.

 drivers/regulator/bd9576-regulator.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/regulator/bd9576-regulator.c b/drivers/regulator/bd9576-regulator.c
index fcdaaa56e..3e39706d3 100644
--- a/drivers/regulator/bd9576-regulator.c
+++ b/drivers/regulator/bd9576-regulator.c
@@ -2,6 +2,7 @@
 // Copyright (C) 2020 ROHM Semiconductors
 // ROHM BD9576MUF/BD9573MUF regulator driver
 
+#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
@@ -902,6 +903,7 @@ static int bd957x_probe(struct platform_device *pdev)
 	struct regmap *regmap;
 	struct bd957x_data *ic_data;
 	struct regulator_config config = { 0 };
+	struct gpio_desc *en __free(gpiod_put) = NULL;
 	/* All regulators are related to UVD and thermal IRQs... */
 	struct regulator_dev *rdevs[BD9576_NUM_REGULATORS];
 	/* ...But VoutS1 is not flagged by OVD IRQ */
@@ -943,16 +945,17 @@ static int bd957x_probe(struct platform_device *pdev)
 	vout_mode = device_property_read_bool(pdev->dev.parent,
 					      "rohm,vout1-en-low");
 	if (vout_mode) {
-		struct gpio_desc *en;
-
 		dev_dbg(&pdev->dev, "GPIO controlled mode\n");
 
 		/* VOUT1 enable state judged by VOUT1_EN pin */
-		/* See if we have GPIO defined */
-		en = devm_fwnode_gpiod_get(&pdev->dev,
-					   dev_fwnode(pdev->dev.parent),
-					   "rohm,vout1-en", GPIOD_OUT_LOW,
-					   "vout1-en");
+		/*
+		 * See if we have GPIO defined. Not devm: the regulator core
+		 * takes over the descriptor when VOUT1 is registered. Until
+		 * then it is put when probe returns.
+		 */
+		en = fwnode_gpiod_get_index(dev_fwnode(pdev->dev.parent),
+					    "rohm,vout1-en", 0, GPIOD_OUT_LOW,
+					    "vout1-en");
 
 		/* VOUT1_OPS gpio ctrl */
 		/*
@@ -970,9 +973,7 @@ static int bd957x_probe(struct platform_device *pdev)
 		 * vout1-en-gpios is not is likely to be a misconfiguration.
 		 * So let's just err out for now.
 		 */
-		if (!IS_ERR(en))
-			config.ena_gpiod = en;
-		else
+		if (IS_ERR(en))
 			return dev_err_probe(&pdev->dev, PTR_ERR(en),
 					"Failed to get VOUT1 control GPIO\n");
 	}
@@ -1028,6 +1029,9 @@ static int bd957x_probe(struct platform_device *pdev)
 	config.regmap = regmap;
 	config.driver_data = ic_data;
 
+	/* From here the regulator core puts the GPIO, also on failure. */
+	config.ena_gpiod = no_free_ptr(en);
+
 	for (i = 0; i < num_reg_data; i++) {
 
 		struct bd957x_regulator_data *r = &ic_data->regulator_data[i];
-- 
2.43.0

