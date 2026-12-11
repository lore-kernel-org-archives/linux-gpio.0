Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969884;
	b=Bvtl6mlsi5w18b0VcVFsSNO4zRVwhSkvO+BBifUID6JfTsbOZIHfQQm9S6qgGQcj/R/5
	 hYGeZzlwSywNpKR2JwPUgPpTdxYt6lz288s6tcbAtC1sWTzCyDXhhM+UR60Gsg/zqJjqo
	 nO4MHZLk/45LpkmlR1h/4P20jDGK+ANxLGy03zJCZsmHHo5E+QLMS2y5Zzm8GalOMuWQf
	 PG1x8KZxiMDeypdipmP3N19B8AKib0N8IjDf7f6FnzaZV6c7buJMgCmiDmwaNi6C78z9E
	 cAjaLDlCL1UOMdEsNYcDVcJtTHSl3ytMCsk+3JaBLaqsaLbeyGU7iJ0jj4NqvbCl8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scTiGhxxlHFdrP92Qwq7IsZFoyUzUus6TH6+7H9zBDo=;
	b=j/yiiAFW2wEuRhjtHi5NZ9eF3p05Wgbencr9rLhy6PXPQRxVSV/HhOwDDOL8Z9B+ag+1
	 0SST3rCt2aMNKW5gubVfb8U4SWAxgkkcElc7XTAhdqliuciqjBNo2+Fuylwr0xcWl10ry
	 MqxGxdlBO22nRELAKx//THK2vKaUTxDMT627dBV/HL8U28wJUL3Vj8DOKezY5zB7cvNfA
	 T2tkiYb4IEYhclMh53a/1qW9KIzSn1iHSF5E4K4cdRIcjaFMm8WvWHwfu9OQT1OUXQu1O
	 DWhI/gfbTeYfQmU9M3Lv4Qb8c7Wv9Gra6c1EEQt8vEtKqesOg7yIdlD6N0452smgzQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAqBdvJ1;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C231F606A691
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C231F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAqBdvJ1
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so809713eec.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969874; x=1797574674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scTiGhxxlHFdrP92Qwq7IsZFoyUzUus6TH6+7H9zBDo=;
        b=YAqBdvJ1HhNU8OZooKy1i2glxCDObxtFRYAApn8HduJOJmecpb3vVYNCEXSMeRz4Kh
         VeWQZCq12QhQvoxrovws7QX/goyDFza4Ccq89/k23wmEwyfDzobsRlrx7pFCs9eQSl1y
         VLOSLIv1s0Dr1z3wlxxjlgyjTorXNuWqLJhbVr8vFY07m1gp5u47zJ0jxq5Z4HAmO4GP
         QBWu+ohVeZ318IE2ormF5uSq6OWt2XxTpKP4Yj3ckTIdolc2HasboNi0t7MU5gRaBRix
         dyEXZlZoUzsIux2atQQhLSCC5zn/DFOX2tCnGNMeqIIlpE9wQKmFtP3clER/kh39KFxy
         EuUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969874; x=1797574674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scTiGhxxlHFdrP92Qwq7IsZFoyUzUus6TH6+7H9zBDo=;
        b=Aq8L1UNVClPaEa2bqpfuArafv18lNIzEoma2W+eepNVbltlFzqZNPV8h7L/fJkH9WJ
         QPApuPwjr3CRPq+ma8EgpifjD2liAEvGj6TCrfu6rWZl+Lklk9HI0Q+K3Pm8P1gOvhmy
         ChdVTAl5Pv2YldH33m8Hz0Heowq1i45yqFXZRgbAFS5xWoxP5Q8+4WQ+QTNnKKwL79hk
         V6nPlByFyh8kWR2cuAfV6Lg6LvRoT+/TQqwLk7LVoVHxojArV11t7zBQAg+IDiSFYgzd
         u41QsrO7JjaR4fWA9nyweyZ4aRmQof8uDd7f+S2QWNKZ5E/2D+nKTXKP4gEu637oqgBt
         6Low==
X-Forwarded-Encrypted: i=1; AL+hErEXs+0s04n0fcwgleqnyo7KunD3/FZhoPmzAXEzAe2AoRCrY2ee/RXA6P8ERKcuMBGkjU7nFqzg5jKj@vger.kernel.org
X-Gm-Message-State: AB4q+uHAIWHoWlVc5geqqTe1c3jAQLNzYTK52YqI43sXRRZWPwgxmfBm
	WJ4nTL1fjdcBQoxjzQT9DcLjz+NkIUBp05lDjDMS1oAfOVBRn51gyf4Q
X-Gm-Gg: AZFdTZeD40yu/j+pQj8UH9fQ/Lzf5FCVlsr1HF+iL/itlEXnOmIVKGVOnsxv4AGwzxS
	phhYjRHZ1Vk3SmbgkraTvL5AtIIvNHw2vA067yMCEtJb2UYLpol+PAq2s5jalptnNtTYDWsaZYY
	47qJE3g/2MxgqO1x/c9JZc+bN5HyXY1hnfyDOMDuVDae9l9O2oJ2nKgoRJsVOuaCoLr73prD7do
	1wWFT2XuJdfEAEDYFwSwAQZcFQHQciFtFxtpl9DXJENQlZTwtXs0kM4cYJgFZWgQie2Lc5lTOol
	+qMptoPJaRv/HNT1VOzLgFEOgyEH/zZmyBuMaYZkC29SmD6H1Z4J0tKiJ7+l1Le0GRGixuOuQdP
	Aq/4o105zsHRONfQdVFSmJYAuWhYkJsuBMTk118SLTRUyc0xLbUUGW5V/Amn7hOjyX8sBYIm9+B
	wsScyxJotSYD0jqisjIYZjBVyB91PR/wDceKN8jsrOHTXES5KCLIQMzZ6s5QIazwo7DDfq+keZ9
	jvlsSqXfqdgmypEFd/R2OwvijZblVb2qz8SUtVtQ/NADiD85fNzSeyaYnRcrbd3ZMBoUCQV+NBN
	AsJ63dQfL7DfxbTcrDt1j9fMIQqTYLs6BoYjGXi2gC1xYJj8lI5nJNoMUp+mJ9SmQNnrE7fbM7O
	S5+uqVBruzfTFK4AxTdm+bqC/s/I1791CLSUkUMrmpNG41kUT7GaBKqygd3yULMn1G+9AumBN0i
	e8HISbBP6v6J9Lc3r1dAj0U++PV90vtRXcJjxjIDtAZRcv1rek0ivp+pUgWtY=
X-Received: by 2002:a05:7301:5f0a:b0:387:217d:98d with SMTP id 5a478bee46e88-389e3642b72mr1851266eec.32.1796969873670;
        Thu, 10 Dec 2026 22:17:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7798af3sm2410207eec.21.2026.12.10.22.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:17:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 2/2] gpio: mvebu: restore line configuration in the noirq phase
Date: Thu, 10 Dec 2026 22:17:43 -0800
Message-ID: <20261211061743.887745-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211061743.887745-1-rosenp@gmail.com>
References: <20261211061743.887745-1-rosenp@gmail.com>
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

