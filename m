Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235462;
	b=nUmOGZoftv2puayUMHtus7RnY1CzT9aiOocyOAwLh6mOkeihhfCGo1aH9OFncDBYcHc5
	 LBl9qoLz9z9mZfU+b40HSkIJUeg/FLdgqB0cv/3iy190686gs4t+PhcX9kjENIaBkaRvH
	 TXCHoJkYQlIEL/6li6ese34m5zoPEMQ0UX89wsGgK9PcjFYJzyB5pgUcWd++0kVCBp25W
	 2itaKWSqitLfyFbvbZILiZEfo6ckZN4dZxa+YFEWryzdXy1GDJiIVv140+Mn2KBMG8Wo2
	 bdBDaSJv9IjcKod/P3V0KGdeKwb6BXpxtngvCp/NGintwmseSzd6Y2R+t4T17Q5h1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235462;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 From:To:Subject:Cc:X-Mailer:References:In-Reply-To;
	bh=oQRClMatjU/pDzKnljoCtOy74rtIWWoL3eYdFAXuiaM=;
	b=Dg1qpfCVm/ANMy1kY8Bwgp3UpaiSX1dR56/QEQWNIJiaHrdl91gBLGJ2xgY02zaoPlou
	 U1yedjyh5s28dd/T/zbo4A9gJ9qnAf9d87tLiONzXiGACcMIgtV5J7G0ESivWMPFqpqMZ
	 S+MItFpznc9sO5pMgKnhos0cGCs5EUP0gHurWIEuCFsFNHT/oxWQBRtDSt9x1ycotxfD8
	 tq0pM2gspEPVpWioK6u/VluvU50nWtnJ9gWz1vOlVYG7QGnpUoEQwvam0vUWI2Skh8mie
	 fGgTSAOMj0ae9GJ5r1g41IljBs1rWrr9MFZxKRnZ68GEMkuRu90jPYFp7HnaVMWdyCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGSdAG9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 75507606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 08:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGSdAG9j
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 811A31F00936;
	Mon, 14 Dec 2026 08:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235462;
	bh=oQRClMatjU/pDzKnljoCtOy74rtIWWoL3eYdFAXuiaM=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=TGSdAG9j0Fvvg9P7MC9zmyiHHojsZcR3OSOMm53x+AP5qnobnWyZ92NaiDsEUHtDM
	 Vz2Ml1UFNNEwCoOZvhnAZ1xYl4ZLQ092SLuZm9M/WhyEnZdMqmS/spOafy3GmSBebZ
	 UVB9Y4X9i996Mr5Y0jcl+g33Q26DPXXYZewXmel8DOE6LPWl+i/p/7aL2lHhIirQd1
	 8re/axWh1GOuJxyrLhtuvWGnxAxFAv536D5vAmiMiP0o6Cmu1P7a+6XStQXqNQVcAD
	 wMCV4yhFX/QuNZjgH81ga8EYInyg+nFAyIgRiySB0pyseDnVILIPCBwuSgM8a2/Gir
	 m95Asp3Qm9h1w==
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
 boundary=00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 14 Dec 2026 09:04:18 +0100
Message-Id: <DNKASRC6Z54Y.MPBXYMCMCK68@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Linus Walleij" <linusw@kernel.org>
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ
 domains
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Petar Stepanovic" <pstepanovic@axiado.com>, "SriNavmani
 A" <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, "Long
 Zhao" <zl020895@163.com>
X-Mailer: aerc 0.20.0
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-4-mwalle@kernel.org>
 <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>
In-Reply-To: <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>

--00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Linus,

On Thu Dec 10, 2026 at 11:36 PM CET, Linus Walleij wrote:
> thanks for your patch!
>
> On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> =
wrote:
>
>> @@ -545,6 +556,16 @@ struct gpio_regmap *gpio_regmap_register(const stru=
ct gpio_regmap_config *config
>>         if (ret < 0)
>>                 goto err_free_bitmap_output;
>>
>
> Maybe insert a check here like this:
>
> if (config->irq_domain && config->create_irq_domain) {
>      pr_err("passed a domain and also asked to create one?\n");
>      return -EINVAL;
> }

The check is added few hunks above - except for the error message.
I'm a bit reluctant to add the error message because it would be the
only check that yells ;)

-michael

>
>
>> +       irq_domain =3D config->irq_domain;
>> +
>> +       if (config->create_irq_domain) {
>> +               irq_domain =3D config->create_irq_domain(gpio);
>> +               ret =3D PTR_ERR_OR_ZERO(irq_domain);
>> +               if (ret)
>> +                       goto err_remove_gpiochip;
>> +               gpio->remove_irq_domain =3D config->remove_irq_domain;
>> +       }
>
>
> Yours,
> Linus Walleij


--00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCax+jAhIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/jrMAGAr6PA/YFYst1QbfYN+WDYvx8ykVe0GK5U
/tM5tLs/rcV5c66qUSKTxSVO7p7iYqxRAYDb0VaszUdfA8YgM++RA8j6+rT50cxg
tMlcVuzLmptmDwTbNeFKMj/WU+KPUziY4o4=
=AiG6
-----END PGP SIGNATURE-----

--00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e--
