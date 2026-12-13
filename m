Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150815;
	b=VUstmtrtrz444Sg+f1TRxWRbMHzOWKObT838ILUJk5u5Yl77Y+XfZCC5ju8stSL/CIwm
	 +eUr4/VTaSAVYt3m2OV+xja+f4nBy5+8CqXlXdG/RUqXI3ydU3FS0tx0WBV+L/iiyQt4n
	 FD9i/REmt5vJm5TLMP3QmMrIO7Gu3E1eIGjzlJqGTnjFWWhYHI0qdGL3zIBeqpLt5VaVQ
	 e135gQEnjHqHO5YVc+PzXu0OasEgPbBiupGBpmbO1T/deuOx7ejVutFg/in1DGEeHnHbl
	 PXkg6R7mvnp6EEHqolgiHw0IxrUjfo2CgOWdKwzO7ZMQV3sl62DRhQdmdA5NIQ8XHFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150815;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4Ep8S5DYXRhxVtAaqR5reuTvPDn8n8F0Ef3/eLeBQjQ=;
	b=gl2MaHTGC6Yk88VD3gXFto37fvEcBfwWV0DtG/k1unbFpJ7B9GGAc2swNflJzxrLHi/S
	 AxAbRSOn1dsujE0nmnCOTJcMyfL2RF224MYb72ZhzP8J5tPmvW8y58V8/WmNjYO0bwe2A
	 wz3Sa0Dq6+P8/cFzfr7GM78SClSgBRO+ksh7sTIMeO8mo0R6CoqKsOl+2vDI1o01vM5bG
	 vyqzZdQqcG2dSpbQ7gC15+lt5dhvc9OSQ3u4HzYmXBvxEY3sXg8SJVrgPq8skVBFXiFo2
	 dxl1mxqdpvynNgVczeUdKaoNdh1AW8wyQnXjQjrG6B1c0C8s133jGVGCHXEWc1aW2uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzPoSjb1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB11606A32E;
	Sun, 13 Dec 2026 08:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzPoSjb1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150815;
	b=dRkSkEVeb2MxcvKqomPEKXLV8vleNTODHghDJqvDbTEgKsqCweCvOujlHhQ+Njg7zk9E
	 OJ6GTVjeOAYuyC+jfWZDykek2NRn48fj4HEMOKsOocunuhiCdew0lEd5i2wHevsACsAf3
	 pe0kXFhplBU4BlLvp1I2eZrDPxDxSkYCNm/W+z2cKtgVNM/G0mWsmBlXzX7PA5+OGDqOg
	 lgOBcjPeEEdiqmPpsWY/mFfO9Hyh7DpGiTs4yKDAKrYVlnEigv48q15c1YYJVf+RFeYwz
	 auTE8xu3pIHYwPYOdaDkAOozTiH2Rnj+ACs/BCJIVpVb584NfGyeu05jgyQQTwQXehg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150815;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4Ep8S5DYXRhxVtAaqR5reuTvPDn8n8F0Ef3/eLeBQjQ=;
	b=pRhxd+l0X0dxyDslpFhcfYzkGX/cgc3eHzhFfMT96VVon42LngdRb1qAfHjqzLvXueLG
	 hfntmJIbGYxgGilCDY7DjCzBXm8CGQpnpN7xD4s7SIIg+RYAdmQ2E/USBJBOAX3EO2AR9
	 PjiY9UufpKlusbRa6XK5Y/5PvfISCNv3laKnMpAnH6TtT3NN+1HQNm3WJln+gl/U//MdE
	 4WgO1VMCuJtu0qcfg7BevRZwP+NnQ/Bba5PDC8k3IlRo1ZStdQC19XlEp8n6y+8voT1Jl
	 k68MY4b8jyKpX4vOCNciUXsCKwPuaWnuZ6gq3HoRP6hcI6UZ/ZzyHjD64m29dmbl1bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A7EC31F01563;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150815;
	bh=4Ep8S5DYXRhxVtAaqR5reuTvPDn8n8F0Ef3/eLeBQjQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kzPoSjb1Sbipjo89hSSQ2hu29ZiYPgQCv7ZZ5dddes8eaYQExFDSVf2ObxBbzOlzV
	 AY8nGl9G9Sqm2dXo0ybQfCSSbnLBv/p5iHR5huMt6D2BZhybhpU8xQa+LO2b1yifaA
	 cnPoZeR0Uz7x/obx3FqrkzC+koaBVNwQOz9UBSfJHf0RAy1XtQDkImow8DvjHe5Pny
	 qFQzKVhxZPIl855CYj7/FVT5rdlPslFUVF7FfXCEt393wGkbvWPOD9EFk4eOh3ITm5
	 sPVAJPB85euQdpr5BNo2XK2bM5DDwi+Nr7Wl0LzfysOCA8EO38NBbthspeldNVIs0R
	 pmiclMzDCIlJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33051532BF;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/3] pinctrl: mediatek: Add MT6983
Date: Sun, 13 Dec 2026 14:03:31 +0530
Message-Id: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBTG8VfRubaykZpXkYs5OzjSaENqeXfD5
 a++7x8hkGcK0GQRPJ0ceHUJMs8AJ+NGEmyTQRWqlkqWwrxzsbHD3S9CW1MRaSy0RUifzdPA19d
 ru9/h6GfC/Y3AfT/Fnn9KcQAAAA==
X-Change-ID: 20261213-aries-pinctrl-9da4ee9c09dc
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150811; l=1306;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=MQbEHdkks4e5hjOkze7CWdBjjhbuKduoYb3YuJY0zSk=;
 b=YIxGDevaaO9Ew/rQuHtr82zFR3ZlmEaaaUeyEzBqkChkQZ5Pwml6jt/mBA5C561H0BubccB+J
 tdun/Sh7dziDYICXCInvPP+9O4c7YxVTOEefqV3aiixXgJFfseAYRqU
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the pin controller of the MediaTek MT6983 (Dimensity 9000), as found
on the OnePlus Pad. Its EINT instances aren't numbered contiguously, so
the EINT tables are first sized by the highest instance index instead of
their count.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (3):
      dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add MT6983
      pinctrl: mediatek: eint: Size the instance tables by the highest index
      pinctrl: mediatek: Add MT6983 pin controller driver

 .../bindings/pinctrl/mediatek,mt6895-pinctrl.yaml  |   11 +-
 drivers/pinctrl/mediatek/Kconfig                   |   12 +
 drivers/pinctrl/mediatek/Makefile                  |    1 +
 drivers/pinctrl/mediatek/mtk-eint.c                |    8 +-
 drivers/pinctrl/mediatek/pinctrl-mt6983.c          | 1590 +++++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6983.h      | 2921 ++++++++++++++++++++
 6 files changed, 4538 insertions(+), 5 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-pinctrl-9da4ee9c09dc

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


