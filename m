Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022514;
	b=QV26ZEa4eF1MaTsVizDZt/s3DZIaFMT5xZsR1XWq8ANuaO9n5LlhVzS9LKrZPTi5T7s/
	 FQuM8IubiRzsU+XYE7drSrkdHHhPcAy7KuPqGrUNYoNiQPwtcbX7sL+IGrevQXBmO4xIJ
	 uM7iLbH6nspe8NT0HSJO2XG7ONoVH/SeueO3m2tSAAuFyDladuEV+sAvxpoO9umByLFNB
	 oMr4GBwGEoD93/ZGKa/VH7wV7rxGVljyUPT+9jbep+c4hQMFo4bSUbNvovxrD0J10GRO3
	 6nQHWSZ/Xv2ANu1Z5ea8O/BV+P/wp+Qd2WxJVF/2XvfxdMRz8UIGcxMh5hzFePpIhXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022514;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zKKe9kfqycUr8GJPgBbCsTjhhTe+UOuCbTr0dcf87gs=;
	b=ndEmQP9dSa7EYIYANgcoB/KI8EzlXK3a14r06GXk8ESvT/tiWNWtq/CnAXUcyPKPvLhX
	 BiBUPBF5ij0zrhe5SpoD0Q/a8Wb/NYevrV8D+v63XSoufZ5M+sOwv8OHmRl/QNPN8b+mi
	 qqldioj+YNiajJood/Cbwv3hNKPFjPUQgHqEga7sYkMTUgVQwerJqVlRtheGxRQ9Nn8CI
	 N8bcMnBmvNEZNQlNQrmjVLcLiwniBgiJVoSlbGvxdQDVXgqFt4ouf0W4HK2aTeENhM1JF
	 Md0EfumnvoYPDtgI/8p7YD/+k4eR82WkZxUM++p9sK0+ZHmBVzz5U7nLeRHttLdy2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=TqYcDA2c;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD25606A337;
	Wed, 23 Dec 2026 10:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD25606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=TqYcDA2c
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 18AD220980;
	Wed, 23 Dec 2026 11:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022509;
	bh=zKKe9kfqycUr8GJPgBbCsTjhhTe+UOuCbTr0dcf87gs=; h=From:To:Subject;
	b=TqYcDA2cjmjkuyiVT1r6qEfG/focyf+ooZop6Vc7GTqasfHTYKkuK71kqFuJ7SZUM
	 2ctWEOvqtWVc7SQt7NSlvtd960/w8atbC2lbR8Iikc/P3WKY5iOs5cm+Ll6tfk7d57
	 7WO0CQ1ze/uTsZb/hTk8sSOFsVcA4YRE+R+abgWo5WMKsVw336YRfocRWdAkmppkWC
	 WJXmZ3iVM4W9FuEiSqTOxvtWr0SYnuFcXQub6YuJNRZqOopoH00C4WD4+ZTrkkzGVA
	 zWHhhoQ6YY7sZQuQIN6yLKCP6yl7eoYV6T9YR523GhH+9iTZhKEQdxXvZCprV1PJ+a
	 Tq2gEYXaIyHWQ==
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
Subject: [PATCH v1 0/3] arm64: dts: imx8x-colibri: configure pad compensation
Date: Wed, 23 Dec 2026 11:41:36 +0100
Message-ID: <20261223104142.130916-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

On Colibri iMX8X the ENET0 and the ESAI0/SPDIF0 pads are tri-voltage
I/O supplied with 3.3V. Their compensation control registers (ENETB0,
ENETB1, GPIORHB) reset to 0x14b0, with PSW_OVR = 1 selecting 2.5V
operation, while for 3.3V the i.MX 8QuadXPlus datasheet requires
PSW_OVR = 0 and COMP = 0b000. Linux relies on U-Boot to set them.

Add the missing _PAD macros to the binding header and configure the
registers in the Colibri iMX8X devicetree.

Tested on a Colibri iMX8QXP on Iris carrier board:
- the three registers read 0x14b0 after power-on reset, before U-Boot
  touches any pad;
- with ENETB0/ENETB1 forced back to 0x14b0 from U-Boot, Ethernet links
  up but passes no traffic with the current devicetree, and works
  with this series applied.

Francesco Dolcini (3):
  dt-bindings: pinctrl: imx8qxp: add ENET and GPIORHB COMP_CTL pad
    macros
  arm64: dts: imx8x-colibri: configure ENET0 pad compensation
  arm64: dts: imx8x-colibri: configure LCDIF pad compensation

 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 11 ++++++++---
 include/dt-bindings/pinctrl/pads-imx8qxp.h       |  3 +++
 2 files changed, 11 insertions(+), 3 deletions(-)

-- 
2.47.3

