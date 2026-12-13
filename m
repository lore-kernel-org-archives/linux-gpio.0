Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180641;
	b=lEJjuzMRlSryXjU5bm9EbncW1i5tbq3hWN7omc7fsGvVSGLTV730Q11vBBt8oB9RVmMh
	 jwtz2RO5WJLtQP5iwH5VvHEv0WkO3KqjA8072uSPa6/UsA19e+FCEyaJDGoCE8u0dYjmu
	 VlQZMaXQN5ZnxS5QIRlnvNAlfXOViyg9F46RCNzViE04xxmXeVCJwDWnAr1uHpH3rLBHi
	 DfxwcKu/g45T4dmBPZu1X9cIgH/sKe55OepVqu15SfRzHvi9qchptnzItAWCWLPzCeC5+
	 kuVt69MS/MiKhzY0KNoLtdy32tG8oBfOKC2GYJPN0Q/qGhWfoWjWCPB829L9AYjA/Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180641;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OxhYcGKGBzXFPPOggSU2akrFCKtVVtOG71kdreB1vkQ=;
	b=UUeG0GtjK3gMjxm31xFadqNo5oxm67NMpluTsAeP2Y9y9N22ZjKLPCz5M/8hXQldGQoj
	 /hi7PV/EiN1hrbo6C2Y/6U+/lCRdeTbS4liQNGrrCS6biZ5wT7TSobbBlb5Sy8Z3cW5ca
	 8fUIUX9ubr+vtez6jTfEJunWZDMwsmDbGfu0zz9tJ/pAJw2dTujAi1F771HGpD506Weif
	 k3EOBwPmK1nfrr0qYmi6HoUuzPbPBbLn/sjafMHAPIm9aZRutRnrNe4tzHrlnQny9KyDr
	 XNb8jod2L/DoPIvU0nS2dzTl0lipGT05bEDMaf/fzvO3Im/t0gh3I4o1jjU6Neqc/jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+ZBWf8H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC335606A684;
	Sun, 13 Dec 2026 16:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+ZBWf8H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180641;
	b=iNO2GPZFTjxn/PJOGEOFi1Ao9/MP3A8cpJ/0QzRMIzze3y4ED/FKmY4DL8MH8OTMbrru
	 gQZ8aaUKXwBWN8y1hBfFDIVLy+uQgpBQT5FsKgFeu4WXCcoVKmt2/+iyKXzYzH5J/UcqJ
	 JK8osdrfDPah+/YuGa59UZT5TEf+6okL79rqeOw+fK8Gm7oEMrsaVlfSWAgk5XbFiymMr
	 UAXl+tLpfoY5t/6s5HSdHJQyMG+60RqqnuPaADvIZ05vO4c2tmlGU/oWRLjd8IlqXMn0T
	 ogxSH4h6cXOHOmtOX/eAwQXI9IXTQWLd7r2/28s6SrdrUJ7u19mWyngRecwazVjQifQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180641;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OxhYcGKGBzXFPPOggSU2akrFCKtVVtOG71kdreB1vkQ=;
	b=hw7pnI+BUnR0nAquMY6fFKgkP+5zWRDgasYV6IzEEJ52K7B4CYI+H5yXBpDDvRUnB/gP
	 UWUPg+5FaVPbNv+wfcOc91XXOzzf1FaskQhnJ+jb02/x5IABiZHrgYbZPPUCUpUpcg7Nw
	 DRl2aErfzmjsQ9UTPbhKN7d/yhoukLdt1It7pp2+8Ai78YiIJOIxyn9Cd8hY+jGP9OSGK
	 QgggRUPKDryvj4AgtRGDp8iVCq8ept8EaN+evtaZxoxZD5pjp1oyDnL+xjDZ+qZMDNeYw
	 7Y82FCh9LS1LZLa7pZ9uoQdZVJ8cVYfUYDpS6K7+N7JRT1k6As3HmZEgMfvMTVrwEqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E41631F01562;
	Sun, 13 Dec 2026 16:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180641;
	bh=OxhYcGKGBzXFPPOggSU2akrFCKtVVtOG71kdreB1vkQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q+ZBWf8HBOEa8/126elinZ4pXnmuCSSPwK5NFtQ7hlj1cXZQQ6ApnzpAsqVWmPwuR
	 LEs+slmLXAZBeCs9t7Lh6f4SiD8D413dL30dSzL807n6rbm77jYIsbg2YNwLRu+OkO
	 ZKCT/h1CpBx+szbCim1u60EmHSGSqWGQI6MbLKF8MjGfHAqZT90WG0UZbOqMC2ZARq
	 sN5tiDxFbfMwEehd6t+6d5TzwOwMCU1aKJJn74kDKxXkNhgzriVns4TG+nuPEMGbbf
	 zOPDt30EOKjT98OjPzlR+p1dQYX4jAph0Q0NVexZ1e43S6bhHkGnlnI+2H0SZPqvzi
	 cOwVjtYdRV/pw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7507A53596;
	Sun, 13 Dec 2026 16:50:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH v2 0/3] pinctrl: mediatek: Add MT6983
Date: Sun, 13 Dec 2026 22:20:38 +0530
Message-Id: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU2nmJq68h6ERS2DjFFK2tpIC
 HeX4trlS95/f4FIgSnCpVogUObIftxAHSpwgx3vJLjbGJRUGhXWwhZdTDy6FJ7CdPZEZJw0nYN
 tMwXq+bP3mvbH8X17kEslUoyBY/Jh3g8zFu9fO6OQAnur7Rlr1MZcZzt4f3T+Be26rl9ECsb5v
 AAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180638; l=2050;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Z+6rJuMfUM6D3Y8hEzT19F7vpgLuZqasDONXqvc7brk=;
 b=NFHRDjYYEgaA1X9AOtIg43N81kqdtjV0eh8hAm9JSkMo50GTZj7GPrC45YT8Itb5XYAnvbTJU
 mf2O2rstbJ2Cjb2AGzrV54ktR7jSjEhKaE/xnDLtjpKR/0om+PZ9P4W
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the pin controller of the MediaTek MT6983 (Dimensity 9000), as found
on the OnePlus Pad. Its EINT instances aren't numbered contiguously, so
the EINT tables are first sized by the highest instance index instead of
their count, and indexes without a pin are masked if they ever fire.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Changes in v2:
- 3/3: one PIN_FIELD per register range for mode, dir, di and do, and
  range initializers for the pull types, like mt6895/mt6878; the tables
  shrink from 1590 to about 900 lines. Generated from the vendor tables
  and checked to be equivalent pin by pin (Roman).
- 3/3: size the pull type table by the pin count, so that pins 234 to
  244 don't read past it (Sashiko).
- 2/3: pin_list entries without a pin get a sentinel, and the handler
  masks and acks such indexes instead of handing them to EINT 0
  (Sashiko).
- 1/3: document the 245 gpio-line-names of MT6983.
- Link to v1: https://patch.msgid.link/20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com

---
Venkat Yadlapati (3):
      dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add MT6983
      pinctrl: mediatek: eint: Size the instance tables by the highest index
      pinctrl: mediatek: Add MT6983 pin controller driver

 .../bindings/pinctrl/mediatek,mt6895-pinctrl.yaml  |   21 +-
 drivers/pinctrl/mediatek/Kconfig                   |   12 +
 drivers/pinctrl/mediatek/Makefile                  |    1 +
 drivers/pinctrl/mediatek/mtk-eint.c                |   35 +-
 drivers/pinctrl/mediatek/pinctrl-mt6983.c          |  910 ++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6983.h      | 2921 ++++++++++++++++++++
 6 files changed, 3892 insertions(+), 8 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-pinctrl-9da4ee9c09dc

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


