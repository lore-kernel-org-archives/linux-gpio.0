Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930502;
	b=TMB79YQpqwJQVDvE6r6ROULi/VrN1EF4Cv4029pEegXyQc/YHPqUifB/lIh28mDIb9+k
	 uCdvIrxHFeEAgqnO595xhcpnt1UtWWdoa3I0LilN9CIEKAHEes9N2Nh1pdNdGN5rC1Wfc
	 bJxgZ6kPGIa6tcS/p9XgRIq1ocTkbKWdV88yhbIZzwhEiTKdWMg7PgOz4mn3Gsm0VnGVw
	 Lq9bdLKybQ3USZlsQX4Cq+EMKVIEFChBWbdghPzgQeYqWRq+WUle0yAsaUo6aUVw7uoSo
	 aYsIo0vKNQPCI3XpWvQ6eOC/G/nNbMeU0r8PJ2Da/DP7KfQawmNyiUByeQ95+4/8KXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930502;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TwGHGDuEfxL9TH8ST9MBmrLigCgbPNGNMxGqa4tmqRw=;
	b=XKkI9/TmCWDJxlwQpCExd5FTJwJQ7Hi/F5R5U20838afiCflzyNAd5gWZBUB0zWYe0SQ
	 y48NoKgTRfeMrUlIB66DJ+6RPXC2hQdPV+kVhhw3HB3H7SMedPn7Y9LSOHwuNZ3Z5+0N0
	 7bSoSVepeaXkY976ZSyC1rr2FwPnHb8d8+0xJ2rTm6aNZZlgp3fDNC1xfLLcVoAdM7Yp6
	 YvtRT5EZYx7CgkmE72Ha+AlYI/hNyUjll3aMZaDtM+VWW/Jo7j58USAIfhk/cwZk/V+4n
	 FbVIPnqRdpywvNojYCBIJ5ZFLgTGPcxmhi7LNJMzjr4OE+SAAWzETZJ8WxdvNg3aZrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ES8wGN84;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960AA606A33C;
	Tue, 22 Dec 2026 09:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ES8wGN84
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930502;
	b=RAujxp7BonAmkvKTsf40LTktl2JwIq2ErtOpQTyp33KiQFdsoHcdt2E/SeMI3pNrTJZn
	 9vbX7+vecQSAIPKR1ApuuyUitQIckCmrtv3We8usG61p5+K4bLLO1y3Pw8E1WrrZLlhmu
	 tkviJYoGt2sYWP8LmhWTWE/La1bICUxwkPJl+P7Bo0P/tT1XAgDm8aBV4CIl3U/qEHgkT
	 iZHdP/ZuHFFnCIx3ptlxrjpm1SMQSI5SfCwgn8vnmP1Ig2aubeckCoTih3XeRFiwyraxs
	 xO4Um9lSmed6tdfPDp6Zt5PgbKCSnOAf344D63/xbClf/XlD1WWiLBemxOMkPy2QWtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930502;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TwGHGDuEfxL9TH8ST9MBmrLigCgbPNGNMxGqa4tmqRw=;
	b=DP1xk6Anl71WuXWCvkKm9vr0pKbwbyDcjoIXMw+J2DySdJucGlN+BV23mLcT1bynih26
	 K4ttCnhjEf0eLWk+2bNjjWgwRxFojABUWAnVZk4891Tl3VEAMZn458ECSR+zmIPkWRJbp
	 JY3bieFepDlFuSbowzdXZvFhCXNhrIXpUJURJJKiZBbN5zUW9/QwVNlLOC846mzWtXXbb
	 7s7T1z8jiEQVf2x6/VMKGYEqldAEUslqsUDNyY6FMgftSJ5g+XfLvGIGv9ekJqdQjzswD
	 uSLKE5Tj/SK2dXL7s1H0xfKUwBfNJ74eCrLEyCKPDkX3seY3wXZm4g/gSIPbcr2EhXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4BFD1F000DE;
	Tue, 22 Dec 2026 09:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930502;
	bh=TwGHGDuEfxL9TH8ST9MBmrLigCgbPNGNMxGqa4tmqRw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ES8wGN841+0PA9/O2/ulwwaS7V1TIqxj2CsH9TkZgENugPuGPQLPK3a29Fd/J56LS
	 GlBwUS4GlDS2E1aXzDF0wh90IW+zkhWnVlJlj7yHnq6MhTNilNCTn0EybwXwmgMOZF
	 IPX3CREpKrCzZKN/zbP03PQGTvMLAScrz/f6KJj7MF6E4xPAWLaXP6SF7ZC5QNsire
	 eArRkCKESdG3Balm54yOv6ob2hn6yjTtxPH7ig/QCwX8WF8LwFPprCpo8d6CQzstW+
	 DvlKTtPvVS1L36Nm5KO3B+SVLRCtrNgw7oe+DFxrrlF1hyiWpjzyW6nlvvbJ/eU4vd
	 K7Q5WVjD4GvHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F156566FC;
	Tue, 22 Dec 2026 09:08:21 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:08:20 +0000
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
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
Message-Id: <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
In-Reply-To: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930500; l=3842;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=wN9/5GRP2x+Lgm6iTLkyLEMvBj7pskAjs5VbJZDBoDw=;
 b=itSkI0Uxbqt+DJyDhJq2HgsK9M6jXxKFtFClrTDVu0SPXKgFCt7IXna8fqett8igYC8UgQpoV
 nJi0GM71zG0Cl4S8iAYGMpUqEKXSh0SWY5ilyrbOtOrhMONAG5kExSP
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

Adapt the IDs from the dual-licensed meson-sc2-gpio.h in Amlogic's
Linux 5.4 tree, retaining the copyright and using the GPL-2.0-only
and MIT alternatives.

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


