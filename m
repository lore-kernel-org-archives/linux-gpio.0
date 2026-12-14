Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289780;
	b=I9f2IgfgCwYR2pbXD78A1PlnKxOhiHfXjs0XqShHXsabSxx7HLrTsSu6hpV9xxzNpUDl
	 JFm78TAPWo5NJeqq3dXZO3x9FqYtsM3P18pWUNgYna10vZIHcPW228CIVvu4KT5M6cBLw
	 3664Ial9kMaVW4waFQeZYqMrCIvLsxCeIxlmE6cwWLQIygZbIrUHGmNXPk0KW4ut7ZDt7
	 UVrKZRYS9wVBIL9cgpzCRCe7fXqf1h/Ffl1B19gaqLkHK5ZWEspoSSuTWnetgCe0GWzQY
	 p3iW++KhGUYapqcnVagE+ot2hT8kJA1J3baN/zoNkuAJYnSy9nCuSLmMu7GcDOwBm3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u8ki6jZXQ1OaUHZjjfVRybXY0xG/MxCWcCVcq0PRPq0=;
	b=vdUPoiDS7HHyEDvbXF77ob6rxqPPz7pE8Dp4cd69EpaZ0B6gV3zFeCKKdhQvKy9KgGp7
	 3RwoUKeLC4iOHUmOX7RuZ+/nQVDbrc/Za/rrZZzcSAbjFm6hrqbeoWViuBc+tAuG2qH3p
	 uyU5TihesaVfM4GUSYn0fiE7fQX0iD8eTqdMb+US+DqUaRVEo2cY9nGqpuoD1XbtBIoE1
	 g0GyOH1jKMljzGzc4YxcKfVTXy9n2iUs9YohcxoGTlURzEzSI3b1lBNUOMKGMoqygYMKK
	 nsah8sI23B4gThovit5t1j+qGi1XB21nVaFMcMn1Tu3qjWrYi2Iw2oVi0jJdFsKcmLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD8VpjXd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31701606A31F
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 23:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD8VpjXd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B761F01564;
	Mon, 14 Dec 2026 23:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289779;
	bh=u8ki6jZXQ1OaUHZjjfVRybXY0xG/MxCWcCVcq0PRPq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AD8VpjXd3hAxhCVUI/n2VJrk/eKw50d1+rxUQzWKAVyGLgpdQi9b7M5lMmVfxr2ZL
	 xtUicyPMaGMDeYyGRZw7CqV78nfJEjbonqAfxNDZPx2w8X0hqLozk/olV3Aq77qTME
	 qOuDFaqdzKMt6AbJfRqSgYn/TrTgYlK1jAYb3+cXl1iq7xdEaT+H9qveWtQ/hK1HWp
	 yvRUtc5X4zWEhI66QeLKifUNrljbClT6QB+6KcZcAfNstgkojZGLyAGiQGGkB/zpee
	 hnjZXMgUHkf2A38gIsfN9AYeHDxk6TCU8g5l5ZzXBIkZEw4krOiK9BXXyYYAjRQb+J
	 uOmEkLCIR1Oaw==
Message-ID: <sashiko-outbox-269602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pinctrl: armada-xp: restore the MPP configuration
 in the noirq phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214230321.327865-3-rosenp@gmail.com>
References: <20261214230321.327865-1-rosenp@gmail.com>
 <20261214230321.327865-3-rosenp@gmail.com>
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
Date: Mon, 14 Dec 2026 23:09:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] pinctrl: armada-xp: missing Fixes trailer for commit
  12149a20b863
- [Low] pinctrl: armada-xp: comment and commit message misstate GPIO PM
  phase
--

commit dee531e5126af57f235dc493341d64d1843f1eed
Author: Rosen Penev <rosenp@gmail.com>

> pinctrl: armada-xp: restore the MPP configuration in the noirq phase
>
> The MPP registers are restored by the legacy platform .resume callback,
> which runs in dpm_resume().  By then dpm_resume_noirq() has already
> called resume_device_irqs(), which unmasks the GPIO interrupts, and the
> drivers with noirq callbacks have restored their state, all with the
> pins still muxed as the reset or the bootloader left them.
>
> Move the save and restore to noirq callbacks through dev_pm_ops, as
> commit f4f1b0746912 ("pinctrl: armada-37xx: change suspend/resume time")
> did for Armada 37xx.  The pin controller is added before the GPIO
> controllers, so in the noirq phase it resumes before them and suspends
> after them.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

[Severity: Low]
This fixes a suspend/resume ordering bug introduced with the original
suspend/resume support.  Should this include:

  Fixes: 12149a20b863 ("pinctrl: mvebu: add suspend/resume support to Armad=
a XP pinctrl driver")

> diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/=
mvebu/pinctrl-armada-xp.c
> index ee2d8c54ed89f..59255ac26da85 100644
> --- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
> +++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c

[ ... ]

> @@ -628,13 +627,23 @@ static int armada_xp_pinctrl_probe(struct platform_=
device *pdev)
>  	return mvebu_pinctrl_simple_mmio_probe(pdev);
>  }
> =20
> +/*
> + * Restore the MPP configuration in the noirq phase, before
> + * resume_device_irqs() unmasks the GPIO interrupts and before the GPIO
> + * controllers and other IO drivers restore their state in the noirq
> + * phase.
> + */

[Severity: Low]
Is this comment (and the matching sentence in the commit message)
accurate about the GPIO controllers?

In drivers/gpio/gpio-mvebu.c, mvebu_gpio_driver uses legacy
platform_driver .suspend and .resume hooks, which run in dpm_suspend()
and dpm_resume() rather than in the noirq phase.  Moving pinctrl to
noirq already orders it before mvebu-gpio on resume and after on suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214230321.3278=
65-1-rosenp@gmail.com?part=3D2
