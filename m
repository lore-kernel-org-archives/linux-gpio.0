Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338720;
	b=SLAyofmE2FJrrmQ1c1Glv1SAcb8MexE6ZkpT5CJBs0oBhV68zuM4wT+5vTckJNeu0Ujv
	 0BWWL+FJoxO4AMYTnWoVnN8z2HbAQboE1zGuyCJkvfAymBwaOz5ZlBHncFyl33ujNmAoE
	 6nGqz0BLL9mV4G75xZQ/1rfyqhst5CD0Rvjx8/SqYbk4FY1cjpPk/W9kAJVUInnEwQftF
	 sBrI1HckLOPejGdwhrXHHoPO/bixaGEL86tqpsKt4n5tBgtq1vbB51C/jKRGIoVdDM4e5
	 mjeOnuunmaif1YhIVX0mLuCVYXY3c9ktUNGT3K1rSaeHglUdhhWstflfXY2gEX4uWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1us2Ma4jVVscmf2WEeuY2TDqHbuMQ6Sxnr/4ztv2ag=;
	b=e1qh5ziDxZMm889AQAS3RsGh9OIClHYrXgAbxqhGN3SPysmvw+ZfPBYppn7e8KyMKPPq
	 9xmzTYz8l0c6sRZCNaLCQG21P0ndTjrgK8lv0QsLREmTu90IOzPVa2gCNTnUZ0igJ2jCR
	 hs/rvRB/v8IfYCm9JDR4mc/aAVGZufzsnmRQi5M+R/CY1ptEJSHPdiLMBORL0ROYCOtvH
	 utl7EGCIVvM5S6GESPUoxJatwCKah15YBShYPz8sVX1x578ZTTZQXDS55O/GTRVKUGBM2
	 TPscaYNYU85egdD0FPOxp5jLxtcPeh8PvvRV8N7LKz9KRiQX2y9mMtw4+/AVqUL9rxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWtcYnM4;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3BF606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 22:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWtcYnM4
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070781f63so184716b3a.1
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 14:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338719; x=1796943519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1us2Ma4jVVscmf2WEeuY2TDqHbuMQ6Sxnr/4ztv2ag=;
        b=HWtcYnM4lXzWGVjHNttGlbiHxlz/6EbA4OLMrnAUwU794RJelfLLwjjEi0N/mzZfgO
         g+uHk4urfVSJP38l6sdk0sixsC+Az7kVpTQTWWWI5Ez4s3rhzRDinqLNSKUN+7sxIij2
         +Zc9RrRTT9V7XilwwEMJWfWYiPRGPk9nMwAhKhTDQkQtXv8p4eTOjWQOUD0mDqcU1Pmn
         Wm60llPGHjhj5uqPq1sxgcPeB3GctjQcDNUrLygHp39jrSH5AirVEPNrmJRC9jBTf6Bd
         e05KT7ZNJyq4aKYud/c1f/MmoMA089i1YJqqkFVvsi4MfaZecX0TYkIPxtoS2JcGeF/A
         6VdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338719; x=1796943519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1us2Ma4jVVscmf2WEeuY2TDqHbuMQ6Sxnr/4ztv2ag=;
        b=XG92E7B6r2ro8szKoW/gu4zXKcd+/wM+gsyXF/8THKJwYHQvZHILZnHb45jM/uJdL+
         GYqlvleEgMx5UZrUOEmaj2eyMXclF483w83VXdzyaPu6R3otfPlyqt5HTxrWat4qtCrc
         weeVltKfFnFZ35fD+oDsWQ2mxEgQrxV5WfANtxaXTaMuWbS2e2dhElRgwE3N1PWhl2oY
         F/EsbcUDKILhjfqI4TCtD3NHdLA8xNoRWxL5xaUFvA/jW5hiTOhCeK1iQVoPsxLhyTQq
         FiRY223GaIO0NcGiA3cZ75aUXLxRWxn1uRbOwHoQIBfdmPWpGxd0SwQEDV4FbGjz8wo8
         4YEg==
X-Forwarded-Encrypted: i=1; AL+hErEvC8b7tpgXGxy921ZTtTMqmyqEQdQdleFfA618VnI4QR3fLKTbAIR0skz+CUbv9bpHijiK7ClApY8C@vger.kernel.org
X-Gm-Message-State: APuU4Z87ZB6K9zNaY0RFAJkur+9PfbonVjL59o1s/xySgyETwiQNaMvY
	VScTY3uvRIujFxnTsN1IDIF5OEM/qk6y2Fk4+FxFu5iNSK41ZPYxiT8Q
X-Gm-Gg: AZFdTZfIMq8kx7hVOiUbjBhq/acLV0/DF9kfRzO2z6hLLwIYQHYey8+vMXlSTCMCkex
	H3vhqljTWVqiHxgLcopmr+hXQnxytrslJWHwVlXczEpnK2COQl0u5mbSU66MYCIvXODexwY+C6D
	OgBIN88IYre9iP1uoS1Qp7zugUkWnjv4gNLhKyBxLyiNxeEdtepdfKS3+nR4PU8ZyxDgXmcEaPB
	YbPlfG8pMzwDBGRNsXc5aODrRl6a8rXWPjS9yXuZA/C4s4btlurDGj1XBqBpUcmoz9OtW8bYH5p
	oVe5xumZED5HSOhwHdWIvi3UN/KsW54oMpeNyfitVaohP9QJtyFfZUUzGcU8tNYumIdNOO8QeV/
	fPmtkFyDIKgfkByf1QrjTjnQ6vhCu5MAeIS0CPSgoRP4Ogfnfrhune5hyosKEXnOQQ2uOC3Pu/v
	3qTDbBmeB9ADUtqTxRkJz6xXleRNUVNjFvByz90d1iUxTFD8Iz+IN/1Ax7EAVqDAJmfd6Jz61Kw
	c7SF7zko2Y8wD57g1ny/rZd2PRtjRAKzSYLvJx6itd3Qie+dzIb/iBrkYaeZjJYa+CJq9ImpPxI
	JYsfODhJAh+AvfKd+/s4k9x2MjE/505rVgGYcCNZagO9eFFgDALIpHeu+qWNMMmfxYQhQRPcPPf
	Z6qQblZ61KEnVMnfTSLy0X0hPHXLfrNBfD4jnvCaMne14mtxlnh0Vmr0oPbSwb97HQOX0Imlmuj
	2sAA==
X-Received: by 2002:a05:6a00:8d6:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8de2ca5139amr282057b3a.14.1796338719100;
        Thu, 03 Dec 2026 14:58:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm301494b3a.47.2026.12.03.14.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:58:38 -0800 (PST)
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
Subject: [PATCH 1/2] gpio: mvebu: restore suspend-time irq masks under gc->lock
Date: Thu,  3 Dec 2026 14:58:19 -0800
Message-ID: <20261203225820.83277-2-rosenp@gmail.com>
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
index 6c2bcc5d749c..c202b946f595 100644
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

