Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054392;
	b=Z97FfaEqVorP6VjeYtVRgmLPzJYYAqwlCEPBiYbZa4KWZeR18bZUsJmI30icAh9/P6VB
	 ZXcSKqAqJG3cW2i/6t1sFKSf1TPbAbrpmWlcuYmspbLKTH4r0e03HzcICogp7hR74XwmI
	 TALINZg2cS4yHAgh1gtWJyrlP0BMHpYr2qgkLYPvH1KdkucgVGWQIW+ZUHW8EwH8t2gQj
	 a+xr2ildSIbKFLl0t4sAVU/Al2jxsBU0D9DzCOO8IceVZWXHOlb7EBG7ETqSPILnjhn6X
	 fxUz/ETO9wxnT9HbVkv7LKBOA8PQRmTt5/ZxcatfcYFAUNYV87z5bAzLPKFB6HwV9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
	b=rWPExs6Dg2+r3ekD3wofaKXRmqD7T8oRnhPshmTzzVCHZjmKVy0XZ8ouhW/zQel7qIFa
	 IbPva3tA2YtepQVgurCAdrauNIfJkqWbaqa2A2r0gDg1hqWN+KZ1KvCim7QQHqS42ERHT
	 snSfkqToyRxqU6D9DuMjUa2DU/5h3cR1+MXrgOlOqzJP+wLzLXQXwvgm5cwiLb4vUbTfj
	 LBltWrmoT8ZaRtkijd1C34e0Q7ffTX6t6DPWVn1d0HI9zqC9Yry7+LXEonWGZF0iGjfkN
	 clC4/lsTJVNxLF/Fwkv64dJthPkiO6hfO5bVPrURDtDGUMVgRpfL90TyimOsJFPX3zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKFHB0C9;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E64606A325
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 05:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E64606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKFHB0C9
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1083017a91.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 21:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797054391; x=1797659191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
        b=OKFHB0C9uagZBkvDTQbJbV4MAh6iqQAkSS6HTcLUYsGIhQ+JByXBwXhCdpLcNNFPXI
         fDGcO9JUYCI+maOvV6Yd0jVCo+yo0Ta1DDGF+XvIEMqRJ9PgVuQ1Xx2lSFB/0UKzrIqV
         gsh+ooDXc2hPDNI8L35I3k7SrMJ7UWvAOE8h4vAVRe+axVejtNRd3qgjeAOwb0R6gthJ
         MA29PGEd6wJw3wv5Y8dAac7WC4Yd9K58EALDA0hhL8V8BZy9+tb/9DCln55XkX+o+mhu
         kP5m7iTHjnC89AwuXCEC+f5TB63H3fwsbDxm1zoY9iCivyWkQNOZz4Em1txmaOO09wLh
         jb7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797054391; x=1797659191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
        b=Qq3ZTSfjKg913I6Lb21f2x1SqVT3rYm1hocP/BnWXckdIfNUiMaCtoQugVkyMhdo0S
         vzoWjr6nJ8mf0SYvOsqaxioaYCzfXJz8s2DWbnzMv+FxtkHSpiTRynF/vzXcE8pL1xRA
         jkJpZU1mUmTO7XwvXOlmPdXRgalY1uQHgigT4GE0SeM61Far1C0bMzp7IM0C3iWxsCzL
         6aJOs4CyIC5cGYPr3Tx5reKDcwjJQluXO8KgsD/vtX5jy+cAYu1WsNCZ6JwlRDUt1vpK
         L7mJvqligjIi/66WvqN7O51iFfpun6VPuS+Te0Y2lX9uEDGOue3tQ0jwBvfd8ituw+Ok
         2TVQ==
X-Forwarded-Encrypted: i=1; AL+hErGPAzoRKHDgtz/W4WgfRy60KsWAyQsgSydmcCzMdlcegEBitrsP+wR9YjPScZ91UwDp8LbzZlSgU+8j@vger.kernel.org
X-Gm-Message-State: AB4q+uG9MoCbu/5ocLK/LE3hpYlXY/BD7XLMMNZowWjEuEoMh7hxk4p5
	SFzj9tWUtNrm2Ix5tXn/arvSqknI0ceYfkrqO9bWiSC4O44AkfFJpIn9
X-Gm-Gg: AZFdTZdtTKKuxEn2gpOWn1lozhX3x306h10HPVCxG7YtUpd+pDAODGlGlCwswXTwgeH
	K5pnm+ccB1Jo12qUm7OatL7/Q/9/YBET3tn2vhIuLvrYlSu4Vkd5NI934ssIIU4Nh190apMvdYd
	1RcFvji/+pWO5GluyoeasZuRnx5CQiawIj4CxTfHkb5ow1/d4tm/iXmAYE3DJzPR0NHaEj55prO
	Tel3Dv1NTEE5Ab0/BMGxLJz9RoLi5ibJMsNNHHyHYgv4GoHbH2fhZ9whFfKOz4Q1Jqk6CFE/1FW
	oum1LqvJ/fCKBk7/XXXZcRzQlxX+nwDOO89+3qalpy7Vvgda5BYPBPYHVoDWa9uWRR+cgEA1IAX
	qNAEjCuAvaE50gN5+Y50T8ZxRzxDvLa2V3X/nRLT0LLM5HjH/b207rtA1ICLvVGcCiRFvJmL1ZG
	90PvIO7bMkI6OipX5KupLnT1RlCsaj7T0mijqV6qSDGmpnZ8lGr8yCf84UoEDy6ftbabEehgMV6
	1Zt2HZZrVsrQvNalsdd+jQt0QUaxPSjLN3zBqtvf778O/62dcnL2erqwY3nj/IV/nB0dZuDG5kK
	tTLIhYbMIqG2gYFFa01PKHwTXb8pn26if4bTTVpho2jdPziN6kWrE877Kx6FSqvbRoUe41QFTxw
	ibqbg5qOgkfRa2JSh+1rVzg==
X-Received: by 2002:a17:90b:4a06:b0:3b8:bab0:86da with SMTP id 98e67ed59e1d1-3b8e03ed7bdmr705055a91.8.1797054391125;
        Fri, 11 Dec 2026 21:46:31 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm4488843a91.1.2026.12.11.21.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:46:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Colin Foster <colin.foster@in-advantage.com>,
	Michael Walle <michael@walle.cc>,
	baijiaju1990@gmail.com
Subject: [PATCH] pinctrl: microchip-sgpio: Use raw locking for IRQ context
Date: Sat, 12 Dec 2026 13:46:21 +0800
Message-ID: <20261212054622.22107-1-shanshanzhang711@gmail.com>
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

The SGPIO IRQ chip callbacks run in genirq atomic context, and the
chained parent handler runs in hardirq context.  sgpio_readl(),
sgpio_writel() and sgpio_clrsetbits() access the MMIO regmap from those
paths.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so set
.use_raw_spinlock to use a raw spinlock instead.  The MMIO bus uses
fast I/O and the protected sections only perform short register
accesses.

Also convert priv->lock to a raw spinlock; microchip_sgpio_irq_settype()
holds it across the IRQ register updates in atomic context.

Fixes: 2afbbab45c26 ("pinctrl: microchip-sgpio: update to support regmap")
Fixes: 7996c5f5ec7a ("pinctrl: microchip-sgpio: lock RMW access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/pinctrl/pinctrl-microchip-sgpio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-microchip-sgpio.c b/drivers/pinctrl/pinctrl-microchip-sgpio.c
index 7ffc34240dc5..9ef409ecb3a1 100644
--- a/drivers/pinctrl/pinctrl-microchip-sgpio.c
+++ b/drivers/pinctrl/pinctrl-microchip-sgpio.c
@@ -121,7 +121,7 @@ struct sgpio_priv {
 	u32 clock;
 	struct regmap *regs;
 	const struct sgpio_properties *properties;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	/* protects the config register and single shot mode */
 	struct mutex poll_lock;
 };
@@ -647,7 +647,7 @@ static void microchip_sgpio_irq_settype(struct irq_data *data,
 
 	sgpio_pin_to_addr(bank->priv, gpio, &addr);
 
-	spin_lock_irqsave(&bank->priv->lock, flags);
+	raw_spin_lock_irqsave(&bank->priv->lock, flags);
 
 	/* Disable interrupt while changing type */
 	ena = sgpio_readl(bank->priv, REG_INT_ENABLE, addr.bit);
@@ -666,7 +666,7 @@ static void microchip_sgpio_irq_settype(struct irq_data *data,
 	/* Possibly re-enable interrupts */
 	sgpio_writel(bank->priv, ena, REG_INT_ENABLE, addr.bit);
 
-	spin_unlock_irqrestore(&bank->priv->lock, flags);
+	raw_spin_unlock_irqrestore(&bank->priv->lock, flags);
 }
 
 static void microchip_sgpio_irq_setreg(struct irq_data *data,
@@ -910,6 +910,7 @@ static int microchip_sgpio_probe(struct platform_device *pdev)
 		.reg_bits = 32,
 		.val_bits = 32,
 		.reg_stride = 4,
+		.use_raw_spinlock = true,
 	};
 
 	priv = devm_kzalloc_obj(dev, *priv);
@@ -917,7 +918,7 @@ static int microchip_sgpio_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv->dev = dev;
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 	mutex_init(&priv->poll_lock);
 
 	reset = devm_reset_control_get_optional_shared(&pdev->dev, "switch");
-- 
2.43.0

