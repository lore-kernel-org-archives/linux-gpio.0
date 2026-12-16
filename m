Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410088;
	b=IX8YjN6M9ii0Ofyo0Gqp5TZmE5wO7qxY35t6d00byFW6Ixzjvj54M9m9h8Bc4c6KeX9s
	 r2z3zRdqEZ+ARA5gkVVL5sqApAVQWeA2C+U/8Oy0kaopDH4Kn7vLY2ZyNrwTP8+EiC+eN
	 WglAFfBKNwhOKHzIKD0ViSLyenXZA0Li/YN8HQ8nsm/2t8UrwobZ6/TReTNUF9+PG5GGY
	 0XKsYw5xMXOdxs2XDV5dl7FSpgz7UQYSFM86LP4zePPNFhb3IpPfIgGbnJoPHjmjhyxXW
	 flpbzjNnQ6oG1Pqj5OIWQdHEfrzx2x1zLEUm0czs2eiCyu6usI5K3doT5K9ShmLZmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410088;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w4Ibvde1fnbBq6wyzP37uLoYBpkLWmTSVqnA3y8oS/E=;
	b=g0LbInfS4e5riINrskG3Hx4Y4X7+U/l5GnZhfdnOPDZchBihINYhKai+ptVfHGaKtcDN
	 NGUttrQqVCLyB3fpsiYvACi9Z3MXnSWL3e3CLFuAElkgcNAAHTzv2JgSyzz4L69nMD0xw
	 spl+kNH/XNCc8d8r41E8m/fPgOUuXQFaKLEbOqaMG93iGUt8XJ77CDn2e/b3dlNX31vfg
	 4TleuGKjxYP+hVHtjMwhwOawVy8VjFOEioK75fx9ihUtAWkpe+L1WcYWP7GjUjb0JqDpz
	 PdiDqCHJPOKqK/5eh/3LDhC/h9497iDoAEONSVTz/liaCuBWPa9EHBSJA53MheZGQSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZvez0Cp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ED1606A321
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZvez0Cp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE5A1F0156F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410088;
	bh=w4Ibvde1fnbBq6wyzP37uLoYBpkLWmTSVqnA3y8oS/E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YZvez0Cp6Kq4iYmsRLmhaYBz3BkOjrQNJE1TB17oHcVdxnDTLKnkIs1yv2JWtJLf9
	 2hBchCtojQmTXCIEKw7uzalGSqziZvu7uUIsxbERE11P+fB1JlbRKVnXcaixCI9V29
	 TCMmMBHASaaIBqqA1rveENzoRDLIE0MQslFa2oYygCJb0qdtkKYspw0OIfuj7szGsd
	 tq8qrN5kMg8hncrLLutnowCo0zDAsh1CmaOD7p57xk13yIL24jNPEDseoRfi5ZRRdT
	 O7HBLErMF43Q517cdwbzyN1kI1arS15Wwk9TgleHXgsiqIv4pcHa78AfTKkprcPLat
	 RQIZUaiJdV88w==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so1394568e87.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:34:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPVMpPchyJG5JeYsZ5P/Wqwaa7OOCztGBkULP2XRiaBUwtHndPSovTu3niQW/shdXdFkY9+FtLELlD@vger.kernel.org
X-Gm-Message-State: AB4q+uHx+XHpXikI+Kd7q1JSe74IV/HaeLjRK0cSL/rt6OYK15WQ/a0I
	afQT5j3guok3dU0bxThu/Pf+9FIwQttqiAUvWCbmQtF4AN3aV/g8FK7yG0g6fOT5NwyAj710B2d
	74IlG8kgxgj58zsXwr0WTyyT+gznk120=
X-Received: by 2002:a05:6512:3b88:b0:5c0:bca:77cd with SMTP id
 2adb3069b0e04-5c54dd37c8fmr459171e87.42.1797410087494; Wed, 16 Dec 2026
 00:34:47 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-4-mwalle@kernel.org>
 <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com> <DNKASRC6Z54Y.MPBXYMCMCK68@kernel.org>
In-Reply-To: <DNKASRC6Z54Y.MPBXYMCMCK68@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:34:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLn_euZ5Gw+usN2A8m9YZneD9_UxsgS_LtCBq7Xr0g1oNQ@mail.gmail.com>
X-Gm-Features: Aa3M54r7KXCQ4gffsS4YR5kd_kon04RArpt_AuxnV1wVLM9PG03eM8G-5xpKcfg
Message-ID: <CAD++jLn_euZ5Gw+usN2A8m9YZneD9_UxsgS_LtCBq7Xr0g1oNQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ domains
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Long Zhao <zl020895@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 9:04=E2=80=AFAM Michael Walle <mwalle@kernel.org> w=
rote:

> On Thu Dec 10, 2026 at 11:36 PM CET, Linus Walleij wrote:
> > thanks for your patch!
> >
> > On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org=
> wrote:
> >
> >> @@ -545,6 +556,16 @@ struct gpio_regmap *gpio_regmap_register(const st=
ruct gpio_regmap_config *config
> >>         if (ret < 0)
> >>                 goto err_free_bitmap_output;
> >>
> >
> > Maybe insert a check here like this:
> >
> > if (config->irq_domain && config->create_irq_domain) {
> >      pr_err("passed a domain and also asked to create one?\n");
> >      return -EINVAL;
> > }
>
> The check is added few hunks above - except for the error message.
> I'm a bit reluctant to add the error message because it would be the
> only check that yells ;)

OK then!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
