Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935419;
	b=uotR7pzieB+iofv+O9jPx/nPkwieVBkUxmTpkQYdosK10jHju2ImkjLcu3HjqXBlvk8P
	 YqXQUbPwd+Qz/OT80aXSXdsV1EKXbGWjEqnPxCMsSwZoXr2xWJzZuowsf4EyGaLS+6HQ8
	 j3aMmB9lIcNEx0hB+ujcOtTKzm+yDGVPcgQGdj99d4kkgBPl9ZXo6x7/qCM0Z4qGH+07c
	 oK73txpzGgqmlBzNT7qdBDNY9YzHRF0BYKMhrgzuCfkiDuGmxhRGw/HEv3WKeDzWnyfFv
	 839ZYIq8ZvB05Px1XKPiIpL+Lt5lkc8BAF/xaxvRjJ0oJqu5MOgNoIB/d5d4YiWkvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935419;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=SxpWipFlutU0JROWtpjJzXaN8T+V3DZiS74PE0LwfkI=;
	b=AGrWZcnbiwHj0q1RNmE87La5/5D3Whm+trBBS6yJcSHjlSfWlriq2RklsIxrEigGmisd
	 mqclbtUFhybVZVzS5WYumEvdkQvjV/XVB36zxzDDs4uYPS9K9yE8b3AiVKm6KrmKOYflv
	 rsG/zxEVp0azjeyeow4X3xq+SbLUxorrVmNbT+8IhiP5VgBusqNt9y0xJpXexmjzg8NuF
	 r6DA5Bd/qTaVbskEPhLwyT5U77k57K/aN89HsqDun2Dz7uO88hLtgjgEPC3C/gNRpChXP
	 G3EmB89ZkcGohNL/0ECp8okqu4XyiiUvmbk5pr9mr6bqvascOXlDCAMKnLeKyMpunFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1915C606A337;
	Tue, 22 Dec 2026 10:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1915C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BMATr5H008576
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 18:29:53 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 22 Dec
 2026 18:29:53 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Tue, 22 Dec
 2026 18:29:53 +0800
From: CL Wang <cl634@andestech.com>
To: Linus Walleij <linusw@kernel.org>
CC: CL Wang <cl634@andestech.com>, Bartosz Golaszewski <brgl@kernel.org>,
        "Rob
 Herring" <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        "Conor
 Dooley" <conor+dt@kernel.org>,
        =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=
	<u.kleine-koenig@baylibre.com>,
        <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <tim609@andestech.com>
Subject: Re: [PATCH v2 2/3] gpio: atcgpio100: Add ATCGPIO100 GPIO driver
Date: Tue, 22 Dec 2026 18:29:34 +0800
Message-ID: <20261222102934.553492-1-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAD++jL=Q9PyGsyHJ+dWghBgEFaqjVWon-+h6j1MiqwNhUJHXKQ@mail.gmail.com>
References: <20261202004636.1969718-1-cl634@andestech.com> <20261202004636.1969718-3-cl634@andestech.com> <CAD++jL=Q9PyGsyHJ+dWghBgEFaqjVWon-+h6j1MiqwNhUJHXKQ@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BMATr5H008576

Hi Linus,

Thanks for your review.

>> +static void atcgpio_write(struct atcgpio_priv *priv, unsigned int reg, u32 val) {
>> +       writel(val, priv->base + reg); }
>Why this indirection?
>Just inline readl() writel() everywhere, this indirection has no purpose.

Based on your comment, v3 uses regmap instead of these helpers.

>> +static void atcgpio_update_bits(struct atcgpio_priv *priv, unsigned int reg,
>> +                               u32 mask, u32 val) {
>> +       u32 tmp;
>> +
>> +       tmp = atcgpio_read(priv, reg);
>> +       tmp = (tmp & ~mask) | (val & mask);
>> +       atcgpio_write(priv, reg, tmp); }
> If you want this kind of helper use regmap-mmio and use the standard helper regmap_update_bits(). Otherwise I'd just inline this kind of stuff.

This function is removed in v3 since the driver uses regmap for register access.

>> +static u64 atcgpio_calc_cycles(u32 clk_rate, u32 debounce_us) {
>> +       if (!clk_rate)
>> +               return 0;
>Isn't this an error?

No, it is not an error. ATCGPIO100 can work fine without extclk.
A rate of 0 only means that clock cannot be used for debounce,
and the other clock is used instead.

>> +       return DIV_ROUND_UP_ULL((u64)debounce_us * clk_rate, 1000000);
>In that case just inline this into set_debounce() after a bailout for !clk_rate.

atcgpio_calc_cycles() is merged into atcgpio_set_debounce() in v3.

>> +static int atcgpio_set_debounce(struct atcgpio_priv *priv,
>> +                               unsigned int gpio,
>> +                               unsigned int debounce_us) {
>> +       unsigned long flags;
>> +       u64 ext_cycles, pclk_cycles, cycles;
>> +       u32 ctrl_val;
>> +       u32 active_users, current_ctrl;
>> +
>> +       if (!debounce_us) {
>> +               gpio_generic_chip_lock_irqsave(&priv->chip, flags);
>> +               atcgpio_update_bits(priv, REG_DEBOUNCE_EN, BIT(gpio), 0);
>> +               gpio_generic_chip_unlock_irqrestore(&priv->chip, flags);
>> +               return 0;
>If you instead use regmap_update_bits() I think regmap can manage the locking as well with its own lock or a custom lock or callback, look into it.

v3 uses regmap to access registers, and keeps gpio_generic_chip_lock_irqsave(),
since several functions (set_debounce(), set_irq_type()) access more than
one register and need one lock around the whole sequence.

Best regards,
CL
