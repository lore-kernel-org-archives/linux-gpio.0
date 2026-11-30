Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043497;
	b=gsgjupsaQVnQ72c4CGBRkt791YhQS6vygetwGPtLc3oI17zkqd/gxNmw+BigKt46oN+H
	 tgva0xVWUxFznoIiLe2qOrKH206JMoiG/S7JG+rrRjbfYTfHofsscdqQ0YdbZrvUi0Ami
	 OUhWG5T+k5eJo8ZzN7utex9xE4q6cPDd8z8dVWGuKLrPnUBtjGoX24L83zpDY2H4YHiG/
	 wjPlROI/SFxZpB06i8mF+cxyuUxilQT5rWvMYuflgRLfKfV6biQy9rEfp+EX6xLIHAnwg
	 3LJuT4MnhEbPpndwND+NHpRiernJ8xxUsNTkNQdRA8ObqnW0B55qP6gJ7mPtAwn/3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043497;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZAfSYJaDr/i5KpRGXnzfFi7FN5nMjaaNBk6uPesvePs=;
	b=Gkc4sf6pCrQVTQ8T860wI3A8z8Kkm4IPeadoVLS/uLuxufJkVevAAmhyvmGpEB/IjVbb
	 n2IRf3ZH1CxMhxotiUCultRjjQNa8AZK7EqiT7mcwPDKtH5qDGtcsgVCRsM3tOez9SM3F
	 Zb6MUUfaOeA3N3MGEWgNuCA3fb9vPgZ3NAOXhV5HmmCLUpiIRj384ZATyo0ITseF8noe0
	 wRz0g0VXcY50GpLSTv3NnkZ+zgt8QynU+BYmobdJ7Cpds9A2N1mlK/kmFJXbjA32OKG9O
	 GrwD1ttQoU/Mzfd6oTaDqFEPHB0gsePH11w9XZe5wPdONDsK1RTTyFjlKaWlmVHgGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="GqiZda/9";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4BB606A31C;
	Mon, 30 Nov 2026 12:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4BB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GqiZda/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZA
	fSYJaDr/i5KpRGXnzfFi7FN5nMjaaNBk6uPesvePs=; b=GqiZda/9KztI2baklo
	oNTuDKV6eyMXJLI3N5QHt1wlcPDIsZdWOxqZQ61DwBNC7FDH+GW51qapDmzIZXeU
	bbPNJ4UD82LbJo5//1E4LLsLGFWh1zhNV04UPIjpNdaHpHwglIO17D/o5NZzx6XX
	VCtVTeM7z3J5yFRPjV9HzxOXk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wB3VRHHcg1rh2lnLQ--.52352S2;
	Mon, 30 Nov 2026 20:57:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: linusw@kernel.org
Cc: andrea.porta@suse.com,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
Date: Mon, 30 Nov 2026 20:57:41 +0800
Message-ID: <20261130125741.77341-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wB3VRHHcg1rh2lnLQ--.52352S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Xr4DAr4xtFy7CF45Jw4fXwb_yoW8JF45pF
	WfGa45Ar97JrWUKa4UG348uFy5Wan7trW7Cw18t3sagF15AF929ws0gan3t3s8Ar1kCr1a
	qF95u3s5GFs8AFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRySoPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gfrtGsNcsfnSgAA3I

The RP1 pin controller initializes MMIO regmaps and accesses the IRQ
portion of struct gpio_chip, but PINCTRL_RP1 does not select either
the MMIO backend or the GPIO IRQ support. Configurations without
those providers fail to build or link the driver.

Select REGMAP_MMIO and GPIOLIB_IRQCHIP, together with its GPIOLIB
prerequisite. Keep these requirements local to the pin controller
rather than relying on another RP1 function to enable them.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/pinctrl/Kconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
index dc71383..72dc490 100644
--- a/drivers/pinctrl/Kconfig
+++ b/drivers/pinctrl/Kconfig
@@ -709,6 +709,9 @@ config PINCTRL_RP1
 	select PINMUX
 	select PINCONF
 	select GENERIC_PINCONF
+	select GPIOLIB
+	select GPIOLIB_IRQCHIP
+	select REGMAP_MMIO
 	help
 	  Enable the gpio and pinctrl/mux driver for RaspberryPi RP1
 	  multi function device.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

