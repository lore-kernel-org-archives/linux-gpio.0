Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996302;
	b=245q3mENEpRssnmpFoNSXWYsNiNYxTTRTuI2LOJXqQYogXxhwnuoW5djG2qJKwIeR6aY
	 adN8pQiN9NyfEIsojyNLhiGM3P84l2D4FuuiUZAzT8R52h1BIS3IjOxrBbduv8RzFgH8U
	 B/qSAr4wIgmXmW7UKWwWtlxii0xjoaEd5AgX7ZRHvVF+6u+UjVMR7sNZoZkWCdufLa/4u
	 LkDaDzp+9VumeFmuHdudyCkQvOs2IoKCsY1n2rhb0E71eJDm50GMZ2mnFNHkX5mGLpEkD
	 OTVci8ycrD5Ws86C8KSrkfyYYLpZ8esc5/LjcbYMYnZd78WvSXuWU1PhMVO8AyHI2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996302;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=V0BQQnHJtS4l0oeey1GAurgGFS8MqPyZczLE59U6ZPM=;
	b=WG+K1e70bbhUT1BLelXyaS05INz0WVmPCgPMYRXFnHpIPuZmnpjuXo/fQZ8vzWOjvOp6
	 Oz4cLlpAZqwX9L7ZP5QfC6lmaHPKSBPk5Lcdo9MSCidppPasYgOD27a4wPn9aBhYX7LGG
	 zxeFKl0xiAGJYdMjIyuSdSKdC2xq6dr0GiDAlE8YTja9czmlmsixA/6LMFKEFBY9JP5mM
	 WNaU52MBUvULexokjNRpNegZnSCxsfe+SDw3DWTjzcXgbyebdCvOm0nw/8CxBH4JYi/is
	 7bzHZG6VxU+GZ/3Ch0CXsFAO+lG01bPpSSAvrRvH/o7O1Fi234IHxpkiCJ/3tSNpFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ASumUixh;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD98606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ASumUixh
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d32e58;
	Fri, 11 Dec 2026 21:38:18 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linusw@kernel.org
Cc: ray.jui@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brgl@kernel.org,
	florian.fainelli@broadcom.com,
	scott.branden@broadcom.com,
	j-keerthy@ti.com,
	linux-gpio@vger.kernel.org
Subject: [PATCH 3/3] gpio: rtd1625: Detach chained handlers on removal
Date: Fri, 11 Dec 2026 21:38:14 +0800
Message-ID: <20261211133814.20226-4-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
References: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26553772403a1kunm9aa49503df727
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUNDVhgfQkhKGUgeSExKS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NCSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=ASumUixhf/H1aHDzr9zPVsQiUtd0CrQznDIVzhYwNfDxtRiLt2hfpysa0yrozSzXBRFXNfuuEiMSz4QPyUk/4qYayiDaLPekL6wvofcVCMpwYS6KKOujuOi8x4B6mCTxWs27xyQMV1GNSXNXA6vQLLS2SixNspRerQSUm2qAUMs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=V0BQQnHJtS4l0oeey1GAurgGFS8MqPyZczLE59U6ZPM=;
	h=date:mime-version:subject:message-id:from;

The parent IRQs keep the GPIO controller as their handler data when
probe fails or the device is removed. Collect all parent IRQs before
installing handlers and detach the handlers before releasing the GPIO
controller.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 6435d21cbd42 ("gpio: realtek: Add driver for Realtek DHC RTD1625 SoC")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/gpio/gpio-rtd1625.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-rtd1625.c b/drivers/gpio/gpio-rtd1625.c
index cf4f61603dfb..7e404f625a8a 100644
--- a/drivers/gpio/gpio-rtd1625.c
+++ b/drivers/gpio/gpio-rtd1625.c
@@ -477,6 +477,15 @@ static struct irq_chip rtd1625_iso_gpio_irq_chip = {
 	.irq_release_resources = rtd1625_gpio_irq_release_resources,
 };
 
+static void rtd1625_gpio_remove_irqs(void *private)
+{
+	struct rtd1625_gpio *data = private;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(data->irqs); i++)
+		if (data->irqs[i])
+			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
+}
+
 static int rtd1625_gpio_setup_irq(struct platform_device *pdev, struct rtd1625_gpio *data)
 {
 	unsigned int num_irqs;
@@ -496,10 +505,12 @@ static int rtd1625_gpio_setup_irq(struct platform_device *pdev, struct rtd1625_g
 			return irq;
 
 		data->irqs[i] = irq;
-		irq_set_chained_handler_and_data(data->irqs[i], rtd1625_gpio_irq_handle, data);
 	}
 
-	return 0;
+	for (unsigned int i = 0; i < num_irqs; i++)
+		irq_set_chained_handler_and_data(data->irqs[i], rtd1625_gpio_irq_handle, data);
+
+	return devm_add_action_or_reset(&pdev->dev, rtd1625_gpio_remove_irqs, data);
 }
 
 static int rtd1625_gpio_irq_map(struct irq_domain *domain, unsigned int irq,
@@ -541,7 +552,6 @@ static int rtd1625_gpio_probe(struct platform_device *pdev)
 	struct gpio_regmap *gpio_reg;
 	struct rtd1625_gpio *data;
 	void __iomem *irq_base;
-	int ret;
 
 	data = devm_kzalloc_obj(dev, *data);
 	if (!data)
@@ -588,10 +598,6 @@ static int rtd1625_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(data->domain))
 		return PTR_ERR(data->domain);
 
-	ret = rtd1625_gpio_setup_irq(pdev, data);
-	if (ret)
-		return ret;
-
 	config.irq_domain = data->domain;
 	config.drvdata = data;
 
@@ -601,7 +607,7 @@ static int rtd1625_gpio_probe(struct platform_device *pdev)
 
 	data->gpio_reg = gpio_reg;
 
-	return 0;
+	return rtd1625_gpio_setup_irq(pdev, data);
 }
 
 static const struct rtd1625_gpio_info rtd1625_iso_gpio_info = {
