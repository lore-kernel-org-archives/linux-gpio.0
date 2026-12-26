Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304335;
	b=jyJ+haOHw5H33LkVa/kQTuBTEtigivmCMOPXxFlKIj85ed//jmHEcLJq4lDFPCj1uOz/
	 HdrCSSn+pFvEaRQOM4tZtOV3jfKubeouqH8CreTf6ucM9lnJxr6qNQWd5SgcJvtMNXLlC
	 y2ZQLZSdu1Y6nGKL56hEOenE8E3OaX/Wo5UdcI2ldbHyTj60tgfIrymoRu/pXDNnOsp0S
	 2lSUOogOaaW4tKlwfbexNFKed5YgYiIKXTLOao6HwkKKo0U1jdq0AyEYzBWytxeSjaE+O
	 YghYaEdQux4sZKtnLdXKfGSA7cCMTlfbKHqX7W+5mdW7+nlpg9azUhaG+ZDDAJ/AsUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
	b=DRf5vyf7hQkem4NUnI1aiOL+yf1eVhuUG/ryHNEgEqk0rYvFwFJv1tOx9MFJlrnOMeO4
	 2AnFeTOfAfEgR4Qt5tAaOUyUL6aTcpBcSTwdhLNiaRiTWF8J3DD2XJbOw106UoWtb/Xvc
	 HxYzrxLUuBAINyMzALaAMn2APPqr/HoXaaB7JR0joBtQZPj8Co616+oYLwQc8RetR0fjT
	 hGNYW2Lp/w0qOScdWF5IFKaW5XuS6EQReqDG3xSTdE8lGE0ufJRai2ZZSldvs597WMhMO
	 4mthZ34go3y2yDD2O5Lcrkd1RDWstIOiR4CcWMTzvaDgFqIRLDPJoKX3aFQJpphnqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142CD606A336
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 16:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 142CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-560a49573dfso19989621cf.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 08:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304334; x=1798909134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=fuYqBFVklsyrw/axyd4f/LFnKsJ15A5DgUZOLy61Df8z0Me99mUyMeYPbPwcAVWLVc
         ypwCvTum+w3KQmo7xuFGodJeplcIINgfWGMVNqhs95Tag461DsiRFJDMCRHS6p1y95HA
         sWj79dk3Akif5Yi63zUV2fQfK/6/e2LuxW+H8ANZvUX9enrSL7eALojFG7MnqFMKLVr6
         8RU7/5yaXAA4wRs0OaB9EoyvwP58v8NiKpbfhtrIMw6+1vuzjAsavS9ZTz/vheDD1UEJ
         aUhFd4jJN60Wh5Fkh49HxwRheuZE3BlwDGLVJwx90PDBqMm035EaAxceMJZMdWSQs6Nw
         kxzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304334; x=1798909134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=PWbvPAuf6EOQg1CMpabX5/RTjsy9jH7KEyj2cDxXnOXexSgz9hsRrA2pxJ1yjVuG5H
         8EH94HkNXKdMb9T9X+yiNsT0/qGEkpBAksWp8sv1tXuGNm7QU6qN03afhP1cJJXWyIQc
         59hs3dyyVy3NyFN0YjoU2DtYPn0l2tRgTeOgQv+DxTdb7IqjEKBuzZFihqi+vDSlFBrK
         GA6u4CWhvepx4X5x/8Bc2ttMWoPlXto2UbhBabkDuf8KLK5kM0M7tHft+qB6NWSGCy8T
         IWKVY+fDIoiD/lrh4MwaUpASnzYQXHg7TH6D9GT2Le2B3GkSN5yM/hUv17JLYlPrmCyz
         V1bg==
X-Forwarded-Encrypted: i=1; AL+hErH3+0ZIeILAv1+wTjz1X2RuDLaynierB+zP6W/PNadEa4W/toBjPXJSumAtdlV0MBhBgVCtSO8SnuTp@vger.kernel.org
X-Gm-Message-State: AB4q+uGzjYIQ6VHLTyEj20hobSwDZelqwT8DOYljKozf2J1dg6Tr3+AF
	rsPvJADlFaqsSPNi51fABeFerLHDxHvaB1E8X4e+Gcc1JuI6AlHVcc2p
X-Gm-Gg: AZFdTZdPnWFFjrkNdAwyF96pUYVmlwmVwMqrlsUXnzp00rJCy/pitf0kFU62oYRAlTz
	eDoo411wBrrh3XAEYYNv7dW1fUJt5Hj5HD4clPb/Nhq2HBxpe3DDNSq1xQ6c8k/ZL0k813b5Z1/
	BwJNgksAACXTwTp4rglAMLuqR/nqd4xpswzu/F6GZzKyHZJjTo9KG9zMF3puN7UfF0DV5FjhiKe
	Wlk1HMif3q192wWAjZfijNPLRgienUNC2nAtSs+3xd41wv2T14UBiZ7Xha0jNCr3rbo6QnhnSQk
	gnIwP7f3nwgclURfqDAF/WnBDFzkSkJ75dNXLcVjSTSHGXFVE+iyZYEPnGrWlsvadhowj2H/TFZ
	06GeA6xbK9Q4tBBH90N1zpt2pmuCP9RpirdeKbZ88LhP6iNXIEXQ0lk0S4dC8bOxSdfqW7ON28c
	y8dm5qJv32N1FdFdUciLsLqHqhh93Rich3wL0kO9Ps8by8Xa1jKQBoYrPdSLqfUJuyXCc76GmZL
	oe1CRSsCQ4hGCPLNzoXjOmd3RgvacMvgq7Qx1kIYhsca3We5Wckh+nvi6plcfj7DwBjQzZDrEVf
	kohE+Bz6uH6CXX6AE3gZcbK3OBu79M+P2J8+mNC9pM5zdJE3GM0Aw4vHXX4sC2h7ppItzFy+Eg3
	jsJPaJ7dXVPicXuHA6+IoW+XdgtQP3dUzsaXsexv4CzPqLAVZSbb4qzD1SVnwa0dtJNHYHMRdrf
	LveqWhfcZhbKUYbtUtHeXQKh5FD2t0qViNhXK/LkxY4NR5RwI1DdfuJg==
X-Received: by 2002:a05:622a:492:b0:560:2144:8d6d with SMTP id d75a77b69052e-5608f4a2cd0mr207196811cf.75.1798304334182;
        Sat, 26 Dec 2026 08:58:54 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:53 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
Date: Sat, 26 Dec 2026 11:58:38 -0500
Message-ID: <20261226165841.95848-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Like on gs101, more than one pin controller of zumapro has external wakeup
interrupts. Unlike on gs101, only two of the wakeup mask registers can be
written, so add a dedicated compatible for it.

The wakeup interrupts of zuma have the same numbers, so add a compatible
for it that falls back to the one of zumapro.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..008981a4ce77 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,zumapro-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,zuma-wakeup-eint
+          - const: google,zumapro-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0

