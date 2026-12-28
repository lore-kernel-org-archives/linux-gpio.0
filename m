Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453231;
	b=nM+UC0tHyPV0LO8OtI/iRl8kGDCVHvpb4A0Lu0ms2k8lsh+nhm+uF0cWpJsm0fjCOy3F
	 BseWqk54IO3qxTVgAYbeTXpy7BObi1vjQww8S+nX1mZ68PrKYZ3RSnpaxodNT689m+Bre
	 l9/G2hkKU7wjOgBTm48K/HyR/Y7Bm+moIT1Z+D2drCNoxmJWwhATb3CVzNU+XR8EAYQ9o
	 lRq/FKSfn5v2KoKgAfzT3K9e1oeYqxje+bP1XPMB3ofky9L4P/14vGAOS6Ph9DZR3sq50
	 cQIWDdO2YWYpJXWTQkpOiYyfuXksMeoRr0WsN6mDrYYXoj6E4q6HwN9aei0Bs/jecig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Hcsk43+d+5rMdYBgXD2neSrNzkUIbO8qD0HgaxmTCfc=;
	b=P+znB9Tj2sLJeGZQA6OfAPjTIIHhvQXtvytzsh8x+qrjvHK2aSLr5uqWhhHxdy3JCzVA
	 9TrWhACF/mxDcqRPkssMS9+pQYKweyte9W3L3zlKs3kwYYpkiFtOj0mLbmHUxKn4sn4f3
	 vTRrn+DR1LEffIfCn2y26g2huQkzyu5e2ZjHbV38WZjCp5E3UUovv4pwp6kivopZ0f/9O
	 BDydHil7Lhi6URbuU1eS5LepO4OrXa/dKUR9MZnGfu3uY8vamG3OFU4JoCrKX1eeNjje9
	 /9WeOR0h+H2pPeqXJ38hOwKUMNi8tBflCaOhyjx9MKxF8T9cRnHMhik65kcOp4zJ1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sIdFgZ43;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1879D606A686
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1879D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sIdFgZ43
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso3738538f8f.3
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453228; x=1799058028; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hcsk43+d+5rMdYBgXD2neSrNzkUIbO8qD0HgaxmTCfc=;
        b=sIdFgZ43j/IXoyOD9czL45Dg2H2+X1HzfbsMQ+6O9RywFJE/eWEvuDv1OMwfoGFCmI
         zjkCulXaPera4hz9f6Zpy/geKYgPOd/9TYE7iM3/0o1ULWDkKip6x987s1UYFZwvOE1i
         3wkVeSj4E4XSD3JYJ9p4qIkgdBjFNF/TJeDaw/C5q+spTPyN0OQpq6OugJUKJKL1k+FT
         ME2HYEexMWLlexxjiMI86fMEVadlVbVWASVQckELKW1Id70re7OPkBsbLy7mXUbHsfad
         mPWPna6QHEFZBfeACpfM/h+pllcCJQcrk47ybTaN7LzKbdANoesNkdVVOqYDgigPpwE+
         4oJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453228; x=1799058028;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hcsk43+d+5rMdYBgXD2neSrNzkUIbO8qD0HgaxmTCfc=;
        b=NQas4az4EIBgYRVyAwx8bzA4PCqKkeiprzvVKFhtqoY5VK+64HMyc/W8LzoHm8moIE
         hPEh6zw0uv9z9khkue2oeYgEvxdIojtFikKarwYx32vpmBygGhB9q99nzjvFnRKzmccg
         PYEkMZnKR1Tz/TDYnmvCR30po36El/8CTuA0IBzEfKnIwow0kYLg9020/L/EcZV/o0RI
         +2Qu/KvDLr2lHhyv3bCR79uT2S8Qe7gzgISZuyEKrAsW2B2eQQRnETJt0a1fJhkDVgzu
         qmUWVtxkbkI0KPxA42La33Uk10qk9uN5W5QKW6Pu8yDi9STASq4PgC6J1XqGqh7AEqm3
         9WKw==
X-Forwarded-Encrypted: i=1; AL+hErHunlEwCjXD7n0PaZUS2lJS9NsX2/sJAbjj0Z8bgifLEy9osyRXgVnlrTyH6SGWGQv+brSPPJczOVHO@vger.kernel.org
X-Gm-Message-State: AB4q+uFJiaa8dqJVo62yWGe9MqNlyRcAxWgnfsUWGOdfsuUYbJUjQYW+
	K8Njdn8/iIjQnYY5SW8tt1Ee5AcNdx2U8Qg2vyPln0ah8CavvTIX/QXvqIt6IIkbp8s=
X-Gm-Gg: AZFdTZdGN8z65w9hHNknOXBw2FSFgu1qyGhE7jRd4CTKC1AKw9wg3IWlwAjpDjLmqnG
	zYj42zBdHXV1Hjub3vsxR01L0TGpFIG+HBGiZLTW6qCz+bPghFRkb9NdOTVdy2dNUVYyW3N86EN
	CPke81Yt2F5bCyl+igg4X8EJeOdI5762lJLXbkMFXNhjY0H6sy6LDK+eqrWBgeQyt2kkbqftKiF
	Bd4c0yIlcSN/pFPgI2OzG3P5OjHoPDSZ5KeYpnKakemJPbQqdBUn+BJ/KT6r4MOkh5DqjoM53aB
	/wpSmLEV5l75AC7+lWL9xnajUC5UtOGMPfKwwYQo/HnaY+yOSMjxw6Px8aF0jiyYc7ABLhrrAJo
	bSkbXn5wzCSFMSGtvpJaTNsHtV+ZH6NR9SWvgcxxTMghbJ2fea7S5MzgpUih7Q1Z2YXVQ7f1Fo3
	GJpIP+UWfQWdJ/b52BAeUhzA5Ba8lQ0zI9otlL+vi2qSGXm+YIxCViykAMzdE/lmUwdclBC+7OJ
	Hrij87tVQzko34ICm/tp2+kYAdYx4WEuc04MfwAuaZf+wlv/ZluKU1Biww3dtn0XAKChQUrrdP3
	aEwOYmT1UpRVQr+TVsK5Fe5wz/rS6khGggFwaNu5PiLSj/26p607p3Pdomxc
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr30126468f8f.39.1798453228343;
        Mon, 28 Dec 2026 02:20:28 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:27 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:39 +0100
Subject: [PATCH 2/9] pinctrl: qcom: spmi-mpp: Make direction changes
 exclusive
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
Message-Id: <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
In-Reply-To: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

.direction_input() only enables the input buffer and .direction_output()
only enables the output, so neither of them disables the other one. The
initial state is read from the hardware, so a digital MPP configured as
output by the bootloader ends up in bidirectional mode when requested
as input and keeps driving the line. Requesting a digital input MPP as
output results in bidirectional mode as well.

Disable the opposite direction in both callbacks. pmic_mpp_config_set()
writes the registers once after processing all parameters, so this does
not introduce an intermediate state. Bidirectional mode can still be
configured through pinconf.

This is similar to commit 19fc4240358b ("pinctrl: qcom: spmi-gpio: make
direction changes exclusive").

Add support for PIN_CONFIG_OUTPUT_ENABLE for internal use by the GPIO
direction callbacks. The MPP binding currently allows neither
"output-enable" nor "output-disable". Supporting these properties in
the device tree is left for future work.

Cc: stable@vger.kernel.org
Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index b429957c2ce9..e91fe10db9b3 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -450,6 +450,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 		case PIN_CONFIG_INPUT_ENABLE:
 			pad->input_enabled = arg ? true : false;
 			break;
+		case PIN_CONFIG_OUTPUT_ENABLE:
+			pad->output_enabled = arg ? true : false;
+			break;
 		case PIN_CONFIG_LEVEL:
 			pad->output_enabled = true;
 			pad->out_value = arg;
@@ -566,22 +569,26 @@ static const struct pinconf_ops pmic_mpp_pinconf_ops = {
 static int pmic_mpp_direction_input(struct gpio_chip *chip, unsigned pin)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
-	unsigned long config;
+	unsigned long configs[2];
 
-	config = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 1);
+	configs[0] = pinconf_to_config_packed(PIN_CONFIG_OUTPUT_ENABLE, 0);
+	configs[1] = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 1);
 
-	return pmic_mpp_config_set(state->ctrl, pin, &config, 1);
+	return pmic_mpp_config_set(state->ctrl, pin, configs,
+				   ARRAY_SIZE(configs));
 }
 
 static int pmic_mpp_direction_output(struct gpio_chip *chip,
 				     unsigned pin, int val)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
-	unsigned long config;
+	unsigned long configs[2];
 
-	config = pinconf_to_config_packed(PIN_CONFIG_LEVEL, val);
+	configs[0] = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 0);
+	configs[1] = pinconf_to_config_packed(PIN_CONFIG_LEVEL, val);
 
-	return pmic_mpp_config_set(state->ctrl, pin, &config, 1);
+	return pmic_mpp_config_set(state->ctrl, pin, configs,
+				   ARRAY_SIZE(configs));
 }
 
 static int pmic_mpp_get(struct gpio_chip *chip, unsigned pin)

-- 
2.56.1

