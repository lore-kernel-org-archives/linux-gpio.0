Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150817;
	b=43BYD+4u+gjheO6UwxSFtggrcgpQtCickgbntmc6bp5ZEwkDiYrlLOSsbenGQH0AvvW5
	 4HPxHwAb2KiFcZKQ2htSOMMNbeY+7DNHRBfERK3jd3wSZ0diiyv3MMJmBubWX0xtTGyji
	 vTtLY/rq+/p3utdHpotmtjIbXICaLWKkyiHZxor/cAZgsFHK8gEfvGtEDNLZ9El7aTsNH
	 9jk9u4/P3gwsNFVI3jJqEyGvw+1ot1L+UuqCeoqCft2+AV02HP8OFkyQdQjwRJTuiEO1Q
	 ETKChCe3zPbZe3EkxprO8rczklBihHPLnIV6Zw1iifbHf85gxU3HYkFgEOZD7ZTUr3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150817;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MPbSHAAvRZjGLQMV7UfdavGgVXCSdesPQ7TSnvBaeQU=;
	b=1oF7qYNaihxf0CRioI8okq7Nb8jozVRqlRMwU9IlID9yJevn1Pz8r8m28mmI6diZQNBk
	 i75zql78nGiTLaXaGBloIaEbGx83P/5AquWAUatD94kH4vn3sEwmcRqjIuTGLWLt03eeN
	 MZGKUqDyr/jAs+/XdX3dv8mhghy+NJ4WykM3YfqIujkMEmLeBnhAhEjDvG1oreUk4YS0q
	 5eg1X5u9id2qqMrgCgfSuzid0X2JgW5uV56bPAnpv6Lx77cwjXLzUF4OxdyQYeh0MjRus
	 WfmidlTdx93Mrw2u+E28hWH+IBogMpPU0ocYVPad4L2H9A7Y6tCi5VHIiaIfA8/Q2Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojy2MuEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F944606A68A;
	Sun, 13 Dec 2026 08:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojy2MuEI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150816;
	b=2E3ikt85ozYttDZU/+7YPYp3SeylAFigGpKVBpq4hsFcypw+icPpSTJePNXR1zfrO3sO
	 YQh87+T86eQOWFyclqWN7GXMZ3xXxqwUXfwkl1yzGF+Z5qdPRKixWhb9Qa9iYQvpCsYGK
	 Rac26PjvC0LbZ9dCGXyf+oVVzMg/nxmv+oJ5O5TsPsion066G6BPpl5yHfbDsxn9/n7z2
	 bdR/YeJ40CiAjdxynRxdxRKmJOVBneZ3eKX5mlH136zqOnreVYeyfo4VsrSP6OoOI1qEd
	 r1AGWeHXeYb1h+u9OQheKymVBDMzxaiR+uCh7JDjBe8Uwd7qe62e7yw6/mHAxFeNOLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150816;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MPbSHAAvRZjGLQMV7UfdavGgVXCSdesPQ7TSnvBaeQU=;
	b=BG/XIh5LRWozP42L+OEQxTkt+D81mJp6t4MkvXPhTwMB09z0lzTTKRI5G/WwhwH7asad
	 mkFsgkO1Lv5usFUchdQQX6bWwFr2dSzXXu3jHZTJIoS9CrhCq0Zd0aSZdkaVcgD0BU0M5
	 ktEmHYa7Kz4HAOwUjYbpGimrCXUqBA6ZG3V/d78BmSM2x1Xk3DMxERm01sgrxBdXVuJBl
	 +L0xnxtxG+QcdgeYq4D472QoxcZxy+7Tx3wFN85CdP+JIFI0FxZsVIQAN8QpYZBzJQyAy
	 HdEzwVYOvXcyXaFiZTc1K+MGh5QMCeWCh/Zv0VD8/lNW9Ms2QebWtYhTDkLp4dDcHjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAC931F01577;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150816;
	bh=MPbSHAAvRZjGLQMV7UfdavGgVXCSdesPQ7TSnvBaeQU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ojy2MuEIjAWIMpopLrM7LJUxJld2ggeZiloafeYfgI7BJuvO52JH+DJt7dSs6ivza
	 KlCt4d2RIjhO/ECeQXGb2AxDIpgvHxXepOyyoA6yIKK2kuofbSoO8qxXPkwCx5tYX0
	 +mg9GUC/qqcAPyWldtDda7kadakNqY7PkTI1vCVeSgWkD6kwEIWh9GSnYEuBNBXbbO
	 rw740UWU3lCbdBp08Zuhn7kvMpg3ZaenIpDFPcDfLVMnlJxWxn1lTZk3RqRItMScvV
	 zTaaIwE63GqNG6X3gT2HXjOt0D1gNlc4zinYzr0W7h1SNL8wxBvxdUuz9B1gpsVKIf
	 +SJsHjQPa26kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65440532C2;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:32 +0530
Subject: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add
 MT6983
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
Message-Id: <20261213-aries-pinctrl-v1-1-1fa6a7131699@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150811; l=1990;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=LGnIiD+ebmzTo6bDDJc9Aob+F0LeF6JO8302iD6W100=;
 b=dy86lyTBNK+32Z3ZzOFl4cy8sxFD+ArCqk7GiUM2SMIVDL6k3N9TqSkVNJeVym50FiLsU+lge
 Wo20FkZJbFmAysnSrJGNttrUeLafLqi/VaVn37RbYCBChz1flluvyPO
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) pin controller has the same register layout
as the MT6895 one: the same thirteen IO configuration groups and five
EINT blocks, with the same names, and the same pin configuration
properties.

Add its compatible to the MT6895 binding.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
index e3ecfffc084e..ba8b5da1f318 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
@@ -4,17 +4,19 @@
 $id: http://devicetree.org/schemas/pinctrl/mediatek,mt6895-pinctrl.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: MediaTek MT6895 Pin Controller
+title: MediaTek MT6895 and MT6983 Pin Controller
 
 maintainers:
   - Alexander Letuchiy <asalde.le1@gmail.com>
 
 description:
-  The MediaTek MT6895 Pin controller is used to control SoC pins.
+  The MediaTek MT6895 and MT6983 Pin controllers are used to control SoC pins.
 
 properties:
   compatible:
-    const: mediatek,mt6895-pinctrl
+    enum:
+      - mediatek,mt6895-pinctrl
+      - mediatek,mt6983-pinctrl
 
   reg:
     items:
@@ -108,7 +110,8 @@ patternProperties:
             description:
               Integer array, represents gpio pin number and mux setting.
               Supported pin number and mux are defined as macros in
-              arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h for this SoC.
+              arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h and
+              arch/arm64/boot/dts/mediatek/mt6983-pinfunc.h.
 
           drive-strength:
             enum: [2, 4, 6, 8, 10, 12, 14, 16]

-- 
2.56.1


