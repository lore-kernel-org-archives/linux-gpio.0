Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265966;
	b=qqBi2iLVMWjyVXmR4RzYUKJfelnJGy+OZMTXfnZcGIZojoq4GkpKfFXH9jcUtDQE5Wsk
	 kH5V82au3lJkDjLrQHrskQBY7eocguuVVJA9GSs3kyxFpFz+qtU1r9V6fqoTx/4DQxs4W
	 XR0BvESwflcTLSvSKWrJ1fQ3TxeDGWnw9vkvjks0VSvD9VxITl3OyXkTIt/gc1O348uYS
	 dcKfVmGYbQFVmh0tPNW8l4DfinqdCVLqse3YclQ5fgSvWJQhINUWFbD/FI7Km4WQmgHz8
	 jFpWthtoJEgsJPglaH9vwqgOqvMRLRqsholdYMrIsMk2rYo9MaZukgdoMx4NeUKKK/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
	b=z9IadKaLqDMKZC8TtOcXk9KfbVE1L9pLPj7XQ4DXFtA5OqaiHPdHMd37gQxbLKy22eyt
	 1VSIgdkIkXddluyzFARe/xhD3D1FPRJqhp3ngVwf0GNixB5t48+ZaSY1vN8PEdTrN9ohx
	 9Dz4VVvLH6nHoS+7cSJDoLbANimvRuaCpxhsP54zVCF/nNoJTunSfZztpOmLTpWpgzkHC
	 SPmpINRjkBFn2KTPpuQFbpv0r2KEgh/ICPXuNgVXGVe5THnGzgVG6dPLHf/HXxNswnAto
	 X5Y2Moy28eWnmeQWGG3/n7bLR3hXSDlnYy4GykKHDsch/GSqBOdOu2hXsvSEWHZ1blw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rE2yGvhf;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492A1606A335
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 02:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492A1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rE2yGvhf
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so4448517eec.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 18:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265965; x=1796870765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=rE2yGvhfzsjpVcqs8tQdR7Sxnbt0g201SA86iDDLvdm4Uq+15+dDXQ5CAO0R+GfwNN
         rFID8Xls1pHJ/iqLJHU8BqS3RTAoZMXRA+no/DlKluMkStnYgz/FfV3nkBOqsRRcAegB
         IMP9Vwi+TTxXW3D/e4HP3D2z5s/bBYGmA8TNhCuKfrvwXU/QlaVp4YAJpGGlr8Mcfd0t
         /ZJOMmTtzyieSlTeXcBHThrwVs0zhNSwsyYb9dhx939VkjUmU5bp0T16qAU4Rghpht1Q
         jqWUSbKaS6J/X83ipby+dHN/kpW7IC2sfFomArGi43/7BFnishp5qI9HTOtE5RdG4eBy
         cWvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265965; x=1796870765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=tbn1JP2H7EVxu5Zy1ggFnVKFsiEJA0aR0+EPwG3HdIA1VIGhX8xO097lyTdS5i2LGH
         l0Q43nvc/RT2ZmiUtWRYQlk5PI7dOzMdHRzS6Wd/FMKsI/mOutH1TqtEzul2HLus2yxf
         dja3oELiMlscxJCZPI7ZeUz3bL5pVoKRP0ZUewjwfZ2xbdI6Jqw8BRABDKn3n81rzI/w
         2aF7iU22cIWpPmmRZ3nRS87/utyoQgZWivrk/Nut3/I4wM5qIByNWKqircj+fE7SQMEl
         HBwzNFSs+ILQWO3rkH1zkOqgFx1G6Q1dt9zmmy8FNrZdUW4e+LHBms1Kkul+flpY2BRg
         oQag==
X-Forwarded-Encrypted: i=1; AL+hErFAlJl/0wSBlwB22zlIV+PlUK2+aiU80A4szK68z7sendYBvkdAKmb5GlbJNvkIPBBwmulvjhfuBURU@vger.kernel.org
X-Gm-Message-State: APuU4Z/QCyNKAiQ4w9YAUDx+dybcyKnN6GzMCtFaGSLCnP+4ckZV49XB
	EV0W5D5DgggqQYBcL5m97/VUgfxHa7snaTac/97IZaTSA/LmQJMIDro8
X-Gm-Gg: AZFdTZfvdzbB8ta6Qh0LYhb4uNEeJicjBQD1Q66jHgoXki4gSpMuuxftEL+GvHjxJnY
	G24W8RHzwPaL5dCS4dwLxoiFRVrk7ArqY6FIyawpxYD/AdKa/BJ854dkndLOuPa8oVjPVJkHVuG
	eOfM4mmsH1zyz/h9ZwpSSKQlvbXS6afWkkF60ILGOS/NVJUFSUUpm32JvYqnUjJSKc6BZxyhf/K
	24QnsPT+I0K9dbnV2ZwGmHvQ8NdsKiQYmqAgco5LXUkINdUGa2yV0iFCeELkH/smu/iVMzRI/ju
	GNnrCsTYIM2jkc0xlZEb4W6HbzCv2QpkElJs161YxwDldJFP5NEvzNGhDTBBHbPxyB3GECma38R
	+llJCMnsYjIzfa2QaogUEaSb8ygFbShDArtZF15vPN4AAciRaaoIJWkAHYEsne0zC7+bNCaJ759
	+XLfZ2P/1ndFIQ7Ya427CCHrv9OCCJ9/665pF9Zk1hRGz7908Gf8+f9/jSgrIrD7m4qRMMy/2aY
	BA5vRQ3MFiJdgmSd/m+RpCK6iGpzcqbX0bQvjIz+FbNr7eTzIjog3E2Zy6jQAkVdqqeBOP8DTwC
	jvHm9k9rmZSbjrcNKlTUwQp+cOTc0q0YURYMV8js0C93lETJwpTbSzk=
X-Received: by 2002:a05:693c:80c2:b0:35d:4185:5395 with SMTP id 5a478bee46e88-3856eb492ccmr44750353eec.16.1796265965309;
        Wed, 02 Dec 2026 18:46:05 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:04 -0800 (PST)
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
Subject: [PATCH v4 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu,  3 Dec 2026 02:43:36 +0000
Message-ID: <20261203024338.13729-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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
index d7d0ba32ced4..c04b04acf6e4 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -36,7 +36,7 @@ properties:
 
   interrupts:
     minItems: 2
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -63,7 +63,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 2
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -133,8 +133,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
 
   - if:
       properties:
-- 
2.52.1

