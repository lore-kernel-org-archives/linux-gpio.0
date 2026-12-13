Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154272;
	b=bSG0Xhu0G0YxtKsLsYJ56xBIMAYre64n1Q9C+S65A2SLLo/9/9Xlcn05zSQn4rfs6FgH
	 T/zVZl3NrhJzUsTdPW29mCqqeRjRKH9zolJSYQvInd4816J4C75qBAjf8T3xe9BGz/Tw0
	 sVj6SYzmIoD2pPUjUXRfoeBlglN+IgLqpM/fPf8nWtjWAeJ2wp482TxFIayEQzE1zZiYs
	 ejPGyJ9VTUPcvdX36cU8VkgjTLG5z2DEijUqQ05Gd6WqpyigKD6gGhTmC43psj/Sn1Sx3
	 Y7vU926pAGhMx4ptDTIKVD2713ni6uniPPML7b/zIcfTtVbpWTrk/gatCT/MMGxHVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
	b=3N4Xj5T3/sTZfHMXutkpl+2zvMyou+0a6I8UzxcOU3cenUEbUC8jHMiSOUfTgV8cMhS7
	 Q6l9vNNbEDmwJ0+CZoLvfTaEayciOeuAAsW2Bz3IMIQnoe4JCj4anTu5gCqz0juJ61qU+
	 aPpTY5p0fQE+88s5XIU44VzUnp1d41dhRe7dQJd50Sk1ZamExTFDwXvMSvq80FbDKVeHv
	 mBBKbfYxUJ7gWJ8BeDP8BDI0EYUJ3TQd1ohl8XdlnippLT4MSLDZuxRQ+D0g/trfRVn8k
	 NAhgbmW+2dRZITn6sr1PghaA8kt4PfBqzw6u6tjewcz9jjrIbJEqng4G8WuTW2g/zxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt3ypkd6;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09F8606A329
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09F8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt3ypkd6
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f037bc348dso19322995ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154271; x=1797759071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=Wt3ypkd6gMof2g8h7Pv78xfu5kbUlsarfheW5jZb2hMXoRT4lYgrmXdDSuk5e/k3xi
         5j+R4rkOkvGYqpBYeGrsVeeCLYmYTr+XHfAExLuuc9t+ydDae0xw2Ut0y6xanSr9Y87W
         Wgmknjx2vnRBD76qZOfm8jXvoRRLbY7j4Ll1KSz7mcybidZeMT+ANZ2s+utfP8aFrDwe
         HhWwhthlubHYJbR73MRLv91/FP6ltSOe1ZxBbAOD3Z3hM/H83o3LSWD2t9vI/D3a86l6
         eJHmLdOViwSxL0CdA42/BdfIlP/AHTlmQMjWOVkI1ojRhu3ibmYxasIjW2UiF8K6btqT
         /XWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154271; x=1797759071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=y7SN7rldHIOt0s5f9JRmSIm+LTXnj/R1pQIVzOQ7uuAMlPRF1iU94VUNZl07tFPIyg
         ZaCSenw9eilkjBnCi7SGTWe5Kbtt9vkyQdFgDf632SZcAABEY/wFC9Er2uW6p2y+jxII
         WrJIOvfsOezfadgKdD7ypIwrbcyctuDtw3vr7mDYbDC2mn2eA3CG186IDI/8J/mgCwrf
         QU/OPK6hxfTHI2fwybox0jL/jroZQ0qY/sK9gXnIgqKEdC7uSiPDEeFtuUqeF80aIKnn
         ZyTwBVRqFpnDFMRsdiWdBF80GmUhimK92+idiJa/oGkaA4mFcGHDGwjF4aibl+Iu8F+h
         qq/w==
X-Forwarded-Encrypted: i=1; AL+hErGwa5O4WNI+gyxbT1flN22245t8rzfxbvQa4yPe5/zg8gaeolyhkKlhpN8V3WYBE6ptK8WjRvCoWB/4@vger.kernel.org
X-Gm-Message-State: AB4q+uHvFUNR01wbEXnyTMVkhfG6UNDdGcU5pp7GUFtmidqed80aeUbQ
	HyaaCJzV8JPNLup7t0A2BJEfeLcSMNQYRhj05BRDEyEeRzT1Pko0Y0e0
X-Gm-Gg: AZFdTZcUJX3ohDFXlBRN6Ki1IvXbDJCQCkJ62N+ypzoluOSJ1Wlz7zHfHWSvytCkTiO
	hiawbEEPj0mXL421og1DNhxUc/YIheiLkS2+EaztzIV+9HRX8JniGjgG4/UA+C8YD0qIawNs/9/
	X1i5rBFw5tuzta3Lu9Y3tuovLoy0QRJhIfyVYtQadp3t34sTOk2jMFKKWr0mwlCMpaOcLcDXzxO
	4ITHJR3b7rJ0A3JxYbvgaPGAUs84L9cXtOws7JoGFfpFUuDzRxGSL547xs3BqzrWSxaXdmPTPxP
	mNToSLkiZUiBmA28rqWU+irhFGnsghkSTvTvicVTf8439ersamlWacyy9s4yavWP2g4XetyffdQ
	T4KQBDaT5k6sLm/UkixYKRX2okJUhW+gzaYLO12Le2hbRNfYmeIyQVqHACVg1AvUe2sP+/2hcLk
	zijRzouH69he4pZOOMxb/VfsQk1Gk2ss3gLvWo3KSTNW87F4Lg0OVkCLloiR9S1QQteU7rcHkFJ
	YckzPjx16tUA8J39Dj8phx0WW68zClmnxRQ0w/6V+59pGoiPCTmikyKjfqAjKit/IgQ1qNjD84n
	xFeOF4pLQznpz1cmWZs9WcyFtOFPF8oxcQP3B79uD28SSNQ88lS8FoTZna9q6st2BcAfxkE/l+Y
	tzjaRjx4SyTJwRfpwiGI=
X-Received: by 2002:a17:903:3888:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f49f388df0mr28249505ad.1.1797154270949;
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm15794825ad.64.2026.12.13.01.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org,
	brgl@kernel.org
Cc: hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	yamada.masahiro@socionext.com,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com
Subject: [PATCH] gpio: uniphier: Use raw spinlock for register updates
Date: Sun, 13 Dec 2026 17:31:03 +0800
Message-ID: <20261213093103.176418-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
.irq_set_type(). These callbacks run with the IRQ descriptor raw spin
lock held. uniphier_gpio_reg_update() then takes priv->lock with
spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
an invalid wait context.

Protect register updates with a raw spinlock. The lock only protects
short MMIO read-modify-write operations, so it is safe in atomic
context.

Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")

Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpio/gpio-uniphier.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index cafbd5f957d6..7a55b7acfe7f 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -29,7 +29,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -62,12 +62,12 @@ static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	raw_spin_lock_irqsave(&priv->lock, flags);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
+	raw_spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -374,7 +374,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
-- 
2.43.0

