Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037973;
	b=1dQ9dhaTQQfxiWlvB37BBCr30g0lSSx02mtFsENb8QvUWUTfLrBHywVGb+Ouv3vToe8C
	 lUL1pXTFZvJb8EmgaF+ij3yAEC/w+wnlKlSvLNSfx1S1ERgm5tg91MREA87CKno/uRVsW
	 pzscmLiC4vBbrqX4yLqttGgQ4Dgkunj2JqgxXqcbwhRlnT+/WftuSEmN4IodC8fXVwff+
	 7IQ3mQmZxjSmPOh54gcSQ+Udd322/V2bhg0DKWevxnPazZIw6lpeOndCaa2gP21FLvWxx
	 BOLKmoxJt47J072GyTN+aApOdLPuW/vsRGkmzXyOft5TLiUmy1trLpzlL8pnFUK2nrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kzzWI9nlajm9/4d7lGpIikgLMcmnAL+4uE2Ldwk7Ho0=;
	b=ClMt5MdsJhJmsp1SclY8AIKKVsHdwVk1nbJXfSFIicNVxNgDQozB/BTjKDg4T655MW6J
	 dbKOYCBxhCKDsCEu6q2rwxQvetzi5otcQnv+ji0Bv46ltCe/txeMWuxSgUiJvlNcRjdWq
	 ah8CFaXcE/jm8Q2KGYVN2l+lOUqBLrwSfuOGW9IuOU/2AhGGMSWfXPs+eO0Gx+dI5c1sS
	 RJWL78y+MBTQdvvR3SxKcuN+03RJ6Fy4jx0nWdh5s96UMVKuQOADrGkDIvnCpt1cyKcV4
	 V82FI+TqwKdATFWmdmecUdYgBR+DbcW7vU4/Pkq+0+d0CD4p5VhFV/SXP4SlJ3YM3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWLO+1ZE;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5405606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 11:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5405606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWLO+1ZE
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4299995a12.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 03:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037972; x=1796642772; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzzWI9nlajm9/4d7lGpIikgLMcmnAL+4uE2Ldwk7Ho0=;
        b=pWLO+1ZESc99Wxe4K5ewd03hoxMfyIaaMP6/uYd2s48PJP6WiXiow9cq4N2MSLt7/1
         jt15/T42wAL/lOZ56/bVN9DHyYL0MI6gH/zt2yXht7iWpXzkwm2HMqMcuUI7SiELoPUV
         vuClITwx+voWDTYrv5qNNRkZddu6c8CO83sDthOp8J4LZGmeITmjxLarQpZJqMjG9Cq1
         2f2MlQ44mMOM80Rwv2eBGzG8YebX8FSnaKtrhko1g6Aaw64chh242/lHG2oKpwHVtTgL
         7zyS9fZHp84j2TUuCeP9EbLNWjzDQezTlIg+TbOILDTstrplK3f2VvB15hWVhlPZORcd
         xJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037972; x=1796642772;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzzWI9nlajm9/4d7lGpIikgLMcmnAL+4uE2Ldwk7Ho0=;
        b=bCUC+BsrOZJbTtrISUGMT3eHhfhCw+0F2Mrbl9mm/2Q74LDwSjBfefrUyKRXU6z/Kl
         df1/LT6oOMBMB8E+ytBRqVGSsbq6jEopbfaCM44HL+fxs3FxxmXrq80IrVBxo5YIVB+Y
         lTnTMxSJkIFqUnz2Jq+BC+HiNAO5KSNrPdUa6USeTGZfoFDtzFzkVbgL0AYMZN+yB4U+
         Fd3iJXf3brVNpzmwaiwTdSOFTJpv7fxieOY7Wp23o3FOoze6UitnzYJXE2bICd2nsA/X
         EsxARA+HoshpsEJvLs8XElSN3hgo5LmCWpFpPHZ1VCQvdll7jYse0YsNwY7bZwQUIA+j
         /SfQ==
X-Forwarded-Encrypted: i=1; AL+hErFcrwINVrSM8+0h1uLkvlRfZrxzHpdOJciNqqm8ZtwcgjQb40DyY2WdaI3h2wbHBJVAjd9OogW2ApM7@vger.kernel.org
X-Gm-Message-State: APuU4Z+hzGAmjU/o0FLgmSlpOpzvEEiB/sXw/zRRWdXY4UE9eCIHDkBR
	F9psMNfJ/hfgbeKslEINpnntdaDwFtwMPQYAdapNeAfjJLMgO+zgtj/t
X-Gm-Gg: AZFdTZd7ololxYrzBI8pQsmkRBMS970R9ZjgREoPP2iFC/mM/anLYPsakQg4sUl1aHA
	LQOEsGw2svuUrwewPOetzKuipT6sGgpsQ4LCiAilKrBKy6TT6Z3JsHQreZn3b9CbcBvIfeeLGJd
	dkNu7Wbd+lbKLjq4Ab6H+tOuFg2nHpp1PsEo7cQ7RKIZ1NfFRB/N1AY4rWh+YCXUyh4gKuTXmwn
	VWsMbP3XBxIF6pS9WlvLqXVeWcRVJR+iEsrbWooJl1nMts7oC9ZaqDdZyK6MLVWEy0G/JKtFZ/l
	2MTb2b6amDJOdrHVPpYWhbLvd2qbfPVTuQnSxIbyoEHPK+0/RxbKP3zgToLnVE7+WK9No6UaoGN
	hkGBDKyn6cbk+llUCTIsJIQfDceDEbHIJOXpc85/sdfAr5+ANFvyeR8wdEVMQkEQjKpS5h1jUL+
	t7BUx8z5iLOk1UObeK4qEafqP+hCzuQbjFzVHAJApunB17MuobiMgLJwDh1LZbjcKdqmrJ0lAyp
	U1eNse6RgdCFgGb0hlF9Vby93l+YO40zIz0rr2zMK0HnHsbeK+AOIVWdsxmmf7LxQRWMVcXdutt
	EJVl+7sRBQj1H8Z69t20aUL2jBlnGg==
X-Received: by 2002:a17:90b:4a48:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b41c7ac07amr32513773a91.3.1796037972115;
        Mon, 30 Nov 2026 03:26:12 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:11 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:36 +0800
Subject: [PATCH v5 3/5] pinctrl: meteorlake: add some groups and functions
 for INTC105E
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-3-2ca1440b4e5c@gmail.com>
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

Add i2c0,i2c1,pwm0,uart0,spi0 pin groups & functions in mtlp_soc_data for
device id INTC105E. The pinctrl-upboard driver set the correct pin
function corresponding to these data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-meteorlake.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-meteorlake.c b/drivers/pinctrl/intel/pinctrl-meteorlake.c
index 6fefee7827ed..870658eac91d 100644
--- a/drivers/pinctrl/intel/pinctrl-meteorlake.c
+++ b/drivers/pinctrl/intel/pinctrl-meteorlake.c
@@ -339,6 +339,34 @@ static const struct pinctrl_pin_desc mtlp_pins[] = {
 	PINCTRL_PIN(288, "vI2S2_RXD_2"),
 };
 
+static const unsigned int mtlp_i2c0_pins[] = { 122, 123 };
+static const unsigned int mtlp_i2c1_pins[] = { 124, 125 };
+static const unsigned int mtlp_pwm0_pins[] = { 208 };
+static const unsigned int mtlp_uart0_pins[] = { 111, 112, 113, 114 };
+static const unsigned int mtlp_spi0_pins[] = { 88, 89, 90, 91 };
+
+static const struct intel_pingroup mtlp_groups[] = {
+	PIN_GROUP("i2c0_grp", mtlp_i2c0_pins, 1),
+	PIN_GROUP("i2c1_grp", mtlp_i2c1_pins, 1),
+	PIN_GROUP("pwm0_grp", mtlp_pwm0_pins, 2),
+	PIN_GROUP("uart0_grp", mtlp_uart0_pins, 1),
+	PIN_GROUP("spi0_grp", mtlp_spi0_pins, 5),
+};
+
+static const char * const mtlp_i2c0_groups[] = { "i2c0_grp" };
+static const char * const mtlp_i2c1_groups[] = { "i2c1_grp" };
+static const char * const mtlp_pwm0_groups[] = { "pwm0_grp" };
+static const char * const mtlp_uart0_groups[] = { "uart0_grp" };
+static const char * const mtlp_spi0_groups[] = { "spi0_grp" };
+
+static const struct intel_function mtlp_functions[] = {
+	FUNCTION("i2c0", mtlp_i2c0_groups),
+	FUNCTION("i2c1", mtlp_i2c1_groups),
+	FUNCTION("pwm0", mtlp_pwm0_groups),
+	FUNCTION("uart0", mtlp_uart0_groups),
+	FUNCTION("spi0", mtlp_spi0_groups),
+};
+
 static const struct intel_padgroup mtlp_community0_gpps[] = {
 	INTEL_GPP(0, 0, 4, 0),		/* CPU */
 	INTEL_GPP(1, 5, 28, 32),	/* GPP_V */
@@ -380,6 +408,10 @@ static const struct intel_community mtlp_communities[] = {
 static const struct intel_pinctrl_soc_data mtlp_soc_data = {
 	.pins = mtlp_pins,
 	.npins = ARRAY_SIZE(mtlp_pins),
+	.groups = mtlp_groups,
+	.ngroups = ARRAY_SIZE(mtlp_groups),
+	.functions = mtlp_functions,
+	.nfunctions = ARRAY_SIZE(mtlp_functions),
 	.communities = mtlp_communities,
 	.ncommunities = ARRAY_SIZE(mtlp_communities),
 };

-- 
2.43.0

