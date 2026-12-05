Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440282;
	b=VepCBdVj57oBd1P7/j8krE3JSloHkxcCM6GZtTiG/dPt/KA0UHYzTTC4KKRE8EAxhaWO
	 Ta91q9HgmlUdYV+L/1oglmpG9HVBuoX6snZi5WyOxm7UV8CRaMa65+6cLzGYFIlgdM1f9
	 ZQrwHQVIxoyPPQsvKqVqkmJesYrRU02FQ/EbOx8rjqwV4Tl38IKAiwZDKQbt0DNejMrdA
	 GrP4hL9HM7UIR6N2988yXaSCrgiz5sTGDkrMwUxnL8uM5pt9LzQf+E6GD/RAqszSZFCDt
	 YjhZzsgpqbwN6u0oFlZ0KfZ6jBh2xAEkNtgml7ZybdG8xeEX5p4mLBLsx0is4cw12vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bVRJqWDkgjxjWqI+ioxtlLMIn54EdFvSW8bVh42FRlc=;
	b=Jn0lFxiY3C51LBn9098N4Kx7LZGb0M9Fq3jzWvQ7yWeRqtDPdrGLzR821eUEDSwGm+i5
	 RCiVsDY5zDQFAf/ENPgZqtMpo1brsCiUKXsiSN2phiwviLFb94Y8JB8s4EzVmHLjh5D27
	 /pTzlxOMyN1Lhuv5PS0JFgXPA7DGW8iJ+12H1cL747ubowka0XlivCCqLEGw1LviYRz1p
	 JhKpQreT6OShQC9u70M0Mmd4+KF3ib24YqglDaYtmq3IG9X5Rr+AQo8afgmsNK/YIIlBU
	 YC1IiHPlFRQxR8lQE6wVXgtcpYqpt7noahpqBUEc76Q3Uj5dCydz00mB5drxRG4tk0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGWZF5tZ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E215606A330
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 03:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E215606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGWZF5tZ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02f04a426so12158375ad.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 19:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440282; x=1797045082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVRJqWDkgjxjWqI+ioxtlLMIn54EdFvSW8bVh42FRlc=;
        b=aGWZF5tZMGxwDmTQEKeauTq03bdIe35c7qj1On/KGElbgNG802UqDPs2ZvqgDG/VZQ
         oj29elseVKqHvIdPmBWtagBnZ3IV1ZW3fATbI+didBzu3cYMhjPJhi8Qr0/oJJlHWuor
         w0gf0nON0N7X2pDBFiBir7xp9GuFxoJNY74hcxFF81EM+VvRuNw982ALT7sqkaGQ5o4s
         ZcE63wM8txadqUF09bIqsRpUGd2burKP1ddpYXKG7QPQtcVjSN+Rh0mYxD0k+qNOCMNW
         2EEMOAkWlI9u3Blqzrlu2w9er6i9iXYMKnUpYN3bGui4adZ+GgHnb5av/eSG8KjxFc77
         Lywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440282; x=1797045082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVRJqWDkgjxjWqI+ioxtlLMIn54EdFvSW8bVh42FRlc=;
        b=IHkpbs8Kt0E+qyGhdSm5aL7gYk7zGUt4N5sZKvwLYEu0vfJjghcWmLLxuIkGi+PxpF
         3Qs86FshdDb7Tk2uwAl6BAJ2uxmOKBWfhzEarKkzSn1QL+Igpi5kf1pVsVeEAgLPhd20
         dsMpCsZYJjApRzKG6UkTp0PGmqZjuBTVWjRWfmzJuU8aMjlSKht0ZaOAKaLW6VuBTzw2
         58/sRVApULdZJznDmjtCHtayrzMV9WZiHJvHnEt1EgRPWZZtm90y7yQyNIFezF9pQWeP
         izNNHdqK6sHwdpnSjXBMIncTglSBWJutU52BfyBgbJjNn+yz32L/lc3EQ6vtrBeYyXw6
         kKKQ==
X-Forwarded-Encrypted: i=1; AL+hErFEezbCppUik8Z+AhRjuSKz0BNxM3479FBSegQRwtPeJhqxEyOj8Xo5ZWWou3ekRwiKNbEAJVMOhb56@vger.kernel.org
X-Gm-Message-State: AB4q+uGePHNxkl3xnfpod9I96UwYKgr2G0t2Y2/Tk3erv0bnCtsG3OKB
	vvCdYoLmes2OcLHnkRmD0HewQgP3d6L6DvkazDXW6tG/Ty02AC/SlEoQ
X-Gm-Gg: AZFdTZdojJLQfv9bgdRXh/SkNUBjpmou1XtS9nlUXKkr0Sx5PtaDPvgL0Oboy2E/2P7
	K3Ebfe2kmqS7+tly46UTIO3hPAeZEiqEfs9GEoTbye4/GglvTc1hivkoCg49yAhbmpNaZI62/64
	jZ+HbhS4HZF3JEw2sX/3X9Uo5OqKFq62NCVdR2X67Efk8dwDkCetoRXnD3YdlZ/J8bX/yjcr+iQ
	zkb+PvSmOziZ7gbiFLOvWlAlLN94In5HVIoivuSP1yZyAGj5oqqjWHOc80R1NIfE5gMaGhLwky7
	BjsD0lUZEIRHZ43iXGqRLUp1CMEMZjnVdCZm4PaBJUz0SzhUm2r2XHqTtVQpbdW7lN+4wXgRAkW
	tYRj3OoEq4KTw/pV8eeGPHr+99vLONW5yqMQb/e54aUpXvB8TPO35qXG9hu5AwdDuLrHxUmk5rA
	HpvZ9fUDkoUy2wwDq1uhEqVSv3YkWUvsMMvAEL5bZcE9wkFe4gHsw1r0C5ZoonRXVF7uo/Z0R84
	TqSerdWUrNoNNOySdU/omSc65RLpTJaDdvInecSjPeMtvJvPVu6qGYFZdyd9euiiIG27Qo7gATf
	htRqpYMRZ6EJ7KS9/eHtzkC8iFl1Cs0HiUEFwoKHLlqBQqIjJPkm9jfoe/8Guk8GDgmiLmnHu3B
	y+guXHuMuM1bxMm0LCAtwGqDNXfrQ0+QVG3/ZrJ86Oyg4iKogBKTNJTRxhfc1+1vBUrPG+OEUzq
	QPy0fPmBG4Pb+wGwJFJ4WUwWgZ
X-Received: by 2002:a17:90b:4987:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b5e0649e55mr3144910a91.20.1796440281622;
        Fri, 04 Dec 2026 19:11:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:21 -0800 (PST)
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
Subject: [PATCH v2 3/5] gpio: mvebu: don't re-mask irqs unmasked during early resume
Date: Fri,  4 Dec 2026 19:11:09 -0800
Message-ID: <20261205031111.12306-4-rosenp@gmail.com>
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

Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip cache")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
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

