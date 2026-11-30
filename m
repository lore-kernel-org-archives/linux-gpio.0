Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074622;
	b=wqbLlcphoTftjDkn3BdPwPvYyAnKjiJRR6b5hXQrVu6ntf0T6xGEP5xj8StYO7ZFKjFh
	 0p+Mdb8wYFFLFgwLqfBFnI60+ljH0wVtP1xvu9/FUH0wdhS5o/uW9DiSWaD0rB7Z+J7Ah
	 glv1RAC0Cyn5WVgi2R6NN9jBJdR4ow1MvMYah/MROWjwLO2vIFWELgMlAaWFYd3iXr5Rz
	 gJpemEMBoZJoIjvrR2QXtNufdrEfynN4gcb3XONH1+3YLKANH9GdpDd06fZgy9gv4kK3N
	 nB4AVUmdtsf1UW7Dg00204xkGXUF+TELr/jksfX5S02OtXbrHpYXajZAY1eIKSH1rGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074622;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AMtdlZ0wxrYUBJ/X+sNIqLwOWXULMmyayNzuHTWnKio=;
	b=jExYPmWkltbkIzzCOwYDVCvqNM/zgw9BMLgCL6vGohM3uM5fJY6oOR0lFQ5R05c8aOuB
	 oDR5umBvKhJRJk162TZAZWSadPZn4OYYBSRNUP4DQVEGQTbl5vRccJZsuI0NMxjJutZYT
	 HkynCoSTc/D/akQirxX+1pIzkr8GeoR3UlmNvtrSAi1MLG2ToZrJ+K4+1GEQ+IZ6fQ+Ld
	 g5XLXu7z/zw+um3ALRsxM4g4uAEg5yansbfLEZJUHDMeyUVoyjKf13MN7dyNNpSRyXqi/
	 06c9ow8rR8ZdbepjmbyOZN3+n3OkWOm34mzKZ+dDUm8rAriZycJn6FO3YUYLeXmqWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRC8MS0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC21606A332
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRC8MS0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68AA1F0089A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074621;
	bh=AMtdlZ0wxrYUBJ/X+sNIqLwOWXULMmyayNzuHTWnKio=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gRC8MS0QQ37rnRCELyoMIXy/PSh7LEsyi8c8ZaP7l8Y50g60MlwNc0DHecms9PSXs
	 pYXHsjN9BM87Tw9NysZlqSjBnkRyp9KH5blMxPL/JCNo6fLQEGSZEMdDt76BicgVv8
	 84E3VDPKdTO14NtRT+5I0pnANtWP7iaxmPSHsuELj1UvjQK4hGrIwgEZyU+tdOqZJW
	 UbF7jlFe6dtVc7OiDac1Uixa6iiSm0fjWOckA5VziaI59UXPUXKLlncSJg4nHeS8Dz
	 kEnK3f9v1YGuBX9Ue2nqyNIjqZZ3clHHMtvwWvR7xSyIXMJeRQgfqkZVBPWUrvybYe
	 C7nn1Bax/QCUA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c344258d79so1870200e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:37:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWbf1ScnI5L2c9wLdTC+ZfYp9Fz/Gow0ytFW7ue+cxDn4Ag8TkgwKNdAFArPN53uJDCdBN/8qCISeo@vger.kernel.org
X-Gm-Message-State: APuU4Z85bBy0G4awPiTpN1hTDUzcHrfbcuB6FQ+l8sh7un0yeYDQeL3P
	yT5bMJ1hC3DzX+sSvZ/okC7n/INCr7If1lyZZwhqmWI1FWAI/7PlaGCBWUl9YiyxgVOtebtdbcd
	Mpoi+y9EmLPs69mAAbm7aYVdKyw3S43A=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937e with SMTP id
 2adb3069b0e04-5c338ba9530mr4006141e87.13.1796074620489; Mon, 30 Nov 2026
 13:37:00 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120201540.672016-1-jonas@kwiboo.se>
In-Reply-To: <20261120201540.672016-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:36:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLn4ogAGzYumD151a7sMK=bg+_x1o=Qgaq9_=4vg_s8REA@mail.gmail.com>
X-Gm-Features: Aa3M54rkS_GK5QFtf01kTFUrcT71d2PIplnUBMiO8Hr6CFZi31zHNqDA1VZkKL8
Message-ID: <CAD++jLn4ogAGzYumD151a7sMK=bg+_x1o=Qgaq9_=4vg_s8REA@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: rockchip: Fix RK3506 pinctrl support
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, 
	linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 9:16=E2=80=AFPM Jonas Karlman <jonas@kwiboo.se> wro=
te:

> The pinctrl driver added in commit dbd2317d7b9f ("pinctrl: rockchip:
> Add rk3506 pinctrl support") depends on a rockchip,ioc1 property not
> documented in dt-bindings to work, i.e. it expects the pinctrl node to
> look something like following:
>
>   pinctrl {
>         rockchip,pmu =3D <&gpio0_ioc>;
>         rockchip,ioc1 =3D <&gpio1_ioc>;
>         rockchip,grf =3D <&gpio234_ioc>;
>
>         gpio0 { };
>         gpio1 { };
>         gpio2 { };
>   };
>
> With the commit 63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl
> support") the driver gained support for using GPIO bank referenced IO
> control register blocks using the rockchip,grf phandle of the bank node.
>
> Change the driver to work with dt-bindings documented nodes and
> properties, i.e. something like:
>
>   pinctrl {
>         rockchip,grf =3D <&gpio234_ioc>;
>
>         gpio0 {
>                 rockchip,grf =3D <&gpio0_ioc>;
>         };
>         gpio1 {
>                 rockchip,grf =3D <&gpio1_ioc>;
>         };
>         gpio2 { };
>   };
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> Reviewed-by: Heiko Stuebner <heiko@sntech.de>

Took out v1 and put in this v2 for fixes instead.

Yours,
Linus Walleij
