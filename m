Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936468;
	b=fV28MMYRQUqqnKuB8/IQ2g16N777gHFnyVFNFTpQ4ZOcnwTM6O9D2ynM2vjSzcVK9ydd
	 Tb6BTaTJeO9mrv1puD3XSi+jkwpsyhyc3nSwFG/1cuo/mLO+8edvO9ORX01tbobq+fMgC
	 X1r06pGCih9Y24rWHWCQz+VmspVmiQp8qW9qbl7vCTIKiWQYj/NMP09IR0PDCr4FrcDFo
	 8tJ7tPU1R0jB9wSLSmYUwIQ+3NqQa/9lHEQG78WBAXiHYhv/bsKDIVqndpB3cHNhKKf+6
	 ut4PxMs9WSLHaUR2l4dInjZi5fNhADfZieUo83YFC0zYZLIrHq/UbIG3XYLY7vxMuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936468;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gXml6NWKtz+O5KupH39/0iTiN7o2XelyyosnFgNWACQ=;
	b=kuCW4aOEOi/VHo+xlw4VwKJ4M0XePW7dmgLSjyIiLuBpaN2AsVrqABfL1DBbConupXpK
	 Wj4xzDSF5bHtWVHnt7OKA3OA9sej7NKLISUf0QPZJwMqq4bLsToUTIBZaqJ3hS18EHByF
	 969yI6Ww+2fE47gXASfU7yf0p2uT3IuikSw6qdMwT7TuYuHQxxWPBmnl/bFjcKae+f+EA
	 6bejc5xIwLn5wPZyGzuxBuENGZQarPTdgO5a3b5rJZQP7Q58tdCabyBQpGKsBdMdmpioO
	 sw+/mV28YugrP9Li6JABzR/J3qEoXYa+4erIATKIFfEW1AMZc69SCOcQABe3yeONUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=WJQOilou;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C89606A31C;
	Sun, 29 Nov 2026 07:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C89606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=WJQOilou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795936456; bh=gXml6NWKtz+O5KupH39/0iTiN7o2XelyyosnFgNWACQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJQOilouR7+1j4LAA/JjQHBXciiU9obi8W7Sh7Lgy+GaM6KOrlBbw/fAThDAlAtZ5
	 //4eRqCnmXFFOEaFtjJ6LZLxXmunGPhMwVX2lRZ+XcPKiIzBg8pKGIFHGNkGh+JcDm
	 AjwFXM9s3i9JZAWPRrhJaAagc8a2rbin2ZrHlrNw=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 3839D4C8; Sun, 29 Nov 2026 15:14:03 +0800
X-QQ-mid: xmsmtpt1795936452t3q75q042
Message-ID: <tencent_6C8F4D1FC13C132AAC5E8C52495606EEB208@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoel/+IxxE5kHVn9mQzvPlJZdcFN2UVLb7ptpTP+b0WUS9sv+C3Df
	 3YAEApEaED8VeCnz9d+P+LZjQeKo+h+nl/M0uekomL4Cp2BoSIH/4UJ1BftiSqbo7DznyuhJIHA/
	 cSLKlvwLx4NLnn55QFls5xye6AkF5J/aBfI2TBRuvoTs9QOgzE+sSuyRDvqsHFLn8LIsFzvAXz6A
	 xPh+gDLhpaLHSduX+vFotwxFpd02a9FdU+bLFcKWGXAm1oNFbKAHiznF589bT/bkRJc/MZjjiuVQ
	 NmmO2J+14qvEr27dr/5G1tapbsMrhovGl+J8j+iZGMtRbpKQe1qqeuBp1W7omO37Av9rNlbnTKu7
	 MGfRtoTDSZR0L8OC9U4w9Szsm942PL4Dfl68ix2nMhl/TPvS1FwG1VJOJVw84FPzd80jdu51MkBQ
	 +ESDxOyHmLAb8WybRTqiXVJa7AQ7H40sCV65RTV4Udi5hL4VE7JhvZ02kSIbT1OyANl05JMeX9YR
	 IivlOMAtI+Dx8jER4v6fR/GLoZH6W5WFs2SO6nW7IibgdCkae6qRdarPEvbxU37+d2tb/oV9vSKd
	 kWMGXjm5bu/kcTHMBBs9SSHWVtHqA2Npl9VCBgZfgzKX4C+biyS9pkkHVtRnZw5rmUwTemwtAyaW
	 RwxkrlHzwqzJUJJQ1XEqHHEwXstJ44uDOTvHe+Ikut9FMRH9gICkkOu803dVDtJ9ptiBagX54aja
	 uTc/rwMDIBhcOnIwUdS7LTiH4GlX4Qau9Mlv3FIjmGYXs7qj6gEIiGoz8ohTQx06JvMwq491xSQm
	 9MQdlWUcbB02OCyrh4XrLMXYkjNDH4SLe6gR68gTpibVs304JpF1rTgUItRn1b9doHMzzJnoWHEO
	 rF/ldegDn/316RxcF0XtrDqnjQHdnqXXBW8TA6Fao/IYGRKDj+sCqKiCUIS8EH8pnyP8O9Gc2cV9
	 I0qRrKUMPdlzd2aSuDoAQJ573uHs2MLRNr+nIUAHfCMp4qNfnMWGCpVcvWzxm1pfY7HoIiN204lj
	 F8C8AfNAmTq3e9iWd4UYKFGLO9RTpT9ldBvLJ9lFuCenvbz+6+uEQWGLc+r48R9Mfit6Vi5g==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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
Subject: [PATCH 3/3] arm64: dts: rockchip: fix SDIO WiFi on the Sakura Pi RK3308B
Date: Sun, 29 Nov 2026 15:14:03 +0800
X-OQ-MSGID: <20261129071403.4890-4-daabu@qq.com>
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

The AP6255 (BCM43455) SDIO WiFi module is connected to I/O domain 4,
which is supplied with 1.8V on this board.  Without describing that,
the bus is left at 3.3V and either fails to enumerate (mmc2: error
-84) or only works at a very low clock.

Describe the 1.8V domain in the pinctrl node so the Rockchip pinctrl
driver programs it before the SDIO controller probes, and allow the
bus to run at 50 MHz.

Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
index 3473db0..e0c1c8e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
@@ -135,6 +135,8 @@
 &pinctrl {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rtc_32k>;
+	/* I/O domain 4 (SDIO) is supplied with 1.8V on this board */
+	io-1v8-domains = <0x10>;
 
 	bluetooth {
 		bt_reg_on: bt-reg-on {
@@ -193,6 +195,7 @@
 	non-removable;
 	no-mmc;
 	no-sd;
+	max-frequency = <50000000>;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.47.3

