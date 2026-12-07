Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635936;
	b=lguchmpc19DAtQQ6O/OS9doDvLL0enGjkVHlode3wFag4aK1r7WJjhs2kybbQEWVurzk
	 3/r0ZLJ9l5treQTaGu5vcdJBO23gFrATR1YmQm4on8uOgaKsfUBmpVo739sxGOhyKbb1E
	 vprt5HY97EFtRPB56cs/Mb8HB1q7Te4RvD7w9nLQh4W5b7iqSjrP+x2Mx0ERGH9AsHr8/
	 eq56YcQQKuCWKBp4VbJKBqKSJYcdsl8go/okpwSUFpyI/ARU67JiRd7Mzxb2HuIPINesr
	 UeYn/PedapPlUjvi3oez38mI7i9YJRpjxlupSrb3yFFgvs1wUATGT9vauw2xZwXm8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635936;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 Subject:Cc:From:To:X-Mailer:References:In-Reply-To;
	bh=jxvj/qYIIvXlWC2TlHjT5UC2Pi+YjYl76VVENNvQW64=;
	b=NtmrLukAUAjsMqVpxpJI9nRS9/ZX3Pm7AkH8/gpxeeihgO0cTd8aU+y+4GjKMfovHi7H
	 ObxEyFmoHR2C6HU7yMPWrl/xxTXIeGLU276CWg6hKXwe0vqADaBHc25VOj6SV2EV1MoYs
	 eWiDpAOiruQkW0XblR6mo3hw6akMKuvTbewgNBO3LLo7vyGgr51coHhVYHHHVQKqwUOZj
	 EcBV3/QC3d3e4Mr1PzlI7MpBiIwOZKXQq9TZyexr3tt+ePv9h4EuTP7l48qsnAtdGWAOI
	 qF86BB1JMvM2AsjEVhshvI6PVSlkel4E2ZPk9wXBYYlZaZ1uOI1A8eqHSxK7M/oPhgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA0VDZ8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8A8C2606A68F
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 09:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA0VDZ8c
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DBBF61F00A07;
	Mon,  7 Dec 2026 09:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635936;
	bh=jxvj/qYIIvXlWC2TlHjT5UC2Pi+YjYl76VVENNvQW64=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=lA0VDZ8cbkPe1i705+hCZLAnOPLvNJsovJ2Nc3QRXe9J6JdZ/0HXDaxYcSVChV72C
	 YAhmFlCuxWSAaCrLfDh2q1Ad7Y/kwbQYH+8j0Mfed4HcKZjhbS5Vl6cQHnFDRxmNzG
	 sqAaFf7mTwvRUmqgSnPKuAW/7FawlRYMlVZ3LlEwak6LKu/J9oJDT3tPLTsgDvgrtk
	 2eHKoyfcvtQEIjvEcO64AimaPSe9rnINZR3jY01wUm7IRor+Hv5vEWVT78A1LywVIy
	 cUo5NmL5XSqwSnRUrz76MUZEkVR0XbkFLQwv4MqH+m46QSgCibJblGibk4VAl2wlnb
	 8QfG0o3nE+Ogg==
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 10:32:12 +0100
Message-Id: <DNEEA921WU7N.317591BAHCRC7@kernel.org>
Subject: Re: [RFT PATCH v2 01/14] gpio: regmap: use the correct number for
 .ngpio_per_reg
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Petar
 Stepanovic" <pstepanovic@axiado.com>, "SriNavmani A"
 <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak"
 <joseph@telaak.dev>, <linux-gpio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, "Sashiko" <sashiko-bot@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-2-mwalle@kernel.org>
 <awm7qL5J02ivp_XC@ashevche-desk.local>
 <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
 <axFAnZgZ7m7-Tke9@ashevche-desk.local>
In-Reply-To: <axFAnZgZ7m7-Tke9@ashevche-desk.local>

--b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 11:12 AM CET, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 11:21:09AM +0100, Michael Walle wrote:
>> On Fri Nov 27, 2026 at 6:19 PM CET, Andy Shevchenko wrote:
>
> ...
>
>> >>  	/* if not set, assume there is only one register */
>> >
>> > ^^^ Seems like the comment lacks of an adjustment.
>>=20
>> No sure what you mean. If ngpio_per_reg is not set, it's still
>> assumed there is only one register. Regardless what ngpio is now
>> initialized with. Or do I miss something?
>
> But can one register be longer say 32- or 64-bit?

It can only be "unsigned int" because we are bound to that by
regmap. Thus I still think the comment is correct.

>
>> >>  	gpio->ngpio_per_reg =3D config->ngpio_per_reg;
>> >>  	if (!gpio->ngpio_per_reg)
>> >> -		gpio->ngpio_per_reg =3D config->ngpio;
>> >> +		gpio->ngpio_per_reg =3D chip->ngpio;


--b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxZ9HBIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/h02wF8Drf61TXkID+42xf12CdfksUSoSaovCuF
+qmMrDI7eKv51GN6NtuSHFPxu5L9RCTRAYDFOBUr17W06HvAE5QFr5UplHYeSbd/
I8LlIl1joCVriwVImwjIFIhDbU8nPxyocu4=
=0fOj
-----END PGP SIGNATURE-----

--b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90--
