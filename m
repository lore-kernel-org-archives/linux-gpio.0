Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797772612;
	b=HGcZjYXVfpNdFBMr1/0IOmmCK425saXFEM+64dEeIkBiifzuTInhERyb1WctBkQfTOh3
	 znLcJz62saMXDGsi+MlZB7u8XhQCdyXAxX/UeuGzzii9fPAPJQ6UDw9ZoiUJ8V2OfKdag
	 TFcyStGtmVtUnlT1V2TY9aTJ+M6Re7CmK7D1ChtXm3H3ve7RD8XVDp1lbA7oKQzswvyrb
	 KrhGqU95blSMNXjLSzsAAx0/aLNmF7oBfSaQOcUL5SXcQ6b35DIwc923ZPApaWyq8jIV3
	 hcE/BqoBO/S68GrmvZyoe4dm/50M61bAmXeuqeLaHNvVRv1+Dm5NrnTGFImmPc8YVAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772612;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NhcyNGl3Ozx3kSNPjvJpEB1UIzOyMDsX5S0TguBlBL8=;
	b=iGeFKlyBZjhM9+vxy9H8BaTZkacpvCUlpifJf/KzVxVwyj4S1Apdd8Dl6t8Gjg7+VH4Z
	 GNosAudWfquStOz6KOHfa0K7pXR7l5v2hWAvUtNWlJOaHHJ5W39LSGJoIKGl7eNN0N1Zr
	 ABlYXgBuFk5VQ88oHTdkbABQ18hckyJdrjDfB1dowG2etDk1Vu6ILcx2y7hnMsq/Mbdqk
	 2p57WSjt/QEv2mA3LyzFVZoGZwJcSV8gxD5du1nfdQ7PJ4zWpiAjRvvSzLfYWyC3livro
	 l0hC/T1yih0ggWX2pK9oMiGm4Rsh7yY2Qg/Z8TTEzbPMmRauWOGgqJ8voSF7/+x2B8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpib1ujH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF62606A333;
	Sun, 20 Dec 2026 13:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpib1ujH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772612;
	b=Epdi593Ktk5YMNeC0LlFbIZ3l0gY46hbRf2JoTHW9yclXKHA3ZbBOk8J2+IW9lT3JS/V
	 SkIx7hEMOLbtGCh/N1Ouh1M7gEIvrhLIkEgWIC90uBoJ4VPQmJH1ZtH8oS1kUMoxRhyA3
	 fTZPJwsiOOjPcBElAudmWJBr8zAcH5bRCg992hVfB87x1jVLg3PNfDxlGc3iBHhiQ9Ar8
	 LXkT1Tkt2y+dEI7w2XQ3uNSQt8q3HEZbtLB2S61TNrm/IwpACnNgBOar7i27hxzA95zmf
	 w16T7FEuM/0namQQHFHAXyxPSYS15Ql86KVvvJxX9HxUAl0Mj6H1qj5XK0IpBg99NLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NhcyNGl3Ozx3kSNPjvJpEB1UIzOyMDsX5S0TguBlBL8=;
	b=IOkHABx4WBspUIlNNuDYXjeUcL8LVjJ5vmHTSfHzJvLeaWCE4m6HikfjGfFIvfIorhC9
	 HqyYsnJ7Eqazcmq4vhsM9Pc6Wi2Us/0Jy2eKHRiLzBSaQA6SI+FOFvqKE8a2RdHGbLguE
	 if/5/W+0rcKvUuOzaFcDwZSlxHok2dgr8y1AjHNy5nvOqOS+P3DbLTL/tF/xDu5sS3Iap
	 HLFCC9xoQNCuAPE2K3FBjocQ9O63SJzC7sPTXr013v7FHpfKGofjbyqpgd3V+qum+J8kv
	 3WPP0cK8NC4VYBP8gHDbT4J4V5D2VNRci4gFf9pZvou9AZNV5JjVW9eB2BIJjV6H48g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B42961F000DA;
	Sun, 20 Dec 2026 13:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772612;
	bh=NhcyNGl3Ozx3kSNPjvJpEB1UIzOyMDsX5S0TguBlBL8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gpib1ujH1G0KbVwPQMUFXcVT0Q9ZFi5Mt2R4UhHoqj2sGkSW9bU7s1vk/Li3JY0+J
	 uSi6gIQ4p4qmb3erlaYwN1y9CUuwrFUxsXDIMiX2ojQndy7y4zToj/NGRiPG6WCxQx
	 3ZgjDclm/wnjt9x9/3qnyt0pX5vrG5aY08drvjmW5x2mck8GoJYalAOZPgcgOiT7ia
	 UGhG1cIfSw989SRUtftHu5OuTl6OtmmiaoZORe3VlPEhy67jHghgvZZ5AKt9RHOCGW
	 NzG3f2X4SCc2upFFS1AoHw+tGTRjU2yjI08e9lDM3JMjulHAVXD+tnh8Vv6VhpNEQr
	 je67/54Q0x/aA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 410CC55CBB;
	Sun, 20 Dec 2026 13:16:51 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:16:47 +0000
Subject: [PATCH 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals pin
 controller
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
Message-Id: <20261220-sc2-pinctrl-v1-1-f736299d0cbe@gmail.com>
References: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
In-Reply-To: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772608; l=3958;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=dZEsfCfQmK/nmF08Qob7CHgny1oBdhwDGRrU11yBL5k=;
 b=lMRWZ1pE7+bIXiF5XkCuuVe7bRZVX2Lkp8sERDX33Ax0WD2bO50RyBEzopupvOMd9cFCA/SuI
 vg0iZCUiu0tC8OB4kIFPv5XjfKFMqcCuKNYni+sFxXpB3ZJ7J7SSfzJ
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add the compatible and the GPIO line numbers of the peripherals pin
controller of the Amlogic SC2 (S905X4) SoC (87 lines).

Adapt the IDs from Amlogic's dual-licensed header, retaining
the copyright and using the GPLv2 and MIT alternatives.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/include/dt-bindings/gpio/meson-sc2-gpio.h
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/pinctrl/amlogic,meson-pinctrl-a1.yaml |   3 +-
 .../dt-bindings/gpio/amlogic,sc2-periphs-pinctrl.h | 105 +++++++++++++++++++++
 2 files changed, 107 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/amlogic,meson-pinctrl-a1.yaml b/Documentation/devicetree/bindings/pinctrl/amlogic,meson-pinctrl-a1.yaml
index d9e0b2c48e84..9c11c12bdc3c 100644
--- a/Documentation/devicetree/bindings/pinctrl/amlogic,meson-pinctrl-a1.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/amlogic,meson-pinctrl-a1.yaml
@@ -19,6 +19,7 @@ properties:
       - amlogic,t7-periphs-pinctrl
       - amlogic,meson-a1-periphs-pinctrl
       - amlogic,meson-s4-periphs-pinctrl
+      - amlogic,sc2-periphs-pinctrl
 
 required:
   - compatible
@@ -40,7 +41,7 @@ patternProperties:
 
       gpio-line-names:
         minItems: 62 # A1
-        maxItems: 82 # S4
+        maxItems: 87 # SC2
 
 unevaluatedProperties:
   type: object
diff --git a/include/dt-bindings/gpio/amlogic,sc2-periphs-pinctrl.h b/include/dt-bindings/gpio/amlogic,sc2-periphs-pinctrl.h
new file mode 100644
index 000000000000..2bee12fa14b2
--- /dev/null
+++ b/include/dt-bindings/gpio/amlogic,sc2-periphs-pinctrl.h
@@ -0,0 +1,105 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
+/*
+ * Copyright (c) 2019 Amlogic, Inc. All rights reserved.
+ */
+
+#ifndef _DT_BINDINGS_AMLOGIC_SC2_PERIPHS_PINCTRL_H
+#define _DT_BINDINGS_AMLOGIC_SC2_PERIPHS_PINCTRL_H
+
+#define	GPIOA_14	0
+#define	GPIOA_15	1
+
+#define	GPIOB_0		2
+#define	GPIOB_1		3
+#define	GPIOB_2		4
+#define	GPIOB_3		5
+#define	GPIOB_4		6
+#define	GPIOB_5		7
+#define	GPIOB_6		8
+#define	GPIOB_7		9
+#define	GPIOB_8		10
+#define	GPIOB_9		11
+#define	GPIOB_10	12
+#define	GPIOB_11	13
+#define	GPIOB_12	14
+#define	GPIOB_13	15
+#define	GPIOB_14	16
+#define	GPIOB_15	17
+
+#define	GPIOC_0		18
+#define	GPIOC_1		19
+#define	GPIOC_2		20
+#define	GPIOC_3		21
+#define	GPIOC_4		22
+#define	GPIOC_5		23
+#define	GPIOC_6		24
+#define	GPIOC_7		25
+
+#define	GPIOE_0		26
+#define	GPIOE_1		27
+#define	GPIOE_2		28
+
+#define	GPIOD_0		29
+#define	GPIOD_1		30
+#define	GPIOD_2		31
+#define	GPIOD_3		32
+#define	GPIOD_4		33
+#define	GPIOD_5		34
+#define	GPIOD_6		35
+#define	GPIOD_7		36
+#define	GPIOD_8		37
+#define	GPIOD_9		38
+#define	GPIOD_10	39
+#define	GPIOD_11	40
+
+#define	GPIOH_0		41
+#define	GPIOH_1		42
+#define	GPIOH_2		43
+#define	GPIOH_3		44
+#define	GPIOH_4		45
+#define	GPIOH_5		46
+#define	GPIOH_6		47
+#define	GPIOH_7		48
+#define	GPIOH_8		49
+
+#define	GPIOX_0		50
+#define	GPIOX_1		51
+#define	GPIOX_2		52
+#define	GPIOX_3		53
+#define	GPIOX_4		54
+#define	GPIOX_5		55
+#define	GPIOX_6		56
+#define	GPIOX_7		57
+#define	GPIOX_8		58
+#define	GPIOX_9		59
+#define	GPIOX_10	60
+#define	GPIOX_11	61
+#define	GPIOX_12	62
+#define	GPIOX_13	63
+#define	GPIOX_14	64
+#define	GPIOX_15	65
+#define	GPIOX_16	66
+#define	GPIOX_17	67
+#define	GPIOX_18	68
+#define	GPIOX_19	69
+
+#define	GPIOZ_0		70
+#define	GPIOZ_1		71
+#define	GPIOZ_2		72
+#define	GPIOZ_3		73
+#define	GPIOZ_4		74
+#define	GPIOZ_5		75
+#define	GPIOZ_6		76
+#define	GPIOZ_7		77
+#define	GPIOZ_8		78
+#define	GPIOZ_9		79
+#define	GPIOZ_10	80
+#define	GPIOZ_11	81
+#define	GPIOZ_12	82
+#define	GPIOZ_13	83
+#define	GPIOZ_14	84
+#define	GPIOZ_15	85
+
+#define	GPIO_TEST_N	86
+
+#endif /* _DT_BINDINGS_AMLOGIC_SC2_PERIPHS_PINCTRL_H */

-- 
2.43.0


