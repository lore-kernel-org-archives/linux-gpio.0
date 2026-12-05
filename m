Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505262;
	b=TZLSacIxQEAzTuCAehNvvcE1m71EdB/dl59Kp5tfTyPWQhmmtoFoULP21ALRSoRSx++m
	 USzNM3gMQpociR455tdlbSiuIug+VC2FC/HBXo0b9jk+32xsFrYImceIt/RMi2QMo7RAq
	 XNiBi9pa89ky+18WCzZWIQLEAY6ftYBg+NyQZ11CusbAJW+7TztPACDq6zTOXshum3yiR
	 ePwaB/M1/5OsLgMIS4meoW3VguHDQ5EiA4jEGKumSccGojiOpEQrtfzf0f4eaotm3LLoC
	 dXkIrUDKnInaOZDxMyHE7gCyGdDvrW0X59bJhVkuvSZ7fKZGgrJF0GNxu5CcnFVOTNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505262;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3UQjeZV7XZW2sJ4wrr8pRYsC+dymMoAqAAiUxi0+c5U=;
	b=lnPOqVaJyVT2JTbeptfnTOZh7WSP/Rm1Ewa/2d9DXUTaxY/HYtigEs62r6QXjKkL5Vl4
	 sCXCR2L8V/YMzwawe0AJztF8y6RouOthEOpBk+xquYKZ7ZBjVcDo2iexFJn2SUxiIUWT1
	 WZbzeglA5+AEUbI2QLqxEDPSpDpH+D/PJ8A8ukXqn53esTjLkiLsR1nwQC5HMVty98cAg
	 fcpd+DUYPpgmq9O4pqEQWSYceGbwNr2df87FdzHw+v7A/C3DT+RO9aREIAZkg6Xclpv72
	 1iifIJWp3REWQHoVObElctoVheRWCKVC8S1iizt9UR5P7pS9UXIgBdKdcMjF/ipWVyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbKwbZD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62FB606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbKwbZD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616441F00A13
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505262;
	bh=3UQjeZV7XZW2sJ4wrr8pRYsC+dymMoAqAAiUxi0+c5U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lbKwbZD0dio8x7B5JBRsn7QgMroRIRF1CQyiJ7GWJkDtXy91KW/reQEGJo2WTeIGn
	 eE9BDY9N/WA+7lALJ3QhOvvWwtV/oEp85HGf82ypAf8/BHkrTBST2saQEpyTfAmo1c
	 OoOXqRdAcSqTvK2hDkIfIRkHNUkp3E3UFZrakOkCasj1MIZZMqfrEQme5T7FrR3mPE
	 k7DEhKXCXCwDMYTzdovBvF1JXb6+x1/pogt9W4l4FHEi5b35ACzEvrMjMMa1kx/pJe
	 ALOR4DITC/ADscoZ0bCxhUD0Od8FKabnWSHZvL3ngdVsArYnuMboLGyQr99uG8mK+V
	 HHr+Z2mhjFeQQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso1586500e87.3
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 13:14:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2cDgYo51fpnnNnEGnEvPSEsv792YlTJRXY6gG5lFsvZNOaeCpZA2yzrJEJC2P81WnW7WJkJtasTQY@vger.kernel.org
X-Gm-Message-State: AB4q+uGy5slImyvJ92DZztrgy/2uwd315RMPKL5r6tgLHpao8OgwfvPr
	6S8/04IY01kVWrn2G94sXJeNZ9S+lmPTV/xin3sbuhJbX2kEZ4EMTbk0wbzQkfwSyu4O3wSTMgf
	IPx9TYNJd2/+ZEYAPWANxNlD9If7p1Gk=
X-Received: by 2002:a05:6512:671c:b0:5c3:90e1:12c4 with SMTP id
 2adb3069b0e04-5c390e11f13mr414157e87.50.1796505261156; Sat, 05 Dec 2026
 13:14:21 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-2-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-2-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:14:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLmVz2rCDKpmS=iER3Cx9Lh5SecDKkMSw-weMgj_LdyMwg@mail.gmail.com>
X-Gm-Features: Aa3M54qgS-n21OLjtT1kEzJhl00OFXxorwQ0ETk42uyJ12Ij5Xsrmjsla5kx0-M
Message-ID: <CAD++jLmVz2rCDKpmS=iER3Cx9Lh5SecDKkMSw-weMgj_LdyMwg@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] gpio: mvebu: use a raw-locked regmap on Armada
 7K/8K too
To: Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Ralph Sennhauser <ralph.sennhauser@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:11=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrote=
:

> Commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in
> mvebu_gpio_level_irq_mask()") made the driver's MMIO regmaps use raw
> spinlocks, because the irq_chip mask/unmask callbacks write the mask
> registers while holding the generic chip's raw gc->lock.  That only
> covers the regmaps the driver creates itself.  On Armada 7K/8K
> ("marvell,armada-8k-gpio") the GPIO block sits inside a system
> controller and the driver uses the parent's syscon regmap, which syscon
> creates with an ordinary spinlock.  On PREEMPT_RT that lock sleeps, so
> masking or unmasking a GPIO interrupt there still sleeps in atomic
> context.
>
> The syscon regmap's lock cannot be changed from here, and nothing else
> accesses the GPIO bank's registers at its offset, so the shared lock is
> not protecting anything this driver needs.  Map the parent's register
> range again and create a regmap of our own with the raw-locked
> mvebu_gpio_regmap_config, as the non-syscon path already does.  The
> mapping is not requested, as syscon does not request it either.
>
> Fixes: b6730b20837e ("gpio: mvebu: Add support for the Armada 7K/8K SoCs"=
)
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Makes sense,

Reviewed-by: Linus Walleij <linusw@kernel.org>

> -       mvchip->regs =3D syscon_node_to_regmap(pdev->dev.parent->of_node)=
;
> +       struct device_node *np =3D pdev->dev.parent->of_node;
> +       void __iomem *base;
> +       struct resource res;
> +       int ret;
> +
> +       /*
> +        * The GPIO registers live inside the parent system controller, b=
ut
> +        * don't use its syscon regmap: that one is created with a normal
> +        * spinlock, which sleeps on PREEMPT_RT, and the irq_chip callbac=
ks
> +        * write the mask registers under the raw gc->lock. This driver i=
s
> +        * the only user of the registers at its offset, so map the paren=
t's
> +        * range again and access it through a raw-locked regmap of our o=
wn.
> +        */
> +       ret =3D of_address_to_resource(np, 0, &res);
> +       if (ret)
> +               return ret;
> +
> +       base =3D devm_ioremap(&pdev->dev, res.start, resource_size(&res))=
;
> +       if (!base)
> +               return -ENOMEM;
> +
> +       mvchip->regs =3D devm_regmap_init_mmio(&pdev->dev, base,
> +                                            &mvebu_gpio_regmap_config);

If this starts to appear in several drivers we should consider factoring ou=
t
a helper for this and maybe merge into <linux/regmap.h>.

Yours,
Linus Walleij
