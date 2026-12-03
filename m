Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338721;
	b=gPAu7xx9OjVHstIvyKrD18ZLqgCD1UVYX7iSVIX5/gYKI81HBz5MJfPpvrX5l1AaRCxh
	 u4uUshG87R00IblYVnM2DxKQc/zBs6xb7xYYQsEJhhaKdZgL0prGqgX/2Gaue1G7+elpm
	 jn+S77nP/KifkhYQGfBX0qsXyzODsz5V+dKy5ezRjkoBn9Prv8CIVZIxn/ukMjrJ1BRJX
	 lhx4E9fjqMfkPaC6HhT+yB9sARs+wx/1AE4fhyjLeZRzcfcx0w30/Nkig2qIo10Zscfb0
	 htoEqTthlhbYbUR/pAfcxA2SADZEZ/ZHmAs4EhjOy1b7USBjGY5z1Jv81oeO35miHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1XmmZgZo1wNXyIoZC5UUdicybrFOe75GALzhTMuQ0zc=;
	b=DFM9abF24BJuDbxPKtp3KxVjVr380vqBbAr9paSiSIDrHJAaEy8EZGUXH7V5SfCi+7Pk
	 Q7RmChm/lF7jriCN3oS76sTJ9b5kybUVv2QEe40d76hXckoqA2soZ5sefFcOr3CWQel8f
	 LPIvXcd3Ml8NmY+PTJg7WTs/t8Xv1s5mJGYZSog2QqU0CV28GOJPIIxgnqXoBKPeJRTiC
	 7zSrlNF4CiwJqfzsIhKCAajyGtltS+SrREFMicJHHq7gPH01PhJKJHc/dtJ7UfuiHsI15
	 mLEAFRKJUzJfeOOBFDbbOWwjiJTpNzwSF2xD2VNkPaQ6F2+uPAaSJD8TOSPNU32HBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AjgdB+36;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FC9606A332
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 22:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FC9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AjgdB+36
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so242622b3a.0
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 14:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338720; x=1796943520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1XmmZgZo1wNXyIoZC5UUdicybrFOe75GALzhTMuQ0zc=;
        b=AjgdB+36OnLce/TokTzqtI3RhliIh/L4ex0QgmCxjq7LrE8IqKMRwU9yFz2s4FwZ8E
         vnVIp4iJhbo9wSpHheHGb6+zV7/QWiqS4/KfUdJOJyCwiC1n5QGxQuAkR3ZEjRfJJNHx
         VKcXzY0zU4JArl0zOUR+L7j6ktea6XST6C5WZ1OElayMArTiPtvNhH+g/IE3Or+BBq/U
         8TyJlyFAdLRnWtjkwOCZkW4B6OkV9QeA914IIK5fgHXjd2oPVBbHY9REAgUgYqAGbNrC
         Lr6t5PrgiD8Dq74gNUihc21EwN6mK23Tk6XYR/AzcnI6+3TOXU8+bxFou1hKvAC6GpKl
         5pKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338720; x=1796943520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1XmmZgZo1wNXyIoZC5UUdicybrFOe75GALzhTMuQ0zc=;
        b=BTUSaeH0+VuEjFkQHqoqjw0VSl1YIJ5M4LRx3w2lEbRAUdqiQkZ0Q/XRkBsArI+wFd
         2YdAzYXwD4Lu6rerzyLvzG1Ron/9yhApsho2xJ7CmqxxHCFdl9vYdQ88B2Tp9ehSwCpt
         whTsJi+0xM20uB2SFtYtyk2jajqM/JRnmL3d6b24+Js9S9URCqwls2E4Ssy0XzcEq/jx
         SR+XhN9eWMq0tsrk3POigzTLamzvHKrRpvmH3zPsYImFs0D9fA35fGePFO2Hbw/8iGy0
         pil1pPioWjXhuKgTycEb9wLB3gLK7f8RDhLel6Bmx8z8lspj4XQqgxmmws7YU4+MX2Nl
         o0Qg==
X-Forwarded-Encrypted: i=1; AL+hErEodtIar+uX3FizV+BQbLHu/yr7D7DWBXlBNHIW3zPbU4ulJlCOyLwSGbeq/quFGiECUjGo65PwIDwo@vger.kernel.org
X-Gm-Message-State: APuU4Z8mAB9PDFFLEWsY9rjdMgRfpr3YX4A9nnGsFruztNZHy31izDqD
	QqNxBqlPY4BJgvPeQxqvei0oob8b6LovZ/sn31klORURlJVKxZ5/4YOi
X-Gm-Gg: AZFdTZduKXVnT1JdrWjEBjUL3+hwRrVofUlAPpZAb4pWogyMGD03HoQltMhZN2r8b72
	SoSYohhSGpGBuQJg23tUMY4Qus7IAOZdOh2C2TU5To4MeTev1760ZOhGaQHwBAXmY3Sxp/wGLMV
	ObNhjTdJdGEOaOUFwlnexbTbXroAxul+izEnS3hOGe/vtDfw7GoVolEj/AJikVKI79z+aR+0v1+
	YA5GOA+ORjwAcCaJ3AnsHrNcjLG5zUgsV+44M/WOnnOtbPbR/hqQ4GXUhsmuHwG9x4FupJKXKCs
	UpKtyanpQIdgk64OlBtFUQE3I+LAUcii80EboA/ORaAHluL0e24+u2ymLUxZH4jQAuF9BvSxJKp
	OBAgwOQGxUB3CEI3+1PR7FFnAo+IQLDSlKNejeZbhGy1Phv5Bl8eV2DJPZ2vwkZ1lw8ETbbEESP
	CwiYw/Krt4Qz68dpgxP8GHL8JClB6k87t8232pYazkXojuGh8IZweA7jF6OlpH6kgSToY3e9jYk
	xAyy0PwhhhPuBIsXq9fJZRjxhssOmEPKes34YPaAsbIT4XcSWPa+VVQGj5W+4u/UtEB9ADgVS6e
	2Tl73OQbGrg2MLayLrg26l84D4Ye8ZplrLz6Gk6RsdCqa1QWGgimwZJdJh+iVsPfUnb22d0qa6G
	ax+GcPtb3n4k/DzUq8duFiqTl/st7as4C++A/cqVxE0ZliYgwDKnmvW9QROCoMe/tevXkK9wMyn
	M+4Q==
X-Received: by 2002:a05:6a00:10ca:b0:869:84b4:4b36 with SMTP id d2e1a72fcca58-8de2cb4c4ecmr357956b3a.16.1796338720337;
        Thu, 03 Dec 2026 14:58:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm301494b3a.47.2026.12.03.14.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:58:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rosen Penev <rosenp@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH 2/2] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
Date: Thu,  3 Dec 2026 14:58:20 -0800
Message-ID: <20261203225820.83277-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203225820.83277-1-rosenp@gmail.com>
References: <20261203225820.83277-1-rosenp@gmail.com>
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
---
 drivers/gpio/gpio-mvebu.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index c202b946f595..a2974515b408 100644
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
@@ -1167,7 +1167,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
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

