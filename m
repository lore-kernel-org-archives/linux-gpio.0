Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936460;
	b=uEIIh3Og9QSYEwRa/8R86qNp3RIL2upwafifY+lx86IDmHByip+gc1Zg1q7VOd6PBRf5
	 K9cg8wwXc3rHXy8clN+MzVVcw22lMPEr5vlpEMoS11hfaPzE0uthQ66wqgfELusMlB44b
	 mHKOpEd4B2teFU48+E0tEV3x4mzR++KHMkxtdWB3IJMsnJLaYK24JMtWZt4Lzg5Ky74gg
	 wOZ9ivLT1Q22qN0gQ9t1/YJX5xcs7r34X1BhYqomRTAs0hhtmzhzR733Op0hBhHT9YI4R
	 30TlHkH+cAkdr3Vb+VMQ3REZb+Fi6IvwiezrpfKJh5Px2kaUlm352KCSmWH5olqP+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936460;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1t2CJuQE+/kFLLfG3uMtrLpsXojllFv8ffoGRRFU8UY=;
	b=qxJmOt+jXGDTCeA2u/V+OoPT82EqfhNszBB74cdoZdUrt6XMBO3akEreuioz23kdmYWp
	 znUHsac7rX0EQVgVHEP7MHnk/Xa5nTCWyejkZt7RVP10e1w1u16ey/0VQAr67rUGCJeNb
	 t17oXYI5ut0YyTSmLOq23HmzwRCCcVNlB6gYOxGHG2CoEPun9dwVNIS9OiHa26puHGC5M
	 8TzSKEUQi82UqPerxnQTjnBOn3Wsr4LDut7NBnPXFTVlJkFbhgjLZf9ervbbJ0Ln0njOk
	 bw5vvS0PtixxtbpDqn72ZtDCYWWMAbitQ6iPvz095lljwk/NigMZFeZRPpna3r9kyPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sVT8zJvI;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE8B606A32E;
	Sun, 29 Nov 2026 07:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE8B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sVT8zJvI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795936448; bh=1t2CJuQE+/kFLLfG3uMtrLpsXojllFv8ffoGRRFU8UY=;
	h=From:To:Cc:Subject:Date;
	b=sVT8zJvIsljKlZWVVCngPxkLsRQ0gTeBScA6QJxtCTt2F4OLvkNDLDdjQLyM49Ts8
	 oevMGV3NQigK3bzHkMl1bcj8qtE3d2ll1t/ZXfDxl/zNCbgJDjw2uG/YzdXgvNh2PX
	 PTrFWCEXVIaYkmdAxaQ/p6+SGveaE1Ip6Tz3wUSs=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 3839D4C8; Sun, 29 Nov 2026 15:14:03 +0800
X-QQ-mid: xmsmtpt1795936443t2waklhyv
Message-ID: <tencent_B382712449C8A04716A7692D18730291F505@qq.com>
X-QQ-XMAILINFO: NVJ0hJNx7N5SkQyop+g054FH3JSWLvkv2NDh5TuwM8ZOQ73yPp15iMaE+x9LBR
	 B/FwCrtsUSt8ap8j+0+w1CcZiPm9syx5n0WBeAnbhD29NeNlxM+bzP/5umDmgJwWsUPyPH3Hp7wP
	 GrdKI0cNik3Q6EZgUhTkZrrrt2rHL//gWJ4bjYSYEXl/nZy2eMkYAHjMLBab6b2SIR15prEEwTQR
	 cpHpP9Oyy6obfvMOS+nNBS51ZK5E7FQmpUjzPlnX3xmhY/cZgCUIIs8lxRE7l5DsOxhddRusiJDQ
	 BVJOry1ZyBbuj9hvJ1aLYJGyMuxpZ8jVPVK2GGLb6nvHocNxcNyeGofa7JarAdYdIR8AnrhCLsHv
	 YTT1dONb8vTpjrFuclaccQc07uEUw3fYySvmB2GHCptsTK2awbH7tZglfhxb4no9l6LTwj6Pa/E/
	 SdgqVQvjCKI2KgIYn3gbaVBQI/lgNLTWRb/gqYJViadsDVzjQgyYmb5rj30IB9Vdmqty71ymQWye
	 +RLOX8EvgEgXnbK4rCGd5S+GoXYIQ9+YsRkh7JYjekhypBov1wRQRux/2d1Zh87zM934UOiOOzgx
	 tHdj8PalM2DnwsDU1hykJ70AGJgoxhcj+0wD+Qb6VxU16UoPM/rS6glloKtDVmEgM92O3CXKfIwr
	 Ul8nBVj6MNFEJxdnmJfIr/N0xdlYm6yNMQkok/Ne4PcZHXj+N3SQsEYjk+R8c8mQkiNsnNN96L88
	 qXOdPEcz09k6BlO0275UQI5zDmt/U1MsCXbBZWe0ufJu66C6j3lLaUa34Hu7wRQOcAFt/MteWmcp
	 BU6KqDlIM9V5JeAGspikLb2pO7xV+j2/4nirPZkrJB3WTR/c+zaDlr671DLgWYnj7vYVuZPRFxbg
	 h8rblIXeK9ajIvdLppOz5/7qMyZBxkzKI2g06bE55WZInIurUwMkyc6fZiEMcE4As1Zl1fTQbdMM
	 G/ekZBUFXIl0eXBcQILqi9h9OXhUv9yCJ317q9ZTg2vKCREaJn99qE42eMnAsYgKiD7Vf0R57g3w
	 nYMDM5IpOSujf91Cn1oeGRUWqK28NlKNcqlVzccFmlMBFslp95
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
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
Subject: [PATCH 0/3] pinctrl: rockchip: fix RK3308 SDIO WiFi by setting I/O domain voltages early
Date: Sun, 29 Nov 2026 15:14:00 +0800
X-OQ-MSGID: <20261129071403.4890-1-daabu@qq.com>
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

Hi,

on the RK3308 the SDIO controller is only reliable at 50 MHz when the
I/O domain feeding its pins runs at 1.8V.  The generic io-domain driver
is probed after the MMC controllers, so on boards where domain 4 has to
be 1.8V the SDIO card is enumerated too early: the bus either fails
with -84 or only works at a very low clock.  This is what happens on
the Sakura Pi RK3308B with its AP6255 WiFi module.

The Rock Pi-S solved this by programming the domain selection from the
pinctrl driver, which probes before the MMC host.  This series does the
same in a board-independent way:

  1. document an io-1v8-domains bitmask property for the pinctrl node
  2. program the mask in the RK3308 pinctrl probe
  3. use it in the Sakura Pi RK3308B DTS, together with the 50 MHz
     SDIO clock

Tested on a Sakura Pi RK3308B running 7.3.6: without the series mmc2
fails with error -84 and no wlan0 appears; with it the bus runs at
50 MHz and the AP6255 is usable.  The same property has been carried in
the Armbian kernel for the Rock Pi-S for a while.

Note: the property name is not vendor-prefixed.  I am happy to rename
it to rockchip,io-1v8-domains if that is preferred.

Abduwaris Nurmemet (3):
  dt-bindings: pinctrl: rockchip: document io-1v8-domains
  pinctrl: rockchip: program RK3308 I/O domains before SDIO probes
  arm64: dts: rockchip: fix SDIO WiFi on the Sakura Pi RK3308B

 .../bindings/pinctrl/rockchip,pinctrl.yaml    |  9 +++++
 .../dts/rockchip/rk3308-sakurapi-rk3308b.dts  |  3 ++
 drivers/pinctrl/pinctrl-rockchip.c            | 37 +++++++++++++++++++
 3 files changed, 49 insertions(+)

-- 
2.47.3

