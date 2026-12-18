Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618356;
	b=hOji1lVIq4E1mFDIg03IDlgH+jVLEiwOnj9QizAiYpz2sPvX754hIk5+Ar/kylmRw7Py
	 VhO98iVGjdvdrVz7MM6Jw83Ds7D7rLbRRMMvmh2xTNgggZayDdz3t0fkwnpmuhs0R/VNM
	 D2uhUaVjAbXrV12YBUH+5kkUVrZYowZVZRXaxXHDu9/AdQtzavXvhZOClqXVflIwoXp3S
	 XOypRvhuXwUdo3/v7Dmr/Jsxlen1LW+qPSjZUcUkX8SUfmF4eT7LyIQCs4MLVWLySClVl
	 Skm7Fg+ttJqVvKhUE3cGXBSlESpgvSJYrs8SC7/88MJgCmVIAP1WdQm30w367uVlzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618356;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z2+oS9zrSLc9YD8QZUm2l5JEOAwJd7XdCOaWFj01XPI=;
	b=p2UECqCIonEpZw7aoe6btvnzIZJm1A68SRd8c5kYL4jrjiZ9s74xd46HjbFMkD1E5JVr
	 ztjF6dhoTAeKdYpfUElkBtNv/DAmoWrZQldXuXeXK4sADmWRZyepdN4kke8X2pYSzItrO
	 ueypCEm6Ko+cCh0WAgepDfZlJURddPNF7fbB/sGAUWOge2vi8qU9aWPiMTToAJxRrEEw5
	 Y9ghIOFN/sfzhnCUEETUxySmVDYqd29/V0gLaLdsrWh6Y/tHerSEiHUZrZxfQMrZfGnxI
	 /5ipzA2t7U/zecraeNFGOW9GuL2as81Nj2EJbsuBU2wBO82lFUecK7dreiEPgj6GxaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jluQUBmM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F200606A32D;
	Fri, 18 Dec 2026 18:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jluQUBmM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810911F000D9;
	Fri, 18 Dec 2026 18:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618355;
	bh=z2+oS9zrSLc9YD8QZUm2l5JEOAwJd7XdCOaWFj01XPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jluQUBmMHezvouuhVzjMHdq4DVcZHBr1PmRN22bqNegjbHAmy5N5TVluIoHpZbbhZ
	 opTmbDjiIqx3TJBZBHxc0D0U9YqKuLMxtOo8+rclAMlhMmuOYSyqyPDdcnIZDONWN9
	 l+KTLXz64CyDAlX3QV9II1U1hQxucKP1NPjrDs1bxBv++dlcJExXi6a+Plk5OHHR2/
	 tVklsaExQhyQzQl4eYpIAeipDZSyQ6NesCzTkYTCP0EvtbEefApx4nkU3Kj6kek1CQ
	 Of5TWVj8IqUs2FgErKm0OWF99Ye0hVQsdJ7HmIpk5NNlOKhk5jr869HSTaUNAjYOfW
	 S/tmjkZiK+GGA==
Date: Fri, 18 Dec 2026 18:25:52 +0000
From: Conor Dooley <conor@kernel.org>
To: Ze Huang <huang.ze@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 3/4] riscv: dts: canaan: Add GPIO controllers for K230
Message-ID: <20261218-ferocity-boxcar-c5f2c38ed41f@spud>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-3-e12d4ad43fe9@linux.dev>
 <sashiko-outbox-273577@kernel.org>
 <DNO07NW9HB6E.3NMNNEM2WLND1@linux.dev>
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
	protocol="application/pgp-signature"; boundary="Us6jI5oT2N3vkYRd"
Content-Disposition: inline
In-Reply-To: <DNO07NW9HB6E.3NMNNEM2WLND1@linux.dev>

--Us6jI5oT2N3vkYRd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:37:13AM +0800, Ze Huang wrote:
> On Thu Dec 17, 2026 at 1:12 AM CST, sashiko-bot wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] riscv: dts: canaan: omit RST_GPIO_DB reset in K230 gpio0 and
> >   gpio1
> > - [Low] riscv: dts: canaan: gpio0 and gpio1 placed out of unit-address
> >   order
> > --
> >
> > commit a3f36fc468895deacb7f114590b68cc89220b5cd
> > Author: Ze Huang <huang.ze@linux.dev>
> >
> > riscv: dts: canaan: Add GPIO controllers for K230
> >
> > This commit adds the gpio0 and gpio1 DesignWare APB GPIO controller nod=
es
> > to the Canaan K230 SoC devicetree, mapping their 32 lines each to the
> > pinctrl controller via gpio-ranges.
> >
> >> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dt=
s/canaan/k230.dtsi
> >> index 6dcb628a960b0..86929ad3c5286 100644
> >> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
> >> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
> >> @@ -109,6 +109,118 @@ sysclk: clock-controller@91102000 {
> >>  			#clock-cells =3D <1>;
> >>  		};
> >> =20
> >> +		gpio0: gpio@9140b000 {
> >> +			compatible =3D "canaan,k230-gpio", "snps,dw-apb-gpio";
> >> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
> >> +			#address-cells =3D <1>;
> >> +			#size-cells =3D <0>;
> >> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
> >> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
> >> +			clock-names =3D "bus", "db";
> >> +			resets =3D <&rst RST_GPIO_APB>;
> >
> > [Severity: Medium]
> > Should gpio0 and gpio1 also specify RST_GPIO_DB alongside RST_GPIO_APB?
> >
> > Both nodes wire K230_LS_GPIO_DEBOUNCE_RATE and gpio-dwapb exposes
> > hardware debounce in dwapb_gpio_set_debounce(), while reset-k230.c
> > defines RST_GPIO_DB as a separate reset line from RST_GPIO_APB.
> >
> > Nothing in the kernel deasserts RST_GPIO_DB.  If a bootloader or kexec
> > leaves it asserted, debounced GPIO inputs and interrupts remain held in
> > reset even though PIN_CONFIG_INPUT_DEBOUNCE succeeds.
> >
> > The v1 discussion noted that hardware reset defaults deassert
> > gpio_db_resetn, though that does not guarantee its state across
> > bootloader or kexec transitions and leaves the devicetree incomplete.
> >
> > Supporting both resets requires raising resets maxItems in
> > Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and
> > switching dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared
> > reset array.
>=20
> As discussed in v1, I'd leave RST_GPIO_DB out of this series. The K230
> TRM says the debounce reset is deasserted at hardware reset, and I
> didn't find any code that changes it in the public CanMV-K230 boot
> firmware sources I checked.

Probably worth at least noting it somewhere, maybe under the --- line if
you consider it not worth committing, so that sashiko isn't complaining
on every iteration about this.

>=20
> >
> > [ ... ]
> >
> >> +		gpio1: gpio@9140c000 {
> >> +			compatible =3D "canaan,k230-gpio", "snps,dw-apb-gpio";
> >> +			reg =3D <0x0 0x9140c000 0x0 0x1000>;
> >
> > [ ... ]
> >
> >>  		uart0: serial@91400000 {
> >>  			compatible =3D "snps,dw-apb-uart";
> >>  			reg =3D <0x0 0x91400000 0x0 0x1000>;
> >
> > [Severity: Low]
> > Can gpio0 (gpio@9140b000) and gpio1 (gpio@9140c000) be placed after
> > uart4 (serial@91404000) to keep the soc child nodes sorted in ascending
> > unit-address order?  Documentation/devicetree/bindings/dts-coding-style=
=2Erst
> > requires bus children to be ordered by unit address.
>=20
> Yes, I'll move both nodes after uart4 in v3.

--Us6jI5oT2N3vkYRd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV6sAAKCRB4tDGHoIJi
0hmLAPwNY88A52bcHaghfs7ypvni1KoiuKn53lqYtSlgGmnDqQD+M4T717M+a0h2
kv/TunTMAIodAusJOCWGs5Hf9Bv0mAg=
=lYaM
-----END PGP SIGNATURE-----

--Us6jI5oT2N3vkYRd--
