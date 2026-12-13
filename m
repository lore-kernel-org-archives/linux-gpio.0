Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797190931;
	b=aFLvxFnX+X+XTe/9xAnOgZrFv4dRJT1YATbWYcZOa2j0dpKcnwc2CUCvIuPE7KDyhtnF
	 J0euZG7V9O2yKrpJdZZ04vvUJ+VYN3jstgvezWenGY25+tHHWTsz4XN6WXKnkPinfOJ24
	 3m+xA1ch0Yqpi6+gczlNMEX76x4x1WvVia+7LrZl0achCEGv2qFcx3utj13GVS5FBrvzk
	 1c/LOO90ZsXyH/DuW1Xgra1j6LMX1DWNw0I+P7rpWJG+HcKyYkNbjv/2Mca4zdG9cFiz7
	 zNsgKCrFB6RVMTrVLecSix1xDWUS4vUpTOUe4YMpN0KqyAm8siqVimn082axfpVpacg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190931;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKjgDeNaJMTcGvWn1AxuBd3WyHIZNP/XFZTeK2b6A48=;
	b=XjdQ2ZKMzNsoUg0iS/GuULCjxWy/0FSq5iL6mdhpqA5y1jq1EpHLPhC9/9SFxxSFgk+8
	 hAD+7rvZTOumvoQfD8oV5nvAVIkzCqrPRBTwsRVCJiX9uygOoZCbgUkaLX+uiUJwa46o8
	 U+rXNhLvwkfLJjAWXLN2SuJ10x/QVgCLcVH/VPC5AW0UFvAPyrcIS/f4LPUYJ4CI7HLmd
	 CeheNuZox/WjxgopIdx8CHPQ9QJ3n45yroDRqDj7aUHuO2lfgOFJNkRyuFTuLJ3/H3j4T
	 xSr3QUxe0XAmLB+aab9rBJw3gyaNfeU274LQiAYWr9im2Gbv7jXZ6o3eT7jN9cNsgeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2utCV2z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0EE606A33A;
	Sun, 13 Dec 2026 19:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2utCV2z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797190931;
	b=1GoChS8IqfTFSI2yDiEByrxmPYRwmfe7YhJnSxV9E8jlt0qMO63kT7OYfje5ywCa5sr1
	 Bt6aGpOEfBy7kIsdA2SE//xOjHijUT9W26o9p2akLYz83Qif+IGnWERTGD/a8SmzbyTdH
	 Iu7RC+VJu6INvO4yifC5vL0Xf4+PaEUspCbHKFqWHAsqqyLgBdm4NQbfFIl4NFhZ80D8Q
	 bJ2DEVPXi6VdSPJIFwLQdQmoBtSo4o60t0/eYWrkSvb3aWJLMIH/wlTOTZU9pWR73iLAx
	 yuvcRyHpXGk66OjZxXTuaWAqwgyfmwRJEilfOZKx1FHUSUbNhD0edEgBHehzImqvUvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797190931;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKjgDeNaJMTcGvWn1AxuBd3WyHIZNP/XFZTeK2b6A48=;
	b=Nuw1cgltUrI8kntY8FsUHrpyr/ImGxIxciVl4mI2aH35DWWcw4iyNKgTXApUwjQtcVKu
	 8Mavl+aadashPJ99hemDPS7Ks7u2iu/fD2M/7gbVZBQh96BLXq8mcTY2m8yoLG0ZK3qYF
	 0ynZ0eGOEexVZKWMLWqgNPfSO/Mgf2z3tVJvU5IL/vm2DJdlG3Z3LFWxO3EFd8/nCWWPY
	 0ZnVsmPZDcsczvYfhj/Q7V1R2UhbzzVwzPgKOUlVPr0Yd40wuhAmib/sSubdJr8Nj2BYH
	 KkG3+EuQpDSfN61PG2w1lJxEiJ82wE1ccTnzqYodxbFYGxq2vzYtyTLz2UYofrh6p/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9F471F01567;
	Sun, 13 Dec 2026 19:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797190931;
	bh=LKjgDeNaJMTcGvWn1AxuBd3WyHIZNP/XFZTeK2b6A48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l2utCV2z2JDbyFzmJ7XnNARuDjqkqjKZrZDIAWtYHOAzo7+3Trtmd38HfEtfRp0f5
	 eagrexJuxU7sjop7dC16uB+qkJSPbCOFCRXCsN6t3ZlR7rILZr/4kykjeNcxa6X6Pj
	 qU1ctY/oFAufeyZvWkx8or6XVzd1puSi5ibXGGjmlsI4FdRxEYFvGaZBsWtuJcsYnC
	 6tz8c82CgGm5l+0Hl/LmsfLa9vDLbL+S4yJeYlmTxkQKIUzsp0qiEq8GSApjRtPcAZ
	 aayiTLKcTkeEpl5+aU6VtFlKC3jfd8excmURbhCbFJ7syqqzC4b1qIHHJjuPN3FpL6
	 hKbF1ACXRm4jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33C625367A;
	Sun, 13 Dec 2026 19:42:10 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 22:42:10 +0300
Subject: [PATCH RFC 2/2] gpio: cs75xx: Request the bank interrupt through
 gpiolib
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-cs75xx-gpio-parent-irq-v1-2-3df4e9476594@gmail.com>
References: <20261213-cs75xx-gpio-parent-irq-v1-0-3df4e9476594@gmail.com>
In-Reply-To: <20261213-cs75xx-gpio-parent-irq-v1-0-3df4e9476594@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797190928; l=2401;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=R2ETKsWxbKFHG1y8VWscea2TGItZb7C+Wm/8KTyFGro=;
 b=xDB+lAPaIv1vY8ZyxNH9m7SbT+n9v33Ya4a2bvkmTXDs6ig++xohBpVOWlLwNGNUiwgonTY3/
 NLitw7MOcAZA8yuO84aEffaKaCJQGTiIh5fI48GE3UFeLiPVFe4fuoG
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Each CS75xx bank has its own level interrupt and masks all sources
before registering the GPIO chip. Use the dedicated parent action
so the IRQ core can wait for a running handler on driver removal.

Take the IRQ domain directly from the action data, dispatch enabled
sources and leave parent masking and acknowledgment to the IRQ
core. Keep the existing edge and level handling on the child IRQs.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/gpio/gpio-cs75xx.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-cs75xx.c b/drivers/gpio/gpio-cs75xx.c
index 7332844448e5..3515bb9cdd77 100644
--- a/drivers/gpio/gpio-cs75xx.c
+++ b/drivers/gpio/gpio-cs75xx.c
@@ -190,23 +190,21 @@ static const struct irq_chip cs75xx_gpio_irq_chip = {
 	.flags			= IRQCHIP_IMMUTABLE | IRQCHIP_MASK_ON_SUSPEND,
 };
 
-static void cs75xx_gpio_irq_handler(struct irq_desc *desc)
+static irqreturn_t cs75xx_gpio_irq_handler(int irq, void *data)
 {
-	struct gpio_chip *gc = irq_desc_get_handler_data(desc);
+	struct irq_domain *domain = data;
+	struct gpio_chip *gc = domain->host_data;
 	struct cs75xx_gpio *g = gpiochip_get_data(gc);
-	struct irq_chip *chip = irq_desc_get_chip(desc);
 	unsigned long pending;
 	unsigned int offset;
 
-	chained_irq_enter(chip, desc);
-
 	pending = readl(g->base + CS75XX_GPIO_INT) &
 		  readl(g->base + CS75XX_GPIO_IE);
 
 	for_each_set_bit(offset, &pending, gc->ngpio)
-		generic_handle_domain_irq(gc->irq.domain, offset);
+		generic_handle_domain_irq(domain, offset);
 
-	chained_irq_exit(chip, desc);
+	return IRQ_RETVAL(pending);
 }
 
 static int cs75xx_gpio_probe(struct platform_device *pdev)
@@ -251,7 +249,7 @@ static int cs75xx_gpio_probe(struct platform_device *pdev)
 
 	girq = &g->chip.gc.irq;
 	gpio_irq_chip_set_chip(girq, &cs75xx_gpio_irq_chip);
-	girq->parent_handler = cs75xx_gpio_irq_handler;
+	girq->parent_irq_handler = cs75xx_gpio_irq_handler;
 	girq->num_parents = 1;
 	girq->parents = devm_kcalloc(dev, 1, sizeof(*girq->parents),
 				     GFP_KERNEL);
@@ -279,5 +277,6 @@ static struct platform_driver cs75xx_gpio_driver = {
 };
 module_platform_driver(cs75xx_gpio_driver);
 
+MODULE_AUTHOR("Fil Dunsky <filipp.dunsky@gmail.com>");
 MODULE_DESCRIPTION("Cortina Systems CS75xx GPIO driver");
 MODULE_LICENSE("GPL");

-- 
2.53.0


