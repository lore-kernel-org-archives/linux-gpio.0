Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549029;
	b=FhGCGiag0CBXPbu7knzRoIuBOPgMHguQibTHRLoQqUaJSevkcrQOJTazNXkvKTveGot6
	 NtzYIeKSZnI/yswFkJs34SA13nCB+sZXnQHpetVDK7OFOBet2Z3IA3kdo5ftpipTRf+7C
	 EK2ohy6pr5ACbd5+1FURpPplX3Dt9fBIbY2Aw06/CjCaK1mKoQAcEymAkgmduGadeEQ1a
	 gWbYJJVdaJZFli9BDKYa5TNMRn2W3keF6EH7GbUnTJ32QrrYdMhH5l9LliEoPddMop/Lc
	 EqiAYG8L1MxN5DFTKLUcakz4x9fhS7KpDwTR2+iOkGaS3XQMUyTARgpeLefSbSwIhqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q0zlHM8uTs4DlzEmG3c5PizBI4mww0puRugCkBHvIBQ=;
	b=iK6d3A5aLTuRszf4xt9M75V9esSmB6qXJUV4u6NsrLSDS+p2k+FKwm2QlY9cSy3Viw8u
	 9Pumh2xFSgBxJnDqezN4idqFRA2FwYo1wl18vrmaNsJDw3h8g+9y2gG3VkxIt1Ya5qxip
	 pz40ZVXqT26STiJb8lfR2v1wo3pLpMfXgy2W9L3Tu1EZj7mAla4ndjKvfVpJfe07Q5V3b
	 6lKZUex6n6TRv2d2iW+CWF0IbzFQJQXq+0ekGDf54aveZQzo/ESx+0x0MWmy1hnNwvVTy
	 C+eud93AHCp6LK/u68kMSCYnZiAJu2nlH66YDFCLv8F+67qfTVocs+eKxPNFf43gUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4uUwm1j;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A78606A33B
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 09:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A78606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4uUwm1j
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1282613a91.3
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 01:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549028; x=1797153828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0zlHM8uTs4DlzEmG3c5PizBI4mww0puRugCkBHvIBQ=;
        b=Y4uUwm1jOfN5K21+Yp4ZfhRVj3/SIC+xLs6exYETDwlp7lFsv0XHlaiLZqNItJGJOc
         RZrJjI47rD/6wDkNq7bpv6ujOQQ3ZLRWiB45ze0vGTk0/1EbKSuQu5BtGT4mAJLi2efz
         fvoAVQXk3iS2AHrTVNzUcLpUVR9OFXw8bD+a4w5oEEoU/RRAci6UJQTOQXOhN1qDzmxJ
         4GtwcmN2QNvtAG6LQZib0DK5wHh/X2Dx7QQ+w6PQBrPV0lgUGZa0pjGUbA4kCvQrK19M
         3WRHgp8LnerTquOM/C88a8EGmfFFGeatDW1hiy2AHhZCeIkVp+xna+DnHg380LyctdPs
         Hj9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549028; x=1797153828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q0zlHM8uTs4DlzEmG3c5PizBI4mww0puRugCkBHvIBQ=;
        b=jgRqz6LKNhXx7rMBBIBJP7o5CzJ/TZLzMrypusoCkugZNlLN1sLGknG/tNpRZALW6S
         Ou+n88vS8+vxtlAGtkds0evrgw35D698rz0G/GBt4GfPE8z8HQJl6doZyr7jNbxex9fP
         496CIxzd+oaXlg+YMbuZ1TB5u4c+ZRHN1KFW9fKUEIA/hT473h2jaZMpZZEb1D9sfh7U
         +o9h2zUF2h9PHTN9UeRnAY/UMyBx4GQ7xdgUC0/zUihLxXdNMI5d5XXM1YTmlxfNaPyR
         3WF9Cj8axGPSIgYLUhKy157l4QLnV/bRS/McuLiHbKZxGDtnA46HutUxXPCKzrghqhNY
         sU9Q==
X-Forwarded-Encrypted: i=1; AL+hErEOjnHNo3W+FD1tbcKHmhUx5uQ9lr+rPIXZsoSyDexqyW5YSAjJKVAx37T+4pxiubJLwTSeEdT51u0u@vger.kernel.org
X-Gm-Message-State: AB4q+uF6tnEN3rdXHD14dwWddPb7382tsuGV/Ccj+AEe94usxPlYhz65
	KhhjYmU+ARP552vBRum/URnAgzaiZbeLkdf55PFKgHa6lT8ouL2qwTiT
X-Gm-Gg: AZFdTZfTsRXKNjmiQ0vbS2821d/bDKVY2jIATLLm0LtgIfidu31AqQ8K391y1anktcz
	W4uzg0uFzML7V1EJJYga5ulQpBsKaK80aS/Jx5K0fFRIwyMWPV/OrCeIlIztl95Wg2gtzelemGe
	X789jRIeayHENXxv1Q5DQADeoT0+S67G4NhkjBjp+H+4/HbSRtne8w1WcWTAVGcoJ+jA9/uwGFV
	aCYlLlILmDOz9xGE6A1niyYZW70bByu8mQONryEmJ4dsuNYc8qbJuiSWVTDGzCZYAuNPU3+aOU/
	bC8AzOz/oEvdsE/s2datP3xLLJeHGrW98wyR9bF5JOL93QrdTAHXHIPWUA4gJGxciHS3HlpFpUe
	g8mZF6k1OfFi3N+fSnRTXXpkrYd4UE77F+BGDSVr8GgvVbvldGp6DAg1rS4MSDDeJbCoEVl2tNd
	inBOCngyCDhzwPClHiv5as+vIzAiOXFvEb/y5Of9L3RBrgbvVR3veFc5FKt+UFtWxS1n3+Bn33S
	K7S2hhFy4WtLQPnSvb5wGCBl/Isf4YjuDy4A3cPjUT8I7b9P72ovcJxIeRqb8cG14bgA8dGzgTf
	plCjyX2Myl2O8VHLmei8QspukgLi7kvf42sOi01P4iLYqCdiOXXT/IMHNTBo4luWSvEnSTWueu8
	yLS6cI17wGw505wdUDsLC3BjxGK3kWuRI4lT+65Kn9b43Zs7MYU8vljcyhD+XAUOQuNoxbOsKAD
	d+rw==
X-Received: by 2002:a17:90b:53c3:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b5e06de08bmr6729898a91.54.1796549028272;
        Sun, 06 Dec 2026 01:23:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 1/5] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
Date: Sun,  6 Dec 2026 01:23:37 -0800
Message-ID: <20261206092341.951083-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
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

Commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in
mvebu_gpio_level_irq_mask()") made the driver's MMIO regmaps use raw
spinlocks, because the irq_chip mask/unmask callbacks write the mask
registers while holding the generic chip's raw gc->lock.  That only
covers the regmaps the driver creates itself.  On Armada 7K/8K
("marvell,armada-8k-gpio") the GPIO block sits inside a system
controller and the driver uses the parent's syscon regmap, which syscon
creates with an ordinary spinlock.  On PREEMPT_RT that lock sleeps, so
masking or unmasking a GPIO interrupt there still sleeps in atomic
context.

The syscon regmap's lock cannot be changed from here, and nothing else
accesses the GPIO bank's registers at its offset, so the shared lock is
not protecting anything this driver needs.  Map the parent's register
range again and create a regmap of our own with the raw-locked
mvebu_gpio_regmap_config, as the non-syscon path already does.  The
mapping is not requested, as syscon does not request it either.

Fixes: b6730b20837e ("gpio: mvebu: Add support for the Armada 7K/8K SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 6c2bcc5d749c..ab350c8686e3 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -42,8 +42,8 @@
 #include <linux/irq.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqdomain.h>
-#include <linux/mfd/syscon.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -1163,7 +1163,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
 static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 				   struct mvebu_gpio_chip *mvchip)
 {
-	mvchip->regs = syscon_node_to_regmap(pdev->dev.parent->of_node);
+	struct device_node *np = pdev->dev.parent->of_node;
+	void __iomem *base;
+	struct resource res;
+	int ret;
+
+	/*
+	 * The GPIO registers live inside the parent system controller, but
+	 * don't use its syscon regmap: that one is created with a normal
+	 * spinlock, which sleeps on PREEMPT_RT, and the irq_chip callbacks
+	 * write the mask registers under the raw gc->lock. This driver is
+	 * the only user of the registers at its offset, so map the parent's
+	 * range again and access it through a raw-locked regmap of our own.
+	 */
+	ret = of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base = devm_ioremap(&pdev->dev, res.start, resource_size(&res));
+	if (!base)
+		return -ENOMEM;
+
+	mvchip->regs = devm_regmap_init_mmio(&pdev->dev, base,
+					     &mvebu_gpio_regmap_config);
 	if (IS_ERR(mvchip->regs))
 		return PTR_ERR(mvchip->regs);
 
-- 
2.56.1

