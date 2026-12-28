Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453231;
	b=hmQj7/KDR6y726EvEqCy/T9gd9mY5M3K1PNnvnkS9WJnZfIthW/SLWwChSCUtWS9Xbx3
	 5g/0R/MyOUBWCDXEJ6YjheqQMx+C3Q/2CEj9Zzk4kewtWbDDfhaS57Bbn1u/zPI1eEobQ
	 8entsnf82Sz5MVONRVs8gWFS6R4r/cB8xvCxTTM3Abdg58TO/8w1w0+vfzexaRmEIB1SR
	 UZpTSANLtRy59q01my/WpE5dVA3XUMS3/NxyXH+pD1A0M/zds6r+rd+si0Y1mftzGGXwI
	 iwLXy7olyNi6BOIDL7eEBXOql9nWF2sXye3n1GJ427eRgFJZCSV4kuZl5PmdpdRiTxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k26PKOEA3FpuAQg3we+ZF/Yh8uJWzYZiRnl24SXOQjM=;
	b=DAmyiO6rT3XPnEEb/NGmWCJuZXwiQ9yEsjLqt/ZmL/STsTCPlJziTxv4qez+PyYaLQvG
	 1VK1tkXnYh4tZkG5VsaxLMhKf9e74//4PivyxcdtjdPkQOve771CIqPFsCp2OYuI4cOjX
	 fVRUunnMzw0Vw8m/FXELczYSrsH9yV2kvuchG6Czh6FjHUyu7uilzm2ghNe+7FMaFg98G
	 qRTCQgAB+UwvoePxvlvRi2HEXGPPsJgK+Wld2tCZaGJuRxPMkP9NC1HX3sEwel/KblFG6
	 /72Vukj/F9XqyqhDxO4TUTBzk5PsAEuVMgp4r6lay4Gc+17zyoLLiWOLxHvC2Dg2Stg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CRtT7gte;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE712606A691
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE712606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CRtT7gte
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3265821f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453229; x=1799058029; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k26PKOEA3FpuAQg3we+ZF/Yh8uJWzYZiRnl24SXOQjM=;
        b=CRtT7gtePaD+DHVc0w7wW5bSg6qfm+EHYN1X83fsl5u6RaGm4U5s46vjx65rM+tkQU
         bZKPd/3Jv08qshVzZOk5WfklUK7aMDIQDkF4CrIVhFgLdrOkiOIVbk4KdERGwK0xnWGA
         nJhyfLGO/8fGxFfwEWaQ8js5yLJX51UY7/J8Khb0eeEktLgLJSb+Rf8gReCxtkUVd3AL
         b3w3Dbk589VZLeqLaUAH1fkkmEwlZGIpF9ti/lLoQxBoYMbJswPkqfsZCFdBeMXcA/yP
         23rf5cc28dX0Mfbjf4hZw46T8HIWOEVwnMhjW0yDPMTxm4PEHYaAi0ZnLia38EqMZ17y
         Zl+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453229; x=1799058029;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k26PKOEA3FpuAQg3we+ZF/Yh8uJWzYZiRnl24SXOQjM=;
        b=BEvYqXO6p68871FvKLoBjB5uSvW3WNBeWUJuXDmtvZ2n4oc2wrVy/vv06Z7da6Nh5Y
         fqlp/OgzMlFdYOVtiAuqoSYcodVrBTJkEZa3Gw8lrg7IiuksfIgQ1gg3DjIQrL6Rxmi7
         KKH+fyuj35kNTYG9EjdZVk8j/SmBeSnUDwbTlXQT0bEJwehBLgPrnywtMrm13pCzgkbE
         s2xAuKSBRvCki7q1F/tgLo+N0rZQ0sXhlj2116NTdQdYV6Xn1hN9S5OcrNzRJGqAdl5d
         w7g75E0OpaYtGkYXYeHhQk+anXcbVIXpcFQu3VPZbSUp8mFQK0FrHsg0xk+za+aKe/tP
         h25Q==
X-Forwarded-Encrypted: i=1; AL+hErFmFnXGDuywn2Eg5/Cp12YPF8xeWKbTW9n/8ZYicbHNp4wuVXV5KQuBqsZqMYCgQmNUpl+BN+0Ik/7t@vger.kernel.org
X-Gm-Message-State: AB4q+uGpnMtWTBvDndmyBmJL4Uar8jb4Nh5SO8EDgCQ5M0fTT5R8dfgL
	R/VZP5X+sHRXDYUXLWO9Y3zEtmJRy1pQOqCRT3pVptzyxOatbL8M1y3Ry0IsbwI59lk=
X-Gm-Gg: AZFdTZdd/AQBIqPD4VRlvJMbJ/+A4Hv9aufuwaIYcScmHTrYezzRtIZrwLNGz2Z0Lez
	gYniTWDSTIX6iJCZM9zufeehaqaR6GLnosSGvhACU1Ml8/1rfktnEhbeRuLy+30pqhW9MHZR9NV
	Fu6sVTpre8LbolOX6bAsAwt6G97GqptNBWd7jzE/ZOBM+FTd23jlWpvmovqtRVfBbCXCvKLqmG+
	21PrDdjTdBmkOLB7qpb4HttQZjpcBPMrekPSmkjiyQCmOaxKNJP0nl4XYmE17VITpEPtzPb/tzP
	I9v28IlWhPaR59Cs3E84OUDeLKO+26pbITvM3DhD6YCtkR8F/LvxSCk46SdDHNhEQAnrW73nUtJ
	c7U8XnU6RYeGrlAdx9t6RWaDtk7moEfF4YH4g6mPOxJykAHADIybvrBikNc/UtpU3krhQfgmbL/
	u1Mxll5m4XUG0BZjWYTAFL2zWmQZknJeqPH8o1cB+DCCpKBtbfxVdZJMHMAzTElkMcn2fk8b80q
	X/1Qwj7eIs8UHy27ezdpj+6bn2D1RVptnM7bO5p9VR4dgEDtlrnv7h+xKQGoZM969oa2vBOq7OQ
	eK55gifKHIgxnRzU+uUt0+U0ih6hTBOHDeTEk4G4DVkOMr6hpuW3GmDHKXqh
X-Received: by 2002:a05:6000:1863:b0:4f1:5599:6873 with SMTP id ffacd0b85a97d-4f155996ba2mr16494098f8f.20.1798453229268;
        Mon, 28 Dec 2026 02:20:29 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:28 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:40 +0100
Subject: [PATCH 3/9] pinctrl: qcom: spmi-mpp: Fix pull-up register values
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
Message-Id: <20261228-spmi-mpp-fixes-v1-3-6892b3a73c69@linaro.org>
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

The driver currently programs incorrect register values for
DIG_PULL_CTL[2:0]. On the DragonBoard 820c (PM8996), the following
pull-up resistances can be estimated from the voltage measured at
the MPP5 and MPP6 test points with an external voltage divider:

  +--------------------------+-----+------------+------------+
  | Device tree setting      | SEL | HW setting | Estimated  |
  +--------------------------+-----+------------+------------+
  | bias-pull-up = <600>;    |  0  |  600 Ohm   | ~1 kOhm    |
  | bias-pull-up = <10000>;  |  1  |  Open      | Open       |
  | bias-pull-up = <30000>;  |  2  |  10 kOhm   | ~9.9 kOhm  |
  | bias-disable; /* Open */ |  3  |  30 kOhm   | ~29.6 kOhm |
  +--------------------------+-----+------------+------------+

The hardware applies the pull-up only in mode 3 (bidirectional).

The mapping is correct in the older SSBI MPP driver and was also correct in
the original submission of this driver [1]. The constants were reordered
alphabetically in v2 [2], changing the register values in the process.

Correct the register values and the labels shown in debugfs. The new values
match the downstream qpnp-pin driver and the measurements shown above.

Link: https://lore.kernel.org/r/1404745893-6379-2-git-send-email-iivanov@mm-sol.com/ [1]
Link: https://lore.kernel.org/r/1405610748-7583-3-git-send-email-iivanov@mm-sol.com/ [2]
Cc: stable@vger.kernel.org
Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index e91fe10db9b3..98bc53f472c4 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -32,9 +32,9 @@
  * configuration when operating in other modes.
  */
 #define PMIC_MPP_PULL_UP_0P6KOHM		0
-#define PMIC_MPP_PULL_UP_10KOHM			1
-#define PMIC_MPP_PULL_UP_30KOHM			2
-#define PMIC_MPP_PULL_UP_OPEN			3
+#define PMIC_MPP_PULL_UP_OPEN			1
+#define PMIC_MPP_PULL_UP_10KOHM			2
+#define PMIC_MPP_PULL_UP_30KOHM			3
 
 /* type registers base address bases */
 #define PMIC_MPP_REG_TYPE			0x4
@@ -525,7 +525,7 @@ static void pmic_mpp_config_dbg_show(struct pinctrl_dev *pctldev,
 	int ret;
 
 	static const char *const biases[] = {
-		"0.6kOhm", "10kOhm", "30kOhm", "Disabled"
+		"0.6kOhm", "Disabled", "10kOhm", "30kOhm"
 	};
 
 	pad = pctldev->desc->pins[pin].drv_data;

-- 
2.56.1

