Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840638;
	b=pdlte2s3FmajotobZqxXcsZhARMR5ZCbuO67qcy1IfVwpa/I0wlPIHvfAYnOoAt5oWa1
	 DtFNNpZqqoaJcR/izibmxINlY/QgAbYUbjnxbg9pZLc9hSy2WDv7V44HOhJrdHTbGtYVr
	 97u3iIfWoXq6EJXWyxReiNcrD2+nkcG7riw5CXWthoVoMNqY4HHhM/zOA3KvONYsxNZpX
	 1svn6Ct+7EW1p8pzzzOuanRaBu0GU4QavLuFzU2dIZJfrYkAf3hcXSSliap/q3liNrRq8
	 sLh7iXfNjsMMn6xG8r5fQnpsydYjSxtCSdt05pC6jEwhWXxjWfC5xXxgKeop1qtV5Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rG2j7JD7Fq+XsPrSoYIdJn24SHGzxsq0C2t2j3LV4rQ=;
	b=iZcD9y1Rg5JmZDyVYLMT3UYBD9FkXHxmctXjjbe2fZBws2GmNehKAL15f0/zk1WbcLnX
	 ptRQ/TgqHD1mqwWAaT3m5rMDhIkYFHEk7ktIur56PWKSaUrM80FlGEoY2I54tfMlgxZA3
	 dSS6Gec6TJ+UsNZfCOKvNmxtaJtmjenTwo1+fcOL+ag+0pIrTr4vcX/0JYDgadJNotn7Z
	 4GdfVAzeG64KpoqLfk5BQm7FBjy2M4pjDAkiJMGY55FR+i6zk7lVhcQHU9a+Ljf7k65yL
	 Vti4b4eiBgrXY7zdkIOE2xiQ5gFF51p3wbpd6fuiSQRBgrv2c+/UmaMn63z5mhk0GbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7w+0qWA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A687606A339;
	Mon, 21 Dec 2026 08:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7w+0qWA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840638;
	b=ED/NxnugGNbeYP5V09bEUSOwiH7p9mYBdoI0Ka0etxQGLczCDqErvp2ZWaUlXQD+GYfR
	 p0WW+WNFZiIlwPaLNHEq0z8skeJ5FxfjgIYnNqIro7nDSFB7KfmNSLVV1gv9QAKDaY6HV
	 Q72spQXfCKYsYzYPJP1dcnWtJLY2guGxMWGv51Sd2ODoa59k87cOL9tyj0NRVE2/1tLRf
	 tfofibw1qqT0+NNAYcWBfQfdt94nHmAFeE7APBAeaB20fRG+a6jSl8tI3iceoEpTutPxe
	 hQcGP3E1UMeZ3vorE5RJEn/Fu3H9aUYgFt5T5NUBFOOwkx4PN9O7W/5fxOk7pwjPF3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rG2j7JD7Fq+XsPrSoYIdJn24SHGzxsq0C2t2j3LV4rQ=;
	b=XgUJNFKuUj9a2kyf04X9651kl37H6UDvExpdizK221Cy+lpRwRf+W/pP3RNXGGdxYGWV
	 gkAqbucLEt50u2UiXRn0xL6599iOdMEi13B9TOq68IaYAk/Tu7s92odJFLz2qu33qRdz6
	 rc8LzxwH73nI7XbwZD48jHBdqgpS7wAdKFe6Gpu++EO9unJiHulVkqZIaaakcJCNmfIlx
	 owz1iCA7w2zfatTYtQF0nbbYvQKhfKxKcqwqf4wFuckCGHb1f1t0hPSN4jMqd5ruSSuH8
	 20LVGNKLIt74J+n60gdUb7EM87kq7Hj6diVwTJ+ZiDi+nt1QKPe69rk4kzDvJG4tc5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C3A91F000E8;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840638;
	bh=rG2j7JD7Fq+XsPrSoYIdJn24SHGzxsq0C2t2j3LV4rQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I7w+0qWAsFDkH9bfoam2/3VEIzYdBGFYKdNNoCcZRGDCT1eU6WjAz9wRouUm7G4Tk
	 apKaE0Uy75crTXrQgi6kCH3xYcBxewhnC4jhvEAlMvxJjGpKGe2XmN3rGl2+N7MMqC
	 80SZjXxQ7cbGitzg90LfGcgS3x24Y2QKiJsxSQOJ1ieV77V619J18ipQoE9NJHDu3L
	 NsfQH1Bj/ahq2w0rOl/7f8zQoRSwsCnoB+jjffCWH9xWsLkAiWEbob7TRy1PZU5985
	 qmKWA+SdqB5U65QR0K78fVxDQ/QcXG6VOWHCW6aAv4/zFqOhEEWpqJMO6xaD5S4GRT
	 9r74WgnENIOAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E10A56069;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:10:26 +0000
Subject: [PATCH 1/2] pinctrl: mediatek: common: fix MT8135 input-enable and
 schmitt bits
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
Message-Id: <20261221-b4-mt8135-pinctrl-fixes-v1-1-054e384f8299@enser.io>
References: <20261221-b4-mt8135-pinctrl-fixes-v1-0-054e384f8299@enser.io>
In-Reply-To: <20261221-b4-mt8135-pinctrl-fixes-v1-0-054e384f8299@enser.io>
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840636; l=2304;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=b3pQ+ncLWRca9kaiYEL92Em8Dk/ievjRN3DOX1WjwEk=;
 b=vZ19Ij0qGsr0Y6SwtpGVR4/GJKMS3mj0wrC90od16DV6KOmrn5NI2em6tOzmn0PhgEZ2xOG/9
 FjOoP8mbjV+AYdj2mX/Xpz+IiBlLGdqaIUXTVTXL+eM0C3wLl3r2U9L
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

mtk_pconf_set_ies_smt() has two bugs on its generic path. Only MT8135
uses that path: the other SoCs set spec_ies_smt_set or do not support
these settings.

1. The bit is derived from the register offset instead of the pin, so
   every request changes bit 0 of the port register.

2. The bit is written to the "set" or "clear" alias of the register. For
   IES and SMT on MT8135 the "set" alias stores the value instead of
   ORing it in, so each write clears the bits of the other pins.

Derive the bit from the pin, and read-modify-write the register.

On an Amazon Fire HD 7 (2014), the eMMC pins request input-enable.
Without this patch the inputs stay off and the card fails with "Card
stuck being busy". With it, the eMMC works.

Prepared with help from an AI coding assistant.

Fixes: 9f940d8ecf92 ("pinctrl: mediatek: don't hardcode mode encoding in common code")
Fixes: a6df410d420a ("pinctrl: mediatek: Add Pinctrl/GPIO driver for mt8135.")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/pinctrl/mediatek/pinctrl-mtk-common.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-common.c b/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
index 9b642d3a2be0..88bca5966ef7 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
@@ -138,15 +138,16 @@ static int mtk_pconf_set_ies_smt(struct mtk_pinctrl *pctl, unsigned pin,
 	else
 		offset = pctl->devdata->smt_offset;
 
-	bit = BIT(offset & pctl->devdata->mode_mask);
-
-	if (value)
-		reg_addr = SET_ADDR(mtk_get_port(pctl, pin) + offset, pctl);
-	else
-		reg_addr = CLR_ADDR(mtk_get_port(pctl, pin) + offset, pctl);
+	bit = BIT(pin & pctl->devdata->mode_mask);
+	reg_addr = mtk_get_port(pctl, pin) + offset;
 
-	regmap_write(mtk_get_regmap(pctl, pin), reg_addr, bit);
-	return 0;
+	/*
+	 * Read-modify-write the register itself: on MT8135, the only SoC
+	 * that takes this path, the IES/SMT +port_align "set" alias stores
+	 * the written value instead of OR-ing it in.
+	 */
+	return regmap_update_bits(mtk_get_regmap(pctl, pin), reg_addr, bit,
+				  value ? bit : 0);
 }
 
 int mtk_pconf_spec_set_ies_smt_range(struct regmap *regmap,

-- 
2.56.1


