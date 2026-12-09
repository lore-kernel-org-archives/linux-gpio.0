Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838161;
	b=yMhyVSfjZNkm8Z8NT9sDabZU8dWsraZFvtxvB8fIlR2j2bKrPmGGrTB/EdLmEkZJB2oL
	 w7j2i+UhB8S7G9a2tJHj5BMdMOgTbZ7DmXRmhW4RL4Oen6nGNfuStvcOQvRrjwlB4oL3Q
	 hfP3pl1hTBOC80TbGVW23CHp6bZ270DYlsNkPffymFtAaBYd5K3WpgqFeTc+pdu1h69Wo
	 oDZ7lh5aHceyqgbMYfT2hJFkhdKY50sOp1F1b+dYOCLum4MD/LbiwxArwU/8KBp5ocE0C
	 aduGSfycTCnB+kXDk50PFPA3vtJkmHOHdy/Bc7EkYrK4o09YzWZKX/TLvahMqMJV3Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9Ruf3EGDf98Ff8UPGndwylMFy1EqeUTL/NsaLfItAQI=;
	b=5JV41b8BhwwZqy0kLpJHhz+gfU73T13Ebiukbr7pVnH1x99vuSjzaxV7Zcbzk97fY1z0
	 caIpm2amSs67+2ql0tEzyHvnXDKZQ3hJKx4V3Uhooi+f6bw34Otza4DNZQEkcth+8Hezi
	 yziJxfU4fwj+WxtJJkNmAwTlXg4Qf1Z3ZfMF33ki+rsInj9jFu/xhvH4WJtI6jvO7k/kD
	 +Uyzm4X3cXrJlqLSIOZmkpFK202OuKoHlD63bFeWAkaTcj2nanjGpEchAIbkUi0AUAmw+
	 DSzBiOsJBh3+0utDvn7TwmjcskKW5Him0Vc7rybqhjkrTKAq+2gWxnbpA0zq397TGew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTe7G84y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3674606A31D;
	Wed,  9 Dec 2026 17:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTe7G84y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4911F0092B;
	Wed,  9 Dec 2026 17:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838161;
	bh=9Ruf3EGDf98Ff8UPGndwylMFy1EqeUTL/NsaLfItAQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PTe7G84yQWwuqFUweNGuQr1ztIMgmQyE5p8Hh4iQmuVWm1oLVuOS1760i9RYpVPdf
	 3fS1cpAoCAQ6Cu+H0z7PONeFQGBIb0PrGajzbtObCUlNgaITrMmzAxGR/rLMu07dMR
	 UrtsjozZzQLFHBsrbk/iV/WNIaxgaGCkyBpu1Pyllrr9Qn1fI/jlMgUp4PNcN7tjuO
	 J0k21mSAAEW/mQyU+7CG30DyjGClFhHGHVVqY5Pjei0mMFyVv70NPcYxld9K53HZrB
	 cIV2CkGTKivPhXB+SVC0YdqOzxt+Aq2duBlWLaEyv9r9IjbH1pn+CgKRaUHk4lENgY
	 0G26Yfz1EwdyQ==
Date: Wed, 9 Dec 2026 17:42:37 +0000
From: Conor Dooley <conor@kernel.org>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: gpio: pca95xx: add NXP PCAL9538
Message-ID: <20261209-groove-imperial-7ae1ca4f41f6@spud>
References: <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
 <20261208092158.1474516-2-alexander.stein@ew.tq-group.com>
 <20261208-difficult-graveness-800c2018d619@spud>
 <7227808.LvFx2qVVIh@steina-w>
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
	protocol="application/pgp-signature"; boundary="huofg7LjFo33m1Qw"
Content-Disposition: inline
In-Reply-To: <7227808.LvFx2qVVIh@steina-w>

--huofg7LjFo33m1Qw
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 07:39:21AM +0100, Alexander Stein wrote:
> Hi Conor,
>=20
> Am Dienstag, 8. Dezember 2026, 20:20:25 Mitteleurop=E4ische Normalzeit sc=
hrieb Conor Dooley:
> > On Tue, Dec 08, 2026 at 10:21:54AM +0100, Alexander Stein wrote:
> > > From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> > >=20
> > > The NXP PCAL9538 is a 8-bit I2C I/O expander similar to the
> > > PCAL9554B/C types.  Document the "nxp,pcal9538" compatible string.
> >=20
> > Why can this not use a fallback to an existing device? Ditto for the
> > other comatible you're adding in this series.
>=20
> You mean something like this?
> - items:
>     - const: nxp,pcal9538
>     - const: nxp,pcal6408
> - items:
>     - const: ti,tcal9539
>     - const: ti,tcal6416

Yes, exactly that. And you'd not need driver changes in that case
either.

Thanks,
Conor.
pw-bot: changes-requested

>=20
> AFAICS the registers are identical in both cases, so this looks reasonable
> to me.
>=20
> Best regards,
> Alexander
>=20
> > >=20
> > > Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> > > Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> > > ---
> > >  Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 1 +
> > >  1 file changed, 1 insertion(+)
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml=
 b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > > index d671aaf83bb7b..ea8aec989a8b5 100644
> > > --- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > > +++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> > > @@ -66,6 +66,7 @@ properties:
> > >                - nxp,pcal6524
> > >                - nxp,pcal6534
> > >                - nxp,pcal9535
> > > +              - nxp,pcal9538
> > >                - nxp,pcal9554b
> > >                - nxp,pcal9555a
> > >                - onnn,cat9554
> >=20
>=20
>=20
> --=20
> TQ-Systems GmbH | M=FChlstra=DFe 2, Gut Delling | 82229 Seefeld, Germany
> Amtsgericht M=FCnchen, HRB 105018
> Gesch=E4ftsf=FChrer: Detlef Schneider, R=FCdiger Stahl, Stefan Schneider
> http://www.tq-group.com/
>=20
>=20

--huofg7LjFo33m1Qw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmTDQAKCRB4tDGHoIJi
0lSmAQDCcBhW/qmUGkXK0XVJXXIke5xgTB47KSrNSeY0xu00iQD/W3IRrUjjdc2s
w1uhHfqZj+owDY5hwy041xTDDgnKQQU=
=z+ld
-----END PGP SIGNATURE-----

--huofg7LjFo33m1Qw--
