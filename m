Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303148;
	b=FNu65NMrJQ5/Ea04c1zIV8oV35JpGdNFcTqP7SJA1PnzTGFBOk4Qtd6vcPrxw02U3gYN
	 bcLxUxLoyB+afTUw4h22GEHSbjlWJanNIaAxsNbqLDLphB8ofx1XZn51svJvRTw6EfsK9
	 sAip9XcErz3pzWGbr8XZQl2VpW5a9xpe3CbUQ7yljI/LTWWc7O90BBxyYg8QFJQWfqN6g
	 +2/RYcugRZ73PgEmoZpSI4sR+FBoQIYKUStELTt8SZ4Kw4cPu2zKNw+SXK6/uXRI3YzEk
	 in3F3q9jF1RCf8OLlemjYN8thY7sgIXsE3gWXf4rnE4vt4pErRDJZCkQZAE3PwmEBow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303148;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IacrpnM34iS3psBvpgWPo4+li+vhmAaOuOhvof7fEA4=;
	b=nET36NibktvAPLdb17G1VZByOA/iUS4D6pCwV0gZuZV2b0D7xYxN/I3q5Jm7Zuiy+gl9
	 46cXnhHfJ9OldxZh3lXgMe7IO+ah3JSw871pq/mteCAl5NA7oQd49GtxIHBb/+iJRCsvy
	 ahGguRmw1WXOUbIS5ULG3qJ11YywwJUw41WwqS5vY555aECyvwpqEPzuzXfROHbVTU4q9
	 PNa1ElGNV9iKYHyoQBQ9NuUupCgVJZWeL/erG6rL3i75jAtpdfe9C5nEh9UQyzlVk0uEh
	 LLG/++DJb42gjz0YjekC2KB9LhNhpV61cih24EfzT+0ctkZXkUAuBE4wHksfzscaPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Q7Uq58rY;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498F8606A333;
	Thu,  3 Dec 2026 13:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Q7Uq58rY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796303146;
	bh=f9PpVR01I04I+Gpg4lV9qQGrZkY/nZiDF/V1WcsSbq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Q7Uq58rY3BZBzDwrJ0FSOnIwW68qKsSKJpEcCcnx+1sEgwdpGP0u0WzCuy8yLU/cs
	 roAzGVb901D+4CXZz4p+fUkhd2apPGGkspX+ZdIntPH9zFPAJD/vWR3eDZUKkmU4zu
	 uqJopktQovk9vHX73x2RBY41mDTimy7BKyweePST7nycXO5pFts1orYMo0pdYgWVzm
	 ZKnMmzsNNBkecBKI1K+6ij9oNBgXcgNGO4V3Wg4H0S4TBvT9xjZmsSWnqrbiwQhYWV
	 m0loJJ0F0e3cNWYrDa4u5hTX4LzR6xOcibsUUi3JdKNhaoTbTE3i9wm16EjoKPvOKw
	 382xQhDyvOmkg==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C911017E0311;
	Thu, 03 Dec 2026 14:05:45 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 14:05:38 +0100
Subject: [PATCH 2/2] pinctrl: mediatek: mt8196: support PCIe functions for
 pins 169-171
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
Message-Id: <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-gpio@vger.kernel.org, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=f9PpVR01I04I+Gpg4lV9qQGrZkY/nZiDF/V1WcsSbq0=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEWknlnvfxcaYZc3WFyBxtLtnammgtOOWzBs7A
 XocNxKtv0GJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxFpJwAKCRDT67WWa7mR
 lg0cD/9KsdPpWKImRegm1+R4GYI79lA/ztG/UrlSP88eWkALsqzb95PlwRmH1eJo2z1GLpHg8gZ
 NxyTCrtNCM1Fl0O2m/dqooSuLk3zRXDqMJ0QB8yDpGmduOGMAXb7LP+2pG/jSh5rgOgFyU8bKKj
 yxDPcTe3lotcURjhXNy4rZT1snOqoOUku8nzYFqh20qto8wimPnIqtr5V2XGMH1IiSaTKBRGXll
 iM5C5JUdfOnDnZ/cebQlMuvaKB2CX/OD7ZPHbj2sIuvOHfKGnrWkQrE6sn5Rr7kJrgCZE8W54fc
 hNnQA+MhekbSTgAMxzS1uCNK71Kpd3/8tICxmN4jUvLuEAVOKLFH0n9HjFwnsRoIKfkgdNG94x9
 qEJFjuxhX7bZz7l1KdlsdTMOHs8c5swgXWti2eKsjzuYecq2cOg9V5Qc62te9ki2CzneuJSUlK3
 gc4do4KZlc3Djo6KUeqB00I4U2dIU8gs+zk3F1dqmSen+Lz/F56Wa7nv4y9mfbQPs1DRkFWMFwF
 xX+wADHZK77wgOy1Aj4xEgF/V620K7dSA3GGV67V7fXV/DIRR45FnULJ+85MfGuqDPxGGkfegXr
 iO973WkMVVNKYyBsbvEkSzYnu5V5dy1dGWvOmqqQ+rpwEfiFBV658v1uhqZWI2ThK6/9doa4ERC
 Zzn6hL1RZEvZeQg==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

GPIOs 169 to 171 can also be used for PCI-Express using function 6.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h b/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h
index c2a7e239a234d..58d7c95d67399 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h
+++ b/drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h
@@ -1740,6 +1740,7 @@ static const struct mtk_pin_desc mtk_pins_mt8196[] = {
 		MTK_FUNCTION(0, "GPIO169"),
 		MTK_FUNCTION(1, "SCP_SPI2_CS"),
 		MTK_FUNCTION(2, "SPI2_B_CSB"),
+		MTK_FUNCTION(6, "PCIE_WAKEN"),
 		MTK_FUNCTION(7, "DBG_MON_A27")
 	),
 	MTK_PIN(
@@ -1750,6 +1751,7 @@ static const struct mtk_pin_desc mtk_pins_mt8196[] = {
 		MTK_FUNCTION(1, "SCP_SPI2_MO"),
 		MTK_FUNCTION(2, "SPI2_B_MO"),
 		MTK_FUNCTION(4, "SCP_SDA2"),
+		MTK_FUNCTION(6, "PCIE_CLKREQN"),
 		MTK_FUNCTION(7, "DBG_MON_A28")
 	),
 	MTK_PIN(
@@ -1759,6 +1761,7 @@ static const struct mtk_pin_desc mtk_pins_mt8196[] = {
 		MTK_FUNCTION(0, "GPIO171"),
 		MTK_FUNCTION(1, "SCP_SPI2_MI"),
 		MTK_FUNCTION(2, "SPI2_B_MI"),
+		MTK_FUNCTION(6, "PCIE_PERSTN"),
 		MTK_FUNCTION(7, "DBG_MON_A29")
 	),
 	MTK_PIN(

-- 
2.53.0

