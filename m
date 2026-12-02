Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215979;
	b=45c6uwKnKwItcFGwtxmrbFxdsNuuBFHcAlXjTl0kkC4qijcFeJPRwbLb6hQVDqToQK5H
	 R8/5WOLlsXWn61LKMmhk9vK3etne6rfnJH3GxBJ1G3WxhIAAEsclxsKl18iFq0ql7sR0y
	 t1dp5jpRboCstzLcgHC+rcStyOSPOrPGuOy6DbEfK0+R2g+pK1KbRq+fJ8Vh3W+DFZENB
	 vTlqCFhLUI8hjCwZkb058ZtQkeoeCp1p5Xmmivh506/mGivteFABdpFR9xFsIuSa+JqvC
	 AI4zMKCoa4UMWmUbLiyuB9Wk9qlxL8RWRXNCaQHEM7+CDZtL2zULDmflHFcmVOzDbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215979;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=qUfpgeUZRpVCeCH/pUEG6pDlSxYm5CIbKPUtqSmr/HU=;
	b=UYjQbezH4uacCjPuAl1rl+kMrKuMz/Myp2lvvBt7Pv+nJo6mjURyGbeFrLGG+72RldKN
	 6k1Ps5iQcG40QhvbtdjdpRnyJlYyotvkQAVi4WdAyisRwawiFyBSbnLCyx7vmRzzxqmxg
	 /AnZnWCFL0aX+I+SgOK3Sqye86y8MNygfKmAzPTEdpGZLY/v6bDM/1IKUJOLK/uAb+fNv
	 gQJs5e1dvaw0lGJeF1nX/T6eCHZXCoTMo7KY9sPJHjuViPZcXVccIz/okWy4HnXrogvkV
	 rSedseIY9mHHuDTnnVWh2h+s5/L1zgCuPpHCGfkvRN2CPI52sm7RSNmdcqgEoPwypMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hKuBLsBW;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7C1606A337
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 12:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7C1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hKuBLsBW
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d68c4aa;
	Wed, 2 Dec 2026 20:52:49 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ludovic.desroches@microchip.com,
	linusw@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: at91-pio4: Fix potential stale IRQ data on probe failure
Date: Wed,  2 Dec 2026 20:52:48 +0800
Message-Id: <20261202125248.183009-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa236d096b203a2kunm758975a64c675f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThhPVkNLTBpKSx1PGkMaTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=hKuBLsBWCHFOQ2tq1RO6IfwPEsjxWWYiDcfXx23+ctY8k78TzU9SDXOUbabojT+XCi8LenLh85NJUKrTT1YDVsRZ49Gbg6J5V2zwUKzMpORXeW6uTw9lMl/GU5cJyFbTdx2KuG9Jytj+P/alPc2H7j8D0fRNrUj4znRnfw7CX+A=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=qUfpgeUZRpVCeCH/pUEG6pDlSxYm5CIbKPUtqSmr/HU=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Probe installs chained handlers and IRQ mappings before GPIO and pinctrl
registration can fail. Error cleanup releases the controller while
leaving those handlers and per-IRQ chip data referencing it.

Install the handlers only after successful initialization, and dispose
of created mappings before removing the domain on failure.

Fixes: 776180848b57 ("pinctrl: introduce driver for Atmel PIO4 controller")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pinctrl/pinctrl-at91-pio4.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-at91-pio4.c b/drivers/pinctrl/pinctrl-at91-pio4.c
index ccddbe4646c8..ec6d973d93a2 100644
--- a/drivers/pinctrl/pinctrl-at91-pio4.c
+++ b/drivers/pinctrl/pinctrl-at91-pio4.c
@@ -1208,7 +1208,6 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 			return ret;
 		}
 		atmel_pioctrl->irqs[i] = ret;
-		irq_set_chained_handler_and_data(ret, atmel_gpio_irq_handler, atmel_pioctrl);
 		dev_dbg(dev, "bank %i: irq=%d\n", i, ret);
 	}
 
@@ -1221,6 +1220,11 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 	for (i = 0; i < atmel_pioctrl->npins; i++) {
 		int irq = irq_create_mapping(atmel_pioctrl->irq_domain, i);
 
+		if (!irq) {
+			ret = -ENOMEM;
+			goto irq_domain_remove_error;
+		}
+
 		irq_set_chip_and_handler(irq, &atmel_gpio_irq_chip,
 					 handle_simple_irq);
 		irq_set_chip_data(irq, atmel_pioctrl);
@@ -1252,6 +1256,10 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 		goto gpiochip_add_pin_range_error;
 	}
 
+	for (i = 0; i < atmel_pioctrl->nbanks; i++)
+		irq_set_chained_handler_and_data(atmel_pioctrl->irqs[i],
+						 atmel_gpio_irq_handler, atmel_pioctrl);
+
 	dev_info(&pdev->dev, "atmel pinctrl initialized\n");
 
 	return 0;
@@ -1260,6 +1268,8 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 	gpiochip_remove(atmel_pioctrl->gpio_chip);
 
 irq_domain_remove_error:
+	for (i = 0; i < atmel_pioctrl->npins; i++)
+		irq_dispose_mapping(irq_find_mapping(atmel_pioctrl->irq_domain, i));
 	irq_domain_remove(atmel_pioctrl->irq_domain);
 
 	return ret;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
