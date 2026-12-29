Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575995;
	b=E6JoZvtny78Ga1p+s6YCOBsqYdAUcYTLtC7H+4KhoS+Pu24s2LRE3WBeT1awgJx2iqb6
	 0l5Y7bCLSTfWMJYDzq+ZWv0MEDRWNIJSi3eNAuJa+wW/AYtuWj/suBfb64n2H2lXMxClk
	 15njXmukcGvFZCa4FTA1UsVcwarXRLRf1M0vRbxTTdkD6ds9AF/jrY05dGcfn43js1TPZ
	 0Sh2h1mx9/Bu0AytUd+OlWHE9vQqFJuKsoe3/4nSj0YkJJxmQXPxmIdohGsvJbMauf1hM
	 brhZCip2tejTwdeyKRa6U96Soc7AvfJ4o+dcJtkRYulVvCB84ztygR9g4buBJVnMyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
	b=LR34h2y8Z3fFkGhkELPk1eVWTe0hjRdJtQ6rgKSzl6NQZhpsCKcyuzpscQCxlJS18Yv9
	 DdSzepAcmkoCZAeJqfKkoG61hL0NX0xfN195vNibUIQG850HE3kazd+BFxVh9IhnNAkPl
	 UFlMy2hl2Vqxi2wvgwEUF/VoKhTKIXmNc2K0jlaj5jbjxzoPzhIGL2amVIlZ5PQeFnkYP
	 c0DP51Go8cqEs0/x4oEbcjB63H6dM05J2oUab0MW1YEoptdwRHL2sOYR1XcK+0dPCgwwR
	 8dAfxBcIciJW6+aMvGZQaNlChOBvURUOyieLZ7ScFsH9VzKWmr7q5buKhmDTTwQNw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1BA606A6A9
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1BA606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92446832f5cso54906996d6.3
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 12:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575994; x=1799180794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=MdaubSzLNeBKbD2tOC2t4EfjvKacbXmCsnBpfIxOKAUg5k4uizJlii/WKi7KNwQN01
         Zq1FfqkLOc34LJ3/eYofDL4WRc0lxBqhi1PRMVYsm2UG0q3lTBHz2ECkWEfevpJ9Q9Jt
         Hvbw7Ckw2ysJT8qWd/UoOu4DUMb3rfUlFX6EeLJaelPeumFLnndRwOftNBV7wtIXs/OZ
         entCAmyrdaK3dPPsCnNYx8tmuxFMEXz5Xi2kAR+xT4vx/55337VnUbzH9Z8V5dlmOZCd
         JXc0S5xGecVGOiLM32t7cyirbh6sjX/2Dq+N+p1zgTBVuseU+5XyxStPWO3vftio2iwg
         NYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575994; x=1799180794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=yHkYjCVyYMCtz3wzm5BZt4qyuMF/O68o/tJrruJGvoQwimCIAkDtOZOZlzEDAQLEry
         BKd4sepsrRTNj3eHKbIdfoCSI5lkheVnI5CK5j47t4LPtP7mjCA9bB3sF2upb9Swlv4I
         kX4dhGJCuKxokV3IgZ0STIubQ/Onaqa9dEBle+/17Eb++P5OTYpM83pyjmrNb80dhsNi
         0gRIq4lonGI1Iw+XNLS7NdjJP3v2qX0cn6RqG+V26Qi3oayWm41oPOTw8wWEQfz25E63
         dhv4JDPOtafP8HdKCTDF5zEF4qtxjfkMh6EXk0xJwoZmVJ/4vnstTxgJ0QghjPNURhHE
         piOQ==
X-Forwarded-Encrypted: i=1; AL+hErGx2oOKt6jw77R5wbXetqydWdIpb+Q27lMlyxG1X2tJi6CuAtRt0eRi0I67bkSdgnbKd+M07Gr72f0R@vger.kernel.org
X-Gm-Message-State: AB4q+uEhUgm9a8c9//sxsZv96L0shMgYceqOaLGKUuKApq25zle1HbK5
	iYF/DwdZNiwECEbK+9vs2ausqK2ZBUYBI4meq2GdROQGOIIUHCmXb+Dh
X-Gm-Gg: AZFdTZeClg2EBGDkUvtdg1f5dSQAQiGkLatqNzN7THXEcUNzfqbXddGFCAOV5Esjy1h
	bUsBc60oOpdGEXkaEI5wkGZGzEQpKFPEK5ONHgOKaNL3AjVnC/t8QGEWxmto4zajR/4s4sEEshP
	IdFck6WOWYsdJEGNkuhfjcUhdPbdX2qWGE6twEqNf4mByDkFx+H8QlZVWT+fUv4SABHhZchEo7E
	WuSlwOXHFx3D195n5j13QTW0HqljIEhJMF7hwkZ28qNVSfbqIyRf5KwMXgvTmhKb7HlBKhEQvHS
	cSu8ZW/sAJ6jkarxaWqLGezRAeZsSsnC6d/HTkbwmq3LqcxOhYH4jniLWwUM8okZj4CApyJAB0i
	rZ00IKwvnTAebkuMF+LZVNcb5QaqGGrv5pmJHIqlCSUudNSNf0Ra/2WnxAIKreW1MtqW/kYN2GA
	uVbmT0NRaJNk4qp/AZnueIFQAOCju9roi1xEzAlJ5/PWe6+8An/ZjAkVMOuQvJ0INyg9u/zt+ud
	0Q8rIZuIpQ1ztkNNTVVaIuP/eJ+LOFCQNDAYGqDVYs5nP4bIz6fz+i2PlTrnVKzTzc2RtH4G+Ai
	E5YcgR82Dx+SqF879mMmMPL0eskpT/GvV7NoxdUJFHaQkmKoF7rKbpBs4Ef3tU3/s7FrfZ7aQDy
	IceazxErn2H6T16V3jT8KSkzP96mjvYZoRpk63OLGnSJdA8WyYkszwfTUjN9C
X-Received: by 2002:a05:6214:cc5:b0:926:9247:afc5 with SMTP id 6a1803df08f44-9269247cbf3mr54606706d6.47.1798575993729;
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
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
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
Date: Tue, 29 Dec 2026 15:26:23 -0500
Message-ID: <20261229202627.735341-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

Like on gs101, more than one pin controller of Google Tensor G3 (GS301) has
external wakeup interrupts. Unlike on gs101, only two of the wakeup mask
registers can be written, so add a dedicated compatible for it.

The wakeup interrupts of Google Tensor G4 (GS401) have the same numbers, so
add "google,gs401-wakeup-eint" with "google,gs301-wakeup-eint" as the
fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..9b2b52ac717d 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,gs301-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,gs401-wakeup-eint
+          - const: google,gs301-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0

