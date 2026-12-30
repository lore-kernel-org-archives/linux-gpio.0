Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645138;
	b=Z3XVdL8V/vLgOFOawQhX0GbJfgCt0Xg3XQFxnAO43Z0brxwIn/HfHMXE8yrzQDmk9xf8
	 qrFxxWC8+R1sgnxHo0pWVIZnY7OrR414d9KGuJoe63DGtCqgsJ0/7EN4NUcSEpSbJt3Fv
	 yFSdL+LwG3NHxB65sBn5HnPGQqeSuoz+EGob/PlDpm8WZwg0Issg2I15dXNJvWHHIqowW
	 5qGxMQYAIEHGhzx2bTc9HDMgkouElkUCWcAIFmTC4GrTsemvLnMo+txu8bkWjLkz4XHah
	 btxEnRK+cMHnPfI81+LW5LNV42K3DJeh1ocQ39M3ooYTAR8DdjxHBm98FT2AcfBvV2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645138;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DS2eq8wOVjBzRv3OnkLBc12txsv/iVf14u8T9K9XDVU=;
	b=ZDh0Jkihr8uIINeqpdpEmOkVL2x0eUE/0jF5YLMhQGmoFUws1F4h2ROPoiRrUyUM1G55
	 tdgUpsugoIRyXbJ1vBZUooQ30mraQd511u5d9OkI5NukIa+/ZRUDg7cA9koLs6EdlHrgC
	 LSfCit9x3QgTRGHxbtjo/+cdI2wHSsaq/8O885uOvsDRAMKduPdETDv0QraNrT0bc+nWV
	 20kCamlR6e/ww4yTzxk7HNlApjlZuWRyAxC88TmGcZULERod7O9HfHY1sGmbbC8/6eb7X
	 5Jha8+GqA/Y4jg2sL6Czfd8aSYM4ahYFUc61U3b39xppivFazeZxZiqcHwT9QXS+n1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=G87EcHdq;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b="sEYa/4F1";
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF31606A6A2;
	Wed, 30 Dec 2026 15:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF31606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=G87EcHdq;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=sEYa/4F1
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645130; bh=DS2eq8wOVjBzRv3OnkLBc12
	txsv/iVf14u8T9K9XDVU=; b=G87EcHdqW3DtlXq6id2lnIZjj7KzUSwxd9MXLcwr2Oo26r7xAV
	KUy0uk8wr1ddYZ+Ndh0QaotEwv1S1UrQfvCw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645130; bh=DS2eq8wOVjBzRv3OnkLBc12
	txsv/iVf14u8T9K9XDVU=; b=sEYa/4F1Eap97BZhYS2o/43ErEj6JhYjW8RjpgSO/GAaEvm/oJ
	6u/5q3wZ4PAI/LJFv0LMd/VKpEk47IMFKfj7PjCrx1JBUbM1VfySxrJVW3iPxQ1V+FXnEDiFGoG
	v6i5tMyT87JuVN6qsEVh1fCKs4EFoyEFKoymcGKLNMmRW38ZXoqyc5JOlEbB7WrtUpbLbxtALMd
	Kk/878BKzQfqUNy8gWd7d8Rd9HCtyHcT1T8QN3qbPq7XKhpRJTcd0c0WfU1Ls5+BHgGsSuAGk55
	MrJEqxcm3etILVAL+9EPlmn8YGnxCxbxOgGNiNdeJhMDNHc7GjQsqXqGQ8SFMrqP/1g==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 5/6] regulator: bd9576: Fix double put of the VOUT1 enable GPIO
Date: Thu, 31 Dec 2026 00:38:17 +0900
Message-ID: <20261230153818.1779-6-raum.jeong@ucgroup.io>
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

The driver gets the VOUT1 enable GPIO with devm_fwnode_gpiod_get() and
hands it to the regulator core in config.ena_gpiod. The core takes over
the descriptor and puts it when the regulator is unregistered, and
devres then puts it a second time. Each unbind drops one reference too
many on the GPIO device.

With the GPIO on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in __device_links_no_driver+0x182/0x279

Take the descriptor out of devres before it is handed over.

Reproduced and tested on User Mode Linux with an emulated BD9576, not on
hardware.

Fixes: b014e9fae7e7 ("regulator: Support ROHM BD9576MUF and BD9573MUF")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 drivers/regulator/bd9576-regulator.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/regulator/bd9576-regulator.c b/drivers/regulator/bd9576-regulator.c
index fcdaaa56e..b92987d5a 100644
--- a/drivers/regulator/bd9576-regulator.c
+++ b/drivers/regulator/bd9576-regulator.c
@@ -1028,6 +1028,12 @@ static int bd957x_probe(struct platform_device *pdev)
 	config.regmap = regmap;
 	config.driver_data = ic_data;
 
+	/*
+	 * The regulator core takes over the lifecycle management of the
+	 * GPIO descriptor, so take it out of devres.
+	 */
+	devm_gpiod_unhinge(&pdev->dev, config.ena_gpiod);
+
 	for (i = 0; i < num_reg_data; i++) {
 
 		struct bd957x_regulator_data *r = &ic_data->regulator_data[i];
-- 
2.43.0

