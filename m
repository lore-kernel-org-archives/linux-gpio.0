Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037966;
	b=W01Eww0ln1l711WmM+CuvO6fGxFTjZnqVzA00SLdgT2FI6xP1NokjHdWjN7rqq+w4bcS
	 Z1ImGJZMcOR02I/AC/bacw13uVy3yVvFtCNFWhBlPaBSQIvPwbNFKxIvukQneXJMwwt9G
	 cGJL8zExL4rurylUJ37u+GGWF6TiiYmD5lE0hYagBuInIM7M34aj2eCyo2CUoFd4vdmsx
	 2Ny4kHDPw9HmnI2vE3bpV6MeMMq4f8eV/dSyj7XPdYR3AdsqszmjmWIsbtrY5M0eg84fJ
	 bYIW+yJEaPqRWkuKfIn1Z7ex5kPF2SNi+yDSti6Y0c8dZsrP4S4w46JL/Ms0+K/H4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oD076z39b10S7Uv7+/KjmA9hdIdFEVHigchJTPIZoGY=;
	b=MHbP1Vz6A1evNFSTLvpB6LuVsqXpOfD9tbGZBrEY9ZYHiKEN0HI1nwoGhcksiygBoygt
	 rUf/yePeRWqHZM09DMZuJWigRn01G7ty5XIuhh5gO5Y2KJeY6F+9Zq4EbEzm1wudgLK4g
	 D89b3l2ynLOChwvYQU2CGnre2NHUII1c2nKcfKF/EafK5vxV7pQwZDzf57GmnjsIh+O6I
	 jEw85Y60gIwr2CDmITuJcEBYCaZMH8yJAcFc6VjyWVBglTX1q8koip/vtdsWLBWBqtxsY
	 /y4sZFPQeQu5Ylc4mN9mB5RtxyeXQ3FE5/6eC8QE6BQadOdgYOuyd53erxYs8AgjC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfpeZFe8;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FE9606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 11:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77FE9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfpeZFe8
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde84cb8803so2919570a12.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 03:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037966; x=1796642766; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oD076z39b10S7Uv7+/KjmA9hdIdFEVHigchJTPIZoGY=;
        b=EfpeZFe8VubLy35mOm5yNwIgmEVsKn9MWoXnJHon2oGzZUquQnYTusdMr2kzKmDiMp
         QfQMi8OxPGq83cD0WsgBRinG3luTQ2MNKgXfykc++2TzHdxFE3HvgJ79C7d7UHRTIomL
         sw1jzv76bjHK0GWcVDj5EaAE/yiuKuaGN7AVaRmyTLsM7wlStLy9yzw76R08KW9QCltp
         c+JZtH8BREK+XCJ12YlSvT4K9yGUpwhhCIBdiOs0/RWtgGNkNR5u9WX7D51fabjEWtkY
         ILP1vk7Iu9enE3+6J76hxqG8he+uYC2vD/HiKGsQw9brRiOtZWVqLt4k/8poflTVgeKY
         dSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037966; x=1796642766;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oD076z39b10S7Uv7+/KjmA9hdIdFEVHigchJTPIZoGY=;
        b=L87pTS1AJ7ql1Bz9Z8+i7zkKaB5ZWDVVXe04QpO7LN/AvIx0ewLTeXrWxRqTnzbHb1
         QrMe0aYiuvxRRmAb9mF50KzvhNl8h4Npj+/5wj3wpcrE42puwAuKYI/Zdw8+pypDkqml
         VMZw/nGiDP8nMlVqD6yvXiwHQDwz37t6BQsO3znnwwN5UkxCiIZQmSf5DTaObRWweNQI
         sK75I5fA7Hw1NEow5ci1YWk6mSBOAuM0nv2wKt9nzPdtMs7cbKS0sExidrVVQPXymc2C
         Cil3chMVTXkVUqSSVtI5g74cLIhFFqdjjNNUBFg8to0A9etAAjpmFd0bK3qIINDfVFDK
         V93g==
X-Forwarded-Encrypted: i=1; AL+hErGJ2BF94rxgpP+NKe/Fe6GOxRLaK7yzXPEW/qYpqJZ6Lw1hwgoOjC+vlT9Is/VnjM3iVUqIdBvN+Iyx@vger.kernel.org
X-Gm-Message-State: APuU4Z9SFEDDqC4KYwqqyyI7OjrG3uV/sZE/5JUPGlSC1qzHcSJ7w0Wa
	sQRqZ0X5MKwl35kod+MstaAkBPGz5tmPHZLlSIFnfVgWNIQCl0Xk00wy
X-Gm-Gg: AZFdTZeAOzuVQ3QHk0LDlVCiAaXhlk+8YA7ofaJQhqxMt8E7ZzTQycbOHe5w/gxg2sM
	A3FsWIcrQePSqJQsU0eu6FjpajxBBV3VzdRKR2myi1fm1XiPk/D7b9w+w71MkoVTntqBEfC0m9u
	4k5gvgEjq7fGayz1H3sEq17kQDkmpxWaiVvI9Y0hSvN8Zht1jDhZgIOFeiDjl9HY0bEk49/6IuK
	BO5LoFN6tHbpVdEKZ1VMUT0u9zeNyfOj5zDduh6njQnaIhYKAw23O9X3jq7giNtcZDCrMzfk4kg
	J5xBB2BJrqwcwrOUpHnidjjzyw3eaxeJ46dFp63dhAwArnIM+vKcEE/I1EVQD/E2xk/xXRSIlkL
	3cdy29MUcewRk7lfi/XAzzme911v2LKpQBTv7pGlP8c500CUcO/XWAO05m8Pyo6oIF1g9ntX+b/
	NtpGQu45cri3LUEheEJ8rBNJUQJgviGtetXpSLvwqn2aPvhVgCvHcGh/PC60oHV9FScN6N6H0r8
	E/9RKELPlYODEWDctg96HhWOi2/qQT6z1KcqPndIL9QgZl8So0QCHT8B7qr5pqgZTRbCgRPbjBY
	agzX7wokf+d+MxUH44+NloPWFCRCf6w=
X-Received: by 2002:a17:90a:ec88:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b41c8d4855mr30688075a91.19.1796037965861;
        Mon, 30 Nov 2026 03:26:05 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:05 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:35 +0800
Subject: [PATCH v5 2/5] pinctrl: alderlake: add some groups and functions
 for INTC1057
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>
X-Mailer: b4 0.13.0

Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & functions
in adln_soc_data for device id INTC1057. The pinctrl-upboard driver set
the correct pin function corresponding to these data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-alderlake.c | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-alderlake.c b/drivers/pinctrl/intel/pinctrl-alderlake.c
index 415bc0a16957..d3bdd727ced2 100644
--- a/drivers/pinctrl/intel/pinctrl-alderlake.c
+++ b/drivers/pinctrl/intel/pinctrl-alderlake.c
@@ -306,6 +306,42 @@ static const struct pinctrl_pin_desc adln_pins[] = {
 	PINCTRL_PIN(256, "GPP_R_7"),
 };
 
+static const unsigned int adln_ish_i2c0_pins[] = { 5, 6 };
+static const unsigned int adln_ish_i2c1_pins[] = { 7, 8 };
+static const unsigned int adln_i2c0_pins[] = { 99, 100 };
+static const unsigned int adln_i2c1_pins[] = { 101, 102 };
+static const unsigned int adln_pwm0_pins[] = { 119 };
+static const unsigned int adln_uart0_pins[] = { 105, 106, 107, 108 };
+static const unsigned int adln_ish_spi_pins[] = { 128, 129, 130, 131 };
+
+static const struct intel_pingroup adln_groups[] = {
+	PIN_GROUP("ish_i2c0_grp", adln_ish_i2c0_pins, 2),
+	PIN_GROUP("ish_i2c1_grp", adln_ish_i2c1_pins, 2),
+	PIN_GROUP("i2c0_grp", adln_i2c0_pins, 1),
+	PIN_GROUP("i2c1_grp", adln_i2c1_pins, 1),
+	PIN_GROUP("pwm0_grp", adln_pwm0_pins, 2),
+	PIN_GROUP("uart0_grp", adln_uart0_pins, 2),
+	PIN_GROUP("ish_spi_grp", adln_ish_spi_pins, 7),
+};
+
+static const char * const adln_ish_i2c0_groups[] = { "ish_i2c0_grp" };
+static const char * const adln_ish_i2c1_groups[] = { "ish_i2c1_grp" };
+static const char * const adln_i2c0_groups[] = { "i2c0_grp" };
+static const char * const adln_i2c1_groups[] = { "i2c1_grp" };
+static const char * const adln_pwm0_groups[] = { "pwm0_grp" };
+static const char * const adln_uart0_groups[] = { "uart0_grp" };
+static const char * const adln_ish_spi_groups[] = { "ish_spi_grp" };
+
+static const struct intel_function adln_functions[] = {
+	FUNCTION("ish_i2c0", adln_ish_i2c0_groups),
+	FUNCTION("ish_i2c1", adln_ish_i2c1_groups),
+	FUNCTION("i2c0", adln_i2c0_groups),
+	FUNCTION("i2c1", adln_i2c1_groups),
+	FUNCTION("pwm0", adln_pwm0_groups),
+	FUNCTION("uart0", adln_uart0_groups),
+	FUNCTION("ish_spi", adln_ish_spi_groups),
+};
+
 static const struct intel_padgroup adln_community0_gpps[] = {
 	INTEL_GPP(0, 0, 25, 0),				/* GPP_B */
 	INTEL_GPP(1, 26, 41, 32),			/* GPP_T */
@@ -341,6 +377,10 @@ static const struct intel_community adln_communities[] = {
 static const struct intel_pinctrl_soc_data adln_soc_data = {
 	.pins = adln_pins,
 	.npins = ARRAY_SIZE(adln_pins),
+	.groups = adln_groups,
+	.ngroups = ARRAY_SIZE(adln_groups),
+	.functions = adln_functions,
+	.nfunctions = ARRAY_SIZE(adln_functions),
 	.communities = adln_communities,
 	.ncommunities = ARRAY_SIZE(adln_communities),
 };

-- 
2.43.0

