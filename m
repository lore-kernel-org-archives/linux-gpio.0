Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485355;
	b=CWRN14s7A9k8RUe5LYErixvkZ3agjgWgvrjicd6X/kxqMOeK7siIbKJE0Uen2cmhlRvB
	 3qhj/7xbrgpkQJzUFlZI+GKz3PF0GJe9rj1Kk66QLLUBhsBhN35jRpQD17XKLOkBWI8ks
	 k1DOixaHuviGcLx05UJ4GJSRpuNChfuieh/3oFk3q+d+2KeaS56QJhCTvDIzZb2Sc2Ujl
	 LXtxIAN0JVrnkrQYTRtZzPoDy/dZDVh4EEWetgFKyoXJRQLd5Mn3HB6dcV/PDIyNrcr12
	 uzq84rALNjjuh9cA/+SF7fV8tIGtIhRW7XrjENpgFFQEbKOkOi/i2ipZKLpUqoaMxNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9YKibQet0fujaig8GNlYVS7Na1oM71Si3QXCvTBsIN4=;
	b=z56lNqHYySVeLqj1hsT+U2WKaAKNer52cl2IrBr39b7WuL2EyDvZOuEF0HsgpWOZEPpZ
	 qYL8VTqwASeJZNEpWmi7t+at3x4OiEn5+SdJ+gtXMpWaGf87Va0iSl4C00mWRh3MERTXn
	 csUsgT6HeLVNSoLUoBQTwM4LUpfgf7csnGIUdnSej33c1xR24gxovJ1wvUIk6SAt/VuIr
	 v37tgTLEhYZ2mDi7f9gWRVJNe2ULequ6cIMvQFUMWY2R/GJSxYK/+P1nBxjhKAfaM3mQ3
	 oYQ2CfzQaJ2rhkbN/p6Ps5yHE1wvccg2N8N3cd8dAbjFSlEQXvrM362rx1kQpqlURnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WZMv/wTr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4031A606A320;
	Thu, 17 Dec 2026 05:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZMv/wTr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73991F0156B;
	Thu, 17 Dec 2026 05:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485354;
	bh=9YKibQet0fujaig8GNlYVS7Na1oM71Si3QXCvTBsIN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WZMv/wTrn9xCKoo772DPnl5aJPBZRmxiYrjN+1m/8BuJ6sFgZVkKn1/kPU0rvzUsN
	 2br5G7CK920NtnwOw4Ty4YjiT9KAcHq0gfrLt5TMj+Bs3InBHxHUAyyUVljzydY/YZ
	 06BZflfYVA0zedXkM/MPVqP7+ArRyBx8KkM6bsPuryeodRVHfojvyRXuRPPG+THcAx
	 eX79Rvh8E5sT5SXhVdWR+w5rvQOgJlyAqBVj9Z0hQfrG3YJZQd5DHLdPxfua1Eromq
	 gPGEfS4r5zAEV8gMcEJlL2CwUgxf9oQto93Xjv8Pn2+xDXu5T1xAoJgcz8YFW+p6wC
	 roMSjooMjiO/Q==
Message-ID: <sashiko-outbox-274508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haipeng Lin" <jimmie.lin@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:29:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: stale reference and redundant text in
  #gpio-cells
--

commit 71b4024146d508f6d6748e605b0e6aa3f13bfd55
Author: Haipeng Lin <jimmie.lin@gmail.com>

dt-bindings: pinctrl: add MediaTek MT6835 pin controller

This commit adds the devicetree binding schema for the MediaTek MT6835 pin
controller.

> diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6835-pi=
nctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6835-pinc=
trl.yaml
> new file mode 100644
> index 0000000000000..3488cc9cdb1fa
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6835-pinctrl.y=
aml
> @@ -0,0 +1,199 @@

[ ... ]

> +  '#gpio-cells':
> +    description:
> +      Number of cells in GPIO specifier. Since the generic GPIO binding =
is used,
> +      the amount of cells must be specified as 2. See the below mentione=
d gpio
> +      binding representation for description of particular cells.
> +    const: 2

[Severity: Low]
Can this description be dropped?  It restates the const: 2 constraint and
points to a gpio binding representation section below that does not exist in
this file.  Recent sibling bindings such as mediatek,mt6858-pinctrl.yaml
define '#gpio-cells' with just const: 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-mt6835-pin=
ctrl-v1-0-d20dbbb65f03@gmail.com?part=3D1
