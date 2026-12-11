Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993754;
	b=BIPFm1nHE4YIRwNmDAB1bV81lHWCOqPaNdtd1K2g5vUXyh97kZfWGnf0w7g6qQUxGrvT
	 I9bL5VDZqSL+d1VJggE7kyEoLnGOT5TDuwstPH8TC9Woi4Qh55MdySBz/7Rrb/a4uY5KX
	 I98V0E6jnST05HTuYswY7vkNkQWcQVBx2xw2/HCUv7RIUJATZEFo6E9W86VQkrwKiqW5c
	 jfOFgwYl9LDOPq6UAjSqSV6/D/djAOFplrUwnm4W6KJbyrbIzqzp5ZcSZ2EZg84kTkPUd
	 u9OATmIvCgIK6MyFslZJfOHbdEgFaLea5JC7oNJHo1RU3S8ziGaJRCzMtM4kGS6DNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
	b=TYdtdUQIE/YK4KiqORNmxWWagVNOP/1Myea0Kjeq853HtXZAyGxSAX4fcpntCXatK2fw
	 yr2NEFGlQxsCXVAJxWQ78Bnc5AS17JfND+4bqfZKPfo/8G9fBolOr/NpGNMqYKGorKDdm
	 0dF16fCXXSal5zhRGdXzXMoj6yvoLSWSNCThd3iWZvbHRIASQofFYDu4amzFcJkzdCgEZ
	 FWn4xcQGvlhdKJnOKucB+F1qXL3aAqYGlq44t2FrfdsAhi9WKoLHPRWK+V4XrlN93eJZf
	 8lemT6kv0KCZtQdfN1aFFLn5lHlfiozaEcJ8mi2mqiZThq4Fug7TKl2S6ntlozZQ+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQwz8XvT;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9657606A6A5
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 12:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9657606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQwz8XvT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so7658575ad.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 04:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993752; x=1797598552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
        b=xQwz8XvTGt3sk2pc3iZgbx6b8tih3SIivUgFLMNqH6z+vgu722n/+CrLhvEcKK5rco
         ixzmWva1u1+EFiWX8RAzQrIrilrq/w5AzwdLfShi/q7TQrsyjuWFeFpIIqi/z5fz7IZr
         DjMN2HRXKZ8ikMA5vU2Wx+rWic6oyyI7YVz3GChzBo4et/HodEbIkDF3jj9JrbJlxAbe
         /FMLf0kgGPyoxfxS+Nexl+2La1P7YZR02kzLHBewqKJoNJR6wbR7BUI85KMQE8VnadAd
         hQo2NNdJMX9IxgW4YOywi82+2MT86Nvc2nZczEF/JriW6GppdqswwQlNdPfTyUzo7O7U
         Q4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993752; x=1797598552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
        b=ndBMK7tGJVuZAE1U4dEU5pf/Urm7U0bX/e8G47CxWJIXMAjWWdpTh/Yg3EZHbD3IEe
         dcjhUez1eRoA532xDXkYHHOjwD/cSDH9Q/Lp65qs/P5T5Vk92WXF83QM5aEAk4tglEXL
         Q3oAnn807YaatlOyhAyeu8JKRRV7rSfvx+DEnnNHcZCWYWCuH+7JnKnB5q3O/g7jYOyI
         1AUB8Apby2Ave68UMjfTWjJpfcVHoKQuqJWcLwzh7zx3z8OFDoS+h0fCLLmsvyhxebIc
         +XnYxMod8Ai6EUFwNdCOaMhvOYLSTU2ccd0AKaoum5RiGOkWVrItcUvXrJfPR9GWwWg+
         OMpw==
X-Forwarded-Encrypted: i=1; AL+hErHrXeCTZw3TrRee1cqgVS5J+TbsQhwPVD+XhVqDjDeUjAik2gTrkqEu485+UCcCOrJiUxD8nSYiKJJI@vger.kernel.org
X-Gm-Message-State: AB4q+uGg3BnySWPRB/OfzGfFPU0Ur3DetdAq4MF8gsY8aq2Whxrv10a7
	+GPUZQqFstqITsZmaD7KpDki32oEltzo1U4wFwIYnJBXlq4zkQ4/idmW
X-Gm-Gg: AZFdTZe/g7zSPbx/3FfonF9Ycqf4pp4Eq4AjpWqSSbSoIHlnH97s3K67SFPiH2AKLwu
	kAabQecFyOppUuoX8wp2wUaQZAJRNW6OqlxyC1H7cnNPo+ndnabwqnmvZQaHShzbqyzCAMnmhIV
	ptA+rZWxYyUh3KQ8w3Pp93kR4jfxmh9Z2pKkppe328WGDFJI7anmR3Bo1+XvTO0XMtDke3rFC9H
	YaoOY83md+IoIduQYcMV22+v/AmuXU8CZwv7bZHEwsmKNviaIAx6SKM/tjipHurxooAPRDdg0Mj
	XbeTpBZ1adqXFTehpQrNQHhz7QI46TWhvZ90dhURJd16L4CkSFAlHSbl415m0CHb/Nt8erqlBmk
	PPbZsKYIMm/Rfss46S4tYW1P1BEcSEeaRq3MVtRwLl/g7IuXK9ppj5j7kLQ3WmSE0CZwkNvdjYf
	e61sd2y9CJun7CNYTZwqKN4TGl5SH0THOvjz9bsulCge0V0SN0cy6zoUy6xAskWY79owbDH5rl1
	d6m5sUkx1id91biezGnT9sNIjPhcUI1vrhCoW+aANGgBaRIiEml7lBZxv9goT/A4kbY7KcJo4am
	GEmy7y/i6TcVACRvCKT1MXurRhxhlHKkyOcIJSKOK42i6JQN1Kk=
X-Received: by 2002:a17:902:f601:b0:2ef:f2b9:d1ea with SMTP id d9443c01a7336-2f47ba0eaf2mr26555075ad.39.1796993752267;
        Fri, 11 Dec 2026 04:55:52 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:55:51 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Fri, 11 Dec 2026 20:55:30 +0800
Subject: [PATCH v6 1/3] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-1-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0

The CPLD I2C pin mode setting through pinmux-select is not correct.
Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.

Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
with `modes` to prevent the value of `mode` from being 0.

Cc: stable@vger.kernel.org
Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP boards")
Reviewed-by: Thomas Richard <thomas.richard@bootlin.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index b9af6dd93c34..bb0fd404f2b2 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] = {
 
 static const struct upboard_pingroup upboard_up_pin_groups[] = {
 	UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_uart1_modes[0]),
-	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
-	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_GPIO_OUT),
+	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_FUNCTION),
+	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_FUNCTION),
 	UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_spi2_modes[0]),
 	UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2s0_modes[0]),
 	UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
@@ -710,7 +710,10 @@ static int upboard_pinctrl_set_mux(struct pinctrl_dev *pctldev, unsigned int fun
 		return -EINVAL;
 
 	for (i = 0; i < grp->grp.npins; i++) {
-		mode = upgroups[group_selector].mode ?: upgroups[group_selector].modes[i];
+		if (upgroups[group_selector].modes)
+			mode = upgroups[group_selector].modes[i];
+		else
+			mode = upgroups[group_selector].mode;
 		if (mode == UPBOARD_PIN_MODE_FUNCTION) {
 			ret = upboard_pinctrl_set_function(pctldev, grp->grp.pins[i]);
 			if (ret)

-- 
2.43.0

