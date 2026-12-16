Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412244;
	b=geXa4RIqMdCW3eRoPkoNsu5T5YRITKdRKz5WwEDppdxpvbZh2JMNYvzG4v0ek6RtU2lS
	 oa1SUpB8DMvGlsug6c0mUVRUCNLN465gi0c8+iUNd61i1CYA6bk04wHqgh/pAyKM29e9A
	 yWrQ4MImvgSnplYIEF6xhpizb2j/mEB8mW77iNa8EMCJAjyB1m36gFOhcNyeQpgTZTeG4
	 M8m7GM/P6Ih10PubcGly+qTjBfZajOwhe0jYKt8YLU2IJCrzYLAQazHq4N8MGteywNFHj
	 hFEcsSCalU37nZF6utTUvh91a8RH2/C/CcgYCZGvHR7eQOi896zf6AEKewWEIdRiw2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412244;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 From:To:Subject:Cc:X-Mailer:References:In-Reply-To;
	bh=bKPFa756ruth1f7fPiocDOleD/G0w6zAVyjkCBpehNs=;
	b=MvvAr0s+q1o1EvdukqHHMaNEp7yVmQn9WH7ZjwDyTv5zLpvjHcagLsws+qilps5kYT2e
	 psOpdQZzfEgTg9FNpAdZq3HJ0IbX/bc1+csyJexUZAQZLq2ERQxaAXgMLJR5l1HQBrKPE
	 VejVeyyFonQMYUfhYtTyyvf1t+nvG9jZnfPck8j57n44T7PsnNWrgUkrPTdtsKbGVrs6b
	 jLvWTUd7nqSB++NQdXopHZBAuAbI6F37AnTHUtxdRTZ61hmd9P0+kwBjMA6hW9YF4ZB3f
	 PZIlqfydXMDBUPHQAoPpInFcm1HPO+uuvdbo+KZKhXVNbNJvet4WWC+ZNu4ZeP7x7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsucSzpS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 49414606A31F;
	Wed, 16 Dec 2026 09:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsucSzpS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8AAA71F00936;
	Wed, 16 Dec 2026 09:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412244;
	bh=bKPFa756ruth1f7fPiocDOleD/G0w6zAVyjkCBpehNs=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=KsucSzpS3zXm9dHcJ/jRH1cjwTRDFT2C/LyhDG65fdH90wrVkjMkUXUMX2lF1t1yE
	 wjNMzrD+nHWx6G62gAdVCyskktGEhhB0vW6BlBXZCiwrMuXoqD3FaRggzk8UcS2mNg
	 Zc3/yzHBlD65KTLt5fL8o9RqLYswmSQjNi6Shr1CLAU2+JGfPElIF4cxDO4a3ARUZF
	 SCJt5GlvJJA1dcl5lpkht6DPb2KKAJqWjAqTzDFV1nX1F54XtDRpuirAZcBVQ/8v8M
	 EkI/oQdO0WNdd4x/kvB7FVkhe8jcXQ1LYgYXo8B+f9RRXivScknd6BjEdAOT1fIbsO
	 6GFe4NEhhPBPQ==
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
 boundary=1401d9f55f769713da6722ff4166763a1db360e93a79ac7473124aafbfb9;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Wed, 16 Dec 2026 10:10:31 +0100
Message-Id: <DNM1GK11KQZG.1VW862ZASV0PV@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Linus Walleij" <linusw@kernel.org>, <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH v4 03/14] gpio: regmap: add callbacks to handle IRQ
 domains
Cc: <linux-gpio@vger.kernel.org>
X-Mailer: aerc 0.20.0
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-4-mwalle@kernel.org>
 <sashiko-outbox-268232@kernel.org>
 <CAD++jLkUN34ObJ=DhF1gbpaG3xt3qOZtx8PtyJrG1u08p3R=Og@mail.gmail.com>
In-Reply-To: <CAD++jLkUN34ObJ=DhF1gbpaG3xt3qOZtx8PtyJrG1u08p3R=Og@mail.gmail.com>

--1401d9f55f769713da6722ff4166763a1db360e93a79ac7473124aafbfb9
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed Dec 16, 2026 at 9:39 AM CET, Linus Walleij wrote:
> Hi Michael,
>
> On Mon, Dec 14, 2026 at 10:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] gpio: regmap: UAF of gpio_device in remove_irq_domain()
>>   teardown order
> (...)
>> CPU0                            CPU1
>> gpio_regmap_unregister()
>>   gpiochip_remove()
>>     gpiochip_irqchip_remove()
>>       (external domain kept)
>>     gpio_device_put(gdev)
>>       gpiodev_release()
>>         kfree(gdev)
>>                                 request_irq()
>>                                   gpio_regmap_reqres_irq()
>>                                     gpiochip_reqres_irq()
>>                                       gc->gpiodev->owner  <-- use-after-=
free
>>   gpio->remove_irq_domain()
>
> I suppose this is how Sashiko tell us about all data races so we no
> longer need to rewrite the kernel in Rust, we have Sashiko as
> borrow checker instead.
>
> I guess look into it...


Yes, but it is the same one as in [1] which I'd like to address in a
follow-up patch.

-michael

[1] https://lore.kernel.org/r/DNKAJM6Z73NV.2HCR6O8RSDJCT@kernel.org

--1401d9f55f769713da6722ff4166763a1db360e93a79ac7473124aafbfb9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayJViBIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/jT7wF8CUTb66dCpVEEp5iGkDj+LZEaBGrh2fOx
2Xi92m4P7RyL0n2UOXbMNW1EW6SziPrUAYCxWSPOLRDezEy6VbGj6lyJ3/fGH1ZG
LnyH9Tdw8jErC2eTOAnomHcGhbM2nstDDts=
=w7g7
-----END PGP SIGNATURE-----

--1401d9f55f769713da6722ff4166763a1db360e93a79ac7473124aafbfb9--
