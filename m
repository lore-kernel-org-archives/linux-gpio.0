Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034073;
	b=oFY17H8fbhCmBErvpuCH2aCKhQUVJJfEZ0W+NONFyCNoSDojJmZwm6Pbpikq9XzyWIpx
	 hp0rnYwzqRtcSp0Pa+/zib2ls8/A9pGQN514eSN6t/vqyLYJ/IzxVAcFF/TKRYqOW1D+u
	 Yytad2QWr0e1JTKM85n388OJ2QHcY6DvPsJWXgW1+/Sug0iv4govJeNrCEnwmBYw80coq
	 C4lMh14/pt/UGV9C9zCa69X+1Fi7rEQtoomO6zDqG7ddw/Q2lBDOsGZS71EROu7uyyrnG
	 2BdRnrURlrQDi9A/zUdpI3cwvTaThZ0Kc/lNyNTYEUE5+xnxDGiehPGEirn9UpyUGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034073;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 Subject:Cc:From:To:X-Mailer:References:In-Reply-To;
	bh=xqtLDuZhFPWFQJP4Bj+AQs9nw+Rfs3Xh37NbvvAxi9I=;
	b=PlXLQutpo1LCLAsu/vlwuInqQfQsxJfAsG64rW2U+V+0hXX6x0H43WyRgGVqlC5ZiJbX
	 P/W+JWlvFQxU2Rg0kbm8rBsQxDNr6mIMCxd6n5xoTt1tggiwfvsyzdJbKK2/4u8uSoOch
	 LXsJKmjH38vrh8aX9uOB8+XzHgUCiCw37a94zL2oEIeKAktC2Ozj1yexUkAkl64jb/Tbi
	 CyfJKVsY6WlA+JPsMFMuu0W4iNKTdqlluSeRB9zjVp5yc1t6oALCyLy7yafat93p1XM6O
	 ErN0iMiIUsMjJYkcs7y6UEES5CPUXUba8uB3OdS2Y5iR1SsFWWYTi+QSOqbc2CDxKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEcMy9SL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CD76E606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEcMy9SL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E8B191F00897;
	Mon, 30 Nov 2026 10:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034073;
	bh=xqtLDuZhFPWFQJP4Bj+AQs9nw+Rfs3Xh37NbvvAxi9I=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=MEcMy9SLJ7fhLUfO2nGcmypwUriD45rYmUjOLfUO6yCNBMMJ0/dP/REf3JRXpx3EF
	 H6b/PclHmbwxvGfEg/W6VB+KLZPVvxC3HirN0pMLVXYTNZmRW0/JJKWxcwrEgEZ1ta
	 bjSViNkbgicCgIEo8abSNLH4ZRLLNSf0r6pSQmFlT3zkpc65TfJxXGruPYmz4PO9fQ
	 X93HhugLKW8N/B7JOKENcIE46A9LVGWUpAR+MjD7+/KJPsFgVIqqqkjuBNsW5UrIiU
	 iUMJhDDtiv07Pwys3zPw9LH1RfwRz5kcxoljudF19HLMbJhDZXf+ZNZZyQLeo49fG5
	 bq7hHRbCTtrvw==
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
 boundary=ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 11:21:09 +0100
Message-Id: <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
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
In-Reply-To: <awm7qL5J02ivp_XC@ashevche-desk.local>

--ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi,

On Fri Nov 27, 2026 at 6:19 PM CET, Andy Shevchenko wrote:
>>  	/* if not set, assume there is only one register */
>
> ^^^ Seems like the comment lacks of an adjustment.

No sure what you mean. If ngpio_per_reg is not set, it's still
assumed there is only one register. Regardless what ngpio is now
initialized with. Or do I miss something?

-michael

>>  	gpio->ngpio_per_reg =3D config->ngpio_per_reg;
>>  	if (!gpio->ngpio_per_reg)
>> -		gpio->ngpio_per_reg =3D config->ngpio;
>> +		gpio->ngpio_per_reg =3D chip->ngpio;


--ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaw1OFRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iWAgF8CfrLQv5rco7Mujh2cCDkLtyc2PFmkLdT
9BePmGv3ujJgYSsuSl5C55oLpzHaDFUxAX9Bt/y7ncBY8cS2Ftrtee3GKas3eNy0
lljzCythrYsAKUchYuAayUWU5t3fcapfS00=
=sD0L
-----END PGP SIGNATURE-----

--ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4--
