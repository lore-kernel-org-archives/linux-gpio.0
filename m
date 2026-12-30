Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633235;
	b=mDBDKU0GoDukzCP1WO01OeQhmdvdyFCZGpO0mVogpBb+iJNxIL7eugtJdrTOYbKPJRmH
	 rnYoDFNFGpO7NLgaWOlm0hu/SrROl7U5mg5uj71PsGAVOy1pufqmtoBpc/QvHrCsDKupc
	 i6KirEASekMynYn/zNGkM+bKe57RBRrxDm0pmgCV95LOqyKPTQ25aD0okoFd4+SI6XxXJ
	 d3EAyBSHZfSwV9n7L0MxGSw+1o90NKqsj/qUrb/E66fA00WXKOX50iQ3J+i8SnGVYjPXm
	 5jNfviiKn5YumPf8eZ4V/unRngJV8RLvhs+k5L9uKQj0XIucmg1T4tYLdH9rmZV+QWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633235;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uUZjuu+44Yo0uR/aqcITWwLxOBTRI2WmaOK8C35hX/g=;
	b=1dioiWFemUA1xvO8HCVuSGZBqPvo6wz/D2y+QJOyueBZm6G5j7I4RwCAphdLAz3Cx5Si
	 zF5Mg536UzJwxVeaOiC9MjeIXOzXhyz9xyyCjYLEWKS6I13mLeY6iyM6lObamTy/kof5X
	 Og2h15Gy+pJGgV/hZKxxt40XPNvPFuGArRFd3mFkZfB16NqYAMN0eIGlm/oZQzCyhHZBi
	 MXvAtPtypK6WMdCWyP7hQneBUdkl5e4d8w9lgeeTHBH4CB64UgDZYuKrebckQzSUy5tmI
	 drVfPFtuHoHwFJFoPBOQT9wnZnrdy3YOZucurQOJ/PBYP96maUcQ1v8XU9zHesk4ozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=k5HtKkdd;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=tS9K+lI6;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430A2606A31F;
	Wed, 30 Dec 2026 12:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=k5HtKkdd;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=tS9K+lI6
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798633213; bh=uUZjuu+44Yo0uR/aqcITWwL
	xOBTRI2WmaOK8C35hX/g=; b=k5HtKkddsb3S9p6iRba+NTlNRbT7EJD5zb+oHCZZYgXBdScI4x
	tFHB8ekjsWKhggWUoaUNMPZjIKM+NcUXSAAQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798633213; bh=uUZjuu+44Yo0uR/aqcITWwL
	xOBTRI2WmaOK8C35hX/g=; b=tS9K+lI6VhW7bL3UXyxUic8qfM0kUJoBbsKIm/SUW8N6Quh3U5
	2o45n6R7GgLy9Yp2glSpCF54j8zuMcc+YCRzjEiAymYakxAcZtYAEK6TkwRvg8aJdhxAApBWzzc
	xwTU9SUJCddAq/olHjqoU5YLoqSill86M9zHBzZBsCnbmoW0HdtOLMXdJmWuY81hG/xsoLCLpWz
	+Tz1tYX9l1nbesN89Aa49Ftdqj2ylfMrCgdZWKU4RmHTaKmnhmE5VEhmYqh6w9ssZuniQUgh6tv
	aRmEMdwH4rm6g+zyi45ojfwVq7+DdLvKfThaRUJiJ6ArQUpfcIaTzvr8bUulzxQp1eg==;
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
Date: Wed, 30 Dec 2026 21:19:49 +0900
Message-ID: <20261230121954.968-2-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230121954.968-1-raum.jeong@ucgroup.io>
References: <20261230121954.968-1-raum.jeong@ucgroup.io>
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

