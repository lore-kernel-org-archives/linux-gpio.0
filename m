Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349165;
	b=2lRsCJQbC8c2l8DaeDpaLbh53n/hzdWuber1ahYYpdASI4GWB3XWAiDK2aWDcl/XZJdl
	 cghOrFcAylVicgz1dS1bfCTcBZ0DdDTF1jE7fssiu0CMZBsyTzXEv0tmUrQSxnD2GaXXD
	 V0M9LCOLmOs8BwfS7NGYoqOrHBMfrtepjDRUy/YYTcqwKBqhG4mPPLWftUxU3nQIz7CuE
	 b8o9Zhac9ZnfY/eaMmXb2dnH1PiJIKO74gpbpRMBc9yH0Q1ZbTXzEDryji86Hj4tFR/gD
	 fUotPR0deZ/2ESXhJIfhC6w97dF4rE3Nt+eqoJs0q6i/EY7I3q+T5mKavUwxlTqIX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349165;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2/pI6CW9KHIrMn18e1qa65WaA9usFohTxTN0SSUUKnc=;
	b=1J62jQQMr9XQpoHOhK8L0rrVMHk+/bquahJOZ70uNhUSsGPY77vXHlOSWUyY3CbbPPxD
	 aSguMAchb++COfn7BrE1vcxgIrPGRtrb2dkdTqfhbyKF6YZPz8zD9ImvBHjyqODCAwaTb
	 WaqY0kcIjMhdFBeEIbHyPSBTNI7j7+AlN7/oFbhwQTjpf7asaFw9j6wCZK8OZc4gsXysL
	 9IW+6A/i2LiG1GO2FWqMQR2uvdh0lmwD9jmZSOBPJf/Wpt6VBWZsiL/bAvDMjxsRsrgmS
	 vt+VL3w2sjUlgskz/u03w9kuWGisN4wTtf0Ixhw5XeFfLL3PwTgvVeVnUnOkVzyi7jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R1LuJ8h1;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494AA606A322;
	Fri,  4 Dec 2026 01:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R1LuJ8h1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2/
	pI6CW9KHIrMn18e1qa65WaA9usFohTxTN0SSUUKnc=; b=R1LuJ8h1inL7kMEdWQ
	esYHAZFgnbvo8T9tFyFAv6yuVZhn9NOpellS6cXbHr5+Y86lpvWrspzSbEBCNq+Z
	pzbXa9CF3bmZWjcaJZIO0xGuQoaBUU9UU/1OLmlkMN+I2y+5akAv2WdNxFcZwaNt
	1QwpqrnsZz0L7xaUOXnQLN+z8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3TxLEHBJrVNXmMA--.45366S2;
	Fri, 04 Dec 2026 09:52:05 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Linus Walleij <linusw@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] pinctrl: meson: require PINCTRL_MESON=y for Meson8/8b
Date: Fri,  4 Dec 2026 09:52:02 +0800
Message-ID: <179634912215.74470.18270513836413876412@163.com>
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
X-CM-TRANSID:_____wD3TxLEHBJrVNXmMA--.45366S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1kZryktry7Zr4kKr48Zwb_yoW8Ww1fpF
	Z3KFyUKr1UJF48JF4UXFn7urWrGwn3JFW2gFZ8J3srZFWfCFykXrnrtr1DA34UC397CF47
	Xa98W342qFy3ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUU8n5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QWXYGsSHMU9RQAA3H

The Meson8 and Meson8b options select built-in driver objects under
PINCTRL_MESON. If the containing directory is entered for modules,
selecting these boolean options does not build the intended objects.

Require a built-in Meson core for these two built-in drivers. This does
not add module support to either one.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 9c65441ec823 ("pinctrl/meson: enable building as modules")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
On x86-64 with COMPILE_TEST, Kconfig accepted both Meson8 options with
PINCTRL_MESON=m before the change, rejected both afterwards, and kept
both available with PINCTRL_MESON=y. This was a configuration test; no
target binary was built.

 drivers/pinctrl/meson/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/meson/Kconfig b/drivers/pinctrl/meson/Kconfig
index 1af4fc320f42bb893ba9f42f4bb0b6d7e034e512..9f5937ca4171b78078153116e934290dff4319b6 100644
--- a/drivers/pinctrl/meson/Kconfig
+++ b/drivers/pinctrl/meson/Kconfig
@@ -14,12 +14,14 @@ if PINCTRL_MESON
 
 config PINCTRL_MESON8
 	bool "Meson 8 SoC pinctrl driver"
+	depends on PINCTRL_MESON=y
 	depends on ARM || COMPILE_TEST
 	select PINCTRL_MESON8_PMX
 	default ARCH_MESON
 
 config PINCTRL_MESON8B
 	bool "Meson 8b SoC pinctrl driver"
+	depends on PINCTRL_MESON=y
 	depends on ARM || COMPILE_TEST
 	select PINCTRL_MESON8_PMX
 	default ARCH_MESON

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

