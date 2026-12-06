Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549031;
	b=Ny1vvfSuGwLdVxR0DElBHFtdlFLSug0zr1+18l2/PIgYaBpP1k4PYPnLV0c+wAuDo2YZ
	 cbVWso/1bKlZb45CVeuvoU1HbNPLFhmst49pNNMdZqF0sHRSTRQZ7rJsATJ9xHWAKmNBg
	 +QyHl9QiXbJ6/TNMHvhfrnODgqq9OTEI1lt9uJi/1J8hBYSx1aKJsyS0UEEBbBRaZSfVV
	 2vv7FuEnW022jSepA9kF1Qy5hU6IcLkPBk0U3rOKNoSLfeMkXl6vRM3CW2fpv15N0dcho
	 v8NyVxEIdMVTfAk0PbueZMnCNDaVmZqt63t/RLPsRRXYLqSTChakUKlHtJPQ+ICXoCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qmoi+ZguGeypznGvunixtleEL7VGUkC96x757TVsnd8=;
	b=Ntm7BVuLWr0ar5XbU7SLjjV7JNmnMljbIf7LQeIiW62eN+nnSXvWcZVPMlNRgmyNJcMp
	 ruTH41ej/onoCC48LKZYvJZ906UIXTbJkqADHwgFljbsDAXGGCzSuYJPw9URJNzcVFUTj
	 zbHk6dLyQgHW8JzthDqk2UG0zE74asupPP+OLw6/xZvo0kmg9sv7o/M9y8tagW1Enn/Qe
	 /61yDnEIcarI/D6PkNe4ENACvOWf3g1aaAUMkY2Dw7Ayf/Jdcx7nHko87tXE+7luz9xSI
	 t7CNbpNt2WhztO16q5J17i85L+ih4hDevxB6XJ1rKDGU0H9UHWS77cBtjBqz0R0HQPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEH3FFUj;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC06606A33E
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 09:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC06606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEH3FFUj
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02ee04378so21859445ad.1
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549031; x=1797153831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmoi+ZguGeypznGvunixtleEL7VGUkC96x757TVsnd8=;
        b=WEH3FFUjAxZGR4LxydHfDgesgy0iE1pajc0gfTbtfgDH4nzeyHOSY7WggO1GV4QMqp
         ZAhzLCkkISYKY8LG5jmrKrkbYHSznnwS8Xji9kUxQ9AtLlsu53rltFt+bvKEP8cjQdJD
         mHq3wKLWtqsMtya3cvO71Kmr2pi+vAOguv65/8TCE3Lz3IJTl29E3WCPnfMZzYiSj97I
         VBSrHbr24SEaupG8qXnoXl0XbYNQcE3Y6aKjk5r5hoLpGMU05zRL/m3LVK4NExduDj8D
         +vmAVmfCpjsNSDOVMHaRekKH7DbOFFnhyxZ/+pJ5QSMYNtuJX37dGkgcOErYTbpkwTyT
         1KDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549031; x=1797153831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmoi+ZguGeypznGvunixtleEL7VGUkC96x757TVsnd8=;
        b=WnNNL7NsSZ5X49N8nst3BXLsXiWrk0i90se8oEUSjcwhY8GdRD2XZD28z9dDtEKMVD
         Ly9Icw4tQ/ApRG13FLxgfVTDzW+w0zc1Am5zZDlS7E03EU4gGCVEY0OsJTpcFf3cVIJk
         ETyIpX7C92gNcRRwtul0mAuCbdiPlyYQxBojYqdKY+gHVRTfD+SwR/ZWjRLcidnOMUzD
         6FctfyMZQJzB4RHfOV+2yqrsrIICAmF+BgTHh75MXadQAl/Gjh4XKGt3ZNGy147nUUZR
         hBcJUtBbMEZDNbZFL9GNfBZ6nPaq7D7FpjKYfSGZ3KzFxrLXJsIkb/A+CB1tLftJHrOO
         yD0w==
X-Forwarded-Encrypted: i=1; AL+hErGTTO1MqVV7dLkAf2lnhJzDFzk3KYyUEgdzFAZg/DVTuP1O3gjad/5/z5yrCjxLQCSGv9MMr/uDq0uO@vger.kernel.org
X-Gm-Message-State: AB4q+uFLrf1IEg0pK6lCWmMxDvdHIkdS2uYprGcK0R19w9kNCNEvXz/c
	gv2OmSz+rPm4KUexKuQMx8fjjJGQHFKrJxk03cSWbRJPwyURVsemx4v5
X-Gm-Gg: AZFdTZfnuu4qWwVtTsNIXeYDIw//R+qT7PeInJWjg0ifmbO5HO2W7RfXI9i84/t0ue/
	GewSssJEVJrEjCvPrc5Z6saWunx9u3U/pw0ODDoq5Keq2YjMr1Jt0R+J1lS6qqRr1uRqWuLZFvw
	+hg4CPiu5ngVW0iyvreNNTlGYsOSnfGulbEIzc4XLVHGyeeTw+WQdzYH8gOMaixvD1lhkUiK+7w
	WKiJOmAATCE1sPRW0Ilr/CpMjxTcc+a2TLR36R+gCOVf5ckdTkWWfnfOzUISpMIwRummzLUMoGn
	HAAkO6vociFVFWbIAlaTY8QfVw04GU/usNYncaT6bug7Fc/LMmGjO/ZAJLXHNhbZxtys2QC+5GE
	rf/yUM719mLRw9ZtknEzzNnaYnIELuRwMVCvfzypgWaNNEimBTa0GTbkoiwrQXrKcHhavOPxk2W
	+B+8r2WEW7lx9ezqbjQFW8jobQQusvO23JGEIPFH8iaRNeuglWBCFus/GMJ5p4g9Qh/iDlpmArD
	ledV2baVMV0gXynNybJdNQDojKeU3A1o37GlgydRNIsy+LTB9xAkGiFuH3TUhDz2Xg/LwIWr3sZ
	qCg37UEpqg8btZKnm6dafyjvcDc+RehliGYeWzXDvppT3F/cJQCqjrpnkkZAvNc7yst0Mt4+JaR
	JLaG0xs0iCUegenprUGDFmDDh0LQdU3XcZTIWFxP1qH+WvTf6JrzMsqGSxjnFlnq9EqPCfk+51c
	KoFg==
X-Received: by 2002:a17:90b:248f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b5e053b55amr4824093a91.3.1796549030849;
        Sun, 06 Dec 2026 01:23:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:49 -0800 (PST)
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
Subject: [PATCH v3 2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
Date: Sun,  6 Dec 2026 01:23:38 -0800
Message-ID: <20261206092341.951083-3-rosenp@gmail.com>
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
Reviewed-by: Linus Walleij <linusw@kernel.org>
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

