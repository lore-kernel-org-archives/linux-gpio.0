Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022514;
	b=aZODvuWvk+vP7EvfXIkwqfEcyNUKoPi1ETa6e6nc7onDY5DTi0v0YQKGxeX8AXSzsPIE
	 V63ZrlSlLmcIhBoELbCJDh1HHsLgh5DnEhU2AHHTs6yMVEceeanD+3w7SB0DY8sA/WLGo
	 T00nr66dqqAdDN0f5TmZsEK7gJ9gAzMC2haW74mTG4pUGwl0+eihDwqhaDsmd9+7WN4/W
	 fhYkajwk4Z8uxCwYHl0VEHlYgQc1YOZKw0Efu4I+7rcMaVJoK94gJE23mo0RL2jDgUCEe
	 mXmu/9B2zlDfJig0k8zW7KHb33sKr46fw1GdLrfmB2RV5ja4dPD9+fAtBhhBznyPs0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022514;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KF05g4Q5qP5tPIvryIbwiTKZyrmfOuM7LnRLMUS+9Go=;
	b=BtK1GhPRdf8fCiSsoYSIi2KUqfWwsdjp05YwScGCiLxGOSDNB5bmAdaFHPnyBFi2FQrx
	 hJ3M7R2tHfpGqlVnnnW/LuWLV1vTq59090bD4I5RUohMc5KtGw9XwliQxTX9MVUmtjFuL
	 SIEgbHfVOnl517rOKSkRXVshjEQuDTlhIa23zXv0KxmctHgJd5gKifcIelQOQAL1R9IRf
	 LhRKeQYb5FkevAE166EPy+GxsT7c+C6c8vHB8c83f8P05EAZQtFNc+qllHXglb61PiJtw
	 eYCiTGho5H9mzTy1HXKkqD94jx8Q36m4wib50im+Jam0pWxmNsAQY9qa9Myr3ELb5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=zv2h9fxE;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDCD606A339;
	Wed, 23 Dec 2026 10:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDCD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=zv2h9fxE
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id D69BB213A8;
	Wed, 23 Dec 2026 11:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022510;
	bh=KF05g4Q5qP5tPIvryIbwiTKZyrmfOuM7LnRLMUS+9Go=; h=From:To:Subject;
	b=zv2h9fxEQqAtOusMyYwRwXZAYUApfaTBGcRzV87zv7QLuFwWTIq8U1OWYIBE0rvxq
	 sMDWlgXsmaZlLsiJJg3OqrEmHBUVom9w4+S55XkqW3Jjxv/ZwN88X3uHPR55rzNrRA
	 jkuqA75xPrz8rtL9zMcbZEME7uAc3mx1MYYe+h1ZjlH9yJJuwors8vCv3/wqDht1vi
	 A3TZWQc5RuCTs1cJ1ow5iZmZelybUkVN/H68fJEVrnM4LEhh5igwre7UFeJJh0lqGm
	 7f3ISQOmcdjoK5jyQ2+LCS3snA1uPetIlfRJuwRApgCuOB6mcqfzYYZt/ef6fM4V/G
	 u8OHidx63uyxA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v1 1/3] dt-bindings: pinctrl: imx8qxp: add ENET and GPIORHB COMP_CTL pad macros
Date: Wed, 23 Dec 2026 11:41:37 +0100
Message-ID: <20261223104142.130916-2-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223104142.130916-1-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add _PAD macros for the ENETB0, ENETB1 and GPIORHB compensation control
pads, as pads-imx8qm.h does for its ENET ones, so that a devicetree can
configure them by name in fsl,pins.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 include/dt-bindings/pinctrl/pads-imx8qxp.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/pinctrl/pads-imx8qxp.h b/include/dt-bindings/pinctrl/pads-imx8qxp.h
index fbfee7ecf844..35474d15f93e 100644
--- a/include/dt-bindings/pinctrl/pads-imx8qxp.h
+++ b/include/dt-bindings/pinctrl/pads-imx8qxp.h
@@ -747,5 +747,8 @@
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_QSPI1A_SS1_B                     IMX8QXP_QSPI0B_SS1_B                  1
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_KPP0_ROW3                        IMX8QXP_QSPI0B_SS1_B                  2
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_GPIO3_IO24                       IMX8QXP_QSPI0B_SS1_B                  4
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD              IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0 0
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD              IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1 0
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB_PAD                  IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB     0
 
 #endif /* _IMX8QXP_PADS_H */
-- 
2.47.3

