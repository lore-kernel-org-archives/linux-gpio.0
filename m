Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.101.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936618;
	b=2nbT+nHOEVqgchTvvgTYV8tpBdXkM5aiywll1PCCs49gxUSIvaCmSYCDHlxabe2E3SEj
	 ghxDFLFjygvdifNWlA6+EcvULfinMK1Y9DUjDWnTaghusrQLD5WpArceUNZ5+Bm5nnKkl
	 YDGA77om+TAEZ27QD81UVY4z8/oqOhhtwL847X3lf7+MAsRZ+AG2TNEO6ETuy0PeRAfFh
	 wkNwoLrOy1xjXdQtTC0xpXSNBDGyQL/h6U23X2vjlMzSFZ1Boy6EzQeY094JCm8nlW5bB
	 kcPViRWrIr8rV5s1wtcqBmd8mrYB/Qo5+vrLeNw7D06e/4Q+F7nKxtiL+O9vaP4oU+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936618;
	h=DMARC-Filter:Received:Received:X-Spam-Checker-Version:X-Spam-Level:
	 X-Spam-Status:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RhnrJF4g1KtRTAwNPnhOKb+/BE6Na7/H4p1KgsFz6AY=;
	b=3jO7FJS442GEEokoh4qccHbXalPfaKWqGTftyLmEJzmicKou+PlnsLcfbTMKjgXibR45
	 jbAA+WWRXq1JhAT+VxTnXP/UfgqhG/J6DPx71vSiia9W11/e4yukjBG1hZL/XTpT0W7Oh
	 1IELaLw8rQMnOSRy5QALoHi4F3TwiT3shXpb+qCNFUggwvibsXISQXRaaCtfewcZxRmXF
	 MOdTJT0ic0XS1W0kDwykIkxXnuWnTuS5g/jFHGEHeHHv9okM3LhvNIRuJoARH5sNNBu2g
	 qVGxNdvO8VxGj3lGc5HGFeVAYnlioRKykpjdqQcpQMbkBrOOABHIYaopEfUKgx8wxjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sys-base.io;
	spf=pass smtp.mailfrom=sys-base.io;
	arc=none smtp.remote-ip=185.233.101.22
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D8D606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sys-base.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sys-base.io
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id 2B9083700F73
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 21:03:33 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id A3E89B8AE36; Thu, 10 Dec 2026 21:03:31 +0000 (UTC)
X-Spam-Level: 
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id B219FB8AE19;
	Thu, 10 Dec 2026 21:03:30 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:03:27 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
Message-ID: <axsTn5SO6khi4OgE@shepard>
References: <20261205114659.1111076-1-wens@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5TV+65pXESBzPCya"
Content-Disposition: inline
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>

--5TV+65pXESBzPCya
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu,

On Sat 05 Dec 26, 19:46, Chen-Yu Tsai wrote:
> From: Paul Kocialkowski <paulk@sys-base.io>
>=20
> The function_is_gpio pinmux op allows the core to find out whether a
> GPIO can be safely requested from a pinctrl property and requested as a
> GPIO at the same time.
>=20
> This is especially useful to request a GPIO with a particular drive
> strength, which would otherwise not be possible on strict sunxi pin
> controllers.
>=20
> Match the "gpio_in" and "gpio_out" function names explicitly.
>=20
> Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
> [wens@kernel.org: Match explicit function names]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Thanks a lot for picking this up!

All the best,

Paul

> ---
> Changes since v1:
> - Match explicit function names
> - Link to v1:
>   https://lore.kernel.org/r/20260517171405.3697469-1-paulk@sys-base.io
> ---
>  drivers/pinctrl/sunxi/pinctrl-sunxi.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>=20
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunx=
i/pinctrl-sunxi.c
> index bf4ec4665e2b..4c37769d4226 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -828,6 +828,15 @@ static int sunxi_pmx_get_func_groups(struct pinctrl_=
dev *pctldev,
>  	return 0;
>  }
> =20
> +static bool sunxi_pmx_function_is_gpio(struct pinctrl_dev *pctldev,
> +				       unsigned int function)
> +{
> +	struct sunxi_pinctrl *pctl =3D pinctrl_dev_get_drvdata(pctldev);
> +	const char *name =3D pctl->functions[function].name;
> +
> +	return !strcmp(name, "gpio_in") || !strcmp(name, "gpio_out");
> +}
> +
>  static void sunxi_pmx_set(struct pinctrl_dev *pctldev,
>  				 unsigned pin,
>  				 u8 config)
> @@ -974,6 +983,7 @@ static const struct pinmux_ops sunxi_pmx_ops =3D {
>  	.get_functions_count	=3D sunxi_pmx_get_funcs_cnt,
>  	.get_function_name	=3D sunxi_pmx_get_func_name,
>  	.get_function_groups	=3D sunxi_pmx_get_func_groups,
> +	.function_is_gpio	=3D sunxi_pmx_function_is_gpio,
>  	.set_mux		=3D sunxi_pmx_set_mux,
>  	.gpio_set_direction	=3D sunxi_pmx_gpio_set_direction,
>  	.request		=3D sunxi_pmx_request,
> --=20
> 2.53.0
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--5TV+65pXESBzPCya
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbE58ACgkQhP3B6o/u
lQzZkw/+L84UkqimFkXgO09WpFtDN5pfIyz2Y1ecSHbs9x7juk3vZLy6OaNf23vz
3Hrgxah8aZHTSk8FigvbO34pA53P/8hmPrW9QDwuha/wy4AzfgCiaBY1AbvIoklk
8pEq5TkUvJi68vtC+rl3lN2jdDfFCPmUujKIZMqSVbVrpn+2ycNGcNz+KBLDSTXK
3rIj9SO/vDqS2E3Qgsl/6+CvHMN2wuJNFL7aY6H3jRKig+6fRsZnewpxTk0xblsW
xU5JbzpR38wXvPOQCAior6oEWyOZt6sfv9VedfUuOmWZk/QlcmW6PDd0zF1J6m+4
okknHcsQwU+f3e6tidYoNmOt0tDl+mYgQBZiHzyLZqhBvd9OCyFH5Te+qWXP5JVY
W+RRvJx/l65ukagsuttc2gUQhBNC/vO6nyPCkDu2ulLdlPbRhosXO2W/ofcbRuA7
RHPumz5SSh73Hi5Au3HtSZ0H7C43BglmZ4k6oeEpPSCCfWFS1JZrHzTCKHlNp4WR
K7jxRrmfiIqyqiMZUxENX4d7bMPiVss54tAalkd135duyFBMjv+bbRunbv7pQvsX
mC0no648sL8Pv/d1ualACfPeJKweIZztjuAMpPM7w2vakDgjUp+LVPyvQjKqLrwW
o2TcQ97YaBG0dSZZIse71kfa7+kSNrxtkxIYna/wa2F6zADjD4k=
=/Fr5
-----END PGP SIGNATURE-----

--5TV+65pXESBzPCya--
