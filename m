Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049441;
	b=AUeLSUtQGKJhU8hPaATouLMGMFK8fay6nqAwHWDSQZewIisd0TNmuW7wAbvsjnvuqu0H
	 hPlvvnesI8OtPnO6ndYdvIA6iZITjP9OpshURrYmreQpjRSS/cgg9e5e1vukdwNGuywLv
	 unJfKYBCiqlrzlGhuglZWoZhfjOwIoihQACqluWxf5sCZgC7B0mIEeJrso9Qn1GAPcLhJ
	 sWYXmj4Pgv3MYj60xgy5OeWYviCkSGgCdSqYYsYi9GHff9Qkx91zgYY59fcP73yLQ/m+W
	 oP9vLEHHxcWowm/wA3I+PKAX4F/RpYK9FchtqDb3YwlcIzI5CExayk8wfDHUrW0qq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049441;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:To:
	 Subject:Cc:From:X-Mailer:References:In-Reply-To;
	bh=+IkUXVOTlOTK8P3WWCyrN5S8JwWLMnTFxn9BXBFXsto=;
	b=B0rzAOSCQ42iFVzYm7DZ4Ziw8p2kNrSTI7OOjnmyMBjsQTwKG06QUbClDqCVm4vZGZvb
	 6Th+FKC05C+A1tSgsV8MpGMESsjgwZSL4xeYSt5J0nZhSnlrIvxonYw0COR4W5Nirguix
	 tWO+fuhPXEf+m+fuku0wlphL3F2Cg4dIJ8P2W/eO06/8C8ObE+I5HX7iUiojv4tnfQ3jK
	 y30FF5Q7X+2tnU273+AZdDZCZCKY/65r7vIw6vGTB7scM8Qb7K3x9brToMQAw/GxEA6Ja
	 BwbRwlW5M+7BpiviehVWQd+gGxt8W+YruC2pFwGCYAU1LeQOaPpzkK6w4Ly5YELs5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyL6f7nB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 82047606A330
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyL6f7nB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A89D21F008A0;
	Mon, 30 Nov 2026 14:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049441;
	bh=+IkUXVOTlOTK8P3WWCyrN5S8JwWLMnTFxn9BXBFXsto=;
	h=Date:To:Subject:Cc:From:References:In-Reply-To;
	b=OyL6f7nB5Bmslvrr9Iwcd26/AL7kPv4r8mDlES6NMhmAbxpDdlUhE3GSPt+cSwMp6
	 pt2oU6bUssEbGeqkwMLoOVOXGM6FafGcI6fcX5YXbURwmPAMRw9Y1Dag7g+O0a6dKW
	 r30IYTUq8VnCSpUXE0LEg4BZUn9iLeEzWRt9zMDbXb8zr8bzxpCSFfk2RB5Q2ZFZz+
	 dro97pc5O6XzWGpRPilwmwNpGzT0lPT/T8Qd1YsFbbRGadKI8gL65xyJD2GoyckGcZ
	 Yqf8AKQERmUqxYB+DA3xHY7Y5wN2+KYXh/tmV488ClGcxfQIAzKD/ndIaBMeD5djhU
	 bQ1W7XkIPqu9A==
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
 boundary=aa8b0377918ea9b8b1966762bfc063f1d2e4ac536766a5e13b0e48b69d7d;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 15:37:17 +0100
Message-Id: <DN8ME0YWUW7K.OMN0VMKO6B8M@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Subject: Re: [RFT PATCH v2 04/14] gpio: rtd1625: create the IRQ domain from
 the gpio-regmap callback
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Petar
 Stepanovic" <pstepanovic@axiado.com>, "SriNavmani A"
 <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak"
 <joseph@telaak.dev>, <linux-gpio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-5-mwalle@kernel.org>
 <awnMYpXTtH7scMet@ashevche-desk.local>
In-Reply-To: <awnMYpXTtH7scMet@ashevche-desk.local>

--aa8b0377918ea9b8b1966762bfc063f1d2e4ac536766a5e13b0e48b69d7d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi,

>> +static struct irq_domain *rtd1625_gpio_create_irq_domain(struct gpio_re=
gmap *gpio_reg)
>> +{
>> +	struct rtd1625_gpio *data =3D gpio_regmap_get_drvdata(gpio_reg);
>> +	struct device *dev =3D regmap_get_device(data->regmap);
>> +	struct irq_domain_info d_info =3D {};
>> +
>> +	d_info.fwnode =3D dev_fwnode(dev);
>> +	d_info.size =3D data->info->num_gpios;
>> +	d_info.hwirq_max =3D data->info->num_gpios;
>> +	d_info.ops =3D &rtd1625_gpio_irq_domain_ops;
>> +	d_info.host_data =3D gpio_reg;
>> +
>> +	data->domain =3D irq_domain_instantiate(&d_info);
>> +	if (IS_ERR(data->domain))
>> +		return data->domain;
>
> This is open coded irq_domain_create_linear(). The only difference is tha=
t we
> propagate the underneath error code instead of decoding NULL as ENOMEM or
> EINVAL or something like that. If this is the case, add a comment explain=
ing
> why, otherwise somebody will change that in the future w/o much thinking.

Yes! I'm going to use irq_domain_create_linear().

>
> Note, it was open coded since there is no devm_*() helper for that.
>
>> +	for (unsigned int i =3D 0; i < RTD1625_MAX_IRQS; i++) {
>> +		if (data->irqs[i])
>> +			irq_set_chained_handler_and_data(data->irqs[i],
>> +							 rtd1625_gpio_irq_handle,
>> +							 data);
>> +	}
>> +
>> +	return data->domain;
>> +}
>
> ...
>
>> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_reg=
)
>> +{
>> +	struct rtd1625_gpio *data =3D gpio_regmap_get_drvdata(gpio_reg);
>> +
>> +	for (unsigned int i =3D 0; i < RTD1625_MAX_IRQS; i++) {
>
>> +		if (data->irqs[i])
>
> Do you need this? It seems to me that irq_to_desc() returns NULL
> and scoped_irqdesc_get_and_buslock() does nothing. Yes, I know
> it's a tricky code.

Maybe, but I couldn't find any code already relying on that. So do
we really want to do that here?

Alternatively, we could add num_irqs to struct rtd1625_gpio and just
end the for loop at that boundary. But I'm not sure that's worth it.

I don't care too much. I'm fine either way, but I haven't looked too
closely if passing 0 as irq is fine.

-michael

>
>> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
>> +	}
>> +
>> +	for (irq_hw_number_t hwirq =3D 0; hwirq < data->info->num_gpios; hwirq=
++)
>> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
>> +
>> +	irq_domain_remove(data->domain);
>> +}


--aa8b0377918ea9b8b1966762bfc063f1d2e4ac536766a5e13b0e48b69d7d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaw2KHRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/g8FgF/QzLPRw1QNsHPvZAN/fnnf6ijRoGKKvrk
D9KrNn+5B8qI/Q7JDDrNd/UsCsT54LiqAX0cOjVN3MHMpHInVcSDqaZcFMj5eU1j
dEhXT0wdynTwNIqS5a6x9R8jdgtxvdgKcJ8=
=qZL/
-----END PGP SIGNATURE-----

--aa8b0377918ea9b8b1966762bfc063f1d2e4ac536766a5e13b0e48b69d7d--
