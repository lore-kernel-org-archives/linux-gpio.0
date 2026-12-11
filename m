Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993769;
	b=ygYG49po5LCwLaQXz1whEwU2RwkbEpf5llOSOk5JRIrU6zBV72S72kr+dePIYAG877mb
	 ZO4wy7bVtfOyg/GvYgJHp03NbdSxHyk9/DPprX2kLc0ck1/cU/ERS8bOHCD3a0U5JOyS7
	 j4HlekpfIHb0zfaIxm9o7zrTgNLRLmazL5+ZJoLHVjlgCgx97wdLpu2RmavNIZg1xn8cB
	 jpTpej83nbLar2GnLCdbhuvRMWT8s/08LWZJHxphZO7xYQzUutrBFVKOEMFoyw3/fI5P1
	 bpLvqyO/4vBc17xR5Kt+hNsZunkbr+PtQuYghvNDaTnZ8Rt791Q9VWjQDAbPsfCryaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mnTYX9MqcvjJahlWQpfujDq0lOx3xGHqWSMPf7vs2Lw=;
	b=Q6Gxa91XxkYR6V6fOJeA7b1ymhBlre8rw4jluGdPVm9Wbf1DH+zm8wxYJnWz2dVmkbSw
	 ugzH++VGHVYWT3z3EAZ1r1MFvzjkzV27L3NsBURitTQEaiRSrz6Rb5DQXIMIsSzydcm71
	 ty3EVFaju19a9k5HfXf6+/qkoyrBu7Cts4EwXmB2zvmMEOr6TTg77F3xWyC46Rlx1Ca11
	 vf/DScISpVDUBZ1yVwWoyUS+LgXB+eONVJYBhbcPjnG7Xn0UYqoPzhkexjJECOWr9A30S
	 xcSp+jVsPo3Tmln7M2y10PBtUejFlre8TuLQjgWoH7MiwhwhqODpCBnD8CpH69uexTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu0FFKzW;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406FE606A6A0
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 12:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406FE606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu0FFKzW
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f11330e550so4781325ad.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 04:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993760; x=1797598560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnTYX9MqcvjJahlWQpfujDq0lOx3xGHqWSMPf7vs2Lw=;
        b=Gu0FFKzW9X+hVybjqjbxG3otSF0UVbxM2t0FWufmMhBzU+xOFKprk9l9TWwDfi0f5C
         zPNVygQYsiSf9Nfs8xvT//Mv2Pv6KOtFGZMXZ27pkWF2c0IrsNra/Va3quNH7DIqhMhg
         z2MsxT55NSCaSzGJi3GTIAJGPt8FqDxzivW2BhUQCNrkWXwLxd6+88hIiN5mBZwOm2IE
         rdR9BHFxF4aJwtnw/6l67J57bvkvKb6X+d9h1SFRnft5pXwIHbKrehH2NuB3o4oW4883
         FmbqwjVaRy//EN77mWDIaENP0603CQSDH9aae2BkHBGwMh0nSXwf7Vv2w+OQiWmMGV2l
         Absw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993760; x=1797598560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnTYX9MqcvjJahlWQpfujDq0lOx3xGHqWSMPf7vs2Lw=;
        b=s/Fa8bThph/VCNpybgwBM5/nfEpNbq0sQnOx0temSMpvC6/crEKagP8EzfUcd4ifeL
         JvG9/rhSWnhYr9HSY61wj60FBA5xl2qu6qzH8X9ubVVR9I70dKp+AefdjRirr7sXDP4j
         uvryO0U2H7rM49zbb2Mcat04jhWOWC9JhqCdQ73RRUElzm0xzNexrmbzcT8lRfmDLu+T
         FTcO2mxJ3shIkYzqXkZWDmflZBCrgIqST32THB/6AEMHXmO0ePiXRKMfDWNNzJGgQE0r
         V5tZenk4WKpv3ComllkjeQg2xtFehG8LdE2ONVVGhYn/zd1q+KDtb80E6bs2z5g93ewB
         O3zg==
X-Forwarded-Encrypted: i=1; AL+hErHjKDaiAbpZPIScY63Lli+qVevCk8zJfWKuW/tQ/HcePI/f8E7Aa0L62Y/HWxHBwhXOuLG5gvrelKUq@vger.kernel.org
X-Gm-Message-State: AB4q+uHjZGjdwoXrh9/jsw1dfya36n+G1qgjKa0dm9EKF6YnqfTAV7EK
	bkxu88a0ZmtiTKDdlwGHrdCuyiNGuHa4rQSGbxToB0uIdvZsYXZeAml3
X-Gm-Gg: AZFdTZcMJ6txHSzL7fQsQ3kt/KP5wyTz11N/T+BVTy9Sc69yI4E+fJbuFsf75F44Rql
	VVmRunp+YqeN+jtZ5RI0xVyOcibQybJ+ba/1QmXDd8nmeJ/Xd103Tjg+fWvcuUG2rFgAfao94nv
	x/d9hYP33A5gdW5L4LdnbHbGBpO6tnRvsEJ6r+M9ilI3XLOi8RsMW/lsgWsbplTc3IxHzv3q71v
	TNGmWjneUEJ+fIaVpTzObhhXKud+2LYMawtRwHZ0Zy38wtRdvhWWnOKv9cSDFIHwRHf1hN8OuwY
	4Yp1XCz6DWlmnYmHRQ8dVhuHFmBdnUxlMaiYGYQ00lT1rEOBxQJkzOBo9Ns/GPNlCmFsfm0ijwN
	KwmNICGpxDHa3crd7Ilw35PQaS0Qiyh334zb/xTjYLemCQ1t9gm0SVzHkTV72QqVwTcr0JHZviu
	ciXsUvEugxNnUZ8LaOgexrjDUMqZdoOQj+9+CMeRfsyuwtyJCsDIcSzULjJEamHpFLLM0xTuJq1
	2V5F9fZDLWZ1mZjHY5dP712CgVbHY+HLmc1WTArbqUfLDTikK9vwuD2/8iFfQaqj7jNwcVaISSi
	AilfCmKV2t56YM5Pyrwbk6Au/v87TiXB+rwnV2c/Z3c2A1fPs1A=
X-Received: by 2002:a17:902:ebc3:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f47bc65057mr27314435ad.45.1796993759446;
        Fri, 11 Dec 2026 04:55:59 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:55:59 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Fri, 11 Dec 2026 20:55:31 +0800
Subject: [PATCH v6 2/3] pinctrl: upboard: rename a struct variable name
 adl-->upxadlp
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
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-2-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>
X-Mailer: b4 0.13.0

Refactor board-specific mapping names to facilitate the addition of
support for future boards.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index bb0fd404f2b2..4df4a9e20e5d 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -915,7 +915,7 @@ static const struct upboard_pinctrl_map upboard_pinctrl_map_apl01 = {
 	.nmaps = ARRAY_SIZE(pinctrl_map_apl01),
 };
 
-static const struct pinctrl_map pinctrl_map_adl[] = {
+static const struct pinctrl_map pinctrl_map_upxadlp[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c0_grp", "i2c0"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c1_grp", "i2c1"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "pwm0_grp", "pwm0"),
@@ -923,9 +923,9 @@ static const struct pinctrl_map pinctrl_map_adl[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ssp2_grp", "ssp2"),
 };
 
-static const struct upboard_pinctrl_map upboard_pinctrl_map_adl = {
-	.maps = &pinctrl_map_adl[0],
-	.nmaps = ARRAY_SIZE(pinctrl_map_adl),
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upxadlp = {
+	.maps = &pinctrl_map_upxadlp[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upxadlp),
 };
 
 static const struct dmi_system_id dmi_platform_info[] = {
@@ -943,7 +943,7 @@ static const struct dmi_system_id dmi_platform_info[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
 			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-ADLP01"),
 		},
-		.driver_data = (void *)&upboard_pinctrl_map_adl,
+		.driver_data = (void *)&upboard_pinctrl_map_upxadlp,
 	},
 	{ }
 };

-- 
2.43.0

