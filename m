Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731023;
	b=pDhDfoUhR3pq3b2sC3eZ2aRtA4GKx7S0pIKbLSm/PgtJxC5a5XllGVAeqCA9p+sfGATw
	 VlO+rMpC+b0dRz7tAd+0qxoXNlNPgbdzA08OkuJOskCihfLREiUCd8JknwLH0fFUTv2Jk
	 Qy3oVvtCYwBkPEPYYpUU/d/XtG/fU7VgZQ887piShz39B3FuaTEf4HvRgtqDbhaH/wP/o
	 hgAQFO8X1V4A59xCdK5R8WTP9hYBkbe5jQQCfMbe2Q0jUKWH9rNsitthi5PuBtwpT5LUx
	 qpXNevJJoCdfKgLZmE6HAeuYx+E/UQFoS08C4okbVvtOCyA6zOadlosVbyw1kLIiM1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OATHcSrJHWiyGTBQ9bGt1iUD3vD3PbnYUYWhSTG+bjE=;
	b=bBfsFEJknh4HsGOYf0G6RBc+uXm6S2wFWxsE8GPQt+q2xTPbDJGHlUbMqt5S4Gf7VXgg
	 JSt7myMskBU3YRXmRlgKxZKJlqu+rP8dssO1Q5Qs0r/bsDvWD7jBmFpFQAafECXpW7pls
	 t4UMHhlMbAFsy+4Mq1yy+h+OmcDNCc/EhafKyd0mvquatM1EDtHlMqlaZLnH2Ib4wUDG/
	 i0KXt6j78foffl4qBwoc3t4gUIthbZjRdYsTNWJghryPQ3G5+BAcRcZUEYGunp3YZA2jF
	 C67dRfvSQwlZfSrxURpD6erg8eTWnFBVFcAr8L78M8CglWpWa/qM0KT8S+evPrH5Zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OH4zl0ap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD82606A31D;
	Tue,  8 Dec 2026 11:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OH4zl0ap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637571F0092B;
	Tue,  8 Dec 2026 11:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731023;
	bh=OATHcSrJHWiyGTBQ9bGt1iUD3vD3PbnYUYWhSTG+bjE=;
	h=From:To:Cc:Subject:Date;
	b=OH4zl0apA5+M2zqmYub5y5gLOPVzfadZkbnN9cWMjroByBOKbgJLyU8RLa8mVdZMu
	 N8+Td0/K+n24WuhwFr7YyVGiIo0ddVxMe2ViQ/k/OLc1BRxu2lYH7KxaaRALPuA6mB
	 +f5fAbw2oLzKC1IA7u1AD6ugue/q9Uxf56L7uwKY7EXLdzW9Vwu36nFNvKPBHNw325
	 shryvo7jHUpkz+svPfD0l2QP0Sd2fhn+PaJ9Tq9PgZassqvkmRjluQRS/vOnE6Zx7d
	 XRiHzOwpJ0UfYsNIFvHAqBwOb3hbhZh9aFZdBeh6vlFBjW692Ki+rW0rI9WU9kkaHO
	 WK3IitvVr+9ZQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required
Date: Tue,  8 Dec 2026 12:56:58 +0100
Message-ID: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

R-Car GPIO controllers are usable before pin control support is added,
iff the pins used are still configured for GPIO operation, which is the
power-on default for many pins.  However, without a pin control node to
refer to, the "gpio-ranges" property cannot be added, causing "make
dtbs_check" warnings like:

    arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property

Fix this by making "gpio-ranges" optional.

See also commit 8d447982585eacdd ("gpio: rcar: Convert to
gpiochip_generic_{request,free}()").

Reported-by: Rob Herring <robh@kernel.org>
Closes: https://lore.kernel.org/20261207180339.GA1439594-robh@kernel.org
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 Documentation/devicetree/bindings/gpio/renesas,rcar-gpio.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpio/renesas,rcar-gpio.yaml b/Documentation/devicetree/bindings/gpio/renesas,rcar-gpio.yaml
index 95f5175c7a9da097..a0d1fa66fee8aa9a 100644
--- a/Documentation/devicetree/bindings/gpio/renesas,rcar-gpio.yaml
+++ b/Documentation/devicetree/bindings/gpio/renesas,rcar-gpio.yaml
@@ -118,7 +118,6 @@ required:
   - interrupts
   - gpio-controller
   - '#gpio-cells'
-  - gpio-ranges
   - interrupt-controller
   - '#interrupt-cells'
 
-- 
2.43.0

