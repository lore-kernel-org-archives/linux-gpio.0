Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654608;
	b=rc8URBYKtZ0SFQ+BfDJW8e2NFKo0IT4C38R3zXyOA8ya0v+L7dqLMu85IpTSkZykxXlX
	 rerLwhGvc9OSlAoSYoNyxAJ6rzfkzsaDfrIG6noY4XXKj8/0hkm/IY7N2EbWrB3FyBzPe
	 7+av8xlfQws5wO/F7EYZ+EISiJ2ZQPGAeBGj4+Evvtn4YvJ5t/Fdl/2qmOLSimAT3Bk6B
	 4rEo1rHIrzd4Mbcc5P7usl0Ni9o/JIV5dAY4EKcNxJcKSygAUGUvkvJa43GXaDmCHaIQU
	 e5j+JyCRz13RmYwdWaDCkUNVDqD1f0KAn4PaKeh4+EwRxaAz7NqkqaXE4LFeMwN943A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654608;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HAXJKxs5j7xqHY3F4aFtPlOpHVvUTq/zDpqb3gIKzRA=;
	b=uf/z2rDIrzVpxE9K8CMQKdhmacfRp3bgpUYo6acLQp1mUPSX/3xLzM3NSDEx0HGvhdTH
	 FDCbmkT2J4hs8iSf3vBwZRGhAYjdIm2zJPFkXn3ZE5FFtnXh1gwJ61upH3nmOWwUK+rvI
	 dTo7DDR7ydnOmRWXIeJrszCOXlkEminxgaNNLjtccfQMwvZwxF+VZsQDIB0mU++QDIimA
	 rCDv6+3JNkfFg/DyGyqb0GYDNIc9lJC+hnVv+dDyae6iA6kUOmONCNolxnILg4jAWKPN7
	 mvx3aTgatb745MEtEAMWuLXDzieLSJNzW+Zr49ZeuQNoRjs8cMADbnpE9j3pA5xzVxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=BVgnUH0V;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b="BH/HPy74";
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD778606A31F;
	Wed, 30 Dec 2026 18:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD778606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=BVgnUH0V;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=BH/HPy74
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654606; bh=HAXJKxs5j7xqHY3F4aFtPlO
	pHVvUTq/zDpqb3gIKzRA=; b=BVgnUH0VkauBvl92B9PG/cCEQlEGg4Wgig9LOZzwIcgAU355rU
	KCopXwGQfOkPu/NReL8a8pr5P+osbkPoN6DQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654606; bh=HAXJKxs5j7xqHY3F4aFtPlO
	pHVvUTq/zDpqb3gIKzRA=; b=BH/HPy74ILiYRNOgat7PYcfl7rZa4XOblAYWWI6Or6iSwXNMAx
	YZ7yE+Wk0wzleyOwOF/srBCzmiCvfvWpGBgU1Tbvk9ZeEVo3wIF5Yg2zgaQi7o3cFwOAPDzGlwT
	fq0TlVHVmxdlCQLFAqTNln6lamyqqmsnsHDvYraS/pvEIMJMzJMyVXUrI1ThEEJ8UFB4UHSEK4X
	IYPdz9QcUHWDweKNmGlIHhvhxKz/0mBRGtzLmjc6tZx6YF7af3Bhx9k4NpWHqgp4sFHaHtOubE0
	fiaTbYleGdkMn04k+DWdhsnNrbJ244FCumn4K81rGzEG8Db5iTSwG6T0o84ZIOXKjiA==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 5/7] regulator: tps65185: Fix double put of the vcom-ctrl GPIO
Date: Thu, 31 Dec 2026 03:16:09 +0900
Message-ID: <20261230181612.669-6-raum.jeong@ucgroup.io>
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

The driver gets the vcom-ctrl GPIO with devm_gpiod_get_optional() and
hands it to the regulator core in config.ena_gpiod. The core takes over
the descriptor and puts it when the regulator is unregistered, and
devres then puts it a second time. Each unbind drops one reference too
many on the GPIO device.

With the GPIO on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in __device_links_no_driver+0x182/0x279

Get the GPIO without devm instead. If probe fails before the VCOM
regulator is registered, the descriptor is put when probe returns. From
the call of devm_regulator_register() on, the regulator core puts it,
also when the registration fails. The GPIO is requested at the same
point of probe as before.

Reproduced and tested on User Mode Linux with an emulated TPS65185, not
on hardware.

Fixes: b0fc1e770194 ("regulator: Add TPS65185 driver")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---

Notes:
    Changes in v2:
    - Do not add a caller of devm_gpiod_unhinge(), which is deprecated. Get
      the GPIO without devm and hold it with __free(gpiod_put) until it is
      handed to the regulator core.
    - Drop the vcom_ctrl_gpio member, it was only used in probe.
    - Also tested: probe failing before VCOM is registered, registration of
      VCOM failing, and no vcom-ctrl-gpios.

 drivers/regulator/tps65185.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/regulator/tps65185.c b/drivers/regulator/tps65185.c
index 33728e764..103d44736 100644
--- a/drivers/regulator/tps65185.c
+++ b/drivers/regulator/tps65185.c
@@ -45,7 +45,6 @@ struct tps65185_data {
 	struct regmap *regmap;
 	struct gpio_desc *pgood_gpio;
 	struct gpio_desc *pwrup_gpio;
-	struct gpio_desc *vcom_ctrl_gpio;
 	struct gpio_desc *wakeup_gpio;
 	struct completion pgood_completion;
 	int pgood_irq;
@@ -365,10 +364,15 @@ static int tps65185_probe(struct i2c_client *client)
 				     PTR_ERR(data->wakeup_gpio),
 				     "failed to get wakeup gpio\n");
 
-	data->vcom_ctrl_gpio = devm_gpiod_get_optional(&client->dev, "vcom-ctrl", GPIOD_OUT_LOW);
-	if (IS_ERR(data->vcom_ctrl_gpio))
-		return dev_err_probe(&client->dev,
-				     PTR_ERR(data->vcom_ctrl_gpio),
+	/*
+	 * Not devm: the regulator core takes over the descriptor when the
+	 * VCOM regulator is registered. Until then it is put when probe
+	 * returns.
+	 */
+	struct gpio_desc *vcom_ctrl_gpio __free(gpiod_put) =
+		gpiod_get_optional(&client->dev, "vcom-ctrl", GPIOD_OUT_LOW);
+	if (IS_ERR(vcom_ctrl_gpio))
+		return dev_err_probe(&client->dev, PTR_ERR(vcom_ctrl_gpio),
 				     "failed to get vcm ctrl gpio\n");
 
 	ret = devm_regulator_get_enable(&client->dev, "vin");
@@ -421,7 +425,8 @@ static int tps65185_probe(struct i2c_client *client)
 					     regulators[i].name);
 	}
 
-	config.ena_gpiod = data->vcom_ctrl_gpio;
+	/* From here the regulator core puts the GPIO, also on failure. */
+	config.ena_gpiod = no_free_ptr(vcom_ctrl_gpio);
 	rdev = devm_regulator_register(&client->dev, &vcom_regulator_desc, &config);
 	if (IS_ERR(rdev))
 		return dev_err_probe(&client->dev, PTR_ERR(rdev),
-- 
2.43.0

