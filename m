Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549034;
	b=k2J3FkLwnwdJmppdzEMxA6eN33f956xKptDozJdXEW7bBK1JihbElfjTbby9E3rY2Bg2
	 1oYUufI2mAW+HrSyLvUgCTLUM6H2hpHCyq7+dCsiHYqQDJWbz1zVwPZPkGOsfsPFIhfwk
	 knWMqKO39fy9gzWvB9Mq88FRjmJiqwi5bKSz4Qkxr+u/H82eEmFcMzxB0Wg3eBGUQUcK6
	 BBNCDyXRHLwPwVWkTt0c3GXNOpjRUKs0V3kpmy10qWQcudCfThZEc69dZPwNOkXo96EwL
	 y0jr16aUgUEOiet0qKtoV7/u1Ezdliey+U7Tt+PcNu3lndb6CkgIYtf8zSvrCY8Mc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FM6vIPyZJBfEnrt08lXMXPaYuWfDpaAwCMSJq0hPPFI=;
	b=tbnvBUYzuBc3wbNK/B/24Ahfl9AXuGZHikvZnQ5WTFtmSCIYE+TSutPQEqwoqOYPHzb/
	 tt+UZfqqAnnRpwa8AV9fdg7eThpxY9yscES/236NmKJTAt05sXK84f52U4Eb2hSOHt4Sh
	 2i48zmZ1Jb9hszNlkPurs4H6np0rhYvbZuigjBuwdJCMjJYNp9crqAT4r+lTPMw0S4IYX
	 NM4Tv/A+0lkx6Ja9r+PcNKDKPjwrcYLL1S4FBR5VpCgKMRPM3YKfgtJuI4z+jey5SMZs9
	 d4f+IcHQGxbbBc3fm31D+k5/BCr+YkMotjWYw6ke8/5vgh+8nLH3oL9pQtmVmuSmRag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egbDbalU;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF5C606A322
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egbDbalU
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f11330e550so14169665ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549033; x=1797153833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FM6vIPyZJBfEnrt08lXMXPaYuWfDpaAwCMSJq0hPPFI=;
        b=egbDbalUzAJ9UGBC4/scrruhiCuBCRqDwkeCB+keiY5Tow4CCV62hbUgjlSfE/0urv
         cDSNc8Qi6lLlSSWtD/OR17UArpnHanAWyvG7khjwme7AyAGC6EEURCD8jG1czHgLwx4r
         X6mmvvy15o0EMNlCinr2IMorw6LoNfbD8RKLCj1lCi7d6EGLzlDBDUklMCIQzP6utQo4
         jDhQ0Ok3OOXoSXqcyuMscgG8Yd+jVkXbIuzYGEiGSFLo5FEZgejlITNze5RczScTkgRN
         tix8Oyjbwt1/5LFP+Sr8dTzpEnhgMfduLToy+XEX1aW+IJaJk+wMQT+AIb4yc/jRFk+s
         Fmmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549033; x=1797153833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FM6vIPyZJBfEnrt08lXMXPaYuWfDpaAwCMSJq0hPPFI=;
        b=m19UO8xVIVyZaMyId/Ph04rIor1sQglyUAVATdqLsLan23ordQNumVzjOnvcuSdiuu
         CNePFqVTqVQdaCHjFmSL5cWjBbVo/dTHlmNbHzyiHMt9bvZi5LvAWtTdSEqUp+P9jhR5
         V4udtTlY34aBM3EoY34YxWhJKjLZ7TOWIc/bD0O5DlRIgyGw5dX0MKq4qzjLlOU6FUph
         0GY+iAwzcEujD5Dy+QpOgMPKiL2yRQNi4TBS20rsH4b6OOlmQOwNYB51bZDED/eZ0oSp
         Hzbt1oT3lqtyiDsYaz5GYBpvfi0WIWHBlCXCjc0u66Ur9bGFZ7eyIUKSVZIZ5oNQIQK7
         Bb4Q==
X-Forwarded-Encrypted: i=1; AL+hErGa/yqLvBPjCHSImsPgs0xGbywoovX5blsu5v+92KaivJ3XHBF+qwtS7FIwUacCceWPqWzOYw2fdxUa@vger.kernel.org
X-Gm-Message-State: AB4q+uFMKhsHb6B8ll6SrUhvriEvtKTzlZqmdVOB2lfhFOjuI70ORf9O
	5J7SuYKGiHg9sd31X9+pC5YdefZhzMWXyK55/tN2soDmT/Awh7F/2nKOByzddw==
X-Gm-Gg: AZFdTZcTlIsoogZkKz6KDDPUWzZ9NPLNRsyo/tUH7k9Go3zhiIN6NbTvlZ9hrLHmk2h
	geGEOE8QYQdmH+keJt4HfuAt50STT4PFin7GpPQ92Q9pC2l4piWbwB2kE7lDYcxUlXLiz+1KbH2
	Ghtr4eY2xwebPueXfFZaR2isM9K8OyGHOmSipPpXrthpU6PMnl3Cz3y3dd148FMHx8Xf9GPLyz2
	ChsumaTXVRK2uNKsdDqo30scG1sB6z3SSVcKanT79JPo2wtYmid2CQnh0dot47EYUpBmBtRK25I
	0/PN+HS1lGlkZFSqHQgTst4gClUmiLO47sXEGNluLxEtxwgG9hsjBOmSh9rw22u/7l1LBX2ll6W
	2ts/cXJgfZnrKzch735i410hoxctR9elRSsW7TjIHr05cnHCBLSHGVLnMPoHLqOPA/P+Lao+Tsd
	hb9gERvItj6YccLsp8BIYEDPAY5ZaIOc02YxVBFpMVtVpDs8dw4P99fvM7SbwY2tl5T+AU40efV
	Ba21DPTRvj3ZMLAFbeHMRNGxBCd/kThp9SzyTAWXC3RMDcsgZOp/JV5gZ0zRShA7pxskJ5o8DRr
	O0zFdthvqmD8/fKLdY6Y9pycKpPjbjcEx6D4agRiltNebO9TJ0Qnka4MziJw1TGs4uzdB4WzKcC
	E3kmbAAdX1rJ5vo4Fcn3uzfPlpa/aDFSjdllkeIdDjF373DK7FoROsu8+774uUdL/WIPXLh5UWM
	0YLw==
X-Received: by 2002:a17:90b:3c84:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b5e06c305fmr6416402a91.45.1796549033406;
        Sun, 06 Dec 2026 01:23:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:52 -0800 (PST)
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
Subject: [PATCH v3 3/5] gpio: mvebu: don't re-mask irqs unmasked during early resume
Date: Sun,  6 Dec 2026 01:23:39 -0800
Message-ID: <20261206092341.951083-4-rosenp@gmail.com>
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

mvebu_gpio_resume() writes back the mask registers saved at suspend
time, ANDed with the irqchip mask cache.  A line that was masked at
suspend time and unmasked before mvebu_gpio_resume() runs, for example
by enable_irq() in another driver's resume_noirq callback, is set in
both the cache and the hardware, but not in the saved value.  The
restore then masks it again behind genirq's back and its interrupts
are lost.

Include the current register value when restoring: keep a line
unmasked if it was unmasked at suspend time or is unmasked now, and
only while the cache still has it unmasked.  After a power loss the
mask registers come back as zero, so this changes nothing there.

Fixes: b5b7b487431b ("gpio: mvebu: add suspend/resume support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 55 +++++++++++++++++++++++++++------------
 1 file changed, 38 insertions(+), 17 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index a2974515b408..eda52cfaa145 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -996,6 +996,20 @@ static const struct of_device_id mvebu_gpio_of_match[] = {
 	},
 };
 
+/*
+ * Keep a line unmasked if it was unmasked at suspend time or has been unmasked
+ * since, for example by enable_irq() from another driver's resume_noirq
+ * callback, and only while the irqchip cache still has it unmasked.
+ */
+static void mvebu_gpio_restore_mask(struct regmap *map, unsigned int reg,
+				    u32 saved, u32 cache)
+{
+	u32 cur;
+
+	regmap_read(map, reg, &cur);
+	regmap_write(map, reg, (saved | cur) & cache);
+}
+
 static void
 mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 			     u32 edge_cache)
@@ -1005,29 +1019,35 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	switch (mvchip->soc_variant) {
 	case MVEBU_GPIO_SOC_VARIANT_ORION:
 	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
-			     mvchip->edge_mask_regs[0] & edge_cache);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
-			     mvchip->level_mask_regs[0] & level_cache);
+		mvebu_gpio_restore_mask(mvchip->regs,
+					GPIO_EDGE_MASK_OFF + mvchip->offset,
+					mvchip->edge_mask_regs[0], edge_cache);
+		mvebu_gpio_restore_mask(mvchip->regs,
+					GPIO_LEVEL_MASK_OFF + mvchip->offset,
+					mvchip->level_mask_regs[0], level_cache);
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_MV78200:
 		for (i = 0; i < 2; i++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
+			mvebu_gpio_restore_mask(mvchip->regs,
+						GPIO_EDGE_MASK_MV78200_OFF(i),
+						mvchip->edge_mask_regs[i],
+						edge_cache);
+			mvebu_gpio_restore_mask(mvchip->regs,
+						GPIO_LEVEL_MASK_MV78200_OFF(i),
+						mvchip->level_mask_regs[i],
+						level_cache);
 		}
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
 		for (i = 0; i < 4; i++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
+			mvebu_gpio_restore_mask(mvchip->percpu_regs,
+						GPIO_EDGE_MASK_ARMADAXP_OFF(i),
+						mvchip->edge_mask_regs[i],
+						edge_cache);
+			mvebu_gpio_restore_mask(mvchip->percpu_regs,
+						GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
+						mvchip->level_mask_regs[i],
+						level_cache);
 		}
 		break;
 	default:
@@ -1103,7 +1123,8 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 	/*
 	 * genirq skips mask_irq() for a line it already considers masked, so
 	 * unmasking one behind its back leaves an asserted level line that
-	 * nobody masks. Restore only bits the irqchip cache still has set.
+	 * nobody masks. Restore only bits the irqchip cache still has set; see
+	 * mvebu_gpio_restore_mask().
 	 *
 	 * Hold gc->lock across the writes so the restore cannot race the
 	 * mask/unmask handlers, which update the cache and write the mask
-- 
2.56.1

