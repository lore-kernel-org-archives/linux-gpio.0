Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387759;
	b=KsNaLC0qWj3yUpatu0AMxrhs32iBJmFTjJXigGR2vwwZ9dForYykdv2zjei/q6nJvqSe
	 GPNsFAz94g19+V2LIdh+iB9r348vGBJN2knmQzRsgwP19DszR/xWpS/obcDD4bJB/MZ+R
	 KPeOVIdqak4srjgaIngEvSlWckAAHckibDQzYuB4xq/q1atMx560zApG1WDQdlRiJmgPU
	 8WHuonbmr4854ISc2nB3zcifk6pgubpj1ILBNW1YTwAAVIzmks6AeX1QbbgAX3zXCqglx
	 vGwWDkXMWNde+SSLi5iBZbCAYvhTT0y9ArIOYl7rtNlIyzLU93fIZ00pVQ+Z/WhW6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0vRaCMnzgiY6/4HEyeSWmErBCe+08IF1MohdHyDFYi0=;
	b=Y/fMwt78o0qH+hUThE7G1DHDbskMlHL7qEc8tabqXwttxyzJhVxp43TL1avpjfyRQbqU
	 huEbbj8PrDRSaBqgW248m0f2ehe3FyQzWeYzrmyRL3KqLVgIE9APE9amxTiC/BVr99iIr
	 Ku+KS8QCr04JYGlMMEh1P80O5XDtpJUMB6wTWZNqLR64huTA2Zh6ZmG55CBJ12MBDFFWX
	 9GSqXXaSuwuXv+KGt9gLGsNhSMZHxgSmHNHPgouRC1FOYNMQJlkNiGPiTRomicILBPb7X
	 erqJYNN8PLgRQM0DLFnZigBPiC2RKfvA20a5aY/XkV/aKEJ9Z1/zvlhT4ni4QOl8muQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzGJUgzo;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FD7606A336
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FD7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzGJUgzo
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so708494b3a.2
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387757; x=1797992557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vRaCMnzgiY6/4HEyeSWmErBCe+08IF1MohdHyDFYi0=;
        b=WzGJUgzoezibfUZbjMKif8HqrWxTf55mpY4v9d2KXnCLYwkw/yTN3crNwUuHvBfHWZ
         Xj0dmzXFOiDmRkLk3ReUcdCAbZmm8ntwhJNyIgVKP2lUAl81GTJP+QbXQS9eE8VBm4Yp
         acyotPZDJLVolNZ/KTY/UHTpSZrJhZxrXVMzaYVBqFdJBNUxzHACphZDuWirvmkzayol
         qxANpzkBeMTXgkuESJP3kfW6p2r/SfReHHpOuUFZI5JAmX6dBjbSjIBc2hAYNV6jtEGT
         3ymwpDrBZvm7zj33GscAL6syfBOVJEZPAmRVqfA2BKhBEKn22mAdX2Eqf/eDVLySIcBx
         CXmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387757; x=1797992557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vRaCMnzgiY6/4HEyeSWmErBCe+08IF1MohdHyDFYi0=;
        b=ZLIJwrZd8XNS20f7LPrxfzARWFgVSA41IbT5ojUnRjPVcWJQIpv+CvwGKygzd7vNu7
         oU/OPKHq4iWga1L2b4iXcOD4qqXyqAmlqnekb6Sq8tX+Kf81piCzOcW83gdfXgbEwKwJ
         ldZRqC57CSlBnODOlYmEVUlrIOwSonRanuk13cZKR7gd9e7Slx534XUexpKlVgZbnXty
         uKneKhX3MXT8UR5+Npvd2OkrPS974tzGFVQP/VJ5P+spbxpSd/IkUzYjc8t6DzsDVJqt
         lbkMDrv+amAC3Iz69jLdgSIKuVLZOQ3qqpqUU1gDXwR/vsE5fHWBXd5nKwOD0CGYhtGG
         bu2Q==
X-Gm-Message-State: AB4q+uGcsbENOTvhLyG4tSnhDr8G4v+JT/T4qZGkfg6VKv1BwrDdhD/c
	uaC6Zum4rJCghdiDkGOTcmMn6V9R+neJmOSLiLWR+kG2+ZvUIFT0Dsz29VMkGA==
X-Gm-Gg: AZFdTZf3inAljRo6wK5zGPQ2QIcjeMpSK+IgSb2KrjrH0rsGXhyu26kkf6Uakk4bRSg
	qG7Zja1zy+XBEhr8BJoWLGq2uwTbUX7HFqpQA01sHTyyMqbPN+neOKjVBLfDJGMHr+Oz5yRyaZH
	HxRiuE/brj4Q0FQ0p8SOvADIjL2g6j2PCChxE4t92giIPuBoCzg9JL2PZdB6hCD2PkMRDYg2mMP
	ee78tGfcigNrkrdoijmnjU8BuLqczPrBKglfq5EXhdiOe2I2o/7wE53bFWLPQ9Izu3LmgF29hhW
	KWVpIzPoprYxCHWldEQ95jpCvC+tPFs4kpRh4lkgyx4bLRH0KkU8aNvoclJgwx/elk9FBZA0pHd
	mNxlVgyTUC9RLDTDWcNOJxFHcxpwXlHRrLoc8pqEAPOSoT6qABtWC1OxcPbTiGIYFMs3vlGuhYj
	5Uf3POoRy8WZhUJEKGDA4GlzXXKF2QfCcO+T/m+fiMLNVKy8RFkuxo60e6+peToz0D7ZGWe7hlJ
	M0Ntf0thWkvZL//zByHZ03gdGYvkcIlzzOBuSgrpFLsOpi3jh4bjpKVahmFk0npVHdLfxMkF0Zx
	Ji2F4H54qpSAevbuPTa+St+sDc5Fyj681S+UbOfIe+ic5SxgSTcFEAw3NCqr7WbGzHiIWaU4wPP
	TpK4ucqqRQURS2l8FOH71p+0akGDn+x3SlJzFEQNKs2fmwhh7zXBvbflY/aIF/zHsuMeTbnz99C
	MHeN2Nb4omRs/suVB4fbT1IGPmqHEwV4hRS+IdCuWm1lbyo7XRbKn/+F1RjOvepVwWccY79+l+0
	RcSa2xw
X-Received: by 2002:a17:90b:4b84:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3b94617f69fmr1111564a91.33.1797387757366;
        Tue, 15 Dec 2026 18:22:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm3432054b3a.36.2026.12.15.18.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:22:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH v5] gpio: mvebu: restore line configuration in the noirq phase
Date: Tue, 15 Dec 2026 18:22:35 -0800
Message-ID: <20261216022235.173990-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since commit b67e64d4eb97 ("gpio: mvebu: add wake-up interrupt
support") the irqchips set IRQCHIP_MASK_ON_SUSPEND, so
suspend_device_irqs() masks every non-wakeup line in hardware and
resume_device_irqs() unmasks it again at the end of
dpm_resume_noirq().

The driver still uses the legacy platform .suspend/.resume callbacks,
which run in the normal phase, after dpm_resume_noirq().  After a
power loss, the lines are therefore unmasked while GPIO_IN_POL and
GPIO_IO_CONF still hold their reset values, and a level-triggered line
whose polarity is wrong fires repeatedly until mvebu_gpio_resume()
restores the registers.  Before that commit the lines were only
disabled lazily, the unmask was never written to hardware, and the
reset-state mask registers kept them masked until .resume.

Save and restore the output, direction, blink and polarity registers
and the PWM state in the noirq phase through dev_pm_ops, so they are
back before resume_device_irqs() unmasks anything.

Keep the mask registers in the normal phase.  On MV78200 and Armada
XP they are per CPU, and suspend_device_irqs() and
resume_device_irqs() only touch the register of the CPU they run on.
Restoring the masks in the noirq phase, while the irqchip cache still
has every non-wakeup line masked, would clear those lines in every
CPU's register, and resume_device_irqs() would then unmask them on
one CPU only.

Fixes: b67e64d4eb97 ("gpio: mvebu: add wake-up interrupt support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v5: move only the line configuration (out, io_conf, blink,
  in_pol) and the PWM state to the noirq callbacks. The per-CPU mask
  registers stay in the normal phase. In v1 the noirq restore ran
  before resume_device_irqs(), while the irqchip cache still had every
  non-wakeup line masked. It cleared those lines in every CPU's mask
  register on MV78200 and Armada XP, and unmask_irq() then set them
  again only on the running CPU (review). Subject changed to match.
 v4: rebase.
 v3: use NOIRQ_SYSTEM_SLEEP_PM_OPS instead.
 v2: add __maybe_unused to fix compilation
 drivers/gpio/gpio-mvebu.c | 84 ++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 27 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 0757a784b3a5..cda84338e1ee 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1045,20 +1045,17 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	}
 }
 
-static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
+/*
+ * The per-CPU mask registers are saved and restored in the normal phase:
+ * suspend_device_irqs() and resume_device_irqs() mask and unmask lines on
+ * the running CPU only, so the masks must be saved before the former and
+ * restored after the latter, once the irqchip cache has every line back.
+ */
+static int mvebu_gpio_suspend(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 	int i;
 
-	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
-		    &mvchip->out_reg);
-	regmap_read(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
-		    &mvchip->io_conf_reg);
-	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
-		    &mvchip->blink_en_reg);
-	regmap_read(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
-		    &mvchip->in_pol_reg);
-
 	switch (mvchip->soc_variant) {
 	case MVEBU_GPIO_SOC_VARIANT_ORION:
 	case MVEBU_GPIO_SOC_VARIANT_A8K:
@@ -1091,24 +1088,12 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 		BUG();
 	}
 
-	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
-		mvebu_pwm_suspend(mvchip);
-
 	return 0;
 }
 
-static int mvebu_gpio_resume(struct platform_device *pdev)
+static int mvebu_gpio_resume(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
-
-	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
-		     mvchip->out_reg);
-	regmap_write(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
-		     mvchip->io_conf_reg);
-	regmap_write(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
-		     mvchip->blink_en_reg);
-	regmap_write(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
-		     mvchip->in_pol_reg);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 
 	/*
 	 * genirq skips mask_irq() for a line it already considers masked, so
@@ -1130,6 +1115,46 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 					     gc->chip_types[1].mask_cache_priv);
 	}
 
+	return 0;
+}
+
+/*
+ * The line configuration is restored in the noirq phase, before
+ * resume_device_irqs() unmasks any line, so that no line is unmasked
+ * with its polarity or direction still at the reset value.
+ */
+static int mvebu_gpio_suspend_noirq(struct device *dev)
+{
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
+
+	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
+		    &mvchip->out_reg);
+	regmap_read(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
+		    &mvchip->io_conf_reg);
+	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
+		    &mvchip->blink_en_reg);
+	regmap_read(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
+		    &mvchip->in_pol_reg);
+
+	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
+		mvebu_pwm_suspend(mvchip);
+
+	return 0;
+}
+
+static int mvebu_gpio_resume_noirq(struct device *dev)
+{
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
+
+	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
+		     mvchip->out_reg);
+	regmap_write(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
+		     mvchip->io_conf_reg);
+	regmap_write(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
+		     mvchip->blink_en_reg);
+	regmap_write(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
+		     mvchip->in_pol_reg);
+
 	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
 		mvebu_pwm_resume(mvchip);
 
@@ -1410,13 +1435,18 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct dev_pm_ops mvebu_gpio_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend, mvebu_gpio_resume)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend_noirq,
+				  mvebu_gpio_resume_noirq)
+};
+
 static struct platform_driver mvebu_gpio_driver = {
 	.driver		= {
 		.name		= "mvebu-gpio",
 		.of_match_table = mvebu_gpio_of_match,
+		.pm		= pm_sleep_ptr(&mvebu_gpio_pm_ops),
 	},
 	.probe		= mvebu_gpio_probe,
-	.suspend        = mvebu_gpio_suspend,
-	.resume         = mvebu_gpio_resume,
 };
 builtin_platform_driver(mvebu_gpio_driver);
-- 
2.56.1

