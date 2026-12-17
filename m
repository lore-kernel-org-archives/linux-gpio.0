Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484964;
	b=HzZvFMUiMQ33/ufwnHDLaEpIowNt7FHoZdszqUQs4hRCppVJpliwKmaWOcxjEcQMm1lM
	 njuqVIPpOCH3urZ7WBbR38J7iIYmKCF9LVZK34E4k7vQmr5N8qgCyCJpBietjZRRfM8To
	 wk49j3Z41AKuhyTzP3n6KSY5ZOerC/S7VqaW46+eL+M2MEd8zPjvmy/Tm1pP488fuDq/K
	 sBmot4e/yzUCVRlPH2qEXYKE8A/WnZYtY73ummuHJhaCsqRkJlVzDkqvFLSh42Na3/cJ1
	 aw97Ul1v4MFT+ygke/SiXkBwfBOYbNrx7H+xy1KstqcPdCaLnJdCrBTqP95DRjdlRnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484964;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YlfrmCssq9PW6cYCHd+83s7ElcP0Lx5yKChWz9h52zU=;
	b=EW0jlcKnZ0UGW3do0xTJkSCXni3ckmZ0ufZK5ofBlf+TUZ4iZyZBvjMXAwSaueOK1B4R
	 D10hZVe6QQ2pSM7wWnN0U2MXk6u1q6B0KfbGBPxHtFHjB3hRCNdtm0g7gFG6Lsdv8+1R2
	 GO+ziSjPVqyL2rV/TOLFHK9WydvLPsP/s2xNRdXAftxW2ejZbZe8e5upPSfB21f0HJ2IH
	 mjQNwTxpYXhZlNasAz6MlOee3yCju3pylaJOnzUEL5NPTHUeK/h19Pt0Ho1PjbIN8jQrI
	 E5ZqYfaznacAymvs8hkLHag0DPyoDoA40n4NoeyYkb4C44JNE7N41QAWUVh/tAMPEIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9YqyCEZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53D5606A31D;
	Thu, 17 Dec 2026 05:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9YqyCEZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797484964;
	b=cQeRIlo/Z+CtD9K3gv9htgR5cUY23+zuYSoIVIgcFg8ybjG+LQGWPo8ez964ez3XVYdM
	 8qKISuh8SKgv5JXYwlpx/bqW68Tr/2XxSAkuPAwsZaACEdMhJWSM9CbY0FEQiidou7Sb9
	 /MN7ZPEhT7jw2sFQeDMV+aqno2xG231afwXrX2NXHd1Ti9IFnW3xlx/NprTKsAjQss5BD
	 ba4P0Xn7ISzzG7ACvaEH3L3eXVPwyAHurYpGmDhJmQHKqydqdMHkAW4nqP7snQ3uE+ByH
	 Bcfpg4sWZUD/Zz5ABvbyl9kJ5y9Es7KzAK9wixyET+1xhUN8IZ3PMj0vnOK4dRJcgJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797484964;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YlfrmCssq9PW6cYCHd+83s7ElcP0Lx5yKChWz9h52zU=;
	b=IAUc4v+Z+Fe/++5iwce5wpetED7A3EKBtsfUggIAwJ0uUGW50w8OZrrzsv039uEh0c96
	 QpmIgItzZu6eKiA0WqxTd266jYNwYwtvWfdOJon2mG2voUHZKHjDjjshbRVKvKwLobcER
	 kizKSw91YTg/Gsh22cpTeF185caT27ECW0Su6C8NbEqOEW2DnV6BuNccgeEvXBfKkqaRy
	 JmoLML3YKg3l/2ZTuBkBwoCJAPjUZ9IQvfpG77qi1ZEGCWTV2EG9Uxo7O6LbkT83Xvso2
	 OdsmENZVPVTiT7djEQ55J92OxNjNrrHQ6ixpwgmr3E99wYoHBm/QYyJw+jRb9cCFHPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B47111F00936;
	Thu, 17 Dec 2026 05:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484964;
	bh=YlfrmCssq9PW6cYCHd+83s7ElcP0Lx5yKChWz9h52zU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=V9YqyCEZgCsuHBzfAkiM8JL8VQfhmJc92ccm+nI4OJwfE8kkrn0avyJfWAObBlPCH
	 X75S9BgExKAn3Q7ynhnJ+qm+ftMn/NYUeiNaj3/VBvXbsMBZNlI3jjHv96iaOYWn8R
	 vwowwhnWGCd1/UHyQbQ7BQizAQPxydP7nKYaiXdjznoQrWEbL20shjXgdnjTaAxAbi
	 TRVx2lNu9MGQD34KXskU4zSLYM2DXHti3zPN6oWPbuP14WL3C0LyEOBDSgnez+v7je
	 n7fM1u8XMZe3PqZO+FyxQWG24raiMxgrWYVIvHGmsQnLJxDBuINIXCqeFFRAPmQt2o
	 qAUjadwJJZZLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12BD954A85;
	Thu, 17 Dec 2026 05:22:43 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Subject: [PATCH 0/3] pinctrl: mediatek: add MT6835 pin controller
Date: Thu, 17 Dec 2026 00:20:19 -0500
Message-Id: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBtQM4muEi3CxhooE5UIorsnL
 d/i/wcyJaYMg3gg0cWZz1ChGgFum8NKyEs1aKmt0sriUWzfdhg5uJJ2lGR8p8i3xjioUUzk+f6
 H4/S+H10GwTdgAAAA
X-Change-ID: 20261216-mt6835-pinctrl-0e4f51ef344c
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797484962; l=2793;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=qC9yvxSna3b4rvfvWto9uKn311TSWxa1HN7zuD6TVuw=;
 b=MBmTjzVtk2LWJZ7jS1fr5rNCR/tA1smYbvRuGA4ZQGQeYA2CR4rbv1bGpl+GaJoxBNDFj460h
 xBBwjYyzmNqA3QW9sdVR67UdwGGeKEshEmPxJoK44Wf1ZRB57StwdNL
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com

Hi,

This series adds pin controller support for the MediaTek MT6835
(Dimensity 6300): devicetree binding, paris-based driver with EINT
support, and the DTS pinmux macro header.

The minimal MT6835 SoC and Motorola Moto Pad (2026) board series will
be sent separately and has no build or merge dependency with this one.
Once both series land the pio node will be added to mt6835.dtsi.

The register field tables, pin descriptions, pinmux macros, and EINT
mapping are converted from MediaTek's downstream MT6835 driver and
devicetree in Motorola's kernel-mtk tree [1] using a script [2] and
reviewed against the vendor sources. Differences from the vendor driver
are noted in patch 2. As on MT6878, the 20 internal EINTs without
physical pins (193-212, including EINT 209 for SPMI PMIC interrupts)
are modeled as virtual GPIOs.

Patch 3 places mt6835-pinfunc.h next to the MediaTek DTS files,
following MT6858 and MT6878.

Feature tested on Motorola Moto Pad (2026) (XT2575):
- On top of a minimal MT6835 series with a pio node: driver
  probes with 213 GPIOs, debugfs pin state matches the bring-up tree
  on all GPIO and board-ID pins, and software-triggering EINT 15
  delivers an interrupt to gpio-keys (hall sensor).
- In a downstream mainlining tree [3]: used for I2C (charger, fuel
  gauge, amplifiers, accelerometer), keypad, audio, microSD, and 
  GPIO/PMIC interrupts including EINT 209. RSEL fields on the I2C
  pins read back the bootloader-configured values.

An LLM assisted with writing the conversion script and running device
tests. The generated tables and code were reviewed against the vendor
sources and verified on hardware.

[1] https://github.com/MotorolaMobilityLLC/kernel-mtk/tree/MMI-W1WEOS36.48-22-3-3-4-9
[2] https://github.com/jimmielin/xt2575-mainline-linux/blob/main/tools/gen-mt6835-pinctrl.py
[3] https://github.com/jimmielin/linux/tree/xt2575-mainline

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
Haipeng Lin (3):
      dt-bindings: pinctrl: add MediaTek MT6835 pin controller
      pinctrl: mediatek: add MT6835 pinctrl driver
      arm64: dts: mediatek: add MT6835 pinmux macro header

 .../bindings/pinctrl/mediatek,mt6835-pinctrl.yaml  |  199 ++
 arch/arm64/boot/dts/mediatek/mt6835-pinfunc.h      | 1236 +++++++++++
 drivers/pinctrl/mediatek/Kconfig                   |   12 +
 drivers/pinctrl/mediatek/Makefile                  |    1 +
 drivers/pinctrl/mediatek/pinctrl-mt6835.c          |  943 +++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6835.h      | 2135 ++++++++++++++++++++
 6 files changed, 4526 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261216-mt6835-pinctrl-0e4f51ef344c

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


