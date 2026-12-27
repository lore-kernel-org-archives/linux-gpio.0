Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380472;
	b=R2V5njRgR3Gkq1o9GWTRI0l6fDUj8a6t/JR/LdcwLuznQPQ/GrYSIzR85LjJezcQ9WTC
	 BVdRksDmOttr62UfURzUF00a7fR5C7mTqzdA9oCvB35gSBhu9pvzLdRMgkd+S6P0NiCKp
	 VJQwkv6sJy/bWhTC+xFxMBqfI8FglGro+8q3LgbTCx7xXy1Lvb9KjXi+BVzE2L3LgerMw
	 U7A1YzkKJ/Bk46zwnGLPPl900dU40flI6aPPw2IcolDjJ6hchN4ved67EPpb7jwv5w2Pp
	 6RGJRYuVoRflp7tQ1XZlPzBUwybc/Drac9xbRw+X8v1YBAvylPQL9nOne4SjAFPKy2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380472;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=N9DkVL4NJgDKyO2aMDWCZiaRl+KMYrl9au2CzWb7dDg=;
	b=2ZN8N2qNqY4HMj4N4IuOcJ9pI9MAq6zaYnMyBL7UDA7k9irydMHMqJKAelMourbvQ2hI
	 jZGJYg+pgWwNa67RAAxGIB7ybSfWIUaxYtQY0zOIrqtBbC16MFdgo1kOHcZSe5q7t7Asu
	 u8NzX2v1Ze//Tkp7o7kqwpBPp8tjMKxEXdE8LT4ruQA724lRoF7DzLfyGBJ5wjhDO4HCM
	 j23RwHT8B0cP1JH0NkbtJhI/pDN/fHnpUmPGKbD37K8f272FnXxgEk1CfQwNbUAxAzbAd
	 HQzJu1kbyspq/zul7zi8WMMjRG4INj7GoAcGp0dqkv5XKtya5vIOXLZvPSPbx2N8rjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c294gTGt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA0E606A31A;
	Sun, 27 Dec 2026 14:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c294gTGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D741F000D9;
	Sun, 27 Dec 2026 14:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798380471;
	bh=N9DkVL4NJgDKyO2aMDWCZiaRl+KMYrl9au2CzWb7dDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c294gTGtk8EdNrfn2VKp++lIwtWfyO1/S2iJ/1AdnSvHbWcjtY5pMw2XVCviYJ5Bn
	 d4fmD3I1M0QcfuyKJ2FSd+05zZXeEhWvw1hpvrq4K5hZXeII+N0SVi0czbxYY8ZFtJ
	 LZAEpnZgMY4Eqvfz1TyXGjxSA62FGIbYAOs/GGV5SEuOF6s98IN5RGncLD2oTKhOhg
	 dO9GYcjqtVTruQTNz24mpHCKuXFnroHsev40neTUVGCezN++d/nHIG2H983m+e83g2
	 46OmqBKKwOu8xUhE7CcnONzxXZ3SVoAExWZl/dnPpZybnSro1+MYoWJNTMIV5atr2s
	 Cw5iHvzjbLIbQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 0C1DB40C5070; Sun, 27 Dec 2026 14:07:49 +0000 (GMT)
Date: Sun, 27 Dec 2026 14:07:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-sound@vger.kernel.org, Markus.Elfring@web.de,
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
	cezary.rojewski@intel.com, peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev, jekhor@gmail.com,
	oder_chiou@realtek.com, linusw@kernel.org, brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v20 00/12] ASoC: Yoga Book headset buttons and GPIO
 handling
Message-ID: <ea515d5e-5ebd-495f-ba6d-e9917f34038d@sirena.org.uk>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
 <bddd0da20b95758856e52aef12801b76@gmail.com>
 <CAO7O_xjriFkkaBQGG4abLSZwGAN97nparJU1Ws+qxv2To6KMOA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="MzKf51J4wTPQRIWM"
Content-Disposition: inline
In-Reply-To: <CAO7O_xjriFkkaBQGG4abLSZwGAN97nparJU1Ws+qxv2To6KMOA@mail.gmail.com>
X-Cookie: Phasers locked on target, Captain.


--MzKf51J4wTPQRIWM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 12:05:57AM +0100, Maurizio Casciano wrote:
> Hi Dmitry, all,
>=20
> I apologize for the excessive number of revisions.
>=20
> I was trying to get the automated reviews as clean as possible
> before receiving maintainer feedback. In hindsight, this approach
> was counterproductive and introduced unnecessary complexity.
>=20
> I'll stop posting further revisions and wait for Mark and the
> ASoC maintainers to weigh in on the overall design and how to proceed.

I've not actually looked at this yet however you should take Dmitry's
advice here:

> Il giorno sab 26 dic 2026 alle ore 23:08 Dmitry Torokhov <

> > Do not send a v21 right now. Step back, drop the speculative
> > fault-recovery machinery and untested DSP/SST rewrites, split the
> > independent fixes like rt5677 error propagation and GPIO resume restore
> > into small separate patches, and wait for Mark and the ASoC maintainers
> > to weigh in on the basic design first.

and split out independent bits of the series and submit those
separately, this will keep the series focused and make everything more
managable.

Please don't top post, reply in line with needed context.  This allows
readers to readily follow the flow of conversation and understand what
you are talking about and also helps ensure that everything in the
discussion is being addressed.

--MzKf51J4wTPQRIWM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazEbrgAKCRAv73Ows9A4
iRC4AQDXmntTi++JWxZ4G7V/KCjB7uw2i/l5LzO4cLhjI45StQEA3dbCB4w0jRLE
if1Xo5I9I+u/MdP369IAx1KnDqCxeww=
=C5UY
-----END PGP SIGNATURE-----

--MzKf51J4wTPQRIWM--
