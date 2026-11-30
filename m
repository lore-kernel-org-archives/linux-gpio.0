Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037960;
	b=BygZ4Hr49U6DRwLK1x+2iEg4yyABHJGG6NM7B+cwbM9sUeJXtFq6c1jnys52IJ6+Ujvw
	 oeGG9fiFGg8xQ8ulFZDJHA1ugALhAhcA4Njpz0xRd99TMHYlWDboz80D++ZfO30SMVgSZ
	 fviHUBUdCRdeBwyqBJA8EDamgx/Q5nPQJfj/5P70x8rHjZBOxYAogIp+5rU5aouqFHBiJ
	 3URv9y35LN3/cP+Vlc8+Pe1io6qyrAlJV3iRXJBMLLoMrjeV/dLELTOjaTgkM4yBf/PmL
	 gy1VCWvQfYaNoRNXrriJb/27vJXqrri1pPL9C2cN4ihtFdSiltUvoU9I+1SrpQ58LUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eFtBGJCac2mU4gzMuEFLnWO2dv/2wJCX7JUpFzZjIVY=;
	b=UEpW/uDORhR23mR84+8xfrgbzbKSkC+Ks5xQ9uZqEoSAefOsisC5YlnyG9J7Y3BXfXEV
	 MtxP0vQehJLxK2tm0qpfGz+4PumVx7bAalphDssSRSahVXt6dlxmUndUlmc1sGZJDoUX1
	 Nevm3lkT+Cjin980lHm6qRDVdx+UgWLqbPxpbmUxrf7sN+WzAaIZBGr2o5fBv949pkhUu
	 fldD4KzPs0qbIroAqe/Fb6xuVDAOZfBOpRMKzouK9Jv5DUtCDye9wMu0RBNt8BOFppjvb
	 ySkIcNCdzT28biXWMZk0mOuNhy4oFBpPX0tyFda4ZUAj8T2b96dTn+dFQOfOUaxWIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BiXZeb/H";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E199606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 11:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E199606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiXZeb/H
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso5359970a91.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 03:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037959; x=1796642759; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFtBGJCac2mU4gzMuEFLnWO2dv/2wJCX7JUpFzZjIVY=;
        b=BiXZeb/H0CTdQ0nXP9bBCOGzy0IGQMCMVDVfPlcLRmg0ul0TFIh4SYkJTfloKKs4gM
         qe++C4lPGZnXmx4Bb/lOK3i1kAvvc4InkPau1MvqHPjQttkhAeJXkEDakEi46Aly2WxV
         H1Zl2qVf6GCteGJFzISXIK00sBBRaidHHD9KxzGuOIqr7fyapCxgEfsdQxBdx5quX+8h
         0LcFXDZ1kZScAz+SG9LxZf20CdLy4ahJJuQ9iiF9+g75jwPEGhYeukeDThOUhMNClDpT
         cAwRBduDD4mv59WJxGNGZB2sWyNH8MrAO8UgaOiDgp6MztBkR3874XDs5/WUzOv2SeYC
         TC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037959; x=1796642759;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eFtBGJCac2mU4gzMuEFLnWO2dv/2wJCX7JUpFzZjIVY=;
        b=ar83tiR9hV2ZBgmoAA7cY11BQQ3uOAoxOyAZOaNKg06a5VPW3NKNdQMMyoGrxgAZQU
         Mqa960PnIHfugrn76q1iQ8iPbxLnX8nc2E+bYBe8draGftW75RiLoYjHLy4F+aqFNAbE
         HnPQ8i0To6628JXbFYcfUf5Ozjj7bZkdNPrcO25OZebvfv3eUjyMs0p/aajIRBNIY6DO
         47kBQSvFCikVo8hrcnX22bWe2pQw8WSlij8k2kDrWD3QZXMFD4upOjwhLoHVvYsSPXDB
         FgIReEJTq/e7201+Roaq5XVIrSjDIHc6ALL3IoSUObIFHClQu+Cz+MEbDt2e22GgMGcm
         Vqlg==
X-Forwarded-Encrypted: i=1; AL+hErGJzOP+0G7tGjYNLRWot7ep0PQgEDaEPSWawe9UM8ne4Ln6O/80Z5TrvTVEDUBwL9ju5I7zdg7tydmV@vger.kernel.org
X-Gm-Message-State: APuU4Z/PF4qZRGPvUtBELNcSArpSQZ19lG81tOUbr0X+1SyNhoFRnhVE
	S2bZaNAYFwse7Vbs/q9dRRRmHPEWbS9rjvsjPnKEmnvzbSzpmqkb8hhxd6D1V/1+
X-Gm-Gg: AZFdTZd4cHPeQ2o2vcFuTny3ElBm8YtqKV14xTLAA3lB5vMMux7q25JUxMlEiOUCDUv
	DgLdQbSm/5SpmMnvf++BVQV9kCZ3p4yk/2utg+dxtAOZrL+sCTQVcM2uKgTFAt7LpA/Wq88H8z1
	O5Pe0xyzVKhfVn5rWopQGA8/Q+oaAxYlXN5QQWtNGzhHwf/CMQBcBlzaDMUXnPMWY1WpR17b+ve
	zMWEIJRVavhO9kSjTOX9x1arH/i7j8m6+zxAEw/tA9Fe+/JU4Umu54IlUzDpk9UZI9qjHGFxABb
	wdea5glixr3+qbmGbbOUnSAAX8cE8haPA7qmj5SbKtXFj9/54YJfozKQdl5SWYvwZl0JPUCajpu
	bAhq6oXShlTK9OMEjhnHtCBRuqiKQ/Hn38BbiBIGxSwj3Rc11EN/oodzmmAFBYx32Qge6uaGOL3
	P39iM2arCJm2Xi7usrCad5pLlNY+2vQUxghYS0XkEYistHSJpiBARGmVAxj12B28RV+UQMGS/7f
	/Ub4Rpk+SuHgBSzZ1U+vkDtc7WNSkrg0Wfgu1wmrzGCP97CXxYc1a5hc41adk+wXb+GZhH5c5cc
	0hnNl3WQy6gQEC8arbOi/+B90lHfQA==
X-Received: by 2002:a17:90b:3d4d:b0:3a4:fe48:d410 with SMTP id 98e67ed59e1d1-3b41c92cfe2mr31733859a91.30.1796037959036;
        Mon, 30 Nov 2026 03:25:59 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:58 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:34 +0800
Subject: [PATCH v5 1/5] pinctrl: tigerlake: add ish_uart0 groups and
 functions for INTC1055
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-1-2ca1440b4e5c@gmail.com>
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

Add ish_uart0 pin groups & functions in tgllp_soc_data for device id
INTC1055. The pinctrl-upboard driver set the correct pin function
corresponding to these data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-tigerlake.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-tigerlake.c b/drivers/pinctrl/intel/pinctrl-tigerlake.c
index 93234f4a9bd0..93479695bb22 100644
--- a/drivers/pinctrl/intel/pinctrl-tigerlake.c
+++ b/drivers/pinctrl/intel/pinctrl-tigerlake.c
@@ -333,6 +333,7 @@ static const unsigned int tgllp_i2c0_pins[] = { 5, 6 };
 static const unsigned int tgllp_i2c1_pins[] = { 7, 8 };
 static const unsigned int tgllp_pwm0_pins[] = { 99 };
 static const unsigned int tgllp_uart1_pins[] = { 85, 86, 87, 88 };
+static const unsigned int tgllp_ish_uart0_pins[] = { 112, 113, 114, 115 };
 static const unsigned int tgllp_ssp2_pins[] = { 108, 109, 110, 111 };
 
 static const struct intel_pingroup tgllp_groups[] = {
@@ -340,6 +341,7 @@ static const struct intel_pingroup tgllp_groups[] = {
 	PIN_GROUP("i2c1_grp", tgllp_i2c1_pins, 2),
 	PIN_GROUP("pwm0_grp", tgllp_pwm0_pins, 2),
 	PIN_GROUP("uart1_grp", tgllp_uart1_pins, 2),
+	PIN_GROUP("ish_uart0_grp", tgllp_ish_uart0_pins, 2),
 	PIN_GROUP("ssp2_grp", tgllp_ssp2_pins, 7),
 };
 
@@ -347,6 +349,7 @@ static const char * const tgllp_i2c0_groups[] = { "i2c0_grp" };
 static const char * const tgllp_i2c1_groups[] = { "i2c1_grp" };
 static const char * const tgllp_pwm0_groups[] = { "pwm0_grp" };
 static const char * const tgllp_uart1_groups[] = { "uart1_grp" };
+static const char * const tgllp_ish_uart0_groups[] = { "ish_uart0_grp" };
 static const char * const tgllp_ssp2_groups[] = { "ssp2_grp" };
 
 static const struct intel_function tgllp_functions[] = {
@@ -354,6 +357,7 @@ static const struct intel_function tgllp_functions[] = {
 	FUNCTION("i2c1", tgllp_i2c1_groups),
 	FUNCTION("pwm0", tgllp_pwm0_groups),
 	FUNCTION("uart1", tgllp_uart1_groups),
+	FUNCTION("ish_uart0", tgllp_ish_uart0_groups),
 	FUNCTION("ssp2", tgllp_ssp2_groups),
 };
 

-- 
2.43.0

