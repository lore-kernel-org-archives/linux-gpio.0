Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048462;
	b=GCeimXRrNFQHrrnKDZrOr14GTxa8P9/I78opqe3Kn23bBkjzklCxGorrd8ltqQsCVGI2
	 9h0Nm7RVvP27kcQ2yf8cEWOWYouayxDCGzSK6tXuAm9Wm0tGs4VVOQx0SiJJUXm7SIh+h
	 RC/DmWzCODLk4wwijH8zw+r8q11oWrWqv+F2bwAkjV0kOtW4zFvJyn+MRCUv/uVa+X5zN
	 1m6Pb4ILnpQ6JLimIYcuHH76fQTBXFonEbEX/9A5b2C99adbtnP0a5IpiRv6WbbhSHdiZ
	 DzzgOK9yYDMIQRBO31oyFU/oJJJJ7i6RhqoxlC5KKKYJ9Y1m6y1nF+I/9zfkZI6UTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048462;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=Oc6RfhqKrDrmVx/sAYgCiuiYjfzC7/kZHchy1wdA1lU=;
	b=bKlfXUNsaYmcsgZyjeaWWazTvY4oi8EMd5VkOlnIcX7UVJpH9koifbHEtM3CLzEsmOR+
	 Rs8TY5xdM7iuj0dQcuRK3IOAN0QoJ4TM8QpHi/TakgRSjNw3+YWLhZklLT6APSKX2FG5c
	 KJmJc1pBe/ujTuh8RMIqrIHL3YNJLhW7zUtaJXlXMYyleoJNGKYQ3LUQ+pDLwxtffP+9v
	 O3wcCdUuyI0OarAV62N2RkedRyoqxomDXKOI4uNtydzyhwl44BNJoZlZY2UraNx4/s/T9
	 PEf6ggwQFL2FpsLnQgHLaaZD1UrgVqZ7UAVW5Yvx97fHJY2nqNAHBo2IDnDBwtUoBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hVW1T3pX;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7535606A691;
	Mon, 30 Nov 2026 14:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7535606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hVW1T3pX
X-UUID: 413b70e6ecc911f1b9cf3d4034dccee2-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=Oc6RfhqKrDrmVx/sAYgCiuiYjfzC7/kZHchy1wdA1lU=;
	b=hVW1T3pXhlIuaMMaRrEJDDNmMrIsB1jDnsNl9WeqeojHjj3ShRrR8fzsaZx8jKMX8JtithXhu8636U9De9AujnqoQZ18B01ysGRcPbBL5h/G0a+1velZzAqGkn/F6kGF5CdRdlM2tDnOcl8dEycbYlFMKN/XRGWC66TVT1OdtUU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:9ffee49c-02c3-4d68-a87e-cd657cba5f3a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:72528c31-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 413b70e6ecc911f1b9cf3d4034dccee2-20261130
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <shubham.paralikar@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1482006480; Mon, 30 Nov 2026 22:20:55 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 22:20:54 +0800
Received: from mediatek.com (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 22:20:54 +0800
Received: by mediatek.com (Postfix, from userid 10034982)
	id 03DF620267; Mon, 30 Nov 2026 22:20:54 +0800 (CST)
From: Shubham Paralikar <shubham.paralikar@mediatek.com>
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=
	<ukleinek@kernel.org>, <Fred-WY.Chen@mediatek.com>,
	<Arnab.Layek@mediatek.com>, <linux-gpio@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v5 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
Date: Mon, 30 Nov 2026 22:20:52 +0800
Message-ID: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
Content-Type: text/plain
X-MTK: N

MT8901 and MT8971 boot with ACPI firmware and both describe their
GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
MediaTek Paris pinctrl drivers only probe from devicetree, so neither
SoC gets pin control, GPIOs or EINT interrupts.

This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
data to the helper, which reads the "ChipId" from the controller's
vendor _DSD and returns -ENODEV when the device belongs to the other
SoC, so the matching driver binds.

It also extends the shared Paris, common-v2 and EINT code for ACPI and
for these SoCs: resources mapped by index, ACPI _AEI event interrupts,
fixed-stride pin register layouts and per-pin pull type registers
(MT8971), firmware-owned skip-listed EINTs (MT8971 PROCHOT), wake-event
EINTs, EINT-only virtual GPIOs and bus-hold bias.

Sorry for the delay since v4. v5 addresses Uwe's review and the
problems reported by the Sashiko AI review of v4. Most notably, Linux
now leaves the firmware-owned PROCHOT EINT completely alone (no D0EN,
mask or ack writes, no Linux IRQ), which also fixes the v4 known issue
of it being masked on suspend. The full changelog is in the patch.

AngeloGioacchino, v4 reworked the driver structure as you asked in your
v3 review (pinctrl-mtk-acpi helper, one driver and Kconfig symbol per
SoC, no ChipId table, no mtk-pinctrl.h). I would appreciate it if you
could take a look at v5.

For other MediaTek SoCs, EINT init now acks interrupts left pending by
firmware and sets D0EN only for EINTs present in the SoC's pin table,
using read-modify-write. No behaviour change is expected beyond that.

Built and tested on MT8901 and MT8971 hardware.

Shubham Paralikar (1):
  pinctrl: mediatek: Add MT8901/MT8971 ACPI driver

 drivers/pinctrl/mediatek/Kconfig              |   33 +-
 drivers/pinctrl/mediatek/Makefile             |    3 +
 drivers/pinctrl/mediatek/mtk-eint.c           |  286 +-
 drivers/pinctrl/mediatek/mtk-eint.h           |   15 +-
 drivers/pinctrl/mediatek/pinctrl-moore.c      |    7 +-
 drivers/pinctrl/mediatek/pinctrl-mt8901.c     | 1482 +++++++++++
 drivers/pinctrl/mediatek/pinctrl-mt8971.c     |  108 +
 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.c   |  153 ++
 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.h   |   17 +
 .../pinctrl/mediatek/pinctrl-mtk-common-v2.c  |  181 +-
 .../pinctrl/mediatek/pinctrl-mtk-common-v2.h  |   41 +
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8901.h | 2296 +++++++++++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8971.h | 1676 ++++++++++++
 drivers/pinctrl/mediatek/pinctrl-paris.c      |  125 +-
 drivers/pinctrl/mediatek/pinctrl-paris.h      |    2 +
 include/linux/gpio/driver.h                   |    5 +
 16 files changed, 6359 insertions(+), 71 deletions(-)
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mt8901.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mt8971.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-acpi.h
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-mt8901.h
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-mt8971.h


base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
-- 
2.45.2

