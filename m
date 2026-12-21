Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895065;
	b=KpawtZ6TLUOna3fFSZdygo8m/QrnBhnKYC9MTuXl4PXkIab+mRX2vg2d9Rd+nDLv3zhV
	 CnsQqdU9lqN33dybvGDGAFzY0HcpEYpF/WTTPICQcrggRNV4lmU+gxESqF8ApyWw1XUN8
	 EeeFCEe+Ak6ofH6lw6FIZROd4S7NXdaqlqTdAo8aE0KWl6VwjvUb7PqCrRUs0MCe76BzI
	 WJCbtyW9e8hKY0rpocCR8LanJnXHmAkHBMKb1SKY/35ysMZB4C7EoptzsreuAqbkdtHqi
	 yVMjt3OF+UTrbjzWAGPGNQld71sG+Fmu6Luer8ALmUSp7kA4jjkCkyTWY3DuaCHrAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PKxumqjujOUQVibqdyIh8oNtNoQxSWGDpNBUQDQwExE=;
	b=4UtRQ+wfBNarhOoPVtn4hvSFK8EpxXbsdDU9UhZBqEDy3CdWHU0WSCgepm2qrb9eHLue
	 4DBjzsGnO/MAOjEVRqgLh5Ee9U80bcpXoZ8CIuR7CLJxCLXljlxpxiHECT4IDKS9vq7As
	 yRQ3TYR1acSXroKtIBAaFTUXNP9F/4wXVom9Xs7CSPNtX0JGCsgAsCEO9YGfp7YG50dUP
	 r5KkZcv5jsxB9nIdpY0urDqLQPmZpG4Kmk5bOeKtPHO+GGzP2EI3x2F5QDOwbCCmYOOs+
	 iRan9GwP2cOLuoWlAQM/ICRf+1si+C/c2KbnlfpvdGRWh8njPJSHSjpbK/EeP4pNK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWCuJhDO;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 118A5606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 23:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWCuJhDO
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so137724a12.1
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 15:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895064; x=1798499864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKxumqjujOUQVibqdyIh8oNtNoQxSWGDpNBUQDQwExE=;
        b=eWCuJhDOD6RQ0H3gXABd2+tBdpTkcW/+tAmI4/PWP5ypxTLucFOxgFAHLj2NE00Vne
         7wchGlKPcqkbSEYzHaIeDIId+h1XsdNeM9q2lPEkae3zUikp3ugHIUm/0+qhf+H4vlH1
         8J9RCVItoFlScWdMTtsiMyJnhISCYpZcIFyfwkw/rFGcZbhFsF6edC2KocPlX1QWQBCO
         +utunHxH+webvaGGmf98Je65qPIeN5mQj2vqPQ3YlXtWE5mAV0izIgesAoknB+gs+hq4
         RSBsLz2+nUPDAud+9BPs3eKREz5bAK3sll/mYVQ/mxq6IsOxElNsY+VHmhM5KduSjnyY
         DiEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895064; x=1798499864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKxumqjujOUQVibqdyIh8oNtNoQxSWGDpNBUQDQwExE=;
        b=Wq5aC1ehhqpul0YNIE5Fq66XutJcK2lBZ1kHwH2U3AGWTadnSUEmD3wYzSsx8kbEJr
         FVXiQloW68oOHj5ZU8BPeOFyXABb1DcAl6uQSEuLR8QPpILlkF9M65KQzGcvdREnRetw
         s7N07xx6EfH+GS7XTm/cNIjKqX9uo8rs6+JtxaGHLkqrotux1QOAqQFphc/1350piAgk
         wdS57YNtoKuKNMn+l6d3T6d9uCw7rrdtCbW7xidoRVCcTVTKKDapE12/e9BncCgkQsmw
         bdZQc8YqptW7x/s1eugncH+cECgwaCahevv5yhiSuWzTV2OqoJUyIXJ6kn8Ei/fArM1J
         +x5A==
X-Gm-Message-State: AB4q+uHpKRuPBLY8/MowouTDr3WUfipnvfIMPCVuYgxNR1ekHIKA2eyJ
	3O3LDOnO7Z6vJNL/J5YlPlIPIvwmgKZyzqQgjSuC0Muoj6aj10uHtdku
X-Gm-Gg: AZFdTZdgU684tlYc1Hr+89bQ2BNsbvayqpx8I2ub2ls23P1iKASf1n2quFKZ//igtZc
	0NnS+VG2deY4nYpnBm6iqsXUNGA5Zy+++HDZTk4rKU5GCvEbDXkYPukjPBlH/9U2Sha1uotuQrT
	somZR8y1hclKJUvSrcqdMF+b8Dtm+7vLLJCS8kRxDvuIntUVqn2Gr7Jr6dS7kWCrVfIZBoJPfV+
	3cZ+wXZ2t66GSzaQf0CfDqzBfb8IvjmZeCkMDUNU9JbGpGRbGzuJ3kXWnSfZgGogcaVAA+ymdIK
	zkDg/JC3nZpeu25/t2HAW+vC01z8AeSdTReraUSiWrPgqdjjU7d2BGz7TQ+2SZLTs8abj4PFaTg
	TE3QQBBvF46jqdyyOWm1AqzYrWxHZqMkQFA7Jupiow/fsV7WkpFJSrtaUNJmo8gPSdqJYf/BYNx
	YKhpHMHEws844KiTg4lMhAlg2E0RC0on86xs0Yx9B2X68hE4xhAc0Nt83c4nuPtvw92BRfIN3Nh
	IX1y5kIoDKvBPN70mLXaoGcgBOHPe+KOpruILA5ZIjHCAN7SydhBJITKU+y3caqgrFuqDCZKd+O
	l2C+u519c4LS5BaeSzfo0K9wO9De+BEY8IFlfDco4DxMF6A0RZYIF9/8rY6tXVKPsIFcmLthEmc
	9j741hEZtAizbrmodkGzqjh2ZlpOXgjff4hRyjUyFNRG2qO3MHw7Y8mM9vXOtWo3XTwkM/Yp9K6
	yN6WbBj40/UnM7kecruJhkZtIX5Zny4QsTt+AHUdhutoEsr7sCfGMluuULcqc=
X-Received: by 2002:a17:90b:41:b0:3b9:497c:9dc7 with SMTP id 98e67ed59e1d1-3bbbadf70dbmr303708a91.0.1797895064312;
        Mon, 21 Dec 2026 15:17:44 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm14406997a91.16.2026.12.21.15.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:43 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/3] gpio: mvebu: remove the chained bank handlers on unbind
Date: Mon, 21 Dec 2026 15:17:32 -0800
Message-ID: <20261221231734.26516-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221231734.26516-1-rosenp@gmail.com>
References: <20261221231734.26516-1-rosenp@gmail.com>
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

Probe installs mvebu_gpio_irq_handler() as the chained handler of each
bank interrupt, with the devm-allocated mvebu_gpio_chip as its data,
but nothing removes it again. The driver can be unbound through sysfs,
after which a bank interrupt still runs the handler on the freed
mvebu_gpio_chip and IRQ domain.

Remove the chained handlers in the devm action that already removes
the IRQ domain, before the domain goes away. The action now takes the
mvebu_gpio_chip so it can reach the bank interrupts; an unused entry
in bank_irq[] is zero and is skipped.

A handler may already be running on another CPU when the action runs.
Mask the GPIO interrupts first, so no bank interrupt is raised again,
with the mask-and-clear sequence probe uses, now moved into
mvebu_gpio_mask_irqs(). Then remove the handlers, which masks the bank
interrupts, and wait for an RCU grace period before anything is freed:
synchronize_irq() cannot be used, as a chained handler does not mark
its interrupt in progress, but it runs with interrupts disabled. Only
clear the handler data after that, so the handler never sees it NULL
and returns without the EOI from chained_irq_exit().

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 110 ++++++++++++++++++++++++--------------
 1 file changed, 69 insertions(+), 41 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index cda84338e1ee..a5d65035b567 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1235,9 +1235,74 @@ static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 	return 0;
 }
 
+/* Mask and clear all GPIO interrupts of the bank. */
+static void mvebu_gpio_mask_irqs(struct mvebu_gpio_chip *mvchip)
+{
+	int cpu;
+
+	switch (mvchip->soc_variant) {
+	case MVEBU_GPIO_SOC_VARIANT_ORION:
+	case MVEBU_GPIO_SOC_VARIANT_A8K:
+		regmap_write(mvchip->regs,
+			     GPIO_EDGE_CAUSE_OFF + mvchip->offset, 0);
+		regmap_write(mvchip->regs,
+			     GPIO_EDGE_MASK_OFF + mvchip->offset, 0);
+		regmap_write(mvchip->regs,
+			     GPIO_LEVEL_MASK_OFF + mvchip->offset, 0);
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_MV78200:
+		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
+		for (cpu = 0; cpu < 2; cpu++) {
+			regmap_write(mvchip->regs,
+				     GPIO_EDGE_MASK_MV78200_OFF(cpu), 0);
+			regmap_write(mvchip->regs,
+				     GPIO_LEVEL_MASK_MV78200_OFF(cpu), 0);
+		}
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
+		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
+		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF, 0);
+		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF, 0);
+		for (cpu = 0; cpu < 4; cpu++) {
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_CAUSE_ARMADAXP_OFF(cpu), 0);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_MASK_ARMADAXP_OFF(cpu), 0);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_LEVEL_MASK_ARMADAXP_OFF(cpu), 0);
+		}
+		break;
+	default:
+		BUG();
+	}
+}
+
 static void mvebu_gpio_remove_irq_domain(void *data)
 {
-	struct irq_domain *domain = data;
+	struct mvebu_gpio_chip *mvchip = data;
+	struct irq_domain *domain = mvchip->domain;
+	unsigned int i;
+
+	/* Make sure no bank interrupt is raised from now on */
+	mvebu_gpio_mask_irqs(mvchip);
+
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i])
+			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
+	}
+
+	/*
+	 * A chained handler may still be running on another CPU, and
+	 * synchronize_irq() cannot wait for it as chained handlers do not
+	 * mark the interrupt in progress. They run with interrupts disabled,
+	 * so wait for an RCU grace period instead.
+	 */
+	synchronize_rcu();
+
+	for (i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i])
+			irq_set_handler_data(mvchip->bank_irq[i], NULL);
+	}
 
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
@@ -1252,7 +1317,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpios;
 	bool have_irqs;
 	int soc_variant;
-	int i, cpu, id;
+	int i, id;
 	int err;
 
 	soc_variant = (unsigned long)device_get_match_data(&pdev->dev);
@@ -1314,44 +1379,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
-	/*
-	 * Mask and clear GPIO interrupts.
-	 */
-	switch (soc_variant) {
-	case MVEBU_GPIO_SOC_VARIANT_ORION:
-	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs,
-			     GPIO_EDGE_CAUSE_OFF + mvchip->offset, 0);
-		regmap_write(mvchip->regs,
-			     GPIO_EDGE_MASK_OFF + mvchip->offset, 0);
-		regmap_write(mvchip->regs,
-			     GPIO_LEVEL_MASK_OFF + mvchip->offset, 0);
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_MV78200:
-		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
-		for (cpu = 0; cpu < 2; cpu++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(cpu), 0);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(cpu), 0);
-		}
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
-		regmap_write(mvchip->regs, GPIO_EDGE_CAUSE_OFF, 0);
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF, 0);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF, 0);
-		for (cpu = 0; cpu < 4; cpu++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_CAUSE_ARMADAXP_OFF(cpu), 0);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(cpu), 0);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(cpu), 0);
-		}
-		break;
-	default:
-		BUG();
-	}
+	mvebu_gpio_mask_irqs(mvchip);
 
 	err = devm_gpiochip_add_data(&pdev->dev, &mvchip->chip, mvchip);
 	if (err)
@@ -1378,7 +1406,7 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	}
 
 	err = devm_add_action_or_reset(&pdev->dev, mvebu_gpio_remove_irq_domain,
-				       mvchip->domain);
+				       mvchip);
 	if (err)
 		return err;
 
-- 
2.56.1

