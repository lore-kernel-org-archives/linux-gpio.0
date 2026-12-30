Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645136;
	b=oggFgiwded3ea9SCLmbpa/8XXswx2ctOk/SfCWZ+Yc0d1R2NlRV+hPoqQ6gfqu5C8dhc
	 6dW1G8oTd1RaSjo+5n/umUU0JGyPbO17Ru3KQTqxJTQXxLph380U5iBIxHXUSsCyx4iFV
	 dqaQD3fpx9KsjIYtbkktjI2Ihv3CHP8s4GWcpavIgT2qPXE9ZAwtTleIqJulfk7ImaJBF
	 Yg+S1FP6pJ6NbKOdRRVZCBK7EWBMjsPxWbyScHUI/sT6bQGYex0MG1N5AZCTDoNBIyfoH
	 LSpUarGvBhybktMack2yPN+KczkHCA3kxVuvYDtgotNRg6fRH1EAuPgzq6nsLYsD+YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645136;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uUZjuu+44Yo0uR/aqcITWwLxOBTRI2WmaOK8C35hX/g=;
	b=3aTkPtYWVBAdSmJKWZqxAAHc43krwoTDIVCNva2ZbuJNRewyVMiV+c0ORynMoAqPQ8sM
	 l8UK3fHpBYAArilfK1AnZNe+wAlcxrvREmRUmb9InGxuegb5Dq1izMGNAAezRLPHdFYEu
	 VsDsy3If2zBZKtw7V+5/aqtvS5tEeJf3C8s0moGUCUUKt3wrxpgyBpoR8LKLUDB7dpX2M
	 cy8K74GN1z3X+wyXbWbuR8drCaMO40/UKCpER1bkz4IDO4qzqPiktRTDMkzEO4lY1pUB4
	 mNMrhncSBYFSSE/JvNFkvmlx10f3G4qNFOoJEoilsFG4VjHO/7tNyWruqzjGQQf7JwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=TIWibJJT;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=Ybjkdxut;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD62C606A688;
	Wed, 30 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD62C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=TIWibJJT;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=Ybjkdxut
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645125; bh=uUZjuu+44Yo0uR/aqcITWwL
	xOBTRI2WmaOK8C35hX/g=; b=TIWibJJTQ2uRpCQuUzhSR/LUcCXM8ixwbBZXVHe68xtMk9omEb
	dGj8zPAfhuohuiCtu+/9zZpNWt9qBgNxScBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645125; bh=uUZjuu+44Yo0uR/aqcITWwL
	xOBTRI2WmaOK8C35hX/g=; b=YbjkdxutdO03kbvBKQzCITWMDzCFAFlHPOluz599n9BUzKViVu
	oibeqco/0Hr8IRvA+dyG+kjDcZ2fyTGlB4ped2FWww1cTJWQb19W6ROieaFiX2BSJPOtTZbtw05
	XdaruIA3UnP4oubeG3vyLSmb3MPm5JY9TPbmg/aUTG0YsKgA2ikResuolaiZDtP4SbMnIK4ZwaU
	K0guz57S+J7MDA4y3HPjRnTxcVOjGBS60nG96qkBEeFTDMUtaBUA2pKZIBgh/0d55w6jHwG/GNY
	CqOUYvBz3ol7LtHzHG4FgHGlyaoV+NiLShl7bifrJ4yCPlGWTtDC55DwoAi4Nok74Xw==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/6] regulator: adp5055: Fix double put of the enable GPIOs
Date: Thu, 31 Dec 2026 00:38:13 +0900
Message-ID: <20261230153818.1779-2-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230153818.1779-1-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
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

adp5055_of_parse_cb() gets the enable GPIO of an output with
devm_fwnode_gpiod_get() and hands it to the regulator core in
config->ena_gpiod. The core takes over the descriptor and puts it when
the output is unregistered, and devres then puts it a second time. Each
unbind drops one reference too many on the GPIO device for every output
that has enable-gpios.

With the GPIOs on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in gpiod_free_commit+0xa6/0x2c0
  refcount_t: underflow; use-after-free.

Get the GPIO without devm, as the other drivers that set ena_gpiod from
their of_parse_cb do.

Reproduced and tested on User Mode Linux with an emulated ADP5055, not
on hardware.

Fixes: 147b2a96f24e ("regulator: adp5055: Add driver for adp5055")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 drivers/regulator/adp5055-regulator.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/adp5055-regulator.c
index cb7314d57..2f3036255 100644
--- a/drivers/regulator/adp5055-regulator.c
+++ b/drivers/regulator/adp5055-regulator.c
@@ -205,9 +205,14 @@ static int adp5055_of_parse_cb(struct device_node *np,
 	id = desc->id;
 
 	if (of_property_read_bool(np, "enable-gpios")) {
-		adp5055->en_gpiod[id] = devm_fwnode_gpiod_get(config->dev,
-						of_fwnode_handle(np), "enable",
-						GPIOD_OUT_LOW, "enable");
+		/*
+		 * Do not use devm_* here: the regulator core takes over the
+		 * lifecycle management of the GPIO descriptor.
+		 */
+		adp5055->en_gpiod[id] = fwnode_gpiod_get_index(of_fwnode_handle(np),
+							       "enable", 0,
+							       GPIOD_OUT_LOW,
+							       "enable");
 		if (IS_ERR(adp5055->en_gpiod[id]))
 			return dev_err_probe(config->dev, PTR_ERR(adp5055->en_gpiod[id]),
 					"Failed to get enable GPIO\n");
-- 
2.43.0

