Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797085529;
	b=njP1jV1nMQ5CG70gYcExqdkgCVVs0Ns+uPDZkFSHipTIDO+Ll0QI66AN9saT5Ed0YVl6
	 j18yxT4nRorOP3rm3Gfhk7JX1xmqo+ALuySnW1g1MRnw3v1PKQUPkSweGIAq304p7MkZ0
	 GD1hWHqJOcUdfsEyNGnRK414fPCYz8D3LMZR6BWoc8nccr+gkcH3R5ZMe/qVFp4Luz+B9
	 TdAdu/roNphtFxE4Nn98Qbf9JVdW+6rhhnlvDRq+ZpjaWXjHQ0XtT1K0JY4CIovX2SMtT
	 aPBHAwem4pfiFRR+pDQWVff0Tt4eC2Y8UH4aMhgY9aUtGKYCobUh2X5eOTSXNUR4F9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085529;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=21O05MYesubM8rIhfzIUp4NKY4I7dL6eHjiwCA0nChM=;
	b=m1cSBHUOmK60Jw1dX7AzR04Hb8L9KTwSbDuDb6fc1YC/hS+x2o2z/Xj4zNu6Db+yPSQh
	 58Qv7mqaicYgpJHPolBm4IYunZwI+47DeMgGAEkwccj/NufBOZx0C3/kEYBsa7NQMGB94
	 T/bj86t47Wo/5FoLvW2SLbK6CTc+aim8BOoW8HAvdLdIPA+lVcOSC5od0afYvNex5DIH8
	 lnlj9juTJnzGSae1rZglDOX6iST91ZIXMLygwIHsi3a3Bma2MZy+xPVJ8QEWy83f9SB0H
	 vhzfSU4uurlCE5jhprvDtus+cEroPlQVfN8jq6fHyf4AH7haeAsahVJjCQOOUuHInVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lz5dnSKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619F1606A32F;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lz5dnSKm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797085529;
	b=rCjkZHD4EVrCLR9zbmJFcNcqsFR7PHKvOv+Xrzx8l2ACtcKV93x/bdhuYV0QI0b05Yo6
	 1hhsVVGu+O/cKuqG+h0ZPJcYmJKBgrvSPHwi4PkBr8fQE87F1m6fB7L2bPCJKZeEg87gQ
	 NabNVs67BB+FIvxiJMtvytpjVysJCoxr971fMLzqih5+Qe5dBWtCuDBuD+9TJGqF5oJRs
	 /4aHXz2nKVRzYgSfC+Iq9+/IxcnVZSBpgK5Hjhb5uWAJk7d5mdK4NIHOtLxPP59gUFuZR
	 Viz5C46dMqZt17lK2G8Bao032uDTIymxxF8Fju3bhJEqfjlVXINi2fSpsBlL10rL8PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085529;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=21O05MYesubM8rIhfzIUp4NKY4I7dL6eHjiwCA0nChM=;
	b=oCgK/pJolFqevrzIIPfJgIyQHxMEXjQEuXHGWjfvMsx+zuErqoSJG2zuO1nmT7w9LezN
	 cVJZ1wo60hUSFXC6IHNoyEl4+Zot4ewDlXMPxqDofoEXhESR8CfHYhl4ZllHlNLOj2GKx
	 LO/Ot/9THDeiSi8HDqiAXubvb3pPgVc6bNjrDm5pxnfpG3SJ4S8ItVAx8mfevofD3WJrB
	 ioy9CLFQi8RRTXsa13vQOLKQoAfIDBMROAdQ7TT33Nhv+JHk0b/Cp24WnwHEMRIQGnSFq
	 gpB7xWIII9ZaoOm1ffH7F7Ccf4HOTU+wEe5XpyORVRh5FIb+7f0AHtprFeA/IzqtlVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 594291F01564;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085529;
	bh=21O05MYesubM8rIhfzIUp4NKY4I7dL6eHjiwCA0nChM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lz5dnSKmZx+V+l8/tGN2g9n6owFQQhvxFYPWtpx09VZHJsIH702S+MJyPf7PrPJ5C
	 e+OGzVzzZhEOn+jmZKaCSB3Uba9wpDMv7rk3bexFvQc6xzZ0yfTe9bwm9AFURttlD4
	 HaUVRWuGi822PdF89vglsJbyJCHxgDsZxrQeDdceIutchW2uHgCuxr+R7Ke6q0nOL5
	 V6gsFCmTNcYC2BduBV7CKf28r6UhWHzkWCkvG7KaR7z2+aAcXqi+HZgNMiNXKlz/pi
	 oaephBn22ixSmlsrweSvzeW+80L/B2E0Ht6MmogENQQlgE9bh2lCoATvk9ciuxYAzz
	 Nh/kx347YqflA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC95152F01;
	Sat, 12 Dec 2026 14:25:27 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Subject: [PATCH v5 0/3] arm64: dts: rockchip: fix hdmi on
 rk3588-h96-max-v58
Date: Sat, 12 Dec 2026 15:24:57 +0100
Message-Id: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33N3UrEMBCG4VtZcmxkkulPukfeh4hMkmkbsds1q
 VVZeu+mK2JZsIcfzDzvRSSOgZM4Hi4i8hxSGE95lHcH4Xo6dSyDz1to0JVSqpT+Q/Z+CPLtLG0
 MvuNnmiZyvSR0TYFUkEMU+f0cuQ2fV/rx6Wend/vCblq99aIPaRrj17U9q/XuN2P+z8xKgmSso
 dFgXd3iQzdQeL134yDWzKz/IA1qB9IZIgCHrBFMY24h3EL1DoQZAmO8J92UnttbqNhACnagIkN
 tZSyZ2lYItIWWZfkGaKxl260BAAA=
X-Change-ID: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33
To: Heiko Stuebner <heiko@sntech.de>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797085526; l=3098;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=+9Y/52QCDU1W3nj9wPgKwFdhCmkK7p/xkKXZhfIFdVU=;
 b=yywzHmYclb+llIAFNwNnM/20KkcBGjuFMX3356z+wdRPPq2uxVtOqowqyE9oh25FOX8uIkCgf
 IrfVoT0hOkKCroKv3NE3zO9X6ZpW/s0mZoPuxSVplcnGlFtl70BpmZX
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com

This patch series is an attempt to fix the broken HDMI out on the H96
MAX V58 board. On this board the on-chip DDC controller doesn't manage
to read the EDID with the default pinctrl settings on the scl pin. The
root cause of this is not known.

It was noted in the original submission of H96 MAX V58 [1] that HDMI was
untested but was assumed to be working. This is not the case.

Patch 1: Document input-schmitt-disable property in rockchip,pinctrl.yaml
Patch 2: Fix HDMI by disable Schmitt trigger input on scl DDC bus to
         make EDID read work.
Patch 3: Enable HDMI sound on the board.

Tested on both an old Samsung TV and a more recent LG.

Also note that there is no schematics for H96 MAX V58 so it's not
possible to see where they screwed up the design. No other board in
mainline require this type of workaround.

Based on linux-rockchip v7.5-armsoc/dts64 branch.

[1]: https://lore.kernel.org/all/20250108-rk3588-h96-max-v58-v2-0-522301b905d6@gmail.com/

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
Changes in v5:
- Explicitly disable Schmitt trigger (Sashiko)
  This is done to guard against boot loaders that may have turn it on.
- Add tested-by to patch 2 and 3 (Viktor)
  Note that I have kept Viktors tested-by on patch 2 even though the
  patch is changed since the end result is the same.
- Link to v4: https://patch.msgid.link/20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com

Changes in v4:
- Use label override on scl pin (Heiko and Sashiko)
- Turns out that pull-up is not what makes the DDC bus work. Just
  removing Schmitt trigger input makes it possible to read the EDID.
  There is obviously something wrong with the signal integrity on the
  DDC bus on this board.
- Link to v3: https://patch.msgid.link/20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com

Changes in v3:
- Drop DRM patches since its possible to use dw-hdmi-qp internal i2c.
  Thanks to Viktor Oreshkin for figuring out this.
- Add patch to enable pull-ups on scl/sda.
- Link to v2: https://patch.msgid.link/20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com

Changes in v2:
- Select DRM_DISPLAY_CONNECTOR in Kconfig to prevent a possible eternal
  probe defer (Sashiko).
- Rebased on drm misc next
- Link to v1: https://patch.msgid.link/20261118-dw-hdmi-qp-bridge_attach-v1-0-e370920bc7f3@gmail.com

---
Joachim Eastwood (3):
      dt-bindings: pinctrl: rockchip: Add input-schmitt-disable property
      arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
      arm64: dts: rockchip: enable hdmi sound on rk3588-h96-max-v58

 .../devicetree/bindings/pinctrl/rockchip,pinctrl.yaml       |  2 ++
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts         | 13 +++++++++++++
 arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi          |  7 +++++++
 3 files changed, 22 insertions(+)
---
base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19
change-id: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33

Best regards,
--  
Joachim Eastwood <joachim.eastwood@gmail.com>


