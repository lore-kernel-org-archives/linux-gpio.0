Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485784;
	b=HHxx6kJMtS8vuC/u3uZP4nB37lEj/pztXI48d30M3wZw6mjxdBLL2iaHfRTRBuk+iLAO
	 CgoWx3sTbRowV86jOL1PiDVhyz9gJ2Nhi+wZdbGcfBgiJQmPupw0tL7W8/6MG+mDLaduv
	 Fg6f2L9V96uCCAqxIoc7X59ru5yAvvwlTP/YcAvXGzbJt1n9Y3TZ2l5ypx37ZdTaBFkAN
	 T3KNPl8t7bqtyZ/Tv+ymsuMYy76zY94bSHYVTuoOycG3HJ5XsmFkZlV0kSlVlDedFcNqF
	 5eynYGofW/dMA6AnqRB5aK8PBgV+aL/vMbdW23XJ9KAtb8XRQulzAX59Rz2ythc3CNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485784;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B/56IWyYoledcWv46V1zmzWxhKHX/p9PsjqGJS0rofc=;
	b=uAgg5bG6rlxfwaVWR7Qb3Cd8ISdniGn/f/wx/XyEDgkMBw4yUAAV+bz9xUMn21Vg1tRi
	 i7eFUebn/Y64j61cSPMG6TlIUlLmHC7e07RpO3Ugf/G4scu0OETA/i1+zF7BB24yLUyA2
	 SpmT+NR7Y/L70jRY8ezKgTN4AAw6RFYdhpk0kAncfbzGtZk70a7AmVLnc9IVOLrYn6y1y
	 drgVxdNTIRZfhu6atEw0Q/ykheHDR0IXbQ2zqeNuj/xTSOh/G5F3tDuaJMXJ6gMfy3In5
	 k7uyHqTqcmTx85jpWYQgcxdR8pu8MIxAkzZNJZbQZGtTR1aY7ubAjsbkBVetpdLrDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azRMRf9C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A6D606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 05:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azRMRf9C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D922A1F00936;
	Thu, 17 Dec 2026 05:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485784;
	bh=B/56IWyYoledcWv46V1zmzWxhKHX/p9PsjqGJS0rofc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=azRMRf9CtvZA9/WvsuL0IjQdZD/wcWTSskgAoIfE1r/kr2a9E8hMFPgsKoOsBFzp2
	 ieFYCHTNRkeP+fUaIxsZYqw9pdvVC4wZMwxMCe8xZyjbuH0HEhtw/V1TKwYaB4Ju/n
	 yjmvDxRg7DnfQvZ+Ar+lAhcJu75lvdcVZLSgfrhe68VpbQZjHfq7tIjXL9QAT/Vwyw
	 gyEHT2xtu3dzpfZ+37QoctlzL9Af9m0sbs5TYR8JRviY1tIMlsTQm1I4LAmxuTwytQ
	 UkavOZHmYIbbEEkCcsgx9zqUc+3b/o0KPimBQRY5sTSfOxw25KpYTzY+8l8+Szy3i0
	 NyNSi7TsTWyhA==
Message-ID: <sashiko-outbox-274516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] gpio: mockup: allocate lines with main struct
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, linux-gpio@vger.kernel.org
In-Reply-To: <20261217052654.851929-1-rosenp@gmail.com>
References: <20261217052654.851929-1-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:36:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mockup: missing nr-gpios zero check causes slab OOB in
  chip->lines
--

commit cad96e706c5b1304cb871d2b84524a93f56fbc10
Author: Rosen Penev <rosenp@gmail.com>

gpio: mockup: allocate lines with main struct

This commit folds the lines array into struct gpio_mockup_chip as a flexible
array member and allocates it together with the chip using
devm_kzalloc_flex().

> diff --git a/drivers/gpio/gpio-mockup.c b/drivers/gpio/gpio-mockup.c
> index a53d9379d4a5f..50d0957c96a29 100644
> --- a/drivers/gpio/gpio-mockup.c
> +++ b/drivers/gpio/gpio-mockup.c

[ ... ]

> @@ -436,7 +436,7 @@ static int gpio_mockup_probe(struct platform_device *=
pdev)
>  	if (rv)
>  		name =3D dev_name(dev);
> =20
> -	chip =3D devm_kzalloc_obj(dev, *chip);
> +	chip =3D devm_kzalloc_flex(dev, *chip, lines, ngpio);
>  	if (!chip)
>  		return -ENOMEM;

[Severity: Medium]
Can chip->lines[] be accessed out of bounds when nr-gpios reads as 0?

gpio_mockup_probe() does not reject ngpio =3D=3D 0 from
device_property_read_u16().  With DT, a 32-bit cell like nr-gpios =3D <16>
reads as 0 for u16; if ngpios is also set, devm_gpiochip_add_data() ->
gpiochip_get_ngpios() overwrites gc->ngpio with that non-zero value.

Previously, devm_kzalloc_objs() with count 0 returned ZERO_SIZE_PTR and
faulted immediately.  With devm_kzalloc_flex(), chip->lines[] sits at the
end of a valid slab object, so later GPIO callbacks and debugfs accesses
silently read and write past chip into adjacent slab memory.

In gpio_mockup_debugfs_read(), an out-of-bounds multi-digit value can also
make snprintf() return more than sizeof(buf), causing
simple_read_from_buffer() to over-read the stack.

Rejecting ngpio =3D=3D 0 right after device_property_read_u16() would preve=
nt
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217052654.8519=
29-1-rosenp@gmail.com?part=3D1
