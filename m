Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351895;
	b=dLAX8wj7FEU4SpYMSRiEyEGkMjKG3fRSiKM4tS3xli3OvDjONyDKuUnnzsYgukifpo1B
	 xdbA5huZeYzS5WP3NxqXEvcGb/5x4K63CPZ2cdjsjyiiLChzJuxBay3kPUpZxSPVZTlRX
	 nt9ByAXV5tYoAN8uoeOGeMSXSeOJlbGZsbT5nK220dPyrYj4Yk/Xc5hD8Rlk9pR8vc/04
	 Gi8vUderHEcqN4TBGD7D0g6E8bS+pb2/Bk8WXbtOwV6GwB3MvUIa20nkFogdwGXzU1Yqr
	 5V9y/orygDODUA3LeBMQDNXaO232HbPsBWTGZ6PL454r6ocqoQJTiGxYvuiAXZw29MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351895;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cxlGoule0LeDy+Lns/2rve8sMfB6YkrGjwApLM3M7Sg=;
	b=hcu532u2/t3xQ97ZeiaLtbISCkxyOfTVlOagD2kQEc8LDAP3Y2rxG1+fVBPGKChzGeDA
	 2y2L4QfxKYIOrI4uO6zvlkpQj5pzaSJpyhLvZ3XcZ/eT4DRCeqo1e+UJVuRrJ5Qa6yjk6
	 dYJU81AFuunitk4hdqeWHdRtdwHVRi5TEB15lmfO4qFippA1Gf0fQnfl+M6hynwJiL9US
	 2ApJq0wLFf32K3Q99HXD6uYs2SfBgKAtJP/B3lAWiBfFqhzbfA+k3wyH7QL08GWd3docs
	 ZZqbcJfc6jECh05HfMG+j07clxN/QQIwQfkbu4QU3yhGZUl48jWkAY9wmW+EITIwuTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NutkyiCc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DF0606A31D;
	Tue, 15 Dec 2026 16:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NutkyiCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7841F00936;
	Tue, 15 Dec 2026 16:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351895;
	bh=cxlGoule0LeDy+Lns/2rve8sMfB6YkrGjwApLM3M7Sg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NutkyiCcAJ/3Elhk8YWAZk4MfogrqqXQ/NEfI70kyYQflPd7F1E1k360O/kEcfigb
	 LT9u2FVy3kmQWssBl0L8ER01bt2a4jq9Kd5xgW9mOTLeCP+8N65Yr+5dqYyTuqU3Zt
	 U1EjYzLyc/V7UJQFUMXMhq9NM9+mjVRrGxQkEm8krMJstFIXk9inHcs9G1yLNNkKg8
	 xbZdPKmGAU5LhNIKQEzRjVouhLRjCJ8U1p6aPki1iPdUGPyydG2VgCGgw5OKzhAXGT
	 vYRZDvj1k/nW4cJKum93GapqXfbTWsQRHiareCIm3MDIap1kwFUXMoF5joF+Q1Xq/a
	 XJK9DdMhqfp3Q==
Date: Tue, 15 Dec 2026 16:24:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
Message-ID: <20261215-drank-villain-3425d548a9e7@spud>
References: <20261209165355.3775544-6-conor@kernel.org>
 <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
 <20261211-showoff-whiny-eb1339f566f5@wendy>
 <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="1VS5grb8Ed/SkSTi"
Content-Disposition: inline
In-Reply-To: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>

--1VS5grb8Ed/SkSTi
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:21:01AM +0100, Linus Walleij wrote:
> On Fri, Dec 11, 2026 at 5:24=E2=80=AFPM Conor Dooley <conor.dooley@microc=
hip.com> wrote:
>=20
> > Hmm, there's some plausible stuff from Sashiko, want to drop and I'll
> > clean them up or is it a follow-on job?
>=20
> Just do follow-ups if you think it's worth it.
>=20
> My stance on Sashiko moanings is that when developers see them
> perfect becomes the enemy of good, patch series are iterated forever
> and just swell out to dozens of patches. It's better to merge first
> and fix up later.

Right. I sent some follow ups, and seemingly one of those doesn't pass
muster either. It probably don't matter at all because I doubt people
are going to care about software misreporting a pinctrl config change
as a success when it wasn't when their device no longer functions because
it went into lockdown, but I can't abide knowing there's a problem and not
fixing it.. I'm going to send a rapid v2.

--1VS5grb8Ed/SkSTi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayFp0wAKCRB4tDGHoIJi
0oFTAQDaBb8uk9MfSOwUlGoZpLJy7jOcSZPIrP2r1+Vu+lossQD8DVfbOx6WYg8l
5fOsHRWHGgECCxWArFXonuO+zf9zJAQ=
=q+y8
-----END PGP SIGNATURE-----

--1VS5grb8Ed/SkSTi--
