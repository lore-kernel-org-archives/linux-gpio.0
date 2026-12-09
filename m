Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826958;
	b=L8469KTxgGOkXxC1L94K/24figZZZpv6T97bYDgkjE2gE0rfr6CLFkcUfi4C4ZdSfEn6
	 umVs4CPKGKfiDtAOsIrN1f9hvy9EOsv54RUcNN5Hb27S638q01knpCwLk6SebU37aisL3
	 FkLAPEwSgyd0rJoX49k7RUe4yIciEnd9wZlxEzvVut4Tjkhh31UGEbnPZUz8Gj1cNC5lB
	 bNZeiqW45EzTJN/g1aMDNkRW5ASxl4Qd3I2ezoTFDFQn1va4IEPiQouS8gwQ15o2i2RHN
	 5gKwaq9lbCt+by12oHtRzSSQZpcD0LpI2/vlyUeZuQ4v/UI9yGxkmhhVl/F9ocBetig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=utpJx8Cd847ywMsidSbkQlwahQ5KVFRRMmFlpQfQqwA=;
	b=mofOxVbyMA6hCwBCGmnVzPA+VC9NKgm0xMy09Cx5DR5Pasxqa0NivPPi+cdJDoBZCLDQ
	 /D2MnAqBLA72Me6QhklnNSYAMN0LP1RVbYYbzLK3QtV3a/iH+pNn0Gcpj/sShTvlutzL8
	 2qDzhb5QG9zoUruE8H6NXHi5YzEMNTA50QmjuBUFfcdroPuND1hJPPNP2qba/gM2J3Knw
	 vnlIIRnwfSdjmWtHkO3SQxU/OwZ5DxbT4lIzSuGuxy2XrMlE/tWgFQOwYPZMdMzSLdgGo
	 PnbZkX9OkpG9C5SNtvlccO0xKcxkZ11XNA8xsyqx5FIlPs+TJA2KwTSRFLdSIqRME8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5pcKtp;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F301D606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F301D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5pcKtp
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5545be03b2so135401866b.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826955; x=1797431755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utpJx8Cd847ywMsidSbkQlwahQ5KVFRRMmFlpQfQqwA=;
        b=yr5pcKtpUNp5moD/BfZPuSWxCIJNGsK0xq3Mfx/Ta02HanRtof8pMVnTJcw0u4lbvj
         F5oRIiGpn9207Q5D3dso7Cy9tVspTBi6NeLtd0erQRZJQ6643aSecNUMh+QHcBulIl0G
         6CrhHFX/OHLJ8mp+aMbRTrvx8nCTxRv6VKpaqsuYAl+NWNWQC8fgNFIBYrFYHX3/0AfA
         fTZzBzddv0RZvtVEoZHKf8wdBGMWyxPUpNH3vt+jvWtmt5dRD4hYBMwXw7kji6Konv6D
         04W8sPl7DF7RKFePTzYfSg8gJadhQUYL+oo99mufe0C/ao6BXfDiTs+1azXxh3QV51fF
         rmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826955; x=1797431755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utpJx8Cd847ywMsidSbkQlwahQ5KVFRRMmFlpQfQqwA=;
        b=sEU1XGuA+KeqXQRGNLl2sbE9kvSJ/Rlgb7i7luCDbZq1o0bR0A/BWgdDLJbMdjfpGd
         fLrtXQIaw+1FH6QkH3Ebd/e7V/KC9hJx4KNexrC9X8jyTsvXGVYrcJGJJRe5e8U0c/t/
         fa9e+iCpkEvMw3zwJpNSxKwsMJ965VH726792h5S0gBBxESPSeTbAuDMtfTROtwqGN1S
         dEK2B2WK7k5whPOR3wOP3sh+gngRFLyMosw5HKbpTcUfchRiYdvqnsljCmzzS/Rs3QMq
         784gM7loD2fPyYEog2pEOgI6XMQeb0RHzgPQqa1JpFqnjy2Zp5pq2LDWF6oS/Pyq7rgL
         d4/Q==
X-Gm-Message-State: APuU4Z+EyQ0QEL30k172FHy2zb9Tminj/z2nZL2KrB/RfYpcLUdUS52g
	1NJ6d0CbhL7ALWqia7AKdSuzYBIfGxEtUwPVKUaqg8leGGiyYIQe6vRnaEd41ag7k8s=
X-Gm-Gg: AZFdTZdk38O3+AC7Vw3fhNPJ2cscU63SFJ54g19KMurqMGlmVj+NqCwVoVtTwO9sU9T
	HPfUeoeZ/pWVPm6OOf7YmiPzhmoFYpCAzyl/UQyxRA2vTh+da8xR+ZSZC0lrW58aABtLaxcAd+G
	2Vw5Zrl+BLKrP3KZ9PW/EQRJxh3/NzL1zqBbxtcW3a+PA3Mw9BsPA5Fp/oHloy6WwrjbdpBfwRS
	r9Lzd7g8OOo+SD9P5vCH98+WobBP83gTt2CiKg4jgAlrX2TAdpUYgrHn4a6u2i6Zo/pCihtJF+B
	p+IQCFe1eFa4/kRgQCnXPawm4V6B6L29LawGJfDrk/s15H2C6b3JbwQ0uyCoGA+WR3EjlsS7wSk
	lgqHKo+fTSp/ambAQxSy9eA+0uNrTG/l8UYuAQh9ytVbjQEu8wMQn8Tmp2X3BhKmu2wJKo/qvTM
	qU+zgluQhD8ooTls7Lfr7/DlVhx/jhVuUr1Jw1w7EcjVrsJlHD4TLaD8Vk3+b01t8cMgGBlCjx1
	2l1Ox+QdymyV6ZLxLk0OXfnAAi+1zv2GWbHcy0ophO+4kc/PJWHNykK4tB1OE/RVDH/ZRF19Pg4
	bSFANFchR3og8qaJPxE+CDXyGMK+l1XrvaI2O++Gb2Q=
X-Received: by 2002:a17:907:94cf:b0:c55:699d:1b19 with SMTP id a640c23a62f3a-c5596137cc2mr265092166b.21.1796826955296;
        Wed, 09 Dec 2026 06:35:55 -0800 (PST)
Received: from lin-mg.qblox.lan ([185.177.137.147])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10698sm84937866b.50.2026.12.09.06.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:54 -0800 (PST)
From: Maria Garcia <mariagarcia7293@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guy Morand <guy.morand@bytesatwork.ch>,
	=?UTF-8?q?Theo=20L=C3=A9brun?= <theo.lebrun@bootlin.com>,
	Maria Garcia <mariagarcia7293@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] gpio: pca953x: Fix TCA6418 interrupt handling
Date: Wed,  9 Dec 2026 15:33:21 +0100
Message-ID: <20261209143321.95348-3-mariagarcia7293@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261209143321.95348-1-mariagarcia7293@gmail.com>
References: <20261123113234.197852-1-mariagarcia7293@gmail.com>
 <20261209143321.95348-1-mariagarcia7293@gmail.com>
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

Unlike standard PCA953x expanders, the TCA6418E has dedicated interrupt
control and status registers:
- GPIO_INT_EN (0x1a..0x1c) to enable or mask per-pin interrupts
- GPIO_INT_LVL (0x26..0x28) to select rising (1) or falling (0) edge
- GPIO_INT_STAT (0x11..0x13) for clear-on-read per-pin status
- INT_STAT (0x02), where GPI_INT (BIT(1)) must be cleared via W1C

Update pca953x_irq_bus_sync_unlock(), pca953x_irq_pending(), and
pca953x_irq_setup() to program and acknowledge these registers. Also
reject IRQ_TYPE_EDGE_BOTH as the hardware only supports a single edge
polarity per pin at a time.

Fixes: 6c99a046edfa ("gpio: pca953x: Add support for TI TCA6418")
Reported-by: Guy Morand <guy.morand@bytesatwork.ch>
Closes: https://lore.kernel.org/linux-gpio/CAFOBSkSHt5nwdqsf=V0esBh23oTkOzy--9-vBQFPBoroGK3-HA@mail.gmail.com/
Tested-by: Guy Morand <guy.morand@bytesatwork.ch>
Signed-off-by: Maria Garcia <mariagarcia7293@gmail.com>
---
 drivers/gpio/gpio-pca953x.c | 83 +++++++++++++++++++++++++++++++------
 1 file changed, 70 insertions(+), 13 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 45cc5a05297f..4dd5a7ad2d6c 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -910,6 +910,12 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 
 		/* Unmask enabled interrupts */
 		pca953x_write_regs(chip, PCAL953X_INT_MASK, irq_mask);
+	} else if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE) {
+		/* 0 = falling edge, 1 = rising edge */
+		pca953x_write_regs(chip, TCA6418_GPIO_INT_LVL, chip->irq_trig_raise);
+
+		/* Unmask enabled interrupts */
+		pca953x_write_regs(chip, TCA6418_GPIO_INT_EN, chip->irq_mask);
 	}
 
 	/* Switch direction to input if needed */
@@ -917,6 +923,10 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 	if (ret)
 		goto out;
 
+	/* (in/out logic is inverted on TCA6418) */
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE)
+		bitmap_complement(reg_direction, reg_direction, gc->ngpio);
+
 	bitmap_or(irq_mask, chip->irq_trig_fall, chip->irq_trig_raise, gc->ngpio);
 	bitmap_or(irq_mask, irq_mask, chip->irq_trig_level_high, gc->ngpio);
 	bitmap_or(irq_mask, irq_mask, chip->irq_trig_level_low, gc->ngpio);
@@ -936,7 +946,15 @@ static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
 	struct device *dev = &chip->client->dev;
 	irq_hw_number_t hwirq = irqd_to_hwirq(d);
 
-	if (!(type & IRQ_TYPE_SENSE_MASK)) {
+	/* TCA6418 only supports either rising or falling edge at a time (per pin) */
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE) {
+		if (type != IRQ_TYPE_EDGE_RISING &&
+		    type != IRQ_TYPE_EDGE_FALLING) {
+			dev_err(dev, "irq %d: unsupported type %d\n", d->irq,
+				type);
+			return -EINVAL;
+		}
+	} else if (!(type & IRQ_TYPE_SENSE_MASK)) {
 		dev_err(dev, "irq %d: unsupported type %d\n", d->irq, type);
 		return -EINVAL;
 	}
@@ -1002,6 +1020,28 @@ static bool pca953x_irq_pending(struct pca953x_chip *chip, unsigned long *pendin
 			return false;
 	}
 
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE) {
+		unsigned int stat;
+
+		ret = regmap_read(chip->regmap, TCA6418_INT_STAT, &stat);
+		if (ret || !(stat & TCA6418_INT_STAT_GPI))
+			return false;
+
+		ret = pca953x_read_regs(chip, TCA6418_GPIO_INT_STAT, pending);
+		if (ret)
+			return false;
+
+		/* Clear GPI_INT in INT_STAT */
+		ret = regmap_write(chip->regmap, TCA6418_INT_STAT,
+				   TCA6418_INT_STAT_GPI);
+
+		if (ret)
+			return false;
+
+		bitmap_and(pending, pending, chip->irq_mask, gc->ngpio);
+		return !bitmap_empty(pending, gc->ngpio);
+	}
+
 	ret = pca953x_read_regs(chip, chip->regs->input, cur_stat);
 	if (ret)
 		return false;
@@ -1113,19 +1153,36 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 	if (!(chip->driver_data & PCA_INT))
 		return 0;
 
-	ret = pca953x_read_regs(chip, chip->regs->input, irq_stat);
-	if (ret)
-		return ret;
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE) {
+		/* Ensure all interrupts are masked and stale flags cleared */
+		bitmap_zero(irq_stat, gc->ngpio);
+		ret = pca953x_write_regs(chip, TCA6418_GPIO_INT_EN, irq_stat);
+		if (ret)
+			return ret;
+		ret = pca953x_read_regs(chip, TCA6418_GPIO_INT_STAT, irq_stat);
+		if (ret)
+			return ret;
 
-	/*
-	 * There is no way to know which GPIO line generated the
-	 * interrupt.  We have to rely on the previous read for
-	 * this purpose.
-	 */
-	ret = pca953x_read_regs(chip, chip->regs->direction, reg_direction);
-	if (ret)
-		return ret;
-	bitmap_and(chip->irq_stat, irq_stat, reg_direction, gc->ngpio);
+		/* Clear TCA6418_INT_STAT */
+		ret = regmap_write(chip->regmap, TCA6418_INT_STAT,
+				   TCA6418_INT_STAT_GPI);
+		if (ret)
+			return ret;
+	} else {
+		ret = pca953x_read_regs(chip, chip->regs->input, irq_stat);
+		if (ret)
+			return ret;
+
+		/*
+		 * There is no way to know which GPIO line generated the
+		 * interrupt.  We have to rely on the previous read for
+		 * this purpose.
+		 */
+		ret = pca953x_read_regs(chip, chip->regs->direction, reg_direction);
+		if (ret)
+			return ret;
+		bitmap_and(chip->irq_stat, irq_stat, reg_direction, gc->ngpio);
+	}
 	mutex_init(&chip->irq_lock);
 
 	girq = &chip->gpio_chip.irq;
-- 
2.52.0

