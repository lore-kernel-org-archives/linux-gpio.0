Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440282;
	b=ao7R9XEknN5dMGba5f0Qx1SmGNCxCMXSzwANLoSWWDkds7SMCAJOLilAYroQt1y/jqb4
	 JuIGGQKRR9wfiph5MZ1aQwfOqD/A+nt5Ex7I8RUSRbpJwt7EqTbSV7crSVIpYVvTJG4PC
	 WXMjQDgIH950U2eC13f3FL+1Y/bqLg17bqmKgTjPdYTbc2qlRA6qRn4WSZt8XSlrcCbmt
	 VgjNepbOdT0jSuW+bAjB8B5QzOP4cRM+/sSwlb9NGMKkEFmCn+z0VaKK6YvwO+tfKsTKK
	 1Gpt+dbf+5QQ6DVSHuxY2X0CQYTDKbcoiC+8p+E9kiBTxIMNIiqtKpiy/CN9IFGq2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4pb7v7FFidnRu034hnFJWAqFLYe/wrz51Ek61roCLc=;
	b=zMqAxmGg4vTGL81kX5ZI/fOFX+D8Rcrn8bxwZFP7sxCfozHJvAYIFPqRixaQ/G629tMJ
	 mofzQnh0ueeRdG2R9oTjeTdr+lq5AeARUGLhk+qWNBIGjAn8KLgyHuwnhBhbB+N/Q+dmf
	 Xa+5321/7a5UUQmJXBQ5TJCM1hi8H0yIN9Y//VXOaDd/W/p/fABEpIoEZ6AA1s9Rvf4xO
	 pMcztXEW2uKc64UR20swGcitUmZIgzvFyavbhnjbVCFIKSpXhAz2xGyJc8+JpT9f8n58C
	 zDLJRVkziM2UqEXT0IvTMOAaWnVCn7EcSXtQW9m3svazC37a1NiYrXemK+TYWS6uY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUPWrQxK;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18253606A32F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 03:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18253606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUPWrQxK
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1071968a91.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 19:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440280; x=1797045080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4pb7v7FFidnRu034hnFJWAqFLYe/wrz51Ek61roCLc=;
        b=KUPWrQxK23AWwmwzATiuyGYl/Lmn8i/GV2I3zPJpO+c3twZESwb8H1YFqp2qWWRa0t
         OzRkBvpYAv/U9SjLGf9VeVMX69zdApL+QpEeLlSSPhuOHahMXZVNIgKSZCBd2RGnkt0Z
         WeZatgDy1/fHJVWK1du5Bebj5Yaj6t10tkqeJ0OFlBYV1EFZu3XB6evN9v6HFRSv4pUh
         0TqUF2bdM5g9TAi/TDXR0JqX3iuNtGoylaQSiIGtZZ1xM/tXBtjQoHeTfA3NOZqHtnLx
         uQEzJHCF6/TptAyk3cMZ2uvR6BqKyleLVCTipwx2YLr5mxPxNO+r0Z59uVUKX7HhvXA/
         VYVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440280; x=1797045080;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4pb7v7FFidnRu034hnFJWAqFLYe/wrz51Ek61roCLc=;
        b=HXz7Q9eamYCRaeXyngwRR7NIxJkCk0g9Sfgk0ZfOByFzTjuBcA2E4xZYYpl2lm5Exk
         +R2AUO6cL3ehkJmKTRkWfwOwYI+4bGMKE8KOOOpSOLyYOIMk5b4TTrTZoETJLUzkWzNP
         00nojnJuUf8N3PCIWc+uqGNtcjIa2I/dNcS0ahC724PtG2w7gp0TYlYVjGZvvJG29wQM
         4BVzaNMzIBH+1oIja7cx57D2LxsKhBzTHJRsNLY8iHe/OV/OMXicCb9TnradL/Zh8f+j
         02unF+3YBv+zKj/Lv0eiIKrOD8fFyNLxZniuPtfp1ir1tgG8xU7UCimfm+s8WGW09F9m
         mbpg==
X-Forwarded-Encrypted: i=1; AL+hErGaBq8fhAiY3ty7MSyhNVAE46mkrPsYKwU3Z+8ZCf71lHQ3PPyZ1q0tCQtxCdukmWFCouP+pHjLFrm2@vger.kernel.org
X-Gm-Message-State: AB4q+uEddx8y1/mjptQRyeJBh+d8dySW5DsA+ZBYP693t6jNagKP4utG
	gA3uXg0mkCiw53OFt41HhGou07UlnXvARv+2B/D7ZcwCUb3JMg/GxS+t
X-Gm-Gg: AZFdTZfmHX3kk7Bqm6ugLgoxyzhvxbMPZdjdj3MYgdo55VDEbtRo50qIdDGGTwTNH1z
	yq0h0MTBrtZhhm9Q0Y0bSCdXLLXzzL+HgO7o3xaWcUI5DXMC/1Kfqi2OG+WGZbyN7qgdDEkZ8Eu
	Vro81KByrX8slW/pq1UI5OCbMj9mGrvOfSZwTFgNg/gDsWN0H7cRoEV6nNe6v5oKhzsPk5+Twdk
	sQxNQG5GaIkSeL8Q4sOFpU7c8TBHJWpUT+onJoznKPDUsEghLyDWt0Szg1BORML2EayL3J8JcPO
	Co0IbI5km4toVBpagHuVmJkRWKVDG2XNTaRsge8FnpeVzNqgSzMTMl2gbFLQMPP2OzP1goxLh0V
	qgqD1QvFNkV27k8mUX9I5XDvvzJ89XRjHv0RjZ8vBEWuKq+YRslMjlzkHmrvQ7dTzoc0SXlcnjs
	YbFgm4gWj442UfvSAgjiMsYWw0VgWP7+2288de6PFIxytfBD2nL1swqFmpJEGsHYf3Ol67EV/+i
	0kebGVQc6tRb+CL9joi/8/vuU5Lzmd7CpQSy8OZi/U0msVkytgHyrYNGMmP7VScsxAjJI3vvfhT
	ahz5Ilnn17oQVUL5peZyWFFr3Ft2FG4LiAMszP+F3nfTM3FToyAp3ypvCENTzR7fixeF3glwYNq
	rVQtCRn55TgBmKsgGGYSv6aE8gtuKKKrAT2v+iKGFpKWdWD9NuQ4nVjGTSYAIkKt4HVbrrMqoJG
	hZmA==
X-Received: by 2002:a17:90b:2507:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b6202370d2mr582515a91.38.1796440280203;
        Fri, 04 Dec 2026 19:11:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
Date: Fri,  4 Dec 2026 19:11:08 -0800
Message-ID: <20261205031111.12306-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205031111.12306-1-rosenp@gmail.com>
References: <20261205031111.12306-1-rosenp@gmail.com>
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

mvebu_gpio_resume() snapshots the irqchip's mask_cache_priv under
gc->lock, drops the lock, and only then writes the saved edge/level
masks ANDed with that snapshot back to hardware.  A mask or unmask
handler running in that window updates the cache and the register, and
the restore then overwrites the register with the stale value.  A line
masked in the window ends up unmasked behind genirq's back, so an
asserted level line has nobody to ack it and the chained handler
storms; a line unmasked in the window stays masked in hardware and
loses its interrupts.

Hold gc->lock for the whole restore, as the mask/unmask handlers
already do for their cache update and register write, so the two
cannot interleave.  Move the per-variant register writes into
mvebu_gpio_restore_irq_masks() to keep the locked section readable,
and replace the BUG() on an unknown SoC variant with WARN_ON_ONCE().

Controllers without an irq domain no longer have their mask registers
written on resume.  Nothing unmasks lines on such a controller, so the
registers it saved at suspend time are not ones the driver set.

Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip cache")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 88 ++++++++++++++++++++-------------------
 1 file changed, 46 insertions(+), 42 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index ab350c8686e3..a2974515b408 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -996,6 +996,45 @@ static const struct of_device_id mvebu_gpio_of_match[] = {
 	},
 };
 
+static void
+mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
+			     u32 edge_cache)
+{
+	int i;
+
+	switch (mvchip->soc_variant) {
+	case MVEBU_GPIO_SOC_VARIANT_ORION:
+	case MVEBU_GPIO_SOC_VARIANT_A8K:
+		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
+			     mvchip->edge_mask_regs[0] & edge_cache);
+		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
+			     mvchip->level_mask_regs[0] & level_cache);
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_MV78200:
+		for (i = 0; i < 2; i++) {
+			regmap_write(mvchip->regs,
+				     GPIO_EDGE_MASK_MV78200_OFF(i),
+				     mvchip->edge_mask_regs[i] & edge_cache);
+			regmap_write(mvchip->regs,
+				     GPIO_LEVEL_MASK_MV78200_OFF(i),
+				     mvchip->level_mask_regs[i] & level_cache);
+		}
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
+		for (i = 0; i < 4; i++) {
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
+				     mvchip->edge_mask_regs[i] & edge_cache);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
+				     mvchip->level_mask_regs[i] & level_cache);
+		}
+		break;
+	default:
+		WARN_ON_ONCE(1);
+	}
+}
+
 static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 {
 	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
@@ -1051,9 +1090,6 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 static int mvebu_gpio_resume(struct platform_device *pdev)
 {
 	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
-	u32 edge_cache = ~0U, level_cache = ~0U;
-	unsigned long flags;
-	int i;
 
 	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
 		     mvchip->out_reg);
@@ -1069,50 +1105,18 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 	 * unmasking one behind its back leaves an asserted level line that
 	 * nobody masks. Restore only bits the irqchip cache still has set.
 	 *
-	 * Snapshot the caches under the raw spinlock, but release it before
-	 * the regmap writes below: regmap_write() takes a sleepable lock on
-	 * PREEMPT_RT.
+	 * Hold gc->lock across the writes so the restore cannot race the
+	 * mask/unmask handlers, which update the cache and write the mask
+	 * registers under the same lock.
 	 */
 	if (mvchip->domain) {
 		struct irq_chip_generic *gc;
 
 		gc = irq_get_domain_generic_chip(mvchip->domain, 0);
-		raw_spin_lock_irqsave(&gc->lock, flags);
-		level_cache = gc->chip_types[0].mask_cache_priv;
-		edge_cache = gc->chip_types[1].mask_cache_priv;
-		raw_spin_unlock_irqrestore(&gc->lock, flags);
-	}
-
-	switch (mvchip->soc_variant) {
-	case MVEBU_GPIO_SOC_VARIANT_ORION:
-	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
-			     mvchip->edge_mask_regs[0] & edge_cache);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
-			     mvchip->level_mask_regs[0] & level_cache);
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_MV78200:
-		for (i = 0; i < 2; i++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
-		}
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
-		for (i = 0; i < 4; i++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
-		}
-		break;
-	default:
-		BUG();
+		guard(raw_spinlock_irqsave)(&gc->lock);
+		mvebu_gpio_restore_irq_masks(mvchip,
+					     gc->chip_types[0].mask_cache_priv,
+					     gc->chip_types[1].mask_cache_priv);
 	}
 
 	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
-- 
2.56.1

