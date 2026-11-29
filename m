Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945670;
	b=cPsWB2DvjT0dKEoB6DlAf7ZGLqn0iZ1OgNRP7LCzybD13ePQykGaZD3qBiDwCCBSop6A
	 5NR4BdkAbZIgzV6PsyL9aJEAI32mdyTOhSwhDPSxCPy01EL9BKQZ3+7kpLy65hUZeXKtm
	 NgAnnxrQqrx98P4e9D21AA8FuQ2hXRJL0VxcOKVWaIj6KOMVI39FF1Y0WuYBbZquRuhIx
	 PEN8dSIi+VJi0TIw1BOxp2J1h0Gmz5vZug+A068ppE2O78a9PF8XpbGOym1TWctqLXTe1
	 JdQsL6ED5pW1gl5/8AncgQoh2qJMQWkqYw7aciL8/JjlP4NKoHICWl+imX3fBgc4MVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945670;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=cu8pdr35kDHfaMboU1631Az+j3KTFAHUF7Dr4IulVZg=;
	b=Ck3fistFERSMjsgIjEvw3XqjTFDPmIPJ1zCzegenPSdHE4oZg08oYqzbbmPPg0FMWaHp
	 eH6vHa17Xe9B+6N6lP9IJ5WvtFpS7s3zqk+fJC8eEsOAcL1PByB7ExcgCLNeuPucdmkYF
	 cZFPPNzRnzek3K39bzKTSL50B04z0+Y+s3J5/h2QIbYe0ruJQDLVs4IMALSYnp4u8d2nn
	 ErZBfVPZ2a8DTRR8LdUxjg1/qUkOonxmgttheeSw7B+EjiFWTYcEewLUlCBMTAL9g9U4X
	 no/I5/cR/wjyAJD5ORXaM5xhdoTHqPj6k1E2+PUBvZPWCq1RBoEAb49/nzEvgWPCNjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Zuk8drQj;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EAD606A329
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 09:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EAD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Zuk8drQj
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f94;
	Sun, 29 Nov 2026 17:47:38 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: patrice.chotard@foss.st.com,
	linusw@kernel.org,
	srini@kernel.org,
	broonie@linaro.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] pinctrl: st: Remove the GPIO banks on teardown
Date: Sun, 29 Nov 2026 17:47:38 +0800
Message-Id: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa226b3fa2e03a2kunm7a8e056f3ff263
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTUhIVkIeGhpMShpMTxkfSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=Zuk8drQj1sM/a5FXw8juNxemLZYT2Vw4xJhoBwAy5Uyg+QnjIMgOyPb10aX96vl5+P7M0+A5FchJv6HOxdBN58MA4F6kmy9kKzA5zB9j3oe7cN4BRZhKiOI7kqbc+/5L4TsicrZrbhXk26FQ1WdQHSFQxSBTbGYsDxDXt5GDA70=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=cu8pdr35kDHfaMboU1631Az+j3KTFAHUF7Dr4IulVZg=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Each bank publishes a GPIO chip backed by managed storage. A later
probe failure or driver removal frees that storage with the chip
still registered. Manage each GPIO registration with the device.

This issue was found by our static analysis tool under development.

Fixes: 701016c0cba5 ("pinctrl: st: Add pinctrl and pinconf support.")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pinctrl/pinctrl-st.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-st.c b/drivers/pinctrl/pinctrl-st.c
index dc23599764e2..6886fcb37977 100644
--- a/drivers/pinctrl/pinctrl-st.c
+++ b/drivers/pinctrl/pinctrl-st.c
@@ -1565,7 +1565,7 @@ static int st_gpiolib_register_bank(struct st_pinctrl *info,
 	}
 
 skip_irq:
-	err  = gpiochip_add_data(&bank->gpio_chip, bank);
+	err = devm_gpiochip_add_data(dev, &bank->gpio_chip, bank);
 	if (err)
 		return dev_err_probe(dev, err, "Failed to add gpiochip(%d)!\n", bank_num);
 	dev_info(dev, "%s bank added.\n", range->name);

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

