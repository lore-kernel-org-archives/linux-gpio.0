Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303146;
	b=ShuYSIgL4WjiKI2M2St1ipRaPLzak232ZtdRRhcGpZOj+zIQ+KLWY+3hr6p23XLYJQjU
	 Y38d4TQlCNdEYYzOMRzumHkqYg1YQiFQjOEeEleu21maIbhz4miFM4zmJsnkdRyy9Bj7I
	 /jmNR896fejNUesc8RjgIBiaxP8CLB8BtCNbKBUaLVEyole6HYK8KQQVM3GI/u9/miVo9
	 AB8DWIIAR1VjpGpIhxLS0pUVp4b/4XMEFj5yN+MGGliLJ4IsIEzhNvlzvecdmPm4Cl4JW
	 Eh6MeXboQ+cI5otOFNIgT2QrulxXdkTFVKL7kZQlVHL4yWMMpICbgHFmYuyLHNMguCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303146;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YYyl3VRgcjPo3QWicC4efWFbgkbp90vN+OucOR1OX7U=;
	b=hVyEP9tS8P/9TJU/cF9G1SjLbUMJRCoEARXbzz3mT9Eirdgj8hgSLf1o7L59zD/a77Yz
	 02RIuNlHa6EDdWnzWEyDoAN+cJmriXFH303PxgSwJBGyFQZRb2aU0w+CJ9eYe/Hi4Wf+n
	 ntOhyMVblxKR2KX5b6A2VNzb/J8Unfm1lDGOA4FxgGa5zAMFCRJd9UyF7dA2MdCgjLiUC
	 ZWGYZJ3NlSpYa/J87bNf2Nb4ZjtQ9mfuzAsn92bdeVpbSon/jgEkW5KS6BV7dbRvabGrs
	 DG6oDAvpPAl/jIUbggDBz8ZGECNqM5xuFQeKxfm7d8EofDSJVibE9qoTukYrytRhScQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YDCHKcS6;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1A3606A322;
	Thu,  3 Dec 2026 13:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YDCHKcS6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796303144;
	bh=FVOik+cAg4qi9kOumwpnIsuHxwJtE5SK1ka+TMsnxGY=;
	h=From:Subject:Date:To:Cc:From;
	b=YDCHKcS64EsYevRvekftTnsE2zelduO1Xuzwp1WmE67JL8SJYBz2ShSkdksbLgeYT
	 jY5doBsCKHp+7mxp0gVrJucns0IKn4nHUXOIgh1n0pNOwtPyOonFEuTy8ePQqQqEl4
	 k19CKZKz+lm6lFpTO26TgAQQr1G57FNu5eDdRC8QaGkKSlNl0CJR23/iXmRZ7hcLc+
	 EmqoBTJjYS4C+FiP6J4swgwos3usXZ3QkSwAmlizOdc0WSuHVlCm8rALX79NFq/tgT
	 Qt6a6v+OHGFAJTzQ5u1Z8lYYaDmh7c8LmET4PwA+XphXznZuhgBxQ7Qkv1q/v4i2P4
	 fo7bHajvpg5Og==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B785417E0048;
	Thu, 03 Dec 2026 14:05:43 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH 0/2] pinctrl: mediatek: support PCIe on MT8196 pins 169-171
Date: Thu, 03 Dec 2026 14:05:36 +0100
Message-Id: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDtgIvh3ldKFTiY60saQRBHEu
 zety2/x3gmRg3CEvjgh8C5RVpehHgXQPLiJUUw26FLXSpcVflKruho9CaMXRym8cRitNp2tSDU
 GcukDWzn+1+frdtzGhSn9VnBdX2AOKF13AAAA
X-Change-ID: 20261203-mt8196-pcie-pinctrl-abf2d9f3c17d
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-gpio@vger.kernel.org, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=715;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=FVOik+cAg4qi9kOumwpnIsuHxwJtE5SK1ka+TMsnxGY=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEWkncjOdD782R407yGF5GzY4NmKeeoF2UlRe6
 MuKVk2tkE6JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxFpJwAKCRDT67WWa7mR
 lqr5D/0fft6XHftsQHPNr5M6RVA0ZJiAivO4PawiKO4QxHYKJuYFlqxt5draE0sx7rHhESBssV3
 SKBL+iN9nlrJX/6pxg3XlbxqByGy2KYiaBEBzg3rnK7no4Zg0xaNTEWKDpR7aemJS4sNb15+TdK
 5b5L0BM8PgA0eRC4UYB4RAJp/1sru2AsPCocAeTzG/QGb4pFznOrFQemEwZJwvSRHS0lWHoAFK3
 Tw1TZg+VFQvw8sqxNIccIRRTgK6BAGfKh7FHCk5cqp0ex/XND/4nU/yfDYJocRto+jP/W4AsOQq
 6kGrhG8Cdts13s0RkYou7/oGneQor8kLYYoHgDxUSgIRYjQH0l3ajFgu9SrKbNL3THTnM4z7CMH
 6zzf2tSwWLqw+csS3+uRxsTjVDyCOJTj6xbamDDsTsFVJ0tlF7rYLBTtivYTan84jvz5o5loI5o
 Ksh2QvMer6wGEjakyII23FrDXPonIQKy9MA+uzaarxTSa4IoixpH5+c1eRpyyRLAjOrCepcQN2k
 fp6B3McBT1jiloWFSUPwHwZaUIEjlyHlcvRWwzwLTxe2KAlH+5InC6DK2JF26nxBjSSqpD4vjNx
 U0t5FXJ421q/O5E86XMklU14x1uMUalcpbRiO7CyKqtDEtub+4fvmpd+Mf/pMiG9bzlbcB/2Sm9
 xx6Ev61ev+AKxmA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

Pins 169 to 171 can be used for PCIe port 0 when selecting alternate
mode 6, support this configuration as used on the Genio Pro 5100 EVK.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Arnaud Ferraris (2):
      arm64: dts: mediatek: mt8196-pinfunc: Add missing PCIe functions
      pinctrl: mediatek: mt8196: support PCIe functions for pins 169-171

 arch/arm64/boot/dts/mediatek/mt8196-pinfunc.h | 3 +++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h | 3 +++
 2 files changed, 6 insertions(+)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261203-mt8196-pcie-pinctrl-abf2d9f3c17d

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

