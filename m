Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150816;
	b=uipUH16/a9AH+/tomqqgt5M0IN502Q8ZhmdzyITz07wE2mXVVcHYGWF9g6NVpbJrpiTZ
	 xRBNeRntVkI8Onl6AEQ+z8rmprWPP+qO0QcHKL4diWTJMJZ4Oyr8mxUQsgoo5J8T2XLyI
	 qTfd5hk8rC+GAm4T1i6IvgYAkJMrrxMHxiAJ6B4NdkPA5Tzdhz5b5/RUgxnj+wxS1V2bU
	 t+pUbq1Jl1fOOS7IWzQp9QHie99GyYMYM0Nq6Jv6HWdfH2gNZPm7tIUUWe3UA2tLJftQA
	 et9JEe9xZzjKcXBbCFWhwyhVOuGu5Q2fDaJOeJijVRmOsO8G6f/E0B4bclBPfXw5+dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150816;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxopceCNjhJoOg/YoXs9hwoTiXxz0zqG1HhPwM66mVI=;
	b=zmvx4sAA9wOxwLiFAi7OTpVf48JLsOQbQD+6+1WnkmQkbFVRZ10hpZcFG7IdaUt8n0O8
	 NX+49XEWkBIdR7qOCUB5/S7aL31wQ3ElMayBtEdODD0K/lboGm9HNiT3MvK4Lhk9WzRt+
	 xW8EB3MqKUXrzJmDj2wq3+GBr1HJugZmPz/pvYVnwA81hj4PRtiTKHKHrrWkKUm5ignbk
	 YjuYjwQEK/wrNZRP95zNHouP88U4fC70E9oIc7WyMhx40PuRbh7cRa7wnRPD4AOg7uhjd
	 ZqqVdqfOaa1jOUx7rwNZZ+ItNj9+BMxg5Cr70xnzvq4nSnCseGjRpKjl42eC7gGHpFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWMDD2w9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A94606A680;
	Sun, 13 Dec 2026 08:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWMDD2w9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150816;
	b=xt9JrXnlXGOAH79FewFpca8uNGvFKznZL5MjB9edYsRJ21qxU73eGNr2aswv+1bmyCYR
	 O3vpduV9nhkuGkyscnPTFXCy6l4ydOzQfeVb/FZTnEHfGEwec2qNbbOwLWg9v4D5dnTpQ
	 RjTJd6LXdPQL+Hm12bMxvOFd/YBAky6Ls00OeUEwf8E/4hDJU4cd+0eyj/jCtT7VChiXA
	 Rp1koonZDzRpiDGnygSyXrLZDc9BUGdgJz9OXjE5wETl21jmpo3Ml9c8W7ZzrhBz6q/V/
	 kWju+EZjU5kB4qe+lV0RJMXiF9QB2KlbyxPmvU0XgJUVJIQZvw+wwRHR8LV+dSim9ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150816;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxopceCNjhJoOg/YoXs9hwoTiXxz0zqG1HhPwM66mVI=;
	b=RVMZTc1Y9zpjEdkucHdMjKbgNtI3YjXnyQu8BODAtgX0vKWvjzFtarzjghEgqxyJQBLr
	 PmZNu81JY2CBh1gwzGURu/A/ZoTv4/xc5RMbZnacN6zgl3QaX12Cs7NlSPefMPwtS0T+8
	 VIybl1B+s7TiBEeTszmwBx8eAUkW++FqUeW8GrhthoBhKU/oRPfV5+sIs4V5+98viJpqc
	 VEcY0AGi0cUbenkRsMbWi+Zp1VVihGBiPYXHoIOcX0i5VPPp0u+Qm/HtFbW6sKDaJXUGa
	 abBs8V4WeselSjmZ9C4XblVXmxvcG9qjYJkKhgyqosrge+Il02Ec88YlscKAVyMIKdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1731B1F0157F;
	Sun, 13 Dec 2026 08:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150816;
	bh=HxopceCNjhJoOg/YoXs9hwoTiXxz0zqG1HhPwM66mVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CWMDD2w9lbXoavwSME7H0phpVTMcR2wWsbQZ9O7W9bB6prL/S9Sl5nXGItfgQGyZe
	 xHN2IL3qAooBkiHms4gf+1lUrnfG01BNuzgRSByJhOmO49sUgnia4BdhJFJjiIlMEc
	 8Xnylknb5pPGAjQjE3kHVIaEnZPL+07O51Q+CvgpmQOmaVC1OX8/qDLmlVNkcVWmG6
	 9GHU4I5a2BMOvz2GvPnHTbSzCWF8LdruHbgR12aRoDH9qcXFZVynL+W4RMXghJWbc+
	 cPuKJooIxykt69vo89Zzitp/asuNFhf7CIZq4571R9T9Sh50bNQIulanolA1Sq2/SP
	 FPdOrMtyRcRmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 982DC532C6;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:33 +0530
Subject: [PATCH 2/3] pinctrl: mediatek: eint: Size the instance tables by
 the highest index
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
Message-Id: <20261213-aries-pinctrl-v1-2-1fa6a7131699@yahoo.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
In-Reply-To: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150811; l=1418;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=c6ovbZRRW+/AAYDjfkDsw03l1pZ1t67hPZDfsDQa06g=;
 b=NNCpo73lsjl1okP+eOYeHVcLitL6xYmx9hO3qkUkvWZjfni8qAgcForL0EqiAsLvtaQaa8X/m
 k3ZolKETLBnCP8KdQlQrNanlpzhgc0UeVYxCfxHSVk4FqnP1Lg6ap6g
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

mtk_eint_do_init() sizes the per-instance pin tables by counting the pins
of each EINT instance. That assumes the indices within an instance are
contiguous, which they are not on the MT6983: its instance 4 has eleven
pins, with indices up to 17. The pin_list entries of the highest indices
are then written past the end of their table.

Size each table by the highest index used in the instance instead. Nothing
changes on the SoCs whose indices are contiguous.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pinctrl/mediatek/mtk-eint.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/mediatek/mtk-eint.c b/drivers/pinctrl/mediatek/mtk-eint.c
index 1ee1ec309f38..18a9f3796ae9 100644
--- a/drivers/pinctrl/mediatek/mtk-eint.c
+++ b/drivers/pinctrl/mediatek/mtk-eint.c
@@ -557,7 +557,13 @@ int mtk_eint_do_init(struct mtk_eint *eint, struct mtk_eint_pin *eint_pin)
 			inst = eint->pins[i].instance;
 			if (inst >= eint->nbase)
 				continue;
-			eint->base_pin_num[inst]++;
+			/*
+			 * The indices within an instance are not necessarily
+			 * contiguous, size the per-instance tables by the
+			 * highest one.
+			 */
+			eint->base_pin_num[inst] = max_t(u16, eint->base_pin_num[inst],
+							 eint->pins[i].index + 1);
 		}
 	} else {
 		size = eint->hw->ap_num * sizeof(struct mtk_eint_pin);

-- 
2.56.1


