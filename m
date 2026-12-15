Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351949;
	b=EGO2U101zcg6FZiPuKJGZQPng83JdIaQ1bzaF0dplEUqcZOIO/6Z8i2RAhMW6mBnrxw1
	 zR2Wsx7dtHaKO4ZZpcs2v3anvpaCdUg6lYnrfNGb0QItx+qD9NnYmdSVouYEbOSionzyW
	 j3GwMTvhamNCaapUFJR2HfY2V08+v9p3sb7xiMZfEaSzJadfbIvRUTBdjOfjvnORfIaR1
	 wvxxQgBaBpLiDs2q43NZ1tHf/byJWV+vKX5ixPogkNyAny8F5SL4/WPr/9vADVOQSBl9k
	 1tFO3UeaNZFvUCxz31zg6jvO+i36mxz7vHKo+HFCNqU/Y85n4nqF+mflBc3IZeI0dgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351949;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k/nYLbjP9IQn1nT2dCV//a4v5FKB5pNFrP5VZTr8c+g=;
	b=NGQpjwc5I9z05HEYyBvg0t2f7mGTQAtm05xM38g7ln7B1YZjf6OiN6vHJs6klJb6aqtm
	 zk1PJBKlnxOX4ufgWUg8zUsjb2tnp2Wiy1vffBqIJKWquhsO363buqfulGsW0YsH5sDCn
	 ycG90gsDQkiJSu1/Fu2R5MEoz5IgwjIzBVYKAthYcjefwJe0Ch0pmIovm1wURMCQSU1xx
	 HAkykOJoD3oKWCFOoILdQ2m623cCp4PUHARR4In6RyrvDAgC+JFcJUm22L9fYGCXHSRqs
	 9flZsZBwItD/fbzpk98PpjGNagqlNEPGKTLRYiBKFGfpWUeIsd6jPTGnC+BYDctjfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNnIpLYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97B6606A31D;
	Tue, 15 Dec 2026 16:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNnIpLYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892321F00936;
	Tue, 15 Dec 2026 16:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351949;
	bh=k/nYLbjP9IQn1nT2dCV//a4v5FKB5pNFrP5VZTr8c+g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZNnIpLYfe32ezQMtgAsNVT2dUITmKQESHohAau+RYCEQIzlqyej5Sr1ul0TZ8wEPa
	 4oTNTlAFh7/DgxiGTi2yXyLzj939oRiHIMIf0nhTNzIegv1m3smIvgOrFi8c169uO/
	 YofIVPJRABLvxgfr8rTM/qxqmcgwiQS8wJ9aJVlziun3PFoW2x+wAgRfb3J/27bWln
	 CSt0sfi8QKBUy2kmXG2H0psIvsQJHIVsoNQagMVnfl9mf+Jw83Rm8QRROEroS6mguM
	 oGKgApzxG6GeVbLK0ZSuW0l9v8w8tVrH8tHaKZSN35k+Fr06PvDbx0EYJFonm5u+uo
	 8HlLpyPMxS+pw==
Date: Tue, 15 Dec 2026 16:25:46 +0000
From: Conor Dooley <conor@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Subject: Re: [PATCH v1 2/2] pinctrl: mpfs-mssio: move config lockdown check
 to the correct function
Message-ID: <20261215-sardine-dilute-d5cd0826034c@spud>
References: <20261215160505.2816313-5-conor@kernel.org>
 <20261215160505.2816313-7-conor@kernel.org>
 <sashiko-outbox-271063@kernel.org>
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
	protocol="application/pgp-signature"; boundary="+SgAlyvOOJRbVjjv"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-271063@kernel.org>

--+SgAlyvOOJRbVjjv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 04:15:09PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] pinctrl: mpfs_pinctrl_pinconf_group_set() ignores pin config
>   lockdown error
> --
>=20
> commit ff8d8f8cd16a4f4dd795f596b070a18b67fbc421
> Author: Conor Dooley <conor.dooley@microchip.com>
>=20
> pinctrl: mpfs-mssio: move config lockdown check to the correct function
>=20
> This commit moves the bank lockdown check from mpfs_pinctrl_pinconf_set()
> into mpfs_pinctrl_pin_set_config() so that group pin configurations also
> check lockdown.
>=20
> > diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/p=
inctrl/microchip/pinctrl-mpfs-mssio.c
> > index f27f80bebce1a..a2a91e4d5858f 100644
> > --- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
> > +++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
> > @@ -558,6 +558,11 @@ static int mpfs_pinctrl_pin_set_config(struct mpfs=
_pinctrl *pctrl, unsigned int
> >  	int reg =3D mpfs_pinctrl_pin_to_iocfg_reg(pin);
> >  	int offset =3D mpfs_pinctrl_pin_to_iocfg_offset(pin);
> >  	u32 val, mask;
> > +	int ret;
> > +
> > +	ret =3D mpfs_pinctrl_check_lockdown(pctrl, pin);
> > +	if (ret)
> > +		return ret;
>=20
> [Severity: Medium]
> Should mpfs_pinctrl_pinconf_group_set() check the return value of
> mpfs_pinctrl_pin_set_config()?
>=20
> Right now the loop in mpfs_pinctrl_pinconf_group_set() ignores it, so on
> a locked-down bank it logs an error for every pin in the group, still
> calls mpfs_pinctrl_set_bank_voltage(), and returns 0 to
> pinconf_apply_setting() instead of -EPERM.

Probably never matters, but I will fix this with a quick v2.

--+SgAlyvOOJRbVjjv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayFqCgAKCRB4tDGHoIJi
0k7GAP9J9AD/Yu3VJ/ELsprNVz5p9bqvmSR4gtL5g7Lsn45+nAEA5c9wKfbJLJLA
FvFgsQr9P+/0UO5lQbwzYXreIdDwcgI=
=rnwe
-----END PGP SIGNATURE-----

--+SgAlyvOOJRbVjjv--
