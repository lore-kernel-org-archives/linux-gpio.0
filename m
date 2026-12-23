Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022514;
	b=xTe4K60reJXmhlf41qSe/xoNlo26GfycScdL5BJkod9A0TTJrooVGgAVCjYIjOioxaCh
	 Lzh91cnviiVZsG4M0dc9l1N0MJ0Nph8VTYg9EE5+tHGYcAK7ZKlIpbbh1lpFP+UyQkzyk
	 kzutA8sYsoTLjlFTTNvU9hHoMXG+/pyOfG7P3nzlfRYBVdFvGVyoFCxSgwzAZ4gMdMZyi
	 OETQvU7Nriw9zkdc5pPBEfr2zcDY4iPH4d4pZ+b1ZN76AUaDphnimQ6Ye637Rf/3qq2w+
	 UlsDWTEjsHZYoDSID61zzNw/JY0SMthYIPuzgvsdOLAIp0DBX31xAke6hJr7QMVgr1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022514;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=edBSFQd9K+BnwM++LyBdj41/ojDFiM3bRhK0Rs6eZeo=;
	b=A9lYlS1K2Ol8PQqZofcPXLU06uy+rfGn9pPzOA/mjhQK2TC5LVtnZY+6xLSOAOr2novd
	 ebatWE04LosAmpvx/oVPqhJU6BrJxyJHG+WjxijM8rldNiUCNcP6I2ky97B5FIe+FJfzt
	 pQePLqzASWFiA18Wf7S2YulwBopHqU34vysm6TdDkVQenegK9sXJoZ4fBZzvM2pr75AFd
	 YcNAiD8FXmketWYfDtx4axJhoei3JN/MgBomEloxIw1ElJvOM7TZTJ3Tuo6zUSx5gWANm
	 dXPj39p4bpEu01QrjKbAqbatGfVolqkI9LmMpS9BXrjEW7FWrS7gNR53XNBNwIkI16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XAUh841G;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86C0606A33B;
	Wed, 23 Dec 2026 10:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86C0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XAUh841G
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 91B8E22B0E;
	Wed, 23 Dec 2026 11:41:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022511;
	bh=edBSFQd9K+BnwM++LyBdj41/ojDFiM3bRhK0Rs6eZeo=; h=From:To:Subject;
	b=XAUh841GRimpvgAS1LuEIitSmTWpZFGHd2JYhirFfkb7Hl9vy29AKzW+b07LLRdiD
	 36DySPRHLHCczHvdCQxvc/b7RtJqB1960X89KjkdVqYqpde6QGRp10fPU5ynfuwbfr
	 xCiQ46gT5BgbkazR30KDIRvMEpKEaz5WFtcV/7L73K6lgtejothU4GVV8fz4zxzR4Z
	 McbgHH/X2IBzJ5ycb76AXo+xD9RZRTgYdBM2s07bgTKrEU620/8CcBF9tw3hNXolsR
	 p5LSunkO/uliETlRTYU/pYZDoU3tXRYhHcTH/IFvmsIPIBsZY7dKbXxuYWlXYcHMcz
	 T/D88qK5Ug4eg==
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
Subject: [PATCH v1 2/3] arm64: dts: imx8x-colibri: configure ENET0 pad compensation
Date: Wed, 23 Dec 2026 11:41:38 +0100
Message-ID: <20261223104142.130916-3-francesco@dolcini.it>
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

Configure the ENETB0 and ENETB1 compensation control pads for 3.3V
operation.

On Colibri iMX8X the ENET0 RGMII pads used by fec1 are tri-voltage I/O
supplied with 3.3V (VDD_ENET0_1P8_2P5_3P3 and
VDD_ENET0_VSELECT_1P8_2P5_3P3). For 3.3V operation the i.MX 8QuadXPlus
datasheet (IMX8QXPIEC Rev. 1, Table 30, note 1) requires PSW_OVR = 0 and
COMP = 0b000 in the associated compensation control register. ENETB0
and ENETB1 reset to 0x14b0, with PSW_OVR = 1 selecting 2.5V operation,
and with that value the link comes up but no traffic passes.

Ethernet works today only because U-Boot configures both registers
before Linux starts.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
index 8f04bc3decda..4531633f76b6 100644
--- a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
@@ -664,7 +664,9 @@ pinctrl_ext_io0: extio0grp {
 
 	/* Colibri Ethernet: On-module 100Mbps PHY Micrel KSZ8041 */
 	pinctrl_fec1: fec1grp {
-		fsl,pins = <IMX8QXP_ENET0_MDC_CONN_ENET0_MDC			0x06000020>,
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD	0x000014a0>,
+			   <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD	0x000014a0>,
+			   <IMX8QXP_ENET0_MDC_CONN_ENET0_MDC			0x06000020>,
 			   <IMX8QXP_ENET0_MDIO_CONN_ENET0_MDIO			0x06000020>,
 			   <IMX8QXP_ENET0_RGMII_TX_CTL_CONN_ENET0_RGMII_TX_CTL	0x61>,
 			   <IMX8QXP_ENET0_RGMII_TXC_CONN_ENET0_RCLK50M_OUT	0x06000061>,
@@ -677,7 +679,9 @@ pinctrl_fec1: fec1grp {
 	};
 
 	pinctrl_fec1_sleep: fec1slpgrp {
-		fsl,pins = <IMX8QXP_ENET0_MDC_LSIO_GPIO5_IO11			0x06000041>,
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD	0x000014a0>,
+			   <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD	0x000014a0>,
+			   <IMX8QXP_ENET0_MDC_LSIO_GPIO5_IO11			0x06000041>,
 			   <IMX8QXP_ENET0_MDIO_LSIO_GPIO5_IO10			0x06000041>,
 			   <IMX8QXP_ENET0_RGMII_TX_CTL_LSIO_GPIO4_IO30		0x41>,
 			   <IMX8QXP_ENET0_RGMII_TXC_LSIO_GPIO4_IO29		0x41>,
-- 
2.47.3

