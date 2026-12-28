Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453236;
	b=08ewL2Q3Stv0k+37iRu9ObmSCvzwLQA3vj42Re6yaKN7H6nNzN8o1oKYmwsjfYFynJBC
	 KKCJab1aaPxsykvtuUqxLMt4PbkAn4s6fCoVY2bqqyYwHgLctn9FB2SSLt9eCJMMjjP0v
	 c0uT+snXtUKrtt2z+hpIsl3Gq0H+Mka/iv/Z15kZcat/8OALTGFPHT0xkPTlotM2Q/0mP
	 5h2TMxZdHnEWUMRGUebzE0pgy9Vev/Cl/tgjwZF6DqEaN9sENJcvkvDN4GfJ4C/5F1yU2
	 RBEY5V7p3M8zzfei9Z0aWqiHXn89BwuJ9M3hEvN8BFoRGfHYeqmMAgDSu2G/DV2UT2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4ieSdwSjUNSHsWdW1Yy68bf6BSKHQSJkyQfhu2TEMUc=;
	b=U02QVGKwhaNX/qNwdT0rAnHNgp6TVp0Cp+EBlWimR2Q4is5qVlWSw7c1T4JT2QXrZ+1P
	 451QdedPRlFoaoHWCesPapnEL61LwKmgKXdwLHokwcMSRMx5TqAUNRoXaiFxNRoW7Fh7N
	 jBIHYCwbYkgn80V136xD+T3oTkeHW3HslxzqGnaY14MC5QV2fOg6lwiGab4FLs1nwMJAP
	 SWwBLU1PFyWG10Xvo4Ot0LGRMpOf7rujslkTFwNNun9oihaA54SkAYi1mDFWXEaX1jQTG
	 cRf+q76zshVS6n2xHALOBlO0ugKEN2sH7sa8Ckiz++ARGW6lWpC0OE6OSTchoIQkgvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrH+EniR;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E7E606A692
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E7E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrH+EniR
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so35986605e9.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453234; x=1799058034; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ieSdwSjUNSHsWdW1Yy68bf6BSKHQSJkyQfhu2TEMUc=;
        b=HrH+EniRYp8To4+y72RNBdob7kIHh1WIqEa8GVa2YlifYPF+rs+W9oU/t/T694UgDI
         E1LQf6rWtg5V2NVWAv7HonwEn8jdMWAljddpkqYpw0pmSzeUOmzKBHyVUPk/ktZRGvHe
         MMJ4hB8gSD3U/yNNAdH/lPNFb5XyMQrehJO8X0KCUV4PLE05Kcn2ehi/jguA9Lg3IBBH
         Aw0Qr00mBz9cWVvfMVFi79OTfG1WN0QbEV5L1G8q14g14tWJOdD5h34PbC+ojkISH73k
         mV1X6/bSafBBwyJc7Dg3pbenEcwxO+E+35Hw5O4nXhrIFnw8o5EjGCJg9t6h2979F4x8
         vVeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453234; x=1799058034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ieSdwSjUNSHsWdW1Yy68bf6BSKHQSJkyQfhu2TEMUc=;
        b=eVn2C+lME72CvPjPveHgFvNCpL9xXJuzCstf4H3RdemiAqTmfgXV2K2eLZ2+dwMA+0
         Db/HBKo0x+QfwMp23KpBpdVru9r8DAjbVgxk+XIMAbvM0ax0WMItcmX8HMI5yCMjnuHN
         MLAcsSoZR6Kz1qhLDe+9J3LbpOxlaIfgcqfz6nBpqiscZDZhftSuf949Nj01mkoNsskO
         fAswfyNjt9PhtOzrCsYyEe/QN7jQKLS9bzrRdsZnzSRIBYP+moAPQqdRCBa5riXEfUBx
         g024FqtzvfRVFx2jaYNxxrxlHlDK2xmLMt+40t8UeTnETWj63zA3UmNpitE7sAv4cLy1
         LX0g==
X-Forwarded-Encrypted: i=1; AL+hErGFP05K0GaEDasAamRypGemtSjcfpxzBzJWcINI/kPgvae3VjCKgirQS54jvx9ZpAYVraCUZyXDq9du@vger.kernel.org
X-Gm-Message-State: AB4q+uFC5jHU/bAcBabCdOWFlCDQMiHxExL3ORjagIi9V2u/tttCTEnR
	lmCbK2mbz2c18MwC9JLsypa3NYGDKsDKRxxghSd4mipryHqeZ9MF9EtDM+BKcuzviLQ=
X-Gm-Gg: AZFdTZd+2tl8LV4f15iAGY8uDaRDwm131DGCeh/IRmqS+7ZQ1vAhB7LgT2KNJkSbFoY
	JnUHtArvkrAMdmHXcgOpgQ1x7/c5eTNX5zamc2/G0ApP//Vg04xJyI1TX1g1J3ddobgIvX5JKUf
	oKZbzu8RvpQ5ke5GYnydtgLubTdSJD0jZFXGZT3A2HOn0J61YiHkgR4JYqj3rARFr9o/PpfuJKM
	2cYN7GombM+dUhAJk2HgDU2OGi4jHTTkXbbaTcLwDlUmjH7L0JWsoC7oqaLEYnVgW5lx4AlM6e9
	TAOHcHGj+PXzGlaJenXswlkZnylirJJb04LJV8GwWI/XhEXfohFEbYLBNKL33Mf66TsE4y0rFww
	rUBDGDEOxmJp7OM9x0pFrZ6R+gIOUIufnTz/FDLWHnZvPk/GPx7WqxLr2tEc1dHVjr/YE3RK2lW
	2RAEdHmNGzbx27bD/ybAvpU9FJtU3eDdu4ckvwoQuLHF+4ia2x22KBXceDg7N/R2hQ+tgNFEif4
	0yVjevp5wZ5mHTzlkNGeOeYiOFku10QtDaLaqAt4o4Y5BztNEP9KRxW7kIR0bA2V6eDYbilyIy1
	sRIBnOfwpHp6+8MIvRiLdJtFCjn3h4taN+4qoFiT16z8/Hc1oeYCFuvLzVTj
X-Received: by 2002:a05:600c:e41a:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bdcf85bdcdmr247831105e9.1.1798453234552;
        Mon, 28 Dec 2026 02:20:34 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:34 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:45 +0100
Subject: [PATCH 8/9] dt-bindings: pinctrl: qcom,pmic-mpp: Add
 drive-strength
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
Message-Id: <20261228-spmi-mpp-fixes-v1-8-6892b3a73c69@linaro.org>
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

Both the SPMI and SSBI MPP drivers use "drive-strength" to set the current
limit of the "sink" function, but the binding rejects the property.

Add it with supported hardware values: 5 mA to 40 mA in steps of 5 mA.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml
index daf4c1c03712..c9fad3459557 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml
@@ -112,6 +112,9 @@ $defs:
       bias-disable: true
       bias-pull-up: true
       bias-high-impedance: true
+      drive-strength:
+        description: Current limit in mA of the "sink" function
+        enum: [5, 10, 15, 20, 25, 30, 35, 40]
       input-enable: true
       output-high: true
       output-low: true

-- 
2.56.1

