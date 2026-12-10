Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868101;
	b=GCgITcCZENTfPDaTuk8mZ9s39mria2u3sCuj3hqfqy1upEfj08mA2mht3V1JdwsZenfg
	 y6Bp6HXMgHsgBESNJnflM1cBnA9X9gLtynee8h2Z6hISD7jW37PyxZ+9JVk4U9gRMs0G+
	 gK2ZDX9UksLur9ZY99mRZCGpZGkbLproTgm0A3eApemT3O2AOsPoEBJJTLkjYTSwUEFLu
	 BJ1gtc+QgkREbLdjwNkuWGxZSx+XuuEgZagpqEXTDe/eayD9Yroy4FY6SG4IZmn1dZ/cE
	 2u3mzzbKK62xBGBMooRrPROeS/yahJDyOLu7wrev1vHhRN/e5BrUtb0MqWpk9nLGMDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CaLNEfrLuXc0QTSpLFWS5a+GwDSLIj5XaMHkh2r1O4k=;
	b=vIo6bcXoR+RJSgohGG/ypEwES04ndut0vh+Vic0HUf+UUSQ0nlKeHYO6QNRVKWjxdd7F
	 EHp8Xc0R0AI6yWs11MWZjSMsgBQBE7Y31DBFn7jxN9FkCNK9LxiURAnNIguwLz2j77BRt
	 zRw2j6Kv+TTM3sqUVLdZkSz2lNqES+d9/ejoaf1uBZOlZA94YBifCiB0SSDfoKTrldcQN
	 imuuFVZqr7YdflmbA5gcvabEyPUfgWWBIU95vobEMrvwvJQ35oJswA9UXyevCKlY9L8+d
	 CtqcxuB6ade3LFPJw4+/4B73huMfsN7KSX9b8Vji31jb7xKiRCaOFgm6qzlX2yt4Hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UK93JbNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A49E606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 02:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UK93JbNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7FEF1F0092B;
	Thu, 10 Dec 2026 02:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868100;
	bh=CaLNEfrLuXc0QTSpLFWS5a+GwDSLIj5XaMHkh2r1O4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UK93JbNVZkttoS9jErqxi86BCF0IMkM3mctWOvANAWSweeYAbARixkdxOheO98bIr
	 mWnSQ4NuEeHYrS1d8jStE30CXVv8Qy4Z1NC4hLrWBYKSX8zlng12u+NTw2mA6L+ovi
	 JEIOsW0NFXGRu4ytrRB4zqhiYin7QVTX3y/AiyY9VIwNwTJAzskG0lxJVGvxmihDOF
	 xkoRISZUELovIXFRZ4wm3jqyZ/V5n+heKoQnjiHMXuODSsN8tHUIxp1tPeuv0ongpi
	 M0ymYWsHlOv+5CLjIDi+dLqU+UlvVI0Q65htFsIXj30GaLwfbs+SgP6ARuf8b8VEoH
	 j/UMnS1ZFMqLA==
Message-ID: <sashiko-outbox-259977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] gpio: mvebu: restore registers in the noirq phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210014501.22418-3-rosenp@gmail.com>
References: <20261210014501.22418-1-rosenp@gmail.com>
 <20261210014501.22418-3-rosenp@gmail.com>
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
Date: Thu, 10 Dec 2026 02:01:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mvebu: noirq resume zeroes per-CPU IRQ masks on
  MV78200/Armada XP
--

commit 18ea540bb2fd9ea91c14dbab8f1afdf8c37b7ffd
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: restore registers in the noirq phase

This commit moves mvebu_gpio_suspend() and mvebu_gpio_resume() from the
legacy platform_driver callbacks to dev_pm_ops using
NOIRQ_SYSTEM_SLEEP_PM_OPS so they run in the noirq suspend/resume phase.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 0757a784b3a5a..7e397994df698 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

> @@ -1410,13 +1410,16 @@ static int mvebu_gpio_probe(struct platform_devic=
e *pdev)
>  	return 0;
>  }
> =20
> +static const struct dev_pm_ops mvebu_gpio_pm_ops =3D {
> +	NOIRQ_SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend, mvebu_gpio_resume)
> +};
> +
>  static struct platform_driver mvebu_gpio_driver =3D {
>  	.driver		=3D {
>  		.name		=3D "mvebu-gpio",
>  		.of_match_table =3D mvebu_gpio_of_match,
> +		.pm		=3D pm_sleep_ptr(&mvebu_gpio_pm_ops),
>  	},
>  	.probe		=3D mvebu_gpio_probe,
> -	.suspend        =3D mvebu_gpio_suspend,
> -	.resume         =3D mvebu_gpio_resume,
>  };
>  builtin_platform_driver(mvebu_gpio_driver);

[Severity: Medium]
Does moving mvebu_gpio_resume() into the noirq phase leave non-wakeup
interrupts permanently masked on other CPUs on MV78200 and Armada XP?

dpm_resume_noirq() runs dpm_noirq_resume_devices() before
resume_device_irqs().  Because both irqchips set IRQCHIP_MASK_ON_SUSPEND,
every non-wakeup line still has its bit cleared in mask_cache_priv when
mvebu_gpio_resume() calls mvebu_gpio_restore_irq_masks().

mvebu_gpio_restore_irq_masks() then writes (saved | cur) & cache to every
CPU's per-CPU mask register, actively clearing all non-wakeup bits across
all CPUs even without a power loss.

When resume_device_irqs() runs afterward on a single CPU, unmask_irq()
selects the register via smp_processor_id() and only unmasks that CPU.
Every other CPU's mask register stays zero while genirq considers those
lines unmasked, permanently losing interrupts on them after resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210014501.2241=
8-1-rosenp@gmail.com?part=3D2
