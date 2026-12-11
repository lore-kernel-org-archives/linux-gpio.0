Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996302;
	b=rJFXbECfv/SPUhoRSMfh0S2WCY3IWPzhlqkykIHBa/qjA/jlQphGQvyuxhpqpNbGvsAS
	 STdwJEpvRh67bK7bnV2f4tw52huwZXmgqfnu3nKmG8qEN/Dljd++GsR4R3gm61AjduvMC
	 svbJwmPHt4Nj6Pz3T0yL19hfWjcOyw1fYKacMD8WtirjhFiYBtn+oY5Bk2KL+97KXhvD4
	 ldxPGPHqC21dlbc4tdd3pzpC5k1e/Oz+my3aGmnKF9o0PMI8FqPu+de7DBmAsqPfxXyQG
	 BO2YXkcCsqA2Gi/S9ZteX4IOUzG695fymZhxtt9l/FlXGP9N5zjXoVoFt3ETXxdJYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996302;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=o9l/a899nnnGdR1luA4655gHJbBAzUytwU+a6hljyh8=;
	b=2X29WBPDAHWBjYijVLM8aceMQQ7Ju2Q2Thk42e9XyRCDQf8ozO5r4NbQy+kuRVRZctN+
	 udUgjZ0Ck7of9l5X9Zv/hgq8VMbhDMYIpGJmUhQBd+WcAp8rfgCgUfAr9yuQxeBeiJpaq
	 lbNoHcCj2K3MBJD62iScE2LU1p1ar8UXy296of+GJYPOJKnI1gBYy9AvHqiWWtCwW1qbA
	 0h3XSDK5zXEyW49BsLHPP4ruDZJV8fmxFZlTV6JX8n/2pTmTI3ao+iqtKxhk9BRyNBFOV
	 sKACO0q2XCjEAXqRTSaRh0LhQy2Agfyur+jl+c92PxMNNdpNMa/AIM+30aZEiq4nTfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A50CEPVq;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA75606A327
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA75606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A50CEPVq
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d337b8;
	Fri, 11 Dec 2026 21:38:16 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linusw@kernel.org
Cc: ray.jui@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brgl@kernel.org,
	florian.fainelli@broadcom.com,
	scott.branden@broadcom.com,
	j-keerthy@ti.com,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/3] gpio: bcm-kona: Detach IRQ handlers and remove the domain on unbind
Date: Fri, 11 Dec 2026 21:38:12 +0800
Message-ID: <20261211133814.20226-2-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa265536f8b03a1kunm9aa49503df722
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHx5LVkgfHUxOHkpMSRkeT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=A50CEPVqA9Elg4Unlpw0yl/uCST3rcAbaxqkwoKuJnYuICP3GLw11yslj/qcbpli212v5g99leLS6qNO6LLwWGecyZw6MVHLoBBYyZC+0IpNROUlAqaRwRcLkTz5UPVcGrblX4ZvgNbbautnY8fmg08FIuM1k4REeYwK0nNRoOM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=o9l/a899nnnGdR1luA4655gHJbBAzUytwU+a6hljyh8=;
	h=date:mime-version:subject:message-id:from;

The bank IRQ handlers and interrupt domain retain pointers to GPIO
controller data after unbind. Detach the parent handlers, remove the
GPIO chip and dispose of the controller mappings before releasing the
domain.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 757651e3d60e ("gpio: bcm281xx: Add GPIO driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/gpio/gpio-bcm-kona.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-bcm-kona.c b/drivers/gpio/gpio-bcm-kona.c
index a58084fd9020..abe8b687c8da 100644
--- a/drivers/gpio/gpio-bcm-kona.c
+++ b/drivers/gpio/gpio-bcm-kona.c
@@ -639,7 +639,8 @@ static int bcm_kona_gpio_probe(struct platform_device *pdev)
 
 	bcm_kona_gpio_reset(kona_gpio);
 
-	ret = devm_gpiochip_add_data(dev, chip, kona_gpio);
+	raw_spin_lock_init(&kona_gpio->lock);
+	ret = gpiochip_add_data(chip, kona_gpio);
 	if (ret < 0) {
 		dev_err(dev, "Couldn't add GPIO chip -- %d\n", ret);
 		goto err_irq_domain;
@@ -651,7 +652,7 @@ static int bcm_kona_gpio_probe(struct platform_device *pdev)
 						 bank);
 	}
 
-	raw_spin_lock_init(&kona_gpio->lock);
+	platform_set_drvdata(pdev, kona_gpio);
 
 	return 0;
 
@@ -661,11 +662,27 @@ static int bcm_kona_gpio_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void bcm_kona_gpio_remove(struct platform_device *pdev)
+{
+	struct bcm_kona_gpio *kona_gpio = platform_get_drvdata(pdev);
+	unsigned int i;
+
+	for (i = 0; i < kona_gpio->num_bank; i++)
+		irq_set_chained_handler_and_data(kona_gpio->banks[i].irq, NULL, NULL);
+
+	gpiochip_remove(&kona_gpio->gpio_chip);
+	for (i = 0; i < kona_gpio->gpio_chip.ngpio; i++)
+		irq_dispose_mapping(irq_find_mapping(kona_gpio->irq_domain, i));
+
+	irq_domain_remove(kona_gpio->irq_domain);
+}
+
 static struct platform_driver bcm_kona_gpio_driver = {
 	.driver = {
 			.name = "bcm-kona-gpio",
 			.of_match_table = bcm_kona_gpio_of_match,
 	},
 	.probe = bcm_kona_gpio_probe,
+	.remove = bcm_kona_gpio_remove,
 };
 builtin_platform_driver(bcm_kona_gpio_driver);
