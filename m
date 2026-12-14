Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286395;
	b=IW2aNlRQxMVD4ry2gLx/nXpX74ftNEWQqQPBF926I0WAvwkxPKfJRP23f461DwNlc4h+
	 mUQ59sk7kk3eiliS+WZ2JUxnSLU8svZmn0DAMAAvTh27IIawORFqJvPZROoPJk5mg423P
	 yjd8lMR24YAa32HwhU54ogkAmidYCtAZrfNey6EsAjCgDfK4zgL0b6IBngczyQUieTiMa
	 vmDPi3o0BDyltugA5AKlh8RcLJiwu/QYvUoNcpu9Gyz9BE10A5RrodYkom4mnMG/ZXZNf
	 FBC5PI3B1rwtj+O1pOzp6LIiHz8oB9KBIlPV5KUx50YmpO/ni/nzh7JN5ggXEqqXX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UKgo3DT1ej/HbzBX5+G6oqME3qrKYYR2KfxlOWwvBgo=;
	b=iZ0bRJM+IyYSGKAI8HOF84N5LMTiotiqbV8I6R8OgCo11D5W0UneEcy7b/tdw/bLhGYH
	 xFdFUBDpn8tLsuzo9j9SDmzSu0rvMsijh0WFloNm/puafJP5G05zBwGq4aEni1nEU/0T0
	 uaEX2b+gMIWhnoTpJtBA0JInURf1dWESt/UTAjGkVeYAf2uUi1hGZRxCsDMfzJ5KfTbDg
	 4Hbu6vGbQrHtgJpagiEESkcM8lv9Fc/t5o1lYS9rZopazWQ9IMgK9MH9ERged6WVuE9X1
	 IgW0jDi1+WWdHfKklkGNeVMTwUiLTPPaG4cqnNuSqkpQnq5m8yuTQPHE0qOGFSKoDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZJVd4Fp;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A33606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 22:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZJVd4Fp
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f3f8e00920so768425ad.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 14:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797286394; x=1797891194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UKgo3DT1ej/HbzBX5+G6oqME3qrKYYR2KfxlOWwvBgo=;
        b=AZJVd4FpY9hyqtLYPZ/SCKQjQ7yiJwD1hfpJc+KFUZ/6BwRHQVQxq2vEhVjVYT1mBU
         xeUPeAKgcxhjBmMb6ZZYfUNPCwn2LUeahwgR8E6iFjG8LEqiDkT8TR5bZDBwnzCEaoWW
         xtop0MiC32jl/PNYkNpwEIxPS927wFFshOCDvM964DAWYhSiyRN/Nu3uXVjU1Fgd9u+H
         8LZ0YEpoPhKinMxLGJOS9ocZQ3/hGIfZ8dSFf8xuDPqIfe7zJFgtemKyPS3tjJuwGZ75
         AeS8IsQ4zE9YKMAfcRvZ+kMsyPx2r2OSjVf386wEsReKPXLrfr/UL5XNJfkmeSQeMNoY
         MgJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286394; x=1797891194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKgo3DT1ej/HbzBX5+G6oqME3qrKYYR2KfxlOWwvBgo=;
        b=MAacy8fYCXbyYoIDph3wbmp7tZpm9Wv/TYXGW9FUyflYVX4oU/s8ZuLsutf17PsvQ3
         fnlodOfsQQJHeVptkVWyBbGCcyaf8QfmsiYuTwcPJ6RTztXVYBtkVE5UFxCZDwJH1Rnp
         9YjrCk9Ux7fCkGGUJdy4xoj7RKizWRDr2pw98b0mMb+ux4U0R+4fDz081UzvJvc5SXyp
         cJj3/tyWkyi/q3YguPTcP3Q+4HxnbtlxTxPlr6AwOY/rWFxlm9CSHQu8z+IiqpXoc1IL
         ncTu3195jsCPsoTDvflZnUaI6U4/F6e8B5/dZcsogAztyU9fDDkm8zhe/3oqRf41ThiO
         tfbQ==
X-Gm-Message-State: AB4q+uFAOmgDwNygn2O8bjb2nG5/6LaKqXEgLq3mgwVDXHJjwKu01iCy
	n+FG8nRjPmSgHUIrlm0xDUc6IvCLnAlIRxH7vxW3E39BSah8to25AXtXCD3llQ==
X-Gm-Gg: AZFdTZfkaDV/27WxstI7Z+9kx1/INfialjVyaUih0un5L3AzIp/rROkG5FRRSwNGP1j
	9NVmzRPfq87iI9G1f7Px+7bW5mqr5NVJGPMcj6QtP9NfXkZ97cxGLj5gji4BgreF5l9D239tpkn
	0k6gZYXQYuBhuxxV2deNjILB7UcBxECKJ8/4AOOMUkcDKK5KWVQieLB8vVJZEnKUZfTyu82viw3
	mS6uxQ6+TS7x7dX4dlo1kVIaP/clQIaAfKecuB5htX1HeeUy2NJaXxSAQpPWI+Sr0gaqE2c+/2r
	xpHoHuYJPvNYFuNa9k8CZzgtYgbO2yB93CZZVk4/M6Kg5PKNC1GGFLk07te2HfZbDhuhSpAnbC/
	xaN5uhWWxnv2C7PxuLYjQgEKxVlbkUDAXWNEiVTMbrFb5f6y5nDccB/ryABls2Ncsisbmigfx6r
	qRG3ckzFA04NXjHNDH0SSQzcx5u8sd4Io/ZvCBI/dzUZyVvwbqp3zMIBrUkBppL2xM/oFr3kmJ4
	cXJ3MIKrIatH+o/ldmOX3vkhS9BvgGmubOEFMe7ylDY7REmpZCJMXMvmSmGoJWkSrOlA0/wUlTn
	+OA376ax6SPah6TzpA8kjdMwLEx6aEHQEMBnlMBeXYkO/4AaFbaLkIB29zQh0lM3qRff56BSVuE
	bxSX8BLDQn8kVqQYiAYjFjsPU1srjxPGjj+p5HEg8Sw23caCzAs0NN9FktLrb0CqQFbb5AErS1k
	jcih/j5OFPrCBCoC2El1JRlv8bqZOCeut7Pdwhka5QdquAurBmF0VAlRQ46Sc=
X-Received: by 2002:a17:903:298d:b0:2ee:81:1714 with SMTP id d9443c01a7336-2f50413934bmr2118475ad.32.1797286394101;
        Mon, 14 Dec 2026 14:13:14 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f508588854sm148975ad.64.2026.12.14.14.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:13:12 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v4] gpio: mvebu: convert to noirq suspend/resume to prevent interrupt storm on resume
Date: Mon, 14 Dec 2026 14:13:10 -0800
Message-ID: <20261214221310.98932-1-rosenp@gmail.com>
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

The driver uses the legacy .suspend/.resume callbacks, but sets
IRQCHIP_MASK_ON_SUSPEND on the irq_chip. During resume, the PM core
runs dpm_resume_noirq() first, which calls irq_pm_resume() to unmask
interrupts, and only then runs dpm_resume() which invokes the driver's
.resume callback to restore GPIO registers (GPIO_IN_POL, GPIO_IO_CONF,
mask registers).

This ordering means interrupts are unmasked while the hardware is still
in its reset state, potentially with incorrect polarities, causing
spurious level-triggered interrupts before local IRQs are re-enabled.

Convert the driver from legacy .suspend/.resume callbacks to noirq
callbacks via dev_pm_ops. The noirq phase runs before resume_device_irqs()
on resume and after suspend_device_irqs() on suspend, ensuring GPIO
registers are restored before interrupts are unmasked.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v4: rebase.
 v3: use NOIRQ_SYSTEM_SLEEP_PM_OPS instead.
 v2: add __maybe_unused to fix compilation
 drivers/gpio/gpio-mvebu.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 4273d0957cd8..d47716d14d73 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1045,9 +1045,9 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	}
 }
 
-static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
+static int mvebu_gpio_suspend(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 	int i;
 
 	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
@@ -1097,9 +1097,9 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 	return 0;
 }
 
-static int mvebu_gpio_resume(struct platform_device *pdev)
+static int mvebu_gpio_resume(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 
 	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
 		     mvchip->out_reg);
@@ -1410,13 +1410,16 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct dev_pm_ops mvebu_gpio_pm_ops = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend, mvebu_gpio_resume)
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

