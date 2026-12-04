Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390203;
	b=S7hKwugqfvmShWrcw0iSyEgxpbTV4PI4kGrzIcuaM6PN8iKFPs8mp5DJbUlql3JVUcOw
	 mRvjH0UGZqsp7Q/M97ph2QH3oXg8Cn+hP+feLgSLN2BRRoSfR5aWCJpWV+L9cr8ZfXMAN
	 z7x5hydCBsenNpe8QlfXpbeSWHL4ebuKQEcsZO4qPLuzKd6Ka31tzlcR8wLZkNRC4KXMc
	 NRmXX7Bkonk7LX5rGokbzV4yNUoZVy/9tupGLx/ESOOlXMM1m04dTfimLRZwnbXZxt/o5
	 IcVM1CadyHPAT931fM8DCieUWLXV3skLLAmByb2Hti+0PVdkEge2jRZTvYa/kB+QIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XDcn38JWHxNFHvOXLDVZfndHOTWZuPvXwXBC1rltSj8=;
	b=Qaj5Jh7Lvb6e4IO0eYi+6V0Q3tZgTgb8mgkFj4rVoe00Ei/XLLJmPYsGy6xWA3KplA0j
	 IusiIjw1gyYC/3xZUxo9yj/lzuwBxJ+VP/PtKNsOxFeswVSiYNpsfgtEefCrGNGgle3IB
	 31d2opMbEGxc6vgr15oo7nT3mESPNKNkkoQNoTbEoDsGYqz6e9YShK8d2seIyOodqFBMa
	 8aAe90hviVv0zY8Ns/9WWnsJr+ZcSIURwVhejmKafd8n0BxNTBAicwFwsE/6yqyrHnVML
	 rG8VxLsmW41lOPG0jHdBYsyMKRTR947x6jdWeuptQ+c9WvmP15GtQT+lAhD1IwSmO+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UitXpFVL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35802606A322;
	Fri,  4 Dec 2026 13:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UitXpFVL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2C31F000C2;
	Fri,  4 Dec 2026 13:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390203;
	bh=XDcn38JWHxNFHvOXLDVZfndHOTWZuPvXwXBC1rltSj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UitXpFVL9C+24X/k7Gb+EMpXT2m412RUg1MIm57vTTYGZRf2Z5BzihSE3MWv9Uurz
	 aDha7NqeyP/t4WtDhMUU9QeWfi00MuL/LuJfO3ez78VaWI3xPaCYc65+rHvDLvWjPu
	 OfeXh9Ex1o8bd4gxnKruSVhP80LkFTOM8qmOcHYaVS5t9zEUkPausIuN/1dYFa9Vqv
	 cTUzC3cRM+/IZO+9B4JT41KSv64gzEdd4AzK3FGBr3kBAFic0D9WcFIE6PuhQpcaVJ
	 KlXXLPOrJ1cf/QzL3IvHwBnnL5M/fzRlI/N3ed1H0vzPL9dr/wCTDwwFEDR42Y33lv
	 fw4koTUMPYBtA==
Message-ID: <sashiko-outbox-249844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: starfive,jh7100: Require
 pins or pinmux
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiqi Zhang" <zhiqizhangg@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204124531.80365-2-zhiqizhangg@gmail.com>
References: <20261204124531.80365-1-zhiqizhangg@gmail.com>
 <20261204124531.80365-2-zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 13:16:42 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: Fixes tag cites driver instead of binding
  commit
--

commit 6cd824abfa7ca65904390a9acc0b75289c28b46e
Author: Zhiqi Zhang <zhiqizhangg@gmail.com>

> dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
>
> Each JH7100 pin group is documented as using either "pins" or
> "pinmux", but the schema only described that rule in prose.
>
> Encode the rule with oneOf so binding validation rejects groups that
> provide both properties or neither property.
>
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

[Severity: Low]
Commit ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive
SoCs") added the driver and did not touch starfive,jh7100-pinctrl.yaml.
Should the Fixes tag cite the commit that introduced the binding instead?

  Fixes: 7431b391df95 ("dt-bindings: pinctrl: Add StarFive JH7100 bindings")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204124531.8036=
5-1-zhiqizhangg@gmail.com?part=3D1
