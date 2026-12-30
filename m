Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645137;
	b=T5OfV6qawY/YjwIMWsXWvPgVqU8VYDISud6wQWogT2o+OwNjEqkenQoaJ7d5h9gHo/N/
	 ry8SDGKrOVyotOveGNASgfF96lsLj0JqMkmwcryICNthIQr9fgPir2Gr7AtGZWOsbVOiq
	 +EOXyg+dDonyP7KTnJ9+9mcIEIsDATZel9zgpxA1gmHOPL2xI8xPPII6l1yBsHtYFwcmh
	 JQeVxzlZTG6RL4hfpXFAMeChSA0NjqrFEkYwNTBnzHfj3WG2IyDvTd/RwZglHP//haGu1
	 ZVLQYza5KcI/dDgJ1/sjYZOT9mBsGgPw0Fu92y42a05cGUNkTktZX2vLqupzfUbVB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645137;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hrDMevwoBr/kV0nhPaa+4s3FB2DpPjyBNrzPuVjdMnE=;
	b=hPXyJCvvegPklAT73ewCPWIn7SyIUCIgpBeA0TMlflQ2mbNDZvFfHYApJpI36gYC4+wN
	 bc38p9GlYkuo3xbuX9A5vuCfmVyRUOKAhq4f8jagi13OaH6/RALbKQH9JgtFK7OF5nQ4X
	 7e7506JAK65sZtSWtWHLzkG3qa/qzNeQ3E9tnQDw5TcYenlM/9i2kPDFA5ReVo6k5y1cR
	 eyUB6Y3mnJTZDVCFIRCf2l1lRL6n/M1hZNoJLe5oxO/Dnib4lHz1xYCHVQw7J9DgUEbIR
	 SydUwOU/XXWFDhx0aDOVM5socQF61EJmdpz2MnR+2550FJKRj2QptVuA4MfDA40NaEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=dPxWXE0l;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=DzGf4LbG;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B582606A698;
	Wed, 30 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B582606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=dPxWXE0l;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=DzGf4LbG
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645129; bh=hrDMevwoBr/kV0nhPaa+4s3
	FB2DpPjyBNrzPuVjdMnE=; b=dPxWXE0lyUekwQG57L1x0t3W8V/+y1/eP1yRAbDtcn1BmGiVfQ
	v0PQKr3ATdabmiQNtMrCzpzUjkxp65u6JOAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645129; bh=hrDMevwoBr/kV0nhPaa+4s3
	FB2DpPjyBNrzPuVjdMnE=; b=DzGf4LbGj+pKfjFV1fte3V2CmDy73Sy9N8JL7z7Tq0O3LeEe2D
	V374zRTOkXXnCI2QckFiwgHK9wtmTeX+EF8TzjHy1ZDgl0F2s2Y2JAE5HWGAnuduoWjtgp8AAFq
	z0Ak6mhYRLXf6v/ceRQzHcsdB6z+cGWMQ/lSb4TdIoCQL+ZNQGstYKPPdNlzhX9ZU5rNbD5UxIc
	hoJuye67ZIGNfHk54QGhx5eVzdM6aaKdmWw5S68sOrMAJR6y3fYlt5oAdjMzswQhxto+2BevCRa
	I1D9pKBzxTk6nTojLQtlXAzYQdfp5y1ZWqfrxVDgsIwicwrY7fKdpF1WSzUxRKGzTOw==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 4/6] regulator: tps65185: Fix double put of the vcom-ctrl GPIO
Date: Thu, 31 Dec 2026 00:38:16 +0900
Message-ID: <20261230153818.1779-5-raum.jeong@ucgroup.io>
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

The driver gets the vcom-ctrl GPIO with devm_gpiod_get_optional() and
hands it to the regulator core in config.ena_gpiod. The core takes over
the descriptor and puts it when the regulator is unregistered, and
devres then puts it a second time. Each unbind drops one reference too
many on the GPIO device.

With the GPIO on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in __device_links_no_driver+0x182/0x279

Take the descriptor out of devres before it is handed over.

Reproduced and tested on User Mode Linux with an emulated TPS65185, not
on hardware.

Fixes: b0fc1e770194 ("regulator: Add TPS65185 driver")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 drivers/regulator/tps65185.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/regulator/tps65185.c b/drivers/regulator/tps65185.c
index 33728e764..af0bfe8a8 100644
--- a/drivers/regulator/tps65185.c
+++ b/drivers/regulator/tps65185.c
@@ -421,6 +421,11 @@ static int tps65185_probe(struct i2c_client *client)
 					     regulators[i].name);
 	}
 
+	/*
+	 * The regulator core takes over the lifecycle management of the
+	 * GPIO descriptor, so take it out of devres.
+	 */
+	devm_gpiod_unhinge(&client->dev, data->vcom_ctrl_gpio);
 	config.ena_gpiod = data->vcom_ctrl_gpio;
 	rdev = devm_regulator_register(&client->dev, &vcom_regulator_desc, &config);
 	if (IS_ERR(rdev))
-- 
2.43.0

