Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022514;
	b=Ujj/LJww64QUcyvXst1FrAJvvRULV3U8vg5Di4OMUeeh33fW0VIe309l+k5e/CXOzpfr
	 +qqLKezhblj6wQvO6uqTpCWrTxCnSXNKqu1gWxvK7dLoo5/nFjQe6Whf8+qYhc1p2gfO0
	 ySHFBJsNpF70HAmASUjsVmRnLkCULoUAArV8uSYL4SIOZqck7ZD8bG1ek2Iumc99TWSKM
	 w1WRI5W+BApgV2kfO+a0eJ/l0Y4sUyicaLzmb9DROGOD7hiMoc1NPN+yasBNbJIw+kLUp
	 ZxGG0CNs8/7SgJqwug8xwOXnEU/FulFYm0dbD5HkPlpdmu3FwAYmf9K92bSDbsiamjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022514;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7a2nQjPG1OSUvGuZsGzu1KyNO32NIpm8ObuEol3wyJA=;
	b=A4yM0jj5kmV88OcVSjp+Lg5BohIKN2uGg4BuH6X073oQT8sE0R0Qb1sF572PwWa+HMeZ
	 UC/CuSoB1o8LcVgWcRef6uEqPjoO+wEXqDJNZPAvQsLBwhbzMRFG1iOfkfwrYxWJ8F0rn
	 lVypqU3IRfE9+jkc/CVImHwYItJuoFtplJQWNYWqkmPtRAn1ujjJVf/ENtgDlzauFID0Q
	 TsjrliVwkdvfe4SalHcYMWPCEHhhqlYBYbfBc59Bmcx8BHSHWxbcQvtVgr3HdVg4g9kvd
	 +r9dbOvhcWXXnzdVryySVH7UxyMf0prFoAwpQKze5Y46XA8OoKWlqzDZWTpSUMeJ/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=pULSCbmD;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6F2606A33E;
	Wed, 23 Dec 2026 10:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6F2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=pULSCbmD
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 4B91622D29;
	Wed, 23 Dec 2026 11:41:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022511;
	bh=7a2nQjPG1OSUvGuZsGzu1KyNO32NIpm8ObuEol3wyJA=; h=From:To:Subject;
	b=pULSCbmDifEkWzp7GTWjbXANmBCzRe7DXwAgOzLul5EGaXmLwwHmdqhuNRmOE8BIs
	 AZpRYB3YO8Kr7jyex4h/wXNxwM8sS1wzRrG6jb8Ih1DOrWBlsb0x4fuYTsGTTuWvCd
	 gGk9i77qq8vBE757w5Q33v2xJ22GHv+SK1xof7YJDRfn49Wwxmj+sRi7E/P2HbgEOE
	 GagklO/TkmE3xSJYE3qjL0a0TbD4gpSleZaJbSKMgotH0qAmVLuXm5SVKETCDo4asr
	 ILWNy7IYUklUQkeno6/75pY+zgQAmLtTSpwTTl8M8slK2F2AJw56vkHjC/+f03fbwE
	 Wzej9lkJtiuyQ==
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
Subject: [PATCH v1 3/3] arm64: dts: imx8x-colibri: configure LCDIF pad compensation
Date: Wed, 23 Dec 2026 11:41:39 +0100
Message-ID: <20261223104142.130916-4-francesco@dolcini.it>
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

Configure the GPIORHB compensation control pad for 3.3V operation
together with the parallel RGB LCD pins.

On Colibri iMX8X the ESAI0 and SPDIF0 pads used for the LCD data lines
are tri-voltage I/O supplied with 3.3V (VDD_ESAI_SPDIF_1P8_2P5_3P3). For
3.3V operation the i.MX 8QuadXPlus datasheet (IMX8QXPIEC Rev. 1,
Table 30, note 1) requires PSW_OVR = 0 and COMP = 0b000 in the
associated compensation control register, GPIORHB, which resets to
0x14b0, with PSW_OVR = 1 selecting 2.5V operation.

GPIORHB is set correctly today only because U-Boot configures it before
Linux starts. The setting takes effect when the LCD pinctrl group is
used.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
The reference manual does not list the pads served by each COMP_CTL
register; NXP pointed to GPIORHB for ESAI0 and SPDIF0 pads in:
https://community.nxp.com/t5/i-MX-Processors/GPIO-Toggling-Issue-in-i-MX8-DX6-Board/m-p/899623
https://community.nxp.com/t5/i-MX-Processors/i-MX8QXP-Pinmux-problem-with-SPDIF0-RX-TX/m-p/1266665

U-Boot on Colibri iMX8X has written 0x000514a0 to GPIORHB since 2019,
and these pads have been tested and working in the field with it since
then; imx8dxl-evk.dts and imx8dxl-sr-som.dtsi use the same value. The
extra bits 16 and 18 are in the read-only READ_NASRC field, so the value
is equivalent to 0x000014a0: with U-Boot writing 0x000514a0, the
register reads back 0x000654a0 on a Colibri iMX8QXP.
---
 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
index 4531633f76b6..5f62038d00e6 100644
--- a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
@@ -793,7 +793,8 @@ pinctrl_i2c1: i2c1grp {
 
 	/* Colibri Parallel RGB LCD Interface */
 	pinctrl_lcdif: lcdifgrp {
-		fsl,pins = <IMX8QXP_MCLK_OUT0_ADMA_LCDIF_CLK			0x60>,		/* SODIMM  56 */
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB_PAD		0x000014a0>,
+			   <IMX8QXP_MCLK_OUT0_ADMA_LCDIF_CLK			0x60>,		/* SODIMM  56 */
 			   <IMX8QXP_SPI3_CS0_ADMA_LCDIF_HSYNC			0x60>,		/* SODIMM  68 */
 			   <IMX8QXP_MCLK_IN0_ADMA_LCDIF_VSYNC			0x60>,		/* SODIMM  82 */
 			   <IMX8QXP_MCLK_IN1_ADMA_LCDIF_EN			0x40>,		/* SODIMM  44 */
-- 
2.47.3

