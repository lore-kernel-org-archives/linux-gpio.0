Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429843;
	b=Dip9B/POx+26joaJ543zeUECFR6/jyDfarbErXcYfWwylsu1GubFbSof/a2Hh9XEMjHC
	 lSPRAnhiSrDVd7KWqPMpOfvEwT6jGgJkFGOUZRLQFAg4cdo/dXTbnnSw9Ln7FpWzNeltN
	 90Htka05kJJ81259b1N+N2UL5JesPUkpd1pLrdvUQPk/CMlfGUxTZL5BQy3zBwWxkHvli
	 mrnCqe3fbf/1g9U4uPrENQnGioW5rijl8HaFHe+7LpTF7MZxXC3XTBQ8LrlNdFX/8Bxv2
	 bIw5Pi9bG6h97ogkZuPynBP2hSHQIFpIFPcQLYOhdlD0lL+mhMdK9d2F3e1abjHWZzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429843;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0xdOF4lYQRfs/cUSjXBGTe5gDXRBTTGvk64JjNdo5pI=;
	b=V4AhxMmjX2AmhsAmvT0WQT7ElqwvOGM22gmQuvoOqBkyOsyIT/jrsAZauHKb39qiU8vi
	 yahFeZcPk14H/uhWpTliIY9Xa0R2kzowKHzD5pjGsfYNG/4z5bSYn2YQDwTQbv0+iXgi8
	 mySKUyUM2FljJI8YzpxO4uqeGVVnlB5sKY9oJxwjntHzwbOajJupUrfWnR8HEuaIrVMK5
	 wvZ0i3biIRJ/O9eTa/DsxHwUBZm/lQfoI8VUBpWdzDDnzLFUBW3wilviB7gj0kPpaRiBM
	 TLv9eTX5rcSIqKcZY02ybzThUHpil6XBPxhhGB/rfWZU9bjsJyFp9yGrEUJXK0ciKzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHQjB7gF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734DC606A31D;
	Wed, 16 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHQjB7gF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797429843;
	b=UHPSJKC4Z1Y8EQvHN5OyTDUmfCOaRGGNPvh0JJa3q3osUtchvXZvrAT2SH5YHzFIUpEq
	 MJVTpanyFs3+fWufZPm1lojEVtH37cmhd589SstpylnNxA3Zj8Hap0h3NioNMLLZsyoVh
	 RtC53DGX+sCPSVJ7rAVGe5wQ2v5wu0HSTbVRJfhXXI2434bBRLgecbDLPu3b62rKHbpb6
	 AJ/bLl545GGuiomeDexrAhS0xsEcAqow5FJ9OOSC8h4r9DUaLw3bhPYgdwBJFefmV20WA
	 giLi9lfg0q13uRIwnfZ4y4qm3P7OUYZUjObtC6j0c2kWGdB0HbWwqNYOOksZpUgLeEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429843;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0xdOF4lYQRfs/cUSjXBGTe5gDXRBTTGvk64JjNdo5pI=;
	b=MGfe4aEGgHi4IP8hvD1fK8wjgqJYAqQZKVNLJR4Ksz7cJQKyFQuQxVU4Vl7iAMjSQeMA
	 pne1IFGqZx+N6wFEWc7bgy4MFjtydBG5JwBlX9OyPkPM+C424mRN4kWZiWwgMrvZrOpF+
	 4lx+yBLoa1EAFwC7tJC5XNvGMaJ2qmaXJ19Xrj5mCePUKpyagwxRg9Hautie7Adit9s2o
	 gS2MAwPAniEUKEQxA/aLz0kY8bKN6YB8y1DPNXuMSWADiNOo6OsRSYAbmGC3FXY3JYx6G
	 2P4YBh1tVJ8Jqj3I3+tqwAXjujj8tET9ONChtoOVP2fCQHSDCTrAcCV+l/NaHf212Jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 796D71F00936;
	Wed, 16 Dec 2026 14:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429843;
	bh=0xdOF4lYQRfs/cUSjXBGTe5gDXRBTTGvk64JjNdo5pI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LHQjB7gFKc7VyGItODJ7cUH7mE2jWaKiPfhlW4Rp2MNiw0EX9B5QP84kptw6mMaxq
	 GEsZ8CIhtcAz4h6IpCbEN1sw93sqLbImJkKr28hLuOuU19bhrRgva4uzicc0yyK/O2
	 v4ckcsrMFHFTpjxvQDZ8oFe2BNw0uYifLIJFt5/fql/IRsmEmywdi3XptwzoBd/3Vm
	 IlJs0XRWep8M7tbH0FRfrNuoxfCR1xl1mVLMhTKRZ+BtJanSiZztQxjcGVFCQvX746
	 OULpwxUBkXcpk7GOWygxoZy6jmspNjUkBP+fhA1A38t80OZvx9rfgUObahS0anUMDm
	 TOMrVetEcRyDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA72E54734;
	Wed, 16 Dec 2026 14:04:01 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/2] pinctrl: mediatek: add mt6768 support
Date: Wed, 16 Dec 2026 16:03:00 +0200
Message-Id: <20261216-6768-pinctrl-v1-0-aceb5f9fb2fa@protonmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVpG61yFbGgBiNS0iIScXfF8
 i3+vyCgJwxQJhd4PCjQ4iJEmoAdGzcgoy4aJJdaSKGYzrVhKzm7+ZkZpZAbW7RZziEmq8eezm9
 X1b/D3k5ot/cB9/0AxDwbKXAAAAA=
X-Change-ID: 20261215-6768-pinctrl-855e08c9b470
To: Sean Wang <sean.wang@kernel.org>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, 
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Andy Teng <andy.teng@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797429839; l=998;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=nFVe/pwuJoLzBJZ9GdCXs8fxHZPfapuwpbnVlY3OUdI=;
 b=U0pam2Cn3ycVj9oLeC3vg0QmEB5ybeYicHw8Jdg/SLpqXJu7h/PKq68kWQRDI4aWhXFKTgGRe
 xu4agtbWtyZCuNjfxTAbklnqRv0+tTfJog9RHf04kNsntf++4PR118V
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

This patch series adds support for the mt6768 pin controller. It was
tested on a wide range of pins on Xiaomi Redmi Note 9 and Realme C3
with no failures.

Based on next-20261215 tag.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Roman Vivchar (2):
      dt-bindings: pinctrl: mediatek,mt6779-pinctrl: add mt6768
      pinctrl: mediatek: add mt6768 support

 .../bindings/pinctrl/mediatek,mt6779-pinctrl.yaml  |   33 +
 drivers/pinctrl/mediatek/Kconfig                   |   12 +
 drivers/pinctrl/mediatek/Makefile                  |    1 +
 drivers/pinctrl/mediatek/pinctrl-mt6768.c          |  809 +++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6768.h      | 1723 ++++++++++++++++++++
 .../dt-bindings/pinctrl/mediatek,mt6768-pinfunc.h  |  958 +++++++++++
 6 files changed, 3536 insertions(+)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261215-6768-pinctrl-855e08c9b470

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


