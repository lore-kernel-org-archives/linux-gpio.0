Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654622;
	b=fJyCfBwdONAMy9t/IYCHybvpIF3wLWxE3IrMAXdaQ6g740wwuXl8dr2+EWgziEhhA9S0
	 6NlJlGRc/9l83RT8RUbxLOFemWzejyrO1OBmOc0PC8/NQJd5YSOZI2W2/tBWWtE72IoeL
	 zzK05MnSeH/3mEBYtBqjkt5jnRIIJGOxtl+WCBlvrJis2Qsr/iXuNpi7OQ2R1HMJADkJJ
	 XgVHvO/vnM4CpZ75CT9IvV5P3H3D8GGhJmgte9K6kE1rnwmn1mRE8XZI8P6WFmFrkfG+p
	 ooLmrBBpAxkRG0k4yp3SU6T4BQ8pTqxGlYW9/27Kbgd3z8vDe9aL6gEmdS9l8AM7UFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654622;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=giloIw2tHAfMx1BtpMTwN7bHh5Q48QnB7Bt9vz1rUOQ=;
	b=rL+GBYeigQ+p80687ExUGj2Sf6sD+hG/IqXxZk48YhJ+PAWNsdXzaN6TbmnkYWowWTli
	 8tv8s02FVRxjwt3ghaSLV4JSkEuZhZ9DIVOK9rBkFZx3jn7adBIdwPavyEVNqDJfTtjNN
	 UMYST4F6UZB1CoZyR0Zl4/r5bzUp/87nEKpBk7HuCHU3Dqd0uVVK39CISgVARPM7H6t4S
	 5mIjk81RLfLtT1/FdN4O5c3REw/VpMLUQjo+hQs86Ef1txVQudZD67TWwo0DIADJC1WIl
	 OyWy2j+d4GoCCw+CRduWkPUDOR3yQz2LdjBqEEQ1dt5sV9w8U5b/YVC7Mc7ONqwEwXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=wJtnnAdV;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=T7hI++tD;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F11606A31F;
	Wed, 30 Dec 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=wJtnnAdV;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=T7hI++tD
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654612; bh=giloIw2tHAfMx1BtpMTwN7b
	Hh5Q48QnB7Bt9vz1rUOQ=; b=wJtnnAdVTTVOsDukTIbG8+xPD4rWmZwugw2LAFmycbpVkw5alh
	ax2BK8IvcHpEJZwqJxYHvn87gDgsJY4bDdCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654612; bh=giloIw2tHAfMx1BtpMTwN7b
	Hh5Q48QnB7Bt9vz1rUOQ=; b=T7hI++tDACLkpMQ4rjpAecT7pl7kXch0+ZDeGBNdfA/gPcmm5I
	UlOw6uZtsNbswrLfVQwerwMDjhPUVsVQmI+yaMls1Y1s8Vgp4TEk/ZFuHI16wRpVdbb628Kc2cV
	Et96n+R9Rl8mYxbHzQPowbnpai6tKIeLpakH6pbahFtmu26K/GzzvkMZPV8Fhkm55J+HaaPeooW
	4UHz05kvVu8XPuLMd9UG/kOcdUvKZkRJbi29BjB9AtMcSUUFXRsHhYASaa5oBpFbDNWDYYNGMLt
	WKBAyrOomszH8jDpwGNT1Y3areZdhR/J2eFkDjxiW3eLp2YhjWaHBcl3PPr/gmSQIZQ==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 7/7] regulator: bd71815: Fix double put of the LDO4 enable GPIO
Date: Thu, 31 Dec 2026 03:16:11 +0900
Message-ID: <20261230181612.669-8-raum.jeong@ucgroup.io>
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

The driver gets the LDO4 enable GPIO with
devm_fwnode_gpiod_get_optional() and hands it to the regulator core in
config.ena_gpiod. The core takes over the descriptor and puts it when
the regulator is unregistered, and devres then puts it a second time.
Each unbind drops one reference too many on the GPIO device.

With the GPIO on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in gpio_device_get_desc+0x4a/0xb5

Get the GPIO without devm instead. If probe fails before LDO4 is
registered, the descriptor is put when probe returns. From the call of
devm_regulator_register() for LDO4 on, the regulator core puts it, also
when the registration fails. The GPIO is requested at the same point of
probe as before.

Reproduced and tested on User Mode Linux with an emulated BD71815, not
on hardware.

Fixes: 1aad39001e85 ("regulator: Support ROHM BD71815 regulators")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---

Notes:
    Changes in v2:
    - Do not add a caller of devm_gpiod_unhinge(), which is deprecated. Get
      the GPIO without devm and hold it with __free(gpiod_put) until it is
      handed to the regulator core.
    - Also tested: probe failing before LDO4 is registered, registration of
      LDO4 failing, and no rohm,vsel-gpios.

 drivers/regulator/bd71815-regulator.c | 32 ++++++++++++++++++---------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/drivers/regulator/bd71815-regulator.c b/drivers/regulator/bd71815-regulator.c
index 4c2b20d1b..24f10123c 100644
--- a/drivers/regulator/bd71815-regulator.c
+++ b/drivers/regulator/bd71815-regulator.c
@@ -8,6 +8,7 @@
 // Partially rewritten at 2021 by
 // Matti Vaittinen <matti.vaitinen@fi.rohmeurope.com>
 
+#include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
@@ -562,7 +563,6 @@ static int bd7181x_probe(struct platform_device *pdev)
 {
 	struct regulator_config config = {};
 	int i, ret;
-	struct gpio_desc *ldo4_en;
 	struct regmap *regmap;
 
 	regmap = dev_get_regmap(pdev->dev.parent, NULL);
@@ -571,12 +571,19 @@ static int bd7181x_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	ldo4_en = devm_fwnode_gpiod_get_optional(&pdev->dev,
-						 dev_fwnode(pdev->dev.parent),
-						 "rohm,vsel", GPIOD_ASIS,
-						 "ldo4-en");
-	if (IS_ERR(ldo4_en))
-		return PTR_ERR(ldo4_en);
+	/*
+	 * Not devm: the regulator core takes over the descriptor when LDO4
+	 * is registered. Until then it is put when probe returns.
+	 */
+	struct gpio_desc *ldo4_en __free(gpiod_put) =
+		fwnode_gpiod_get_index(dev_fwnode(pdev->dev.parent),
+				       "rohm,vsel", 0, GPIOD_ASIS, "ldo4-en");
+	if (IS_ERR(ldo4_en)) {
+		if (PTR_ERR(ldo4_en) != -ENOENT)
+			return PTR_ERR(ldo4_en);
+		/* The GPIO is optional. */
+		ldo4_en = NULL;
+	}
 
 	/* Disable to go to ship-mode */
 	ret = regmap_update_bits(regmap, BD71815_REG_PWRCTRL, RESTARTEN, 0);
@@ -592,10 +599,15 @@ static int bd7181x_probe(struct platform_device *pdev)
 
 		desc = &bd71815_regulators[i].desc;
 
-		if (i == BD71815_LDO4)
-			config.ena_gpiod = ldo4_en;
-		else
+		if (i == BD71815_LDO4) {
+			/*
+			 * From here the regulator core puts the GPIO, also
+			 * on failure.
+			 */
+			config.ena_gpiod = no_free_ptr(ldo4_en);
+		} else {
 			config.ena_gpiod = NULL;
+		}
 
 		rdev = devm_regulator_register(&pdev->dev, desc, &config);
 		if (IS_ERR(rdev))
-- 
2.43.0

