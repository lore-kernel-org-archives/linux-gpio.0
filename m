Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936457;
	b=WmvOmEVUyrs8rkRIiHlmfpr9XFfDhHf2DwBP2nw5X0pJ4SfUVPeuhxadsw9cXCep1rpq
	 utzqRpmXyA1Rv7CekPr+J5MpF/frD73I56YBZsGMGfZhJYLLIgSR44weB+nMLqa440u4X
	 sKWLl8r3lPNTssDEhUTlm6ewB9mja06eWQf86zFpFfd+Wcds36VsrBWpXU13yDsJVBb7W
	 qkIIYnoLL/l3iF3Hj/TZ7W9ui4BGS/ZvD8Lfs/giNjLkSleAq2H8MCjVHIF3L90ThSIrF
	 1jgJyXsX6iOS1fYkl3LbpPc8Px3iZGzn0sgr68YHeY/8wlKbLX5w3oDTYvS9kPJ2LMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936457;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SKvAbz1X5mvZjSZa27nZ3lW0mPSCoa4mvUXsAhTv0YA=;
	b=4vcoXry6Lz2MuZh2ui79Z7CPidTnuLz7tu/v+tL3R5BlOH+bC76nPvC9KdDoJf9km42e
	 6FEXYJR2mopGQPl/f8UYbpZZMt9W9GevjQJRzGSfexO/jiCjdePSZPPPxrbAIzj5H00z7
	 NDjwrMNpDGhiaIX3QhX6n2o5qLNmNzzYXbNNhysbB5rV+QPeMIc03v5vGzSP28GbhmYkI
	 QLZvVUc8TzmdwkZPutLiZlWuMnWdDy48vhttLm0NRgU6AWaNBn1RuC4E/9wnVR9KN4v8K
	 HpDYFhkXIjwKLbFH9MmafzTFTDLqi6WR0uoRFdpWWyPz19BgNMsC26x520p9f3KhyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bT5HzrOc;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8616606A31C;
	Sun, 29 Nov 2026 07:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8616606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bT5HzrOc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795936450; bh=SKvAbz1X5mvZjSZa27nZ3lW0mPSCoa4mvUXsAhTv0YA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bT5HzrOcFM8/cNeOOVEta2qAWJlKSCEefP6rYMLpUpiVLTs9YUQUDhdR2wLhm0yvV
	 ZU8wbrptPIhvbLBRx9w0cXVpILZ/vYT3RnFTkAs+I/0NRwo0j/luz1giNJq1NiDaiJ
	 8vOz4pR6UfKz3+nJLqqvc6myCne7I4pN9oCCtJBM=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 3839D4C8; Sun, 29 Nov 2026 15:14:03 +0800
X-QQ-mid: xmsmtpt1795936446tkliv9z0j
Message-ID: <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25Gegfm+Twr6j+vCv4LUrhTIbnO9eHPAQB6zR2bf3dVidQnGv9uqF
	 pAHhK0ioUFvQnn9V9yfvm9sxeaIoNUvkj6YAjlmr1bVaTYQ3BNAmPTHkwZUrmL5B0yb1qUhOoIvg
	 hbEg3CJz1zpqQGKUitlf3BN0Bar9uWC49Gs8E68xgUvEEQsFDLhZyYhxh6oDb+YtZ9OEaTtEVcxd
	 vVuGcxYjw8DyQZM3cpPsP2FwEJosCMPWPVroqMdB1f53u+Q2+n2QFepaMyY6FyHfIXVyAIt/5Sm1
	 wlXb0Su535tgqwY6WndhSlFqaBEwBgYLJpCzarNrz6UbEACSfGt43Pyn+KwqlFeaBRJSvYbkSBj/
	 lCZKnqXu0sMeDhTVCzvcrSOZroRX2iYA1YDYBsv1F+MOXlzdoPPafhRP3tI87KouOEsrb+HVBEQ+
	 c2L0n7uMj+JF2LkDFNl4qxMSzkcmXjTYfEeqWX1zHEuybAeydcg4OtX+7v2icoiasRNCCPRGay/O
	 6CAWS7jiLWhL6MSiOG2YKAWYmO82WaY+/jqfxbZsLeszpeVAUAbtJ4IZHCX0Kx2VpBOWAbs9fZS5
	 lLGazWbN/dVTn+ldFDqucP0hB3tVfO/xft9536Gp+gSiDUqWFH4wTlcmA+a02ldg+siQl3r2AVMs
	 Q9PCS/NBFiaa8ywZpvA4ToWubTsi7RWKKF9dlFMT3rirTxO6obznzu7k7Jux0QwE+aNCQ2W6XS/N
	 W4JuH3cR61t9rb66EqNUn6r8T3qpLJr4ozqYwILop23rbyJAeY4ouuDMLym1i/BW+AuPx0yzYqQq
	 rfN/JQH88IQT++1tx5gn358gsADmTKGDWeQ1xt9HERAOcfg7X1i+tzmgplkvMNLmTxoDyeIpbpe7
	 LEWF56uxePXuSNmpFsnCIS/NRpIX2kvNH4sWGXUur9M7uoDMLOaXzDDH9o5moDQCE45wmJYZOyKl
	 tCz9+1QhNcbr8tmAkP7S7jvknh4qeZeWJngFiMDFKCa5Nyj5yXeHxBhnq2SWyHQONVUKuVbeDhNO
	 SjwksUVa700GT1jCRtFPuQ1eHbAEOIThzmS0q/x+rg2P9rfYJYjbIakA8Hn8pCwTYErCULqL45HT
	 dW172w
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Abduwaris Nurmemet <daabu@qq.com>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: pinctrl: rockchip: document io-1v8-domains
Date: Sun, 29 Nov 2026 15:14:01 +0800
X-OQ-MSGID: <20261129071403.4890-2-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129071403.4890-1-daabu@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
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

Add the io-1v8-domains bitmask property.  It tells the pinctrl driver
which I/O domains are supplied with 1.8V instead of 3.3V.

Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
 .../devicetree/bindings/pinctrl/rockchip,pinctrl.yaml    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
index 81747bb..0aaea2c 100644
--- a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
@@ -76,6 +76,15 @@ properties:
 
   ranges: true
 
+  io-1v8-domains:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: |
+      Bitmask of I/O domains supplied with 1.8V instead of 3.3V.  Each set
+      bit selects the corresponding I/O domain (bit 0 is domain 0).  If
+      omitted, all domains are assumed to run at 3.3V.  Currently only
+      implemented for the RK3308, where the mask is programmed into
+      GRF_SOC_CON0 before the SDIO controller probes.
+
 allOf:
   - $ref: pinctrl.yaml#
 
-- 
2.47.3

