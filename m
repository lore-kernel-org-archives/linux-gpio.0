Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576827;
	b=an9ilGz/eHmczGgXyE7MDHN3Zxp92JTssiXEnV0dEwuAWuDVV1i2DvsfxLhnYMaDLJl2
	 jCX0jUthFJoIf1snv5IfsSNjeBw7T/rZUOVDg8Odzn3XAVqG42e5vqfrw0G8nujysP5NZ
	 Blnkyw2AOCXZ6MGKtR9ltusZVYaCzb30zz1By4lIHLhImOA94mxzIT4ICnPdXyR6y/HG9
	 ThK6wEVcln+oLfg9VWxU7ne9I3ws2dUFrY7Cmdmw0E8oaZJkCkREq3XSs9satqIerY7+B
	 RCLgrahjhQZAzrwf+cHFWLCLmkVtPlhzZiF3gLvaLgctUOJfJERs6R9yd8/xwOc7lJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8jlHWezPSZ/xUKY7K4n6f/CVwSZjRO2ktMwscjY6jO8=;
	b=rY9DExb9omva0oPSI/D5o7djURAHoIl/F4JmeuYonWEMlrb3jlTUW4D7i2XcRuFYX7nq
	 chmkUvITf4+2hz2/qLRAnGIuoIHwdrFnpfGr+q9Ae71EoOvNTBnSPx+k32RnGhfm9du2O
	 NPz4HlRrcXwRu0oIEkMKm10fixG54/+tnjHljsxtRRzDc8Lr3SLuYuioB4+NyWZ/wrC02
	 Bxz1QjM6mohiq2E8AjZ3xAISuMMzlxTd6jJSDrF6Y7SO9sS4CAwAO0s7G9GOYRgLrQ2eq
	 iNgvVL96KerHX9UgPVCi9DL/iold7ZOk9QfL2czgLOnodO+a2OCAniKPVKp7qpSmmyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvbjhGBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E7E606A31F;
	Tue, 29 Dec 2026 20:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvbjhGBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7FD61F000D9;
	Tue, 29 Dec 2026 20:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576827;
	bh=8jlHWezPSZ/xUKY7K4n6f/CVwSZjRO2ktMwscjY6jO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fvbjhGBw8JhS5rzgLxcbU+BlfI/W9mX2HOlEPY99dHegyX+f4avImPZi9qnWlRWqt
	 RTFxUq4y/StTsbRT+r5LzLVl1fVL7GeJ9/QXXR1+ppdOk+7ptI2SSeGzHk9/MZJtv9
	 wuIfqUrXvEsLaia5QeXExpouQG8wFC39xmIFnwpRc53IXQyUDZtsK/SoP5G/AzaR+p
	 Serj6BbFnN+/VP/QtNQVR6ju2yq9DCGNXb98ceis2qr9uVawn5QymzuEZqMknk8mHz
	 Ec0yD4C1zq5+qGYPNS6tW5gzbk0j3+kTLjT4TUnmFoF+2Q6fvJq3XWOYb8L5xnM7WL
	 sypWp83S4sBkw==
Message-ID: <sashiko-outbox-292073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] pinctrl: samsung: Add gs301 and gs401 SoC
 pinctrl configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229202627.735341-7-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
 <20261229202627.735341-7-trijalsaha2012@gmail.com>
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
Date: Tue, 29 Dec 2026 20:40:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: samsung: gs301_pin_* arrays omit __initconst
--

commit fac7cf28f2a9aa53a47319df280a19a1c866b674
Author: Trijal Saha <trijalsaha2012@gmail.com>

pinctrl: samsung: Add gs301 and gs401 SoC pinctrl configuration

This commit adds pinctrl bank definitions, wakeup interrupt chip
configuration, and OF match entries for the Google Tensor G3 (gs301) and
Tensor G4 (gs401) SoCs.

> diff --git a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c b/drivers/pin=
ctrl/samsung/pinctrl-exynos-arm64.c
> index 73d935bd900ca..343e9ce7bc802 100644
> --- a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
> +++ b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
> @@ -2351,6 +2351,203 @@ const struct samsung_pinctrl_of_match_data gs101_=
of_data __initconst =3D {
>  	.num_ctrl	=3D ARRAY_SIZE(gs101_pin_ctrl),
>  };
> =20
> +/* pin banks of gs301 pin-controller (ALIVE) */
> +static const struct samsung_pin_bank_data gs301_pin_alive[] =3D {
> +	GS101_PIN_BANK_EINTW_NUM(4, 0x0, "gpa0", 0x00, 0x00, 0),

[ ... ]

> +static const struct samsung_pin_ctrl gs301_pin_ctrl[] __initconst =3D {
> +	{
> +		/* pin banks of gs301 pin-controller (ALIVE) */
> +		.pin_banks	=3D gs301_pin_alive,

[Severity: Low]
Should the 13 newly added gs301_pin_* arrays also be marked __initconst?

Their only referrer is gs301_pin_ctrl[], which is __initconst, and
samsung_pinctrl_get_soc_data() copies the bank fields rather than keeping a
pointer to the static arrays.  Once free_initmem() discards gs301_pin_ctrl[=
],
all 56 struct samsung_pin_bank_data entries remain permanently in .rodata
while unreachable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229202627.7353=
41-1-trijalsaha2012@gmail.com?part=3D6
