Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927213;
	b=0y4VtgeuXHVazKT02oWDgk/O2argMnqw/TWt7NyvPgujTmWSlrcCpZgWJy1iGaQ1P8S3
	 QAEIvGbzRIa3j81xzFt8pASnirmXH6B/sh1JgS3WMQ/hijvlzvdrfJ5NPm4CQ6VfFqgzm
	 zI6C+1AfAVwYJ5VTpFznIH+K78LfYcM/DdjZeHowTasKh9tcAUj2VrGAeof/4z2kIRSR7
	 tDvxfOyOm/wIcl0xxQ9PkutBXc1zk7L4qiU54no6kddIQUqotbHGRITTsNO7b/+2+QU/V
	 wHCaQj8ob8ZyqBQcijuZ6K7q1Lb92tJC6VsoSgWqT9GPKwlGa2bBYuub/EQ11xsqLPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
	b=bkyt/Sx1CkLjSFUglZsYn1VQwdAPTP3aKGCsquE2Tvbybii1uofbnXzVouEsZWThbGor
	 2/AtiH8I+5gy6RpSbi8j+GX3IPnkJb7OkU/1+0rDQviMdfxE0ZiWQpFLVYueEBqRjQs85
	 n3ZxStPfjFbH61cq7xaTiYFW7UhCB3d87QntRUZ7GtsgXs8NEtL+c6ltI/LkZ4vV3Iogn
	 wEC+6N7ls0nqn1Y5OlkuhOo/wQrti6xAzZ5yg3MiwRywY0sGl3myIWjUTbuokzDzn5RBp
	 QPETEClVHdFiD0ro2A0NrCV/+BkHSwYpDO2bQpIq4yy5UX+3Cvex848iYu3Czkwb6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6g4v7+B;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5837D606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 18:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5837D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6g4v7+B
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso915369f8f.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 10:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927212; x=1797532012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=p6g4v7+Bp6s/Z8oyQ1VaSGcd1F1oBbzHTtSDMiEuSzpIglsXQvZcGid9JZUYNFoOzF
         l+ycXSwfLaUdW3M6XAwtk3q/Vq0v27iJjl7Nt9KciPaIsWlZIbBZ/OOEpUT263jqwgHX
         2rvQ44KEgDoFkhrBWvi9DziYbAqsIO+OKuWKTbGpmafWSCK2zXeTJkHnoCLDBcBkhH0l
         GBVETEOTXuXf7cGKNBwLvJ/25omRqsffME55mBOcpiPirPffKvi3eGpco6u48IOrIsxy
         Xu3deFocKfUiKf9Ky51v5QyRDSUJDnM7kcEOCpPVKrp6+Us0uYy23s/i/3AMlKkTl1c1
         6wKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927212; x=1797532012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=TH9AaY2frJwzhJ/WUl4zOqtNTdWYC9ZllRgF/Nh0/00vq+Xz2VOwRU4du3saC5U2X7
         Flhz24NFtGBlrMTlqtBUm7irklVvbTm+mSIuz8HlzETGji9KdS0qvGp9R4Ehq2i4AEKN
         1xbf3FC94TNoEIQaLzrOAp6+D3gkLDf6HuFnLkhaIFAElLMc3ekgkGZSYcyodgieFzyP
         atak2znytBqwG51hI5Yt0tksYE407JPxx71XX+TQpoY0QLePiT+JXrE4zz+HtTJWa8Xj
         yKuXc5RBdI7qs8tPZIRV70AO+313RNJcTTf8yQRSIDGYljHREpojPVzfpYxIeJtPcROY
         2tPA==
X-Forwarded-Encrypted: i=1; AL+hErGPM+yXG/QZ45NK0RENr7qOhbIDQ+Gyeg4nLLHJYGBDdAZvojSfRsuf1lYAvDtvygGgYne7ITCCXowe@vger.kernel.org
X-Gm-Message-State: AB4q+uFl1oSx5POEODU8ffHSsK5ow6ryCT6yChIVG4jj8lMDxCIniv42
	8yuMJB51fjPtBIfbuKTta6u2yAU/hyzFPKRP5ibUjL+WcSPhYyiWOsab
X-Gm-Gg: AZFdTZcPkU4cRv+TzW25PoxAG7rnNdQgByMu1BD9Tc5oAmqVn7eFoEaEAcqKvAJakFY
	d0Jt6J88AHdiK2iwVZjni2/4QkLl+udWv68a8V433i4Ug2sLTzYqX1IGgaLym/g/X/cqj7B8H/G
	DkabcLzzHE3gka2Hu2pz+OeFQGUgXoesbDqsjOCuBzfh2p4/KrQzu/yrf7qq42aH8QpqLt1n/r8
	k+2i+C4gKmVgP4vrDN6bQYEeCIuJ/ZjW1QAWyTHPkm/2APUizYlP0OHe2LSREaTzLHF9552KuqO
	vGu0cScLeBE6/zafwUo/Xny0cSWVHzbDkIWNjd40DqcWu3944fnsTFf09cmbW7VsT23ktzpuPHZ
	DhwT69TDimfiMoIlk9ufFyaigAuoEG7btKxNbwb8dtaTxCEs/EXXB+B5Mxm8PnESYxuWD5BRqpH
	8+SIoHnkEsalfMml4u5ip+XQVKorc8FrqQnF7lRqSopHFSbUd//FENUKNuxX7rdAFAXiYGr3qgX
	NSEkFLZWEmk/Uffch0O6vAo5YZKmB1YlZUi0lJxEAQ3wqgJC81COsyMMk6l295Eik5jpcRo8Ytu
	+rAjVhVXh4c0G7nNenkHLU6R1skOYKgFRNY4VIU2RGHrP6ICbE2hs7k=
X-Received: by 2002:a05:6000:440c:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e1b7328de2mr5262090f8f.1.1796927210310;
        Thu, 10 Dec 2026 10:26:50 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:48 -0800 (PST)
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
Subject: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 18:26:18 +0000
Message-ID: <20261210182619.377618-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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
2.53.1

