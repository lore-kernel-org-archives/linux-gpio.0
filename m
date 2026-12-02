Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230043;
	b=p9dZOcdO07C8zctYtk0l/lQ4+6VKIgSPWAmozwqnKvsoPd99gKCPoppmH/77Gw1vMBCp
	 XpOHcR/V/i0QhDFZ5xkIF4QlND8fvUDC4iaD9Zg8V79Z5OJKs9ZOkg7KMiSl/q9FiBIOP
	 91kpaYOdBK2RtlbsL2XhZwduMTpbkX4/UqZLDrOh8oFejXQTm+4e6x4DzCs0fXu2jtUy7
	 jlA++iuazb4CG7eVCjGJzTtOFS+VbUVWdC50bOHIErnfkOQq3/MFPE15ZmEzWdX4iGSx7
	 WFiivcfPq+aHjVRM3towG0pu3muYvIpLReTPyC3U2tFFiqVIAj943lOjKBn1kMmUpNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230043;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kjIsSWo6SVrJJup7FdM5ANXTEJgCuodHukDPOq5IyAM=;
	b=FIBYYiIJjujMS+/YOCfxGqpQ937CSeENr4M14KwRr1ta1dyOFzn18q22x6s8/eydyQL8
	 wq8w9Yzs9a30OgeMZexWdSudwGQg6n0gQVJ2v8Og5BBsA4tGipSSbSNpPT8P4a+bpoLtq
	 v3O6uK0mCR5i8Jo3jtxCapGmquPGMh4nqlNrsZQ4h+h03u5hi9BMEmmL+FsJ4QLyHRmrv
	 meb8JENk1Umv09x7qzAP0LTrB+Sea8XURM0WhOdi9+8DRw6VnvkqxODI6LrS4VA73fB1Y
	 WcWLytjUAXCBvdn0ckuN5+5xKPKT6vSdBJBncW+q2pgXeE05C46oL1U9EQzNixCuj9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGTA2Cf7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14796606A329;
	Wed,  2 Dec 2026 16:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGTA2Cf7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796230042;
	b=SSbvFGKaPoTLyM1v+tRIVspaGHvdITG7ZDu19PrmLXCQVBt80AKvaYgLFJusXHIKKU34
	 K9XpFj87aOf/C+CkGjHLMYCbtskUvq250Q+fE/KlCH3ToIeNu2z7M9macOcO6RMJfczCv
	 72tKZW3aD5fBVBYeexjQJBfx41ZjNF291EIvlWONucuzxpxaCbkO9alk9GIp57WDhBYwO
	 JqmNuqTl1MEtOjW8E+71HtsI6WvhSHnIwOzBiZ08pjXt4NrEmzsQmenAjxVh7OWP2Gc8g
	 P4EuRNbb93zbJqsvuBe8zmbGbZM/SaHWv9q1ulr1pOExajcqK8N7s/by6Fk+/xWd2Fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230042;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kjIsSWo6SVrJJup7FdM5ANXTEJgCuodHukDPOq5IyAM=;
	b=eszNMguixHiWKoWLNuN6VqkctfSAPLV8WPltjcDRnJ5sDFeylStoImOd1eloHVyDNllQ
	 xmb0S+HDP85cu8DpRcb6WFbC/xHbCxVBZ9YOoZ9UH/CyWzUBQ7VcolKyiB5wmiyIU3pbb
	 RQwgSpvhfxQWCYRC2+4lZbb+1NO/612ECg9JLeWMDkZqkn2m0T7qf43IhguW8w924OVZV
	 x4kSGUSaIZcTVTCYBkVu+eAwscxJ5aeIQgM1Y/J/KfIMu7kCnD/KnBjiUTPeMbPEtOchP
	 ZADxYYipGiJ04DC6VeAGnIJ1rtvSn1TDvT/rjrM8ahyXwQTYW8l+lSu09X2CLLl7YRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2B2F1F00897;
	Wed,  2 Dec 2026 16:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230042;
	bh=kjIsSWo6SVrJJup7FdM5ANXTEJgCuodHukDPOq5IyAM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GGTA2Cf7ckqcVROwFvExBd1nG9PFLn+EW5KR4PT4AS0EjdkhBNpNfw9Fe0SZj9/WR
	 +v4vHsPar0XJYG/JzAYjQHvNNhqh6MvqH1xwy/ec4jHTZ+MDuqeoYYY1He2kzQw3OG
	 PaRVx0ltsBV1rWVR3QbOhMrAahStH5QqStDwFOfH4sf4UxJ9WghFVHGb2w0qsesieT
	 cips4TVj5aTicTCVKumUQkQXic+Yif8lvLEfOhCnA7FXbVjNCho8ZXf7fKLtqfpI17
	 HULh2DSaq+JKdLI4qjxxXB/tAFhsgW8rjkS0Rpy0NTXorTY4mCqBVoEDwASgWdPpGt
	 ZCsh0dNjYDmKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 258924F535;
	Wed,  2 Dec 2026 16:47:14 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Wed, 02 Dec 2026 16:46:59 +0000
Subject: [PATCH 1/4] dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Fix
 MT6797 drive strengths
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
Message-Id: <20261202-mt6797-pinctrl-improvements-v1-1-86e87235fcb8@protonmail.ch>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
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
 linux-arm-kernel@lists.infradead.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230032; l=937;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=pFT25F36L6TuzhAa3cZKmQ4gagQT2ijh0awZp30XDRI=;
 b=sKvUNg7nt0uJO1DgQbwuqGHsOTiVvyz09d8jWbaNuRgDfwTp1mVznj7DSWE/FyRA4zDPs4GSF
 X8ZKJvHnjZcDsTzbAR3QhlNzyx71l6nxrvnq66cfvV5j8E72YJ1v80E
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

MT6797 pins support 2/4/6/8mA, 4/8/12/16mA or 2-16mA (in 2mA steps) drive
strength, depending on the pin. Allow 6, 10 and 14mA.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
index 5b61da80da8b..2d394c7f7341 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
@@ -222,7 +222,7 @@ allOf:
             '^pins':
               properties:
                 drive-strength:
-                  enum: [2, 4, 8, 12, 16]
+                  enum: [2, 4, 6, 8, 10, 12, 14, 16]
 
   - if:
       properties:

-- 
2.56.0


