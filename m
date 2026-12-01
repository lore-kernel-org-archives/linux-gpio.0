Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158110;
	b=FwG5pJOFOcwa6NJrZkg58LlWoYi3IPCZMo6tO0j1VVZWSkX1muM6IAZWlDJhvngAJJGB
	 y4bbmhENJTpZbTB5EsTNBCk7TdJrQIaW0RWvdTzt0rFyFtsZ/RM11NbVOoryFFMoDu3Js
	 mG5Cit52SeMSe0NlJ2je1BlVymkoqfHcap3qqdsIZR3JFLAL8ncT16fv52877HNiowXAb
	 ayQP1CHdkiSIZqhSR2iUj5Dd/uUERxN75jGNnJUqSsjGd3NEnf3w99Ocv42lCSo3H+p5H
	 5J11mBsK0rAegks3lZzA80WGP4tGndPqRoDWiV4jV5BuqoF2pQ02tA/80Uk4jo2iLJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158110;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=96CY1hrsEhzm5GzUZWCckFGStpMlOYUOEcGGp9AYKik=;
	b=tHNwl1ybWzcFAe0qjST1twSkl9WT08z62SM5mb7XKIqzX28cg6yCqrtCcR0TqVRrqc0Y
	 IaUu6QySLNlDWSTngdxjgeG1cCL/ln6Et8+y7jicgo+ViZIUCaxOWxGXAWkd1kCPlgRGj
	 tKhh8veQxTMswgJqs3j0r7p7ldNDXt6txGgreqfiO9xexOuqMzQLJdIcIJqW0NxKr5l/0
	 iGOYTHPWKO+B1cvqmRHBmUzKqSdENaGeA1Zz5kUNVQ+nxzcwaJiqEnHhhO7HWJSWWYr/X
	 xmkmChheSjbSPNjHNmDIuhllf4/724vHU0ahZ2aadVY5FnT6iAMVwY93HS2O6VHukwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8JTa3vl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1919606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8JTa3vl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4606B1F00897
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158110;
	bh=96CY1hrsEhzm5GzUZWCckFGStpMlOYUOEcGGp9AYKik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W8JTa3vlQ3gwhztdE3xAD/GyBFy2Ax5vIcY9Si2E71nrn1AFqV8K0Rk92Fv2cvhd1
	 qSBDjwcpqeIFlQtoW6/aZL7kgFvPIGqeMlgcilyoer90uEEpOzMS7GCmQl6l4hhPl+
	 R/XQFrvoTlWA6D+f8vX54A7wlhIBOkhR1v8n2/GBxiggIWhXkmyKAmoK9hM/Cl0fgx
	 fJ6SYhogxeOUjtl8Xdhrujp2lctb8xizPFV7YczhUCNZ5NrFIqG2vet+Ezls/jSIbG
	 cT6tmqhJaQAnqph0kU/u5uuvb2jaK+RHR2mS1CYDK+vBsW3tIDmMnrxt40EuBt/DGd
	 FTYjjaQPVfvjA==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so10085449e87.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 12:48:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGulcV1qlqxvcJ57PfuXYr6JTnG6XtsN9TH9SITWzqtYrnBCT4uCpyYU5P7xAU1dY7HVUYYfVDhckeM@vger.kernel.org
X-Gm-Message-State: APuU4Z8oEBAIdP/Z2EUQ0wXxBpMybiT8+Z7pmTQ7+reFONKIavg+kEn7
	XsoeZMtjP8lr1nyUmIvU2A4S8oJB9g7+aunGlKvqsWJOKJO6gCJzNkSdJUuHYJI1JqIJcZm8oFT
	VzUTzywRo/m8cx4Pzcy1hppvAo0/hp5w=
X-Received: by 2002:a05:6512:23a0:b0:5bc:ca83:1fc0 with SMTP id
 2adb3069b0e04-5c1bc84e614mr11418341e87.60.1796158109057; Tue, 01 Dec 2026
 12:48:29 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn> <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
In-Reply-To: <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:48:16 +0100
X-Gmail-Original-Message-ID: <CAD++jLkv0iJmYKqw1vN87qLEWgkmsm2nW_0jw1ckoLUVS50kQQ@mail.gmail.com>
X-Gm-Features: Aa3M54rZWpwaZDFylaeLnBxXNTUznXNdAWdFV9kfrK-CWOWUIazFpdSGXk7ORaQ
Message-ID: <CAD++jLkv0iJmYKqw1vN87qLEWgkmsm2nW_0jw1ckoLUVS50kQQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unregister the GPIO chip on removal
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, vireshk@kernel.org, 
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
	linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:42=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.o=
rg> wrote:
> On 28-11-26, 19:02, Tian Xuechen wrote:
> > From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> >
> > Device removal frees the PLGPIO state while its embedded GPIO chip
> > remains registered. Use managed registration so gpiolib drops the
> > chip first.
> >
> > This issue was found by our static analysis tool under development.
> >
> > Fixes: 604bb7da7780 ("pinctrl: SPEAr: Add plgpio driver")
> > Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> > ---
> >  drivers/pinctrl/spear/pinctrl-plgpio.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/s=
pear/pinctrl-plgpio.c
> > index b5fc76e114be..b17df26c82b1 100644
> > --- a/drivers/pinctrl/spear/pinctrl-plgpio.c
> > +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> > @@ -612,7 +612,7 @@ static int plgpio_probe(struct platform_device *pde=
v)
> >               dev_info(&pdev->dev, "PLGPIO registering without IRQs\n")=
;
> >       }
> >
> > -     ret =3D gpiochip_add_data(&plgpio->chip, plgpio);
> > +     ret =3D devm_gpiochip_add_data(&pdev->dev, &plgpio->chip, plgpio)=
;
> >       if (ret) {
> >               dev_err(&pdev->dev, "unable to add gpio chip\n");
> >               goto unprepare_clk;
>
> This driver doesn't have a remove path at all and can't be built as a mod=
ule and
> so didn't use the devm_ variant.

The AI tools have found the unbind feature in sysfs
and is now on a mission to fix that theoretical problem
in the entire kernel :/

The commit message should specify how to provoke
this problem.

Yours,
Linus Walleij
