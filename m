Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234746;
	b=OMjGZDHHdOQ2bORB4Urez1VydafacwVYl/NjiyKu73a7S/iuuLg6hjvYyfpW1HFZDMUd
	 x6pK1HN2sFyEICDukP2chkU7CCJaBGJG5IMwmLnpkulsZ+iP8xa4la+RNVCYgXFEoon2v
	 mE3DEDsDaJKDMI9xQ/HAuwmtWeVst2Eh6zo5ZX15eGtUwOAzyGm+XuQNIOuPFUd4Mpj70
	 54H1rBoJKwrThD7HSfTmx2FEUfGZvHObQ3nmJyBHNpdGHYj2OMxIQKbSgBxrtd1xiywUb
	 BsK2qPNExEsVVjFrmZSd9Iux9Si2cT8W/FCtbrqQ6dOe5L3qopUrgcG5rAgSJDu1+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234746;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 Subject:Cc:From:To:X-Mailer:References:In-Reply-To;
	bh=U6gy4dBE++rjDqqOEm3KbtbaH2c8i7hFi0eLabF85ag=;
	b=y6MXHISW75MHXpWEONMURr524OIvWflaTDWKjvKejIjXA1qcwwgtIyETtQKcWYYyQ52G
	 Na6AhCvd0auJcxN6jf4GTDzAMu5PnglUyukldV5FA/yY0q8GrU66IMZlSXR8kJ7bpjhFx
	 e6T3e0MEf9oY5IAjhF8kFOT1ruRDryZxFBAkZwb4wESpsy8XjxXDNIEHzA/wtUAIdC19F
	 HzG074E7lI6m4zhyNR+Ykte+TiYQXT3E7vwRXwdmhvjD5UwacbxixNiamL1MB+HbO7Y/u
	 /LxfZiHU9SQD44dc8Ypia2AXp/w57G+4wRIb4gW2Lczbjha/ty+UbwLqUMv0KJFqOuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSfnIiqy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2490E606A327
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 07:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSfnIiqy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5B8F01F01564;
	Mon, 14 Dec 2026 07:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234745;
	bh=U6gy4dBE++rjDqqOEm3KbtbaH2c8i7hFi0eLabF85ag=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=BSfnIiqyC7mmsijB9IJPhvBusr3pKBoC/rx/lSLd6U/1B5vtHO/BYHzFbtr2TYxba
	 3OGdv1Fv2i3AAj9ziCqy3X0I1jtoDJPnrpP0gZg3c5VuYjkR/6+GQ1N1PEuN0Fvmir
	 dNzETA2YpQGZcMvjRD7OVQRECMOFawKvaYb7ja0uWS9jZ3sTda871p49UdqpCJwKx6
	 ECxK3JfhIxtKRe3vHDF5YNYajExUn06rIRAS07h0Ht8uImfU/MOg1M9goKFVfwsyZA
	 ZSBkcn0oY3PmBvcMS+9veB1iq0WZOr6uHQT5L5Db27ho/ICzbfVKjFcHqJgYReD8k3
	 63pYC3s2lW0nA==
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
 boundary=1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 14 Dec 2026 08:52:21 +0100
Message-Id: <DNKAJM6Z73NV.2HCR6O8RSDJCT@kernel.org>
Subject: Re: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Petar Stepanovic"
 <pstepanovic@axiado.com>, "SriNavmani A" <srinavmani@axiado.com>, "Prasad
 Bolisetty" <pbolisetty@axiado.com>, "Tzu-Hao Wei" <twei@axiado.com>,
 "Karthikeyan Mitran" <kmitran@axiado.com>, "Mathieu Dubois-Briand"
 <mathieu.dubois-briand@bootlin.com>, "Lee Jones" <lee@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>, "Long Zhao"
 <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-3-mwalle@kernel.org>
 <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>
In-Reply-To: <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>

--1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Linus, Hi Bartosz,

On Thu Dec 10, 2026 at 11:29 PM CET, Linus Walleij wrote:
> On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> =
wrote:
>
>> From: Long Zhao <longzhao@ambarella.com>
>>
>> gpiochip_remove() calls acpi_gpiochip_free_interrupts() and
>> gpiod_free_irqs(). Both still need the irq domain.
>> regmap_del_irq_chip() removes that domain, so remove the
>> gpiochip first.
>>
>> Fixes: 553b75d4bfe9 ("gpio: regmap: Allow to allocate regmap-irq device"=
)
>> Signed-off-by: Long Zhao <longzhao@ambarella.com>
>> Signed-off-by: Michael Walle <mwalle@kernel.org>
>> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
>
> There might be something to Sashiko's comment but I believe
> you can judge that yourself, from my PoV it looks good.

As far as I can see Sashiko is right, but that's a general limitation
in gpiolib with external domains using gpiochip_reqres_irq().

IMHO that should be fixed in gpiolib and it should provide a
gpiochip_irqchip_release_domain() or similar to keep the gpio_device
alive until the external domain is gone. Any users would then have
to call that. Bartosz, I'd keep that for a second series if that's
OK?

> Reviewed-by: Linus Walleij <linusw@kernel.org>

Thanks!

-michael

--1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCax+gNRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/gSLgF6A+ediN6qf2B2PurDeeH9Pi0qTwhv2pRY
ToVQCluloUyJjR04IHmF9MR2HI8F5XuvAX9yx53/9CPkRnOwgxreOwO3fggGAS07
Rw7udFU/wCeRhSGX2rs2AtXIlcRzGmx9spc=
=piab
-----END PGP SIGNATURE-----

--1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab--
