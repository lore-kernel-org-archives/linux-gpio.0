Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037981;
	b=PmwtAx0KRC+EQeEDwU/uAOclgvkbYgNNyoWH9bvNYqi8QNCKOwosW8TFxjGFOkIhqmvv
	 y+RYYOldS77i0UZK6SIYrCOBC02d/oPc90x5PqQ6MDAzy/U2OhGLhN/bs3TDpByB8IrFF
	 DgfYYeCx+7hp+bKhD9/UmMaN0T7mjgmRzOACFsbSahJfSAW86FkBe3lW37u6uL7iI3f60
	 rTw1f1eylq2CJGXldsYU8FKGeme+/7DQQhqb0sKp6K3XItuV4r+5vdzWch3NFLGDdN3ft
	 hg3sJw25unq68DcvDXiUg4a6fOmDczmu796W2DXaH6XJVIqEln7avKhu/aSe1DNsEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
	b=10QH/KC3Dmq554MtAPnGsga2sp4bd8TItBEfIvF6up0TOCmTBVmJXbmDnpU+nzHMpVzP
	 uqABv22L54GYZm1ufSNZ38kdkXfj8EACSI6QFmOB666gIguSCrqz6ihb4rl2AM42o3wuo
	 I+XisYws3s7Hlbs7EFjRJwAWS2zux03OtIJ+lMr/EwfPdGCHF7VklKYNydC6SOnHBE/hH
	 buEFbPVzWi/Hb4upbEyE59pZUaNdBAxZKPgyvUyiSd3Sk2UVh3YIkz3OGsABzijjm69hY
	 0iEKugd8txe6gQYj4jPpwl211IkIlfGVGCwtTplGJxmsbJBHE/d41wbDJXsTZwSFwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFN9WnsR;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B44606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 11:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B44606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFN9WnsR
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc751eddf25so6318062a12.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 03:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037981; x=1796642781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
        b=vFN9WnsRQ4e2pJbQZxlKXm9FDZU1SwWwfdkLKI4AeFx+cixh2tZWexCM6/+6m+LvH9
         /N3OXp033WRahD5Pg0azxPeDU/ZdNgenXyKZJgV49avYPjxksXMDS2u8xYU+xvFyG0CQ
         VyxurC/VbQU56n/0dgeaCCckNUwDpCyjnz5hPyGraB0dY/So7OLsoyaQEfl3ZDS3axHB
         FFJ3HKo9mYelBbZZXgy8JXxfSu3cnOXZl6WvaZwcAGS9TXYxO7iNQ7RVcvbaDZsn1h22
         6JwbnANrZ5nbBHB2tzM9FmA8wgvl3rIigAhkK+jf+skNutfqubPm4C/mnDtqCmyu/0UU
         4GFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037981; x=1796642781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
        b=VOXfE38txtla6yZp/Nvh1yuNFBiBj52+OX2u+qe3hP2qhjmDXXdPamC/IYWypVJuCR
         iCalQEa1wsT2qbrgu1TK81L73ZRFaPmUgp4RaEx1Qqtycx6lApwiPVSS+qI2J6P0lc0f
         RPvFqH/XLkDp7J7wHXIagqjVUX/UgSyYTFceh+m1z1kqNZWucyjdMWG0+Pc7NI1QXG3a
         MPkk/WB1Sn5bmhgFCMg4mkQiefenMOzo/FGy5UFMmUXYvBrNBtrnqwOpQ8Ikm6hkA09i
         JsSO0vT3NFCwkDimmr1S5hkBFMex0TISghgeoTA2Af9Q8DMPpfaro75EXAIkahZ7LrGm
         xi6w==
X-Forwarded-Encrypted: i=1; AL+hErFz3/grz+Yd9/sqjsBlYihClKCv4cJ5nIgyaWQ3uGOCHuTupT1Jvkim6d73w5sPHf+Iqh2FRwCnkb1d@vger.kernel.org
X-Gm-Message-State: APuU4Z8vdYqjjohEB9AgpG5p/j94sKL59t9ufUH+08W6/4b1+Ynacv5W
	bYcK/jtBlEDkkLRuHmeaLS4b9UmXom1QHuH91ngJMRf45SSWB0n5s875
X-Gm-Gg: AZFdTZc16j/ovhg5wDSaofMMK2u59uqjyaV7hTAIzitBTo5mouOQj6Hbu+Rjkgd8bLq
	afXXIUEpLhmx17vZvXvGmMiAt++9TECJKY87+zuHizGtgmuEcGGuAWWq12Q8suE6y9ugcRCszj3
	rAaRXf4lOdHmtiB2uloPHQzo2yhrR9LM1LgOMm+q89zJ3ldFaNENDgTL9/iP2GvQNljA58ejd93
	xSfzs3J6WYDSeUQTYeKhkL6Qvf0doGyFOZyGD+/UBwLpObObfke7sCEqWvONHESD71+6Qb3kuMs
	MLIy3lzwJjuw1peEK+rZEE354bU+1nvTm9OjmhurgHirwvT77caDCzgEGaMKsNx8eRKpRYoCbiR
	oW2+zX++zZfFN3AzsSLAga5Kc6Ws20NWeQTtrTwR3DVkNUOhLxBJyhCjCCUr+eUyXyzO4sg+k8k
	dfOA4J9nSTxDt9Z94a/wFIDmE2JE7kW3IjFzP4T86iY3oPvH6WUBDiQtHE4cqQFeICJpTIfHrXX
	9pjYH7sh0uTLCuq+bfWzDuYe6Jj0OI3ksy2lhCHf9L+KwEm0quLMv6tqVqWMdUiwPiWzItczhCz
	tBquUb/lh4t7afGYIVbzvSjcXLXl3KnW/ewevcDb1IxkX4pm8AQ=
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr34131891a91.32.1796037980791;
        Mon, 30 Nov 2026 03:26:20 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:19 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:37 +0800
Subject: [PATCH v5 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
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

