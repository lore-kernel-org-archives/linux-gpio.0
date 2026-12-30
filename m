Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671678;
	b=G8H1qblONZGKZZDRJnOIjK25HqdKs0ysdfXzmtBZdwET7ATF6UpMJYTDYKqM7C7HQXia
	 wctP/aNZN2McOeND9JZvlwHlm2L8owB/HPtY5SHyz5fnQ8fQ1FndgR0MxSW9BMfFXoqjS
	 JkIpAMFLqriqKCMwfiYQFuXgt3Sd++M5RmtmIHMt7FZnca/73KpitA26LaDpOISK5qeCz
	 Us5ljpjyThoIBvJBlE4pt4Ji7LsxEl99tMaaqyb7fQ79/sJriCptG2N34aLoM7ZH4SvfE
	 s5b7kephD1nyRBDDb5wOT3VsENLXPL9L2doGuDlCelEso2oERoa+ONBaZj4xE9H4vmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671678;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Cp1+wVe+G1L0F9Fuh4/5VBfZkaPmozTfY7FxAj8vpz4=;
	b=m1iBA5Nowq8TacKCo9yeEALmeJrKJEZ3VvBUTKt2jWPQW+pkJPzBa3qwA+HQGioBwfuQ
	 PivBN0LBCuk8L679GciwerhZmB8taOcY0Az6WI2agrLc9O0vRRS/ggyjiCmwkjUAJ+wAn
	 qaRorDeNP3toKsSUdqYr/ZX/8TZofzPMKuSj1Yxlpa8IpJ7MctRug/U5JJOvTP/iyUL0c
	 sKsgBpiux2M508wB8/wkk+Nm7vjZRwfoYHK+E63CpChaIbDvgBUgDwU9p6X8DjawIdWL6
	 pHBKQoWiQimpFQ5MRpUdrZQB5QBhK+Z+kaq6cKXvU4vfHk5AocJNJxEd1s3r9i6fK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg1mVKZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F393606A31F;
	Wed, 30 Dec 2026 23:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg1mVKZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86DC31F000DA;
	Wed, 30 Dec 2026 23:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671677;
	bh=Cp1+wVe+G1L0F9Fuh4/5VBfZkaPmozTfY7FxAj8vpz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xg1mVKZYlSeJ7MH/PNxV/lywhhDK0ub+jswbAPes6Je2WyQG/XB+kOmZzg/Pdon+b
	 QuntBm3MLaX9TGPs12UHMe3lUIqk6Evem5yXrErqZSr/7wflzvSotjytjW5I+/OfKE
	 mxhkuwUS26nnWspn0ETmYbWhMLYKXG+STD5ao2a7MvSbQrDUGSONxdvLBQhuNWiwrL
	 lxoLZwjeTdtoOysaOaBTI64DcKrHGf1LUI5uNZ4AO+GOl/T2eDdkpL1Kk2sfFDEJyA
	 i+fgBTbDb8AdIKAZZap0YE5pulXtrbBAoE4tb3b5MGBO7HsgP7grgU6Iu5YZYvgKNI
	 85/ltWeM6kJkg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id CFAF743BD2E3; Wed, 30 Dec 2026 23:01:14 +0000 (GMT)
Date: Wed, 30 Dec 2026 23:01:14 +0000
From: Mark Brown <broonie@kernel.org>
To: Bongjin Jeong <raum.jeong@ucgroup.io>
Cc: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH 0/6] regulator: Fix double put of enable GPIOs, and two
 adp5055 fixes
Message-ID: <cf215c29-88f7-429f-a451-fe8b9e2e403d@sirena.org.uk>
References: <20261230121954.968-1-raum.jeong@ucgroup.io>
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
	protocol="application/pgp-signature"; boundary="GI0vrN8kGLh+XSit"
Content-Disposition: inline
In-Reply-To: <20261230121954.968-1-raum.jeong@ucgroup.io>
X-Cookie: Phasers locked on target, Captain.


--GI0vrN8kGLh+XSit
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 09:19:48PM +0900, Bongjin Jeong wrote:
> Four drivers get an enable GPIO with a devm_ function and hand it to the
> regulator core in config.ena_gpiod. The core takes over the descriptor
> and puts it when the regulator is unregistered, and devres then puts it
> a second time. This is the problem fixed for max20086 in commit
> a88cef7e29dc ("regulator: max20086: Fix double put of the enable GPIO")
> in regulator/for-7.5.
>=20
> Patches 1, 4, 5 and 6 fix it in adp5055, tps65185, bd9576 and bd71815.
> Each was reproduced on User Mode Linux with KASAN and an emulated
> device on a fake I2C adapter: use-after-free reports after a few
> unbind/bind cycles before the patch, none after it. None was tested on
> hardware.
>=20
> Patches 2 and 3 are two more small adp5055 fixes found while reading the
> driver.

Only patch 1 appears to be visible here, some sending problem?

--GI0vrN8kGLh+XSit
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazWNOgAKCRAv73Ows9A4
ienBAP9W7lFRpk0XKX0L/EZHkxcizo/3ZtB6El6d5aJugCZ3iAD/eBjefmZFY2EN
1jEqQdCH+sNQvGlvsPSVRYSFhrr/BwE=
=1Z2Y
-----END PGP SIGNATURE-----

--GI0vrN8kGLh+XSit--
