Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916591;
	b=IbblkUPNl2GLUbfTBta6H5uAvSQ91zupjX5n5e8NMqhQoHslV9nuVgTr2MNGhJIrymWA
	 TQN+bjhPPAZRCfqytF2X+D4cfa7FJcE5Zxf+h30FtuRDbvSlVi2HaXPshV593Z+qfaCs5
	 Rty68/ZgGN+U0u4kVdz+O47g1gr2INqchdZFeYkOcgCZ4fRp2qYnCP8AHIUQgEll0tGeS
	 gaQm/YbKAUM326xnVpOVUyB4K5AxpjANNwgSchkokIN3oDsUngBPd/r0hz8fd1j79QDK2
	 2bMMygpPiF1vDyx1spxydyWNswSl+6BPhArowfFNJGsvdN8ux1A3r99mRdUBhR1Fr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
	b=SnUn90x9ugLFDj2WwKxnvFIET8zFK9k2Z/nhjC4DPY0gGVeFxeU+MLiYljYMmZyBhyut
	 HnVPZzJr+Y8plWvIoKEDkGeMuCeUVhJqY8AV1a/U0iX4gCwww7QKpzH5uCZtIxgByft5g
	 IAnI/vb4y/J45EcvXAT2sg2u5ONKvtBpti0+GmOTlERreKsYVbvTWj21X/4Uzsb+eU2Pd
	 Xhn44ulJmvUEkuutfzNTQ9scux+634xU8VXipU/ssNZxZ7tURmxPuxdp6EnKnCL5pM38c
	 TSBzPcaHNYUl9uY1hE2/GwmfHgvTmBmUZSlOwu654blmibKKn3ZxktLcElI31mxxsFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okqG5s5V;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2117606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 15:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2117606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okqG5s5V
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso6762685e9.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 07:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916589; x=1797521389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=okqG5s5V9oI1P476TQxZp2yLvWKHagtoeHa+eqYvl8RKIwbgKa8zzfp+OZNnS4Ag5A
         W8U91/QHJKBpkBZHfBszlRRvsl4RljvgYZlU9qcyS/Nlhs4gbbUhoCOVqcsOLtpvvsaL
         sbkVGU+yT3Ba2d+dmxsPQ2p5k/XhJlI/TAo1w6dUFyFxvWuq9lyBBmah8oc1lYK07uK/
         EZKsf/eifT9mPyxFEVEKPzLRcOE7L72v3mf3wRyVNsme5SxoGb0A4BglEktYKH/rWyGS
         Fkjq/1hFxs17cM7URzu+smHGF9aJFK4C2mfEbAkzKkqxC9Y6VzGvKNK8oEvwfoiHatRB
         Rrug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916589; x=1797521389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=QIqJC4mohRBrXnMi4hj39xAE65UgzHiXsSlicT9t2tzYyvrZc0V8WlhpBEffA5Oap/
         fkAMVOQJbWklLCkOpnqyjVYztG9gmBz5T9I0tCc2w2Dh6yZ5wS2IlkmnCxbIeSjpBVXG
         E8jFO+3OLD5NDh2VUqurU87EUn0FxZPq/rhZqFqiU5sTpjrfjmTCYtrdwtfNPBiJSTN4
         E8sJl5eA2vjmV7VKuUaXZUKjuCeHVr51VWyHguWCeHCTVnzu2rwj5k/w35r70w0ixoV3
         Pg6XgtZbd3jntM+tXgJxWUSfAcSyr3sXLMxC8KP+tNXWebPBaAFQhwYCdLVZjChX0Phg
         vAxA==
X-Forwarded-Encrypted: i=1; AL+hErHOG88TWm/Ye6t06wGsw87tJB0Z2A9wTgZt8WyubfmRLI3btSN/uOj9jsCRYyP96JickBnMLQBUEmGn@vger.kernel.org
X-Gm-Message-State: APuU4Z8z7Q1ou506sddmH9dpLRjmAGUPhUBIefSlUsGxrsAKxS/XhYSc
	2O+IB7U4OCLZL7OYsEc0j2xAdtlW3U7ZXr3X0Grn73qYL+mq4uXcAgv+
X-Gm-Gg: AZFdTZcIWy0Fbu5/TnLZO7L3eAgordj+IO35A69v8uMgxSD0wAW86UBvNMKorLf+1Nv
	9xyA+Lbok/GsXYOFfiS7YUmlFwpLWHzZKKlL0zwEFfiGlolpSEhiOTxvHBVVKuenpSlfvHN3CWz
	+nvyupQtdF+MTvBzQ1M9uV//5PEghCoGVFt7BUNsV9rVvp3uflcJFg7EfUy5VC8ynFSYefCBE6B
	LpQLDPugBVvI1E7yttrwLRnedtBhjR2ZhsS7/swztW26Dtlwgq5nqCCk+w4UUQeOf5fbo/mWBzO
	nbdxpgODWezCNIGVCUpXwRUK/eT0AO2eZN7ho5h6trPP0zurMFUsa7eQf7/cSJZJQoNEdougW2n
	KwbFjOcORubrHrW3EBv+ChIfiJuckk0ijj3l57Wx0mdBegDk/XE4sk01zvXRVCqKWyam9E1um9f
	mOCtgLumx+gltf1Ie9hg3XQ3fw67HL1rVM7AkG5cR9/QhCchWWSOXyJizYeXlSatHFD3BW4YXk6
	sxFHJDAtffdgDNMrCW4u79MzWzzSb2s1rPNoXmLmc1zHKiWRKqJYqVREyafKpPi70Gkq75brEK7
	rZBtgX4xO8idVOpDPAJcUZPHaAnYkwMfOyKRu6yvCMZxtS5jE2JzUg==
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc0ecc486amr120985325e9.3.1796916589417;
        Thu, 10 Dec 2026 07:29:49 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:48 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 15:29:25 +0000
Message-ID: <20261210152926.355111-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index 40fd54af871f..651c11de1447 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -38,7 +38,7 @@ properties:
 
   interrupts:
     minItems: 1
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -65,7 +65,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 1
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -135,8 +135,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
         input-debounce:
           minItems: 2
 
-- 
2.53.1

