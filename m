Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977103;
	b=pzMFe9BUSvtPDYgiAEKEVgNdS0eMWQidefzYwYGbWK6Wr1vhsDjf98+cY8T3dH4Tc7DK
	 f13/aaA08K3IfD47uhfuNd3PrsomKHfzpyWm/wn+5EcCOsv95YqpcvIMwcGmFOkBF4mlf
	 zgvFg1vl78KraocHsb9CIrOqD9R9yraPk4z2erbo6p3sr0DZWtfaX3ynR/oQ2sd6TU6AW
	 QlB+vfCivbQgf/pYxIq9wuxBM32NmZTRS0QXfHydsEEOEU4suo6e66XuMs/9OJRCOhTmt
	 KxdFILvoCkVRL9Eo/MDNpca39++vKWu9oNIGBZgRdKfuh6GCuv7LeHKRleOpQGFcbCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
	b=gb4qfHh6tSBsRQs+VTyOGUL4usdm2D7l0aerXOK4bGdjg71ChidYJmRx0JPcMD+JcMhr
	 Yi7Y22UA65PP2ybgnI7XVcxYuR2nkGT8km5iho5qMxywZgScHZV9HQLUgkXzDbNNrhQzV
	 HrGw5t759EEE/1O95eEApdhNsSmB3KC42eRl5szdnrVIgInTP0aAQpsknH1f+QZ6snt5p
	 wTqj+HpChXa6SPNUY8XO3sxqLAFl3PZJfQLTzKu9qx5iv1xwkF7WHw8P0+kX1T+nDJjRX
	 gRKZ99IHb3IdZZVD+WYFbEZtaT34b86jlMw48UN/Z1r3DbPqGsm5XbLBkpZthx70s4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Miu8VJUV;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0DA606A327
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0DA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Miu8VJUV
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso2610925ad.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 00:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977102; x=1797581902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=Miu8VJUVw+A0fgi/5PAHyg0nfAgLd3cGDiTqI3gZny61GEwZ4nU7vNgHItxpZnhf8f
         VTVkuBaDyuPXhaavAMIhugykpzJGqtRgQ633yULM6sJ/1z22g/P0M4X67Tvmo5n7R1lH
         2+/GDgKiKnXaASl8/VOTPPY/aZl7GTxUkSE8uNgYNgaahjRuLoozjHBEmlcgghB9TBd3
         D/3b7Vw6tBd88ewnSVeg1EAGMcQnPbpSqF6V/DYpi0Wj549XYQyyTQBAQB/NumlmFqVC
         /f/SRUxvQBVmxyT7fay7j6JEso2xIq+1w037JSBUYNp91PF/CWohs5xDXCtCMNVleHRz
         GDmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977102; x=1797581902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=rA/IoMLfVqQZx+8QjN+2eoa0CIk8UL5n8HPZnlQAnxz+xAkGVk0ahR4CYBYzk6bZbz
         dRRNZEkFjw60owm321gWhkr/7/GUuuvKgZ94an0SlTM9GIPV7vlhqutfNFFnR7yLg/7O
         cjjFnHQ8Gyv5QrHwmSvl12myEhumY8klrzLENDPozeWgFsNaiJBV1AUYWirTVlVTAyZF
         CZwRdBj30bvYtembbEFK1pOV7URHhXbDwOGPa3LP3EfxEEmWqozhtxW4Q0GOpzG2naws
         R9+6HWAWybCcrgygMJqlteDckTy5WRwOLCuIuX8yXyoIRMufQpz/h7yzOHlrWhaD91Ey
         DeZA==
X-Forwarded-Encrypted: i=1; AL+hErH71LSuoy12CPNNWGWIWTQVDtktD15GyhBg9JaSN5l5lJWTxaLRSDEZACpLc14cexEQ3+RJbUNn6MeD@vger.kernel.org
X-Gm-Message-State: AB4q+uFxUysXK7aA4sGhyU7IYJ0mILrJKB7voSAMw+L0fpC2RQJ/pvqn
	GcL5EyGayupLCaBItUkRFWdzGBS9O4YQwly5JjSYxM1ysBSI+HaV8ptP
X-Gm-Gg: AZFdTZdh+4JUlBqESbogSmJQD5rLwjamAP7myEvvza8+s+K3/KiXyJA0EV1MvbVE3IJ
	2zcjjgho8bNqjr+/nySS9T4+TsSRZMncw/sd1dHC0VpFfHdAY8FDCn4a0HQ3FO56M81SLjGvLNh
	pN61BZjy/0PHkChKPI6+TVtfdcMn7v2fvhhgbfXBk9qJMewk6lLxyZTUDRFSzejbmktNZgcMyqA
	fh4eskhjemMPT6rMCo93WvoOPFw2TJZxl0IyHKQmwYqLOO27ieulDNfZTxPE2+SnwtvAcZgyt61
	DtodhQDlLYGf12O3CT7ZqEoyZqV3F9RmQ9HeUnpHDAfQi1ootFyoPjPKmnHR07hBcEWz6VEeS4U
	6Ci8/dMk2gxSIKdU4vZKdbv4FPLAJnlUFpwvsFvi0d4ViZVwKEsf08sriV8j4O/ZBQGmO8o7QRT
	N6G9JgtJVODsqxxXJzk6bEOPk/FZ+ctiwxJBlquCiABGnqY2dxgEONTMR4rxxCqKS+RIdIaZTo4
	AIJvzKmQrvYxrBVzP4MNXKWiEUj29T614TWYX/+JrxbDhgnbDUwmYcG7AZLUZdg6eeDO6auscWd
	hJHnybehCSBkawq0yfGO6Qm9USyk1M7Vhfpg30jO/HRUtmgzD9FVNPG1ukwAOpBpt2xvENLbp4j
	wlu5M7NIE9/HvRjH5bnrCJ2/aRTv1W8ehwhZ1W3s+WpyFBhA8Oy0=
X-Received: by 2002:a17:902:fd90:b0:2e8:e17d:c8c3 with SMTP id d9443c01a7336-2f47bb300dfmr18905165ad.62.1796977102294;
        Fri, 11 Dec 2026 00:18:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-46-137-213-216.ap-southeast-1.compute.amazonaws.com. [46.137.213.216])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9910f5sm11370715ad.37.2026.12.11.00.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: bartosz.golaszewski@oss.qualcomm.com,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodms.org>,
	stable@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 16:18:04 +0800
Message-ID: <20261211081804.560878-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211024602.514080-1-shanshanzhang711@gmail.com>
References: <20261211024602.514080-1-shanshanzhang711@gmail.com>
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Cc: <stable@vger.kernel.org> # v5.15+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Changes in v3:
- Change the stable tag to v5.15+ because regmap_config.use_raw_spinlock
  was introduced by commit 67021f25d952 ("regmap: teach regmap to use raw
  spinlocks if requested in the config") in v5.15.

Link: https://lore.kernel.org/all/20261211024602.514080-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-262402@kernel.org/
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

