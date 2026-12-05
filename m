Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796468178;
	b=XQaZKCNPj8DZw+layxh3V5IZcu+eGnQvbtWEbJKmXvW9ouBnzc4MScpMwTK0hB7Py11N
	 lhaWIWf0kTLw0jkCz3jRE6Brg0uuuEVe2qtlJpx+ErnjB7Rtp4yIidfHRTywo7H7buMft
	 icjM44rCbtfyVFkH1xjolMM1lTFTsai0oZO/sosnXpUjaPwbsWWNqqgn+pPLE4Ea9C3JO
	 I5ALcB9Et9WQwWWTXLX6cUUA1N70fJGqkUR2DHVaaTcMQWsguI6+XgQmhnqovqPT03bMg
	 QkfhCOUfeglKwQhhWExZ9vpFcxxL6eSA3AndpUDWRmpIALvfIrYljMMC72ltoZUM8lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468178;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxlrAQeaWDQKJvIMxpWC+m5LED1roxig9+jHOCRI/Ig=;
	b=GYeGgHTdBEtr7TStK5NAFAFIjP0pbQUaAkuyYobpWPZz066xVYivb1yI6//L46mD2IL/
	 SLw4C4hA+RSzjL7sxNSwGxz97HnPFtSVi+/CoWm67HCRPBqjJA2vyycsU9R+GnWuI972h
	 aIlD+zLLc6OHAWJLbCJBbGvXmdL6PiV8vDD0z2k8v49viLH/OA/PCqwGFwFu6tOYkXZL+
	 QjSVuXxwhx1cmyY/hFo+YLy5zTZDIa+gDXCD5Kn5eLXWF81/uP6hnslwBa/CSJp3uls6u
	 w2yjzEJvdAGdeZlYMK3FZJGOMSjTJbSpxCoixLdUtaqsVYqJprRvJ30dICaI1hqqrVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlUoPITr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311EA606A32F;
	Sat,  5 Dec 2026 10:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlUoPITr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796468177;
	b=p3LPyd7QJfAWZSWjZihIDt8QsksHCkapX/SouvxcwpkqXzIklMLkpMHir3H3XjCcPtYJ
	 62sLLcZVAgYHHRcyz5J7gWxkIQLaDRXQzaxFXTWHJ2OOAJFwZALaYuvVEtWc1AapDqTlu
	 b9ocGvsRzz52RfYz4ncXWXrsVFvDC2HI6ybGvtuV3+dLbydlUPwSIBuUSbqdUI0SKgp1F
	 WiOsi3OtlBKyeTbgWu5hNVl4GGzMT0eVwcVL1rt2Et97l8YdOyu2wbRQRI960hR/Rz4GQ
	 95PC48/IUPkhdEJaf23epjRLMUrLONeEMR77w3FRfxmmYv4FVQQZEaNT5CXEVEx8E4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796468177;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxlrAQeaWDQKJvIMxpWC+m5LED1roxig9+jHOCRI/Ig=;
	b=yWWL2zon0MAROe/1/i09Vdt+Yb894wUabYVeSDMrW2lVAiz8fLtyRqpWcXaYsTU9+M8P
	 yg9WxJdDzf8XsVCgfbXqImXrcS8AXwsTEBobDEAjHTib3q4rWpqQU9opEhUNpE8un+TsX
	 JttTxwvXQFgtvoMTHmLr29M95qH4CfWGgHEGtu6XpZbcx5e66W46m3Lu5zKetX3VCwjxv
	 XWBgvo195nFQJ+tNjpxO4Pvp/XbdnMQuXO47fZ8XuCDzq6ThYxYjKISqbON/vXaemPfo0
	 DyeAzGN22+9dA+B6fDpWQ+PjFmVZx+yiyxor8/t9MgbbYyKnK3Yy2ogVAWAr8wIMjQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D0791F0092B;
	Sat,  5 Dec 2026 10:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468177;
	bh=kxlrAQeaWDQKJvIMxpWC+m5LED1roxig9+jHOCRI/Ig=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OlUoPITrUS+qTHgqU57BdqZNYbfpaX62eDJb3CTMSkTacvCnfTqz+xRVhIruauxZd
	 IQE5Z2xWYiApuHWQ9O/VDWF82wcTaCjcejkSRv22exOsurUavbO8IcM/Fa8PYoeuFs
	 GteogI4aVJb+MS2WBGfMXwsBW7SUsGjvoniogCziDUt3m6i3uCeTtRL7ahfKjyxBou
	 M7PmdlOEJL/CVoJ8Dj/g1dCVcG2DzbzNA7rP3V28wpAqewAven0I3zh3NZO92jsiOX
	 XBu/ZwEXO6yE8luTXM32YpWsYR3ywp7gfVPx/OF9Ut6Zcin2zbgH9d2xyz/pRN9q19
	 s/UCiydiZENvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D483B502B2;
	Sat,  5 Dec 2026 10:56:16 +0000 (UTC)
From: Zhendong Liu via B4 Relay <devnull+yzddmr6.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 18:56:16 +0800
Subject: [PATCH] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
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
Message-Id: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
X-B4-Tracking: v=1; b=H4sIAM/tE2sC/z2NQQ6CMBBFr0K6dmKpUI1XMS7aMsiYUptOMSaEu
 0shunwzP+/NgjERsrhWs0j4JqZXWKE+VMINJjwQqFtZKKl0rWQLU+Sc0IwniBRcTh54vJxbCaQ
 cxMl7ULLRfW914zotVk9M2NNna9zuO/Nkn+hyEZeFNYxgkwluKKd/4rg9fp1dsixfpkrFQ7QAA
 AA=
X-Change-ID: 20261205-upstream3-pinctrl-sm8750-i2c-pull-2046ffb64cd6
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Melody Olvera <melody.olvera@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zhendong Liu <yzddmr6@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796468176; l=2570;
 i=yzddmr6@gmail.com; s=20261028; h=from:subject:message-id;
 bh=ty40Djzwir6YYQgXWvnznnpKPlbIk6+0aiSnpf2LwGM=;
 b=p72Odly5zbqSdHC5Q54uTGKIYAdzGdUGsTWPTxjall2yGDIQJ7PU8uuiyDPnDqG3qA5f1ciGu
 tRIerS4mVqFCMHbjkynPLJ7jQgak7LIV8g9J4I/PCvYk4pQ4BnRrmFg
X-Developer-Key: i=yzddmr6@gmail.com; a=ed25519;
 pk=QLT2mwairk4R38oU379hkHynqjoLrlqd0Cl1ERUqIqY=
X-Endpoint-Received: by B4 Relay for yzddmr6@gmail.com/20261028 with
 auth_id=1489
X-Original-From: Zhendong Liu <yzddmr6@gmail.com>
Reply-To: yzddmr6@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhendong Liu <yzddmr6@gmail.com>

The SM8750 TLMM has the I2C strong pull-up control in bit 13 of the pin
config register, like SM8550, SM8650, X1E80100, Milos and Kaanapali,
but the driver does not describe it, so "bias-pull-up = <2200>" silently
falls back to the normal pull-up. sm8750-mtp.dts already asks for it on
the QUP1 SE3 pins (gpio44/45).

The downstream SM8750 kernel writes the same bit for its "qcom,i2c_pull"
pin property, and sets it on the SDA/SCL pins of the I2C-capable serial
engines, gpio44/45 included.

With the bit described, a plain "bias-pull-up" also clears bit 13
instead of leaving it as the boot firmware set it, as on the SoCs above.

Tested on a Xiaomi Pad 8 Pro with "bias-pull-up = <2200>" on gpio0/1
(QUP2 SE0): pinconf-groups reads back "input bias pull up (2200 ohms)",
so the bit is implemented and holds its value, and the devices on that
bus and on two other buses set up the same way work. The electrical
effect of the bit was not measured.

The missing field was found with the help of an AI coding assistant.

Fixes: afe9803e3b82 ("pinctrl: qcom: Add sm8750 pinctrl driver")
Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
---
The readback was taken on our downstream SM8750 tablet kernel with this
patch applied. Like mainline, its pinctrl-msm.c reports 2200 ohms only
when bit 13 reads back set. Built with W=1 (arm64 defconfig) on the
base commit below, no new warnings.

I used an AI coding assistant for this work. It compared the TLMM
description with the downstream kernel and the sibling drivers, and
drafted this patch and changelog. I have reviewed the change and the
test results.
---
 drivers/pinctrl/qcom/pinctrl-sm8750.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-sm8750.c b/drivers/pinctrl/qcom/pinctrl-sm8750.c
index f27e55c088d5..129a32a408d8 100644
--- a/drivers/pinctrl/qcom/pinctrl-sm8750.c
+++ b/drivers/pinctrl/qcom/pinctrl-sm8750.c
@@ -38,6 +38,7 @@
 		.mux_bit = 2,                                         \
 		.pull_bit = 0,                                        \
 		.drv_bit = 6,                                         \
+		.i2c_pull_bit = 13,                                   \
 		.egpio_enable = 12,                                   \
 		.egpio_present = 11,                                  \
 		.oe_bit = 9,                                          \

---
base-commit: 2a670cba36ef501faef8357b4648192cc37d417b
change-id: 20261205-upstream3-pinctrl-sm8750-i2c-pull-2046ffb64cd6

Best regards,
--  
Zhendong Liu <yzddmr6@gmail.com>


