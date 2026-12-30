Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654604;
	b=cN2uVguZryX2xl6ykF91Gtcdi8zJrbD4ukwBxcQ2QxHDeetj/4SMnFw6oRGIE522OhmT
	 oBorwpwA2mtzl22wfDHE81FER6GnWAawff5CwGC1n4fF/t1NvcNqW6W7JYTv8FUsHonmZ
	 QctU4YFhTG8Ys9xqcsThn2Q/y3PrREQWmkPJHLXijDbj95z4Zcpp99Pil9Df7h+X9w7AF
	 Hum3BSDFONdDQrggcFoo7vKNy87ktxMRiNiwQSNsDO65DPOcAUYvznqUj7aL+ppwmXEbJ
	 dgzVp385IFVLb0UsWp0pIZ7P0Us4w2U29NDHJQVwEf69uz6nXUJhbaLQzn1jdrr5Brw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654604;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mStJHbVprn5DEpLuG16vHYS+nFWJ0HV8cNO4x40f/7Q=;
	b=ruJ/oyV74B+bphoxXu/VUqXg1iIa9zjCHP0uHee72wfpsP0y4cCG1WoRoxvrqXFscUeK
	 LHuzJoBSgMGxJ/EE8U/gL9xz4IdsjCn75kZxr8JpWEpwFERURoiL+jeqnknkwFbKGX9Jc
	 xq0lziGMhUFjxP5FETe//MKCNhjW5gpAcZ+fhPabXPCW/gN/YkuBA0/nzjm9JtG8e5wqU
	 4IgpAXW3e1GBl67nmI/k21GsuORAw5F7mmVimyfXqKD3yxotHGIUOsa/FCNDWgwCbWiS/
	 QqPwtBRACpbam+FB3+u1RvdH7MriOS2tSwHjOWFkoF50do48jMC9h5LwkKwhVJ2rd1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=F37+P5Z0;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=kRUWE8Bb;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB32606A68C;
	Wed, 30 Dec 2026 18:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB32606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=F37+P5Z0;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=kRUWE8Bb
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654595; bh=mStJHbVprn5DEpLuG16vHYS
	+nFWJ0HV8cNO4x40f/7Q=; b=F37+P5Z0Db6aY3RLOIftwmni+ozUbbR3Pl0XF5pFhJO6GmkizM
	kANlQsczCvYdrnr+j4raMYWNs3MkWEPo5uDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654595; bh=mStJHbVprn5DEpLuG16vHYS
	+nFWJ0HV8cNO4x40f/7Q=; b=kRUWE8BbTKnwLwZQN+rop2oH/nXoeatxh1Io+cPE1PGziFx5va
	F4EaW1yjK9TDY+ZK71vww5j2VY3pmuw9gMxSB59AK1UIoZIDF5+fIFpa570Z0qaLm0xU0w+LR+f
	hf6lt03dh01ILbdoYf8v4b+IFoEOrKIuPBC/VzWDj6xaexwTTMy1ddRGNBMKDW8bfWT4ma2smDG
	mpoJbNXYJhWqicNjzzWaBmhEmomEK5O13bbtYehGbaoINx8smu21IyvACXmPtYc84/s14nlFYhj
	11OpaPzVYGq4c+w6NCFZKyM4o0i35WQyuFcRZA3stpyV5Nds+gJd3Fru6TPF6aonWGQ==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 2/7] regulator: adp5055: Use constant regulator descriptors
Date: Thu, 31 Dec 2026 03:16:06 +0900
Message-ID: <20261230181612.669-3-raum.jeong@ucgroup.io>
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

adp5055_probe() writes the enable delay table of each output into
adp5055_regulators[], a static array that all ADP5055 devices share,
and registers the outputs with pointers into it. The regulator core
keeps these pointers, so the probe of a second device changes the
descriptors that the first one is using.

This has done no harm so far, because the table is always the same:
adi,tset-us is read after the outputs are registered, so every probe
writes the 2.6 ms table. Once the property is read in time, two devices
with different adi,tset-us values would get each other's table.

Make two constant sets of descriptors, one for each value of
adi,tset-us, and pick one in probe.

No functional change.

Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---

Notes:
    New in v2. The review of v1 pointed out that the next patch makes the
    write to the shared array harmful.

 drivers/regulator/adp5055-regulator.c | 41 ++++++++++++++++-----------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/adp5055-regulator.c
index 2f3036255..d4deb35c3 100644
--- a/drivers/regulator/adp5055-regulator.c
+++ b/drivers/regulator/adp5055-regulator.c
@@ -314,7 +314,7 @@ static const struct regulator_ops adp5055_ops = {
 	.set_ramp_delay = regulator_set_ramp_delay_regmap,
 };
 
-#define ADP5055_REG_(_name, _id, _ch, _ops) \
+#define ADP5055_REG_(_name, _id, _ch, _ops, _delays) \
 	[_id] = { \
 		.name = _name, \
 		.of_match = of_match_ptr(_name), \
@@ -333,29 +333,38 @@ static const struct regulator_ops adp5055_ops = {
 		.active_discharge_reg = ADP5055_CTRL_MODE2, \
 		.ramp_reg = ADP5055_DLY##_ch, \
 		.ramp_mask = ADP5055_MASK_EN_DLY, \
-		.n_ramp_values = ARRAY_SIZE(adp5055_enable_delay_vals_2_6), \
+		.ramp_delay_table = _delays, \
+		.n_ramp_values = ARRAY_SIZE(_delays), \
 		.type = REGULATOR_VOLTAGE, \
 		.owner = THIS_MODULE, \
 	}
 
-#define ADP5055_REG(_name, _id, _ch) \
-	ADP5055_REG_(_name, _id, _ch, &adp5055_ops)
+#define ADP5055_REG(_name, _id, _ch, _delays) \
+	ADP5055_REG_(_name, _id, _ch, &adp5055_ops, _delays)
 
-static struct regulator_desc adp5055_regulators[] = {
-	ADP5055_REG("buck0", 0, 0),
-	ADP5055_REG("buck1", 1, 1),
-	ADP5055_REG("buck2", 2, 2),
+/* One set of descriptors for each value of adi,tset-us. */
+static const struct regulator_desc adp5055_regulators_2_6[] = {
+	ADP5055_REG("buck0", 0, 0, adp5055_enable_delay_vals_2_6),
+	ADP5055_REG("buck1", 1, 1, adp5055_enable_delay_vals_2_6),
+	ADP5055_REG("buck2", 2, 2, adp5055_enable_delay_vals_2_6),
+};
+
+static const struct regulator_desc adp5055_regulators_20_8[] = {
+	ADP5055_REG("buck0", 0, 0, adp5055_enable_delay_vals_20_8),
+	ADP5055_REG("buck1", 1, 1, adp5055_enable_delay_vals_20_8),
+	ADP5055_REG("buck2", 2, 2, adp5055_enable_delay_vals_20_8),
 };
 
 static int adp5055_probe(struct i2c_client *client)
 {
 	struct regulator_init_data *init_data;
+	const struct regulator_desc *descs;
 	struct device *dev = &client->dev;
 	struct adp5055 *adp5055;
 	int i, ret;
 
 	init_data = of_get_regulator_init_data(dev, client->dev.of_node,
-					       &adp5055_regulators[0]);
+					       &adp5055_regulators_2_6[0]);
 	if (!init_data)
 		return -EINVAL;
 
@@ -370,18 +379,16 @@ static int adp5055_probe(struct i2c_client *client)
 	if (IS_ERR(adp5055->regmap))
 		return dev_err_probe(dev, PTR_ERR(adp5055->regmap), "Failed to allocate reg map");
 
+	if (adp5055->tset == 2600)
+		descs = adp5055_regulators_2_6;
+	else
+		descs = adp5055_regulators_20_8;
+
 	for (i = 0; i < ADP5055_NUM_CH; i++) {
-		const struct regulator_desc *desc;
+		const struct regulator_desc *desc = &descs[i];
 		struct regulator_config config = { };
 		struct regulator_dev *rdev;
 
-		if (adp5055->tset == 2600)
-			adp5055_regulators[i].ramp_delay_table = adp5055_enable_delay_vals_2_6;
-		else
-			adp5055_regulators[i].ramp_delay_table = adp5055_enable_delay_vals_20_8;
-
-		desc = &adp5055_regulators[i];
-
 		config.dev = dev;
 		config.driver_data = adp5055;
 		config.regmap = adp5055->regmap;
-- 
2.43.0

