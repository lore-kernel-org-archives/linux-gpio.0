Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797772612;
	b=tgpp0D3QBsdEIxiCwr9kSz8fBtvjh0x3Zk/uDjkmxuUgm/4dvhArsQ3lTO6VN5261lYN
	 o+0yJzqUjOqGVfjOHFn+frrANF+ZF9ljCD4ul7BB/zvK3roQpDJgplsc70zELsASzoWRm
	 e/ssD4paHJE0jtIlmXTnyXRvH1fovp8pWnB210tDZtUZDtOS3Ay2oiydqnzpQtJCuI4w8
	 ySAsrQW8KoaRp7Q9RCfOAHWvxb1fWTctZ5FzofyS4fnQTTMBOLC84OKRFpuo+Zp029A1E
	 7X/fJkYioPz3q4Y8bQnWvVXTqVyVnrGiRj3ffbzaySDG5Y3OBsbUBBVqzzn5eU7rnQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772612;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EF7OJbJzV1QftLxvNn79n/ZZePo4xOGqLx3JvZf/GLU=;
	b=5gTsz1JPXY3ufYlFt3SxWSwzSq9Kt7KA8wslsXxnNq/QIVMwpsZFtNGvM++tTEHBU66N
	 RpuwUOIaPGYO5jxaBGetGDj7bUe64Akf2bAnPcxHxASnrL7eeAJHOk+bHH8Ls9auZZ5Ac
	 3sOwC8TbZ9hpPMPclHEDBLtjzHPysEFkfXkWcGa8cPZtpxZyLbe8+iQld/q2kdCUXATiE
	 xLFyAbjCvx8RPBFPApoB3n4Q//hY0K9NgR05CeW2R0fy6bNrskFctb7LTtWeQ/8rVDDBs
	 dh+K/yBYck02tlp3dBMhhiQcQl+rvF7mFZiG/e2GMnUxV0LJydNTuUPs5ggSTBqwC8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNJMNoB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A288606A31A;
	Sun, 20 Dec 2026 13:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNJMNoB+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772612;
	b=XiqzxLAL4MbkXwuqLCPtnPFP5r9RYt+xr/F0G3/8+dWQ1VeCCV/dm/z75I4KdhEXXHfh
	 tooCWiwX+B4GQnX8Py6V5xGkfeWwHGot1txzYIpW5U/+W4F33Q/XEBKt9cpBz/peJ+1fX
	 RYpMbvNrSAALIjwMvpilH1W7ASPYvSYeUVjWcGO8PFsmjimjpAxix94jE9sB2v1QDbMwg
	 EjfJR7ATccBvU3rUOoHupeM5r4foBVc2/VT1KJiEMN8BNRfK+Wsl0LZ+8CcMV8MMvbsWT
	 b0AlDuU//4LPUgcswslLxCYKCmYpiRmBnqFxUhauEaKsipkQySncWgiRfwTlt9Cvi+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772612;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EF7OJbJzV1QftLxvNn79n/ZZePo4xOGqLx3JvZf/GLU=;
	b=t/4cw90RzqJOJeB1jndonLo3Ps9iqDqxYaJbqvjtQwZOFyEwvqI7lGJjqguIPmeoawnO
	 eEUYGwOsUdj4XvHKpdlpYmu9Wtsgv5QUQBfrI3NmWH1yb0cECQBbv96q49TjuSM5KU80W
	 GI+9ArKjWSjVlfUQCJZ5Iay2TMJm4BFyEwbUVjD7lK8f/MaDkitC+nApQVvTXOoTxRWP4
	 J4BqmAWanGSkBGPl3I2eCFbz5qFYsKuEwwUcT8JABy77KdsPqbjf0zHAXhsu0VGw6sHyK
	 bYWSMrtJOqDfIwUPJipWqckVQq4DQxo2Qc8VyapV8zjToaHbh1bS8adVwkyCjKVg4CQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 881151F000D9;
	Sun, 20 Dec 2026 13:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772612;
	bh=EF7OJbJzV1QftLxvNn79n/ZZePo4xOGqLx3JvZf/GLU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GNJMNoB+IangcOZ9wj5CPOGMYFbBl6C00wSsf4YxEIVOWzPhpJDnhmLRtM6nYL7Tw
	 3iApWN/0pXzHy8EVM4L1mmRViMnBcF7AxR21SBPLmudzI6/oMYPVnb2aaK9+x637LT
	 PCY/kupHywz7ORhLzOCwRhehWIZW3gjETz0pMnXJdR3r7uNzIMxLgFpFvPWMmX71Cd
	 CbMMSSwaCW15v8iLO5+k+JXh5onMp2SSGTjNDXuZ35dENP5s5hHylrkaU3ZkSgpwc1
	 3GIhAWXHk6s6wdQ9TRyoOJ0w6ggBJX8QuGmtBgX2eK+fMOjFHcuimiygry2SEVEIr5
	 09KHE9Hhde4ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0535D55CAA;
	Sun, 20 Dec 2026 13:16:51 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] pinctrl: meson: Add Amlogic SC2 pin controller
Date: Sun, 20 Dec 2026 13:16:46 +0000
Message-Id: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAD7VJ2sC/yWN2wrCMBBEf6XsswtJ0Hj5FelDLhu7IrFkoxRK/
 93EPp5h5swKQoVJ4DasUOjLwu/cQB8GCJPLD0KOjcEoY7UxCiUYnDmHWl6Y1NVaRzFe0gnaYi6
 UePnb7uPO8vFPCrUresM7IfTF5TD1qMv8ETMtFfcHfYZt+wFnWe2dlgAAAA==
X-Change-ID: 20261220-sc2-pinctrl-f0966aedd8f5
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772608; l=1692;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=2axhaz2Vv8peyMlI37tLAGTiqyY0UUwbdd20HdXlPjM=;
 b=/z98SUuFEGHJfr5Zv2INZVI+3wS6vLg7WNGN4totxiFsoUME4DkgOsL0B43m0nsXZbResSP1p
 n7lz7JT5y24DzvTxEZ0WjXGuOLBiSXPvbkDmtrzlgl54v+zl23X1H0t
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com

The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Add the 87-pin SC2 peripheral controller using the AXG pinmux
driver. The tables are adapted from Amlogic's 5.4 kernel, with
the bank D interrupt range and group names corrected.

The SC2 device tree will need the GPIO IDs in patch 1. Please
make the binding patch available on an immutable branch if needed.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
With the earlier compatible spelling on a Jio JMSC200A, eMMC
root and SDR104 SDIO worked. The individual mux functions were
not all tested electrically.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: pinctrl: amlogic: Add SC2 peripherals pin controller
      pinctrl: meson: Add Amlogic SC2 pin controller

 .../bindings/pinctrl/amlogic,meson-pinctrl-a1.yaml |    3 +-
 drivers/pinctrl/meson/Kconfig                      |   12 +
 drivers/pinctrl/meson/Makefile                     |    1 +
 drivers/pinctrl/meson/pinctrl-meson-sc2.c          | 1364 ++++++++++++++++++++
 .../dt-bindings/gpio/amlogic,sc2-periphs-pinctrl.h |  105 ++
 5 files changed, 1484 insertions(+), 1 deletion(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261220-sc2-pinctrl-f0966aedd8f5

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


