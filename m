Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929030;
	b=juEmdsouVHongy5YYt2MRr4Xvr/xMSQS9CPHjqvl/2NuZfW4bS7HtcbPQwnu/SPhXiwM
	 tRQsv/QuA1v0Or/9hF3N5eco/P4bPkIn2h8QPI8LzyfphqddYGlTpNBlYAojaO/iFLeVo
	 MAcYjQGaO8o4qSkk+qMEx+M2ZT2kjLd4PAotUyIrKgYmTQpfRe6iCiGmIEddIg/Q1ZXvn
	 AhqeVC7lwZEn2wprmfmGf2IdfzLf9St0iIsN0T4PnILiTWHCjixeiII04quWIBIeLGpqp
	 zLZUP5NV0gyr4uXRBhcV8PDDO/KNFW/JVHrWaGDuQI8JSJht4UiuIvLvBznHUxBFkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=JNuXr0fE3Br+FHwQhbg2OpbhMEtrKmC8lSf/MAPS/Jk=;
	b=qcvniqDboXlzt8AxVmGFNRg6Jx9pW7veG+HvYiIL8jwqb1I9697lM0BnWgJpF2TI1mKw
	 1qxSsHAQ5w0ZoLRZEkAsofdCiCAGDT/zD/5Tbwv0dx4Rjk0Q8xAea8ZQOFZjNAiUrVmo3
	 OwFYCwwxKQKPuYig8+dFHb8ROWWbVMaADwyL+rLuKgDWqBK28wKQjf9TkQhlaAQVCp4Io
	 sVZ2g9fJ+9iapZjtvfWcuPU3dfpNgomr38LDBIuDsEnAbviTi0vpCHnScCWIgH+RLbe28
	 j++Xo/1pdSABe4do7qz0q8DcisuldRsGClahvCRJqzgy0ym0L56BjXG7j7ndwsinz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oEFfYVlF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39AC606A335
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 18:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39AC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oEFfYVlF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so66316f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 10:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796929028; x=1797533828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JNuXr0fE3Br+FHwQhbg2OpbhMEtrKmC8lSf/MAPS/Jk=;
        b=oEFfYVlFTZt/Yfoa+pklx4yoHk6y8eheZlGWxBO5E2MI0zJrS9+7hgZG11ngumiGh8
         VA/xtH1Nh13mpbk5mGkqAh1Wja2sHjbyQ3UPfNwQ2K9CLCxqm0hF/H/26GLRerPobCST
         tzwglDzOIg2ibKw+Rqopld9KfuggD1gZmlk5RsivTkHx3+6fq5P2rZfWLvXtFmjV/yWV
         hMwh6ePBmB9KQUQV5q4oXiCpRCfarki+gGU8kXqTnlHmE7aVcU5L76j4ThTyMEvExrYV
         N8tklud6qPTlKoBdJHbEPiZnEXU4Iv6cDd/+SSsxuA5qhXPF/zwpcqTAOh5z4FLyeoiL
         Wgfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929028; x=1797533828;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JNuXr0fE3Br+FHwQhbg2OpbhMEtrKmC8lSf/MAPS/Jk=;
        b=Pa0/9FFPQfZZqkqD8pNBlAZxC4XzKm6rlDVdSsmiFh+9HHeUYCfe04J1UTgot2gSkc
         BOultOxb9WY04TIzjt3JTQoMhE3zoToza9Y3yyaRNVd734NLMGkXIiJiEUB/5SrEw3sg
         QN1W444MoLuLTc9SJG+YCo9ZFu29s7cAY9Y2x6ZSUa3Z4+VgFYoiSV6RwsadoxAa4yI+
         w0ynGKv9yd6JQpsYB0BWQUDSG0kW1t2sHUHDk1ayrhXTTGIYNYuixUwvYwyq/b50jK/u
         CGgrBx+W80kzbs/92qLh3c5nouvXW7aVEjDr7ozB9AwjbYXYPrwCxsZy66x5TDwUvDg8
         j22g==
X-Forwarded-Encrypted: i=1; AL+hErFidaFEid//E1fiOhn4N7MD3tG+hNRUBfI28lXlkwQCJAOvoZD0kynP9b8NlK15UWPIQvP1qnSgi1VZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFOU2k3QtSD5rIrHxGxFIjbvKK4eLr08/kjs0ZdKcOrwJ0QxO5f
	0emWcG06Wk6qVoUI7XMuq4+7HdyrJ6OX3RSc5KSIZW+yfLuK4QeyhhovF+vE7/htE6A=
X-Gm-Gg: AZFdTZd/zANnCz1k2aRMEySMry8nj1dZVpKPD3qf86PMY4hc2BS7c45wJfpr17BCReT
	eBEXYj60pnTJBKqaMt29BxCxjQ5kK6ePW3DZVyAaCdhIrIvzkfKY78Y1bjwpSj34n3l3DO0V9uI
	Jmp/7uEho2eLxyc/ntxU0r7KJcoP4o+vzROkeQW52VuNmSCkeRHQj5GiB1CfjW2SHesKbJMASOU
	atFKR7q/RJyB6rR8XKsiZEZsxoms6pOO9zyWPs6oSuWutuTtXnuESjIamDLu6I496SMUvm+0bL4
	J+FB/v7FEMAeCIsnbX61dMqCdl3pT+DyIUL4DuUZgOLmwM9+A/T4hGHMyU7TUQ46QTiX1PK9pR1
	qE5XwUu1ibgdKfx5XzZ+QHHPFtujyEorCOBXM8n4j9P6aJC8xm9PAmNC1WITdOPGnA4S7GvpImq
	VyVL+nnfV1cfIgVDX2QwZWZahLr8JgXr8FojeuX5DZ4gc0w9gH47USRuoDWvWq7VLKsV5dJasyD
	4uCjm7mVM4mCqu7JaEODZ2kO84ANo2+aLxzI7U3MVhy9QtK2kRaj6i/KmPiAjldszs/tAsYSGDu
	4X7SwcLuWBAAs3yh/w==
X-Received: by 2002:a05:6000:4504:b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4e33f3149a8mr170735f8f.18.1796929028383;
        Thu, 10 Dec 2026 10:57:08 -0800 (PST)
Received: from localhost ([2a0e:439:7826:0:5dbc:126b:124d:7b91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm170541f8f.22.2026.12.10.10.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:57:08 -0800 (PST)
From: Francesco Lavra <flavra@baylibre.com>
To: Linus Walleij <linusw@kernel.org>,
	Dmitry Mastykin <mastichi@gmail.com>,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2] pinctrl: mcp23s08: Protect temporary masking from concurrent enable/disable
Date: Thu, 10 Dec 2026 19:57:07 +0100
Message-Id: <20261210185707.1506443-1-flavra@baylibre.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4098; i=flavra@baylibre.com; h=from:subject; bh=MqaFlkTCHwUXBCs7nUH3K3DoyuK/g0RWjINLvP27lHg=; b=owEB7QES/pANAwAKAe3xO3POlDZfAcsmYgBrGvXC3vcgi7o9JljLQAEsyZm8TYfXBuRq1sMnf bfx2LP56rKJAbMEAAEKAB0WIQSGV4VPlTvcox7DFObt8TtzzpQ2XwUCaxr1wgAKCRDt8TtzzpQ2 X0HmC/9xt2ucI7/+pA5fU9sWqn/0g5+VR4e7HffVKNHliQmR1qYgROWZ62wC1dQ1ZSmm2SpKZAM tXNCZptYEX//0U/HGIH5f0iUc16xY+NngQBrGcO5L/wiZY1yPHmycAAnYJXkVqI4Mj6s5AXnjkE Xe8UH/h0CkfbAVtyJ6CyBBC6hM954MPuep7d0pzoqXSGFz8EoluX0FMQetXNijI5shQfnjozj2T k37WS5FenWNgXXwLix2Ax2QQEdqxoEqflGZnUqzXo9XQegVh/mbV2y1nqeUWlyfpbhqsPx9V/nG OZvsI1jr0EXkSHeNtMe+EniaUZRmj1EIZgAqGu6FTHD//bYso7Em8TbQBd3E35X1Eevxgfhhqb1 yA1Jrwcgi+UUptfJvkN118Nc8SX4JQeS43TojnxKm5vzM8YCADTm94JL5LFoiZz9O08K0oGAq6z 8IF17ieBXmND2e4Gxz/rVlLfysYyz6j0HbrwJdzA64GBpZILBV5WmgwTYrnUjtItqgtII=
X-Developer-Key: i=flavra@baylibre.com; a=openpgp; fpr=8657854F953BDCA31EC314E6EDF13B73CE94365F
Content-Transfer-Encoding: 8bit

In mcp23s08_irq(), the code that restores the set of enabled interrupts
after temporary masking can potentially use a stale GPINTEN snapshot.
Although the save/mask and restore each happen under mcp->lock, the handler
releases that mutex before calling the nested handlers and reacquires it
afterwards. During this unlocked interval, an IRQ mask or unmask operation
can acquire the same mutex and change GPINTEN. Writing the original gpinten
here then overwrites that change.
Add a `irq_enable` field to struct mcp23s08, and always use this field
under mcp->lock when modifying the hardware mask; in mcp23s08_irq(), remove
the gpinten local variable which is made redundant by mcp->irq_enable.

Fixes: 7b0671b97f08 ("pinctrl: mcp23s08: Get rid of spurious level interrupts")
Signed-off-by: Francesco Lavra <flavra@baylibre.com>
---
Changes from v1 (https://lore.kernel.org/linux-gpio/20261127105346.729300-1-flavra@baylibre.com/T/):
- moved assignment of enabled_interrupts variable before unlocking the
  mutex (Sashiko) 

 drivers/pinctrl/pinctrl-mcp23s08.c | 13 ++++++-------
 drivers/pinctrl/pinctrl-mcp23s08.h |  1 +
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-mcp23s08.c b/drivers/pinctrl/pinctrl-mcp23s08.c
index cc668f84bf8b..a062e2d3c48a 100644
--- a/drivers/pinctrl/pinctrl-mcp23s08.c
+++ b/drivers/pinctrl/pinctrl-mcp23s08.c
@@ -362,7 +362,7 @@ mcp23s08_direction_output(struct gpio_chip *chip, unsigned offset, int value)
 static irqreturn_t mcp23s08_irq(int irq, void *data)
 {
 	struct mcp23s08 *mcp = data;
-	int intcap, intcon, intf, i, gpio, gpio_orig, intcap_mask, defval, gpinten;
+	int intcap, intcon, intf, i, gpio, gpio_orig, intcap_mask, defval;
 	bool need_unmask = false;
 	unsigned long int enabled_interrupts;
 	unsigned int child_irq;
@@ -381,16 +381,13 @@ static irqreturn_t mcp23s08_irq(int irq, void *data)
 	if (mcp_read(mcp, MCP_INTCON, &intcon))
 		goto unlock;
 
-	if (mcp_read(mcp, MCP_GPINTEN, &gpinten))
-		goto unlock;
-
 	if (mcp_read(mcp, MCP_DEFVAL, &defval))
 		goto unlock;
 
 	/* Mask level interrupts to avoid their immediate reactivation after clearing */
 	if (intcon) {
 		need_unmask = true;
-		if (mcp_write(mcp, MCP_GPINTEN, gpinten & ~intcon))
+		if (mcp_write(mcp, MCP_GPINTEN, mcp->irq_enable & ~intcon))
 			goto unlock;
 	}
 
@@ -403,13 +400,13 @@ static irqreturn_t mcp23s08_irq(int irq, void *data)
 
 	gpio_orig = mcp->cached_gpio;
 	mcp->cached_gpio = gpio;
+	enabled_interrupts = mcp->irq_enable;
 	mutex_unlock(&mcp->lock);
 
 	dev_dbg(mcp->chip.parent,
 		"intcap 0x%04X intf 0x%04X gpio_orig 0x%04X gpio 0x%04X\n",
 		intcap, intf, gpio_orig, gpio);
 
-	enabled_interrupts = gpinten;
 	for_each_set_bit(i, &enabled_interrupts, mcp->chip.ngpio) {
 		/*
 		 * We must check all of the inputs with enabled interrupts
@@ -468,7 +465,7 @@ static irqreturn_t mcp23s08_irq(int irq, void *data)
 
 unlock:
 	if (need_unmask)
-		if (mcp_write(mcp, MCP_GPINTEN, gpinten))
+		if (mcp_write(mcp, MCP_GPINTEN, mcp->irq_enable))
 			dev_err(mcp->chip.parent, "can't unmask GPINTEN\n");
 
 	mutex_unlock(&mcp->lock);
@@ -481,6 +478,7 @@ static void mcp23s08_irq_mask(struct irq_data *data)
 	struct mcp23s08 *mcp = gpiochip_get_data(gc);
 	unsigned int pos = irqd_to_hwirq(data);
 
+	mcp->irq_enable &= ~BIT(pos);
 	mcp_set_bit(mcp, MCP_GPINTEN, pos, false);
 	gpiochip_disable_irq(gc, pos);
 }
@@ -492,6 +490,7 @@ static void mcp23s08_irq_unmask(struct irq_data *data)
 	unsigned int pos = irqd_to_hwirq(data);
 
 	gpiochip_enable_irq(gc, pos);
+	mcp->irq_enable |= BIT(pos);
 	mcp_set_bit(mcp, MCP_GPINTEN, pos, true);
 }
 
diff --git a/drivers/pinctrl/pinctrl-mcp23s08.h b/drivers/pinctrl/pinctrl-mcp23s08.h
index 105bce9e0f50..a29e67f5df46 100644
--- a/drivers/pinctrl/pinctrl-mcp23s08.h
+++ b/drivers/pinctrl/pinctrl-mcp23s08.h
@@ -37,6 +37,7 @@ struct mcp23s08 {
 
 	u16			irq_rise;
 	u16			irq_fall;
+	u16			irq_enable;
 	int			irq;
 	bool			irq_controller;
 	int			cached_gpio;
-- 
2.39.5

