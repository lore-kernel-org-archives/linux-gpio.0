Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126001;
	b=eh4JAeU6tSY5ISi8ictbKne55bp9zdA8YQwRjVJs7EN/jpB+5ran3n32fVHP7MX9KBPD
	 7SB4MyLsToAVpiAZda/vqZUYmS4fSyEjZYdNXBOypu3GsBzYZLxAjDJ06+rfvmNQ+fcq0
	 87sDMSQ8j7MOtIWhL3FMCXp+utJ7u7GwYLl+BrVReXGfn71dQ9RFM/I8ZI7hxmhIlp1Z5
	 MOl7OzzPCqXTCtrwtCZtXplTEYLArriqDget9vR6OnhYpXCJ720j7ZOHwo4Cm6Rus6PWw
	 bXhmxju8pKOpQJ75YqsLenhYAIW9nMZm+yAXCbBXyVeXOwHxX2Q5ipRM8WunUIJ+QQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sIDYJRkzf4NIAb1oQV/57nPG1UIytFd4Mct7Rov447g=;
	b=Bk0ZKLBPH9GcQHt7rZQIDM/U/oUAgvwUU/jMnewL6Q2MTydO2XqoKw2GrROjB+roOecV
	 AYlfGc0+Sj64OwmbvJ9UJx+vpZNuYttfJyT7v22+E+Cl8a4DSyXb1/o1hOWXo2DsfKcxi
	 EQJtsr7NgYwmqglsNIYcp/zW9Gw+lIQRU2Ln0gFbNRVNxVydzZ0bcEMES3kizboA8U0MJ
	 1us8wx6/hND3PB4zijywdI8KXpIwuP2RKGbmyM9dxJCyVHFCOQEfoBN3ImbB/Cq9QRF14
	 3C8PfCycatM0c0Ka8j4Rmm7cFXR0u8Kp5c0j/5e19UcNwRZQ8KiKKpHGhmEiX8hCX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjVesKdm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10711606A31A;
	Thu, 24 Dec 2026 15:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjVesKdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AAF51F000D9;
	Thu, 24 Dec 2026 15:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798126000;
	bh=sIDYJRkzf4NIAb1oQV/57nPG1UIytFd4Mct7Rov447g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WjVesKdm22M6SDGQL52zgcT03Nzc9CKctuT+FIXqEOsNAYba7TJPTgcbs4e7NY0Ju
	 x3lfnVaabst4MprUvlaL5akDdsY51uF5H77ZA7NV3ZDISjMeL4xWwEUKj4jZViq8mk
	 CCwrKA3uu2fLS7iNPfGyoSESNGJK5jF+oPqQ6IUkyUJ5VC88ut36kTSWXbkL60PHwQ
	 XZqaQsmQGtjT0qlHC7ar3kNMusPVcjSDpmkLQ8+kquWTFBir1eaph+g+5Gq8YffnwN
	 O9kk1IgHpOoU3ovInFkgGSF0MKHdvf11GUkzU7GqDNLz7wLz3U9i9/lAVuHV5xuL5c
	 rpoItlxT4+8ZQ==
Message-ID: <sashiko-outbox-287468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] pinctrl: samsung: add Exynos2400 pin controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nitescu Ion Laurentiu" <me@nyl.ro>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <685fe160c2906fc1c209fc27f6ea67edc56c50a8.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
 <685fe160c2906fc1c209fc27f6ea67edc56c50a8.1798121855.git.me@nyl.ro>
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
Date: Thu, 24 Dec 2026 15:26:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pinctrl: samsung: wrong bank type for Exynos2400 gpq0-gpq3
  banks
- [Medium] pinctrl: samsung: shift UB and mask overflow in
  exynos_wkup_irq_set_wake()
- [Medium] pinctrl: samsung: Exynos2400 may need per-bank FLTCON
  suspend/resume
- [Low] pinctrl: samsung: missing __initconst on exynos2400_pin_ctrl
--

commit 9d94a6b4a1456291abe019bb41252cc7da8d6828
Author: Nitescu Ion Laurentiu <me@nyl.ro>

pinctrl: samsung: add Exynos2400 pin controller support

This commit adds pin bank definitions, controller tables, and OF match
data for the ten Exynos2400 pin controllers.

> diff --git a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c b/drivers/pin=
ctrl/samsung/pinctrl-exynos-arm64.c
> index 3983979631c9a..379206e7132fe 100644
> --- a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
> +++ b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
> @@ -256,6 +256,185 @@ const struct samsung_pinctrl_of_match_data exynos22=
00_of_data __initconst =3D {
>  	.num_ctrl	=3D ARRAY_SIZE(exynos2200_pin_ctrl),
>  };
> =20
> +/* pin banks of exynos2400 pin-controller - ALIVE */
> +static const struct samsung_pin_bank_data exynos2400_pin_banks0[] __init=
const =3D {
> +	EXYNOS850_PIN_BANK_EINTW(8, 0x000, "gpa0", 0x00),
> +	EXYNOS850_PIN_BANK_EINTW(8, 0x020, "gpa1", 0x04),
> +	EXYNOS850_PIN_BANK_EINTW(8, 0x040, "gpa2", 0x08),
> +	EXYNOS850_PIN_BANK_EINTW(8, 0x060, "gpa3", 0x0c),
> +	EXYNOS850_PIN_BANK_EINTW(2, 0x080, "gpa4", 0x10),
> +	EXYNOS_PIN_BANK_EINTN(2, 0x0a0, "gpq1"),
> +	EXYNOS_PIN_BANK_EINTN(1, 0x0c0, "gpq2"),
> +	EXYNOS_PIN_BANK_EINTN(2, 0x0e0, "gpq3"),
> +};

[Severity: High]
Should gpq1-gpq3 here (and gpq0 in exynos2400_pin_banks1) use
EXYNOS850_PIN_BANK_EINTN instead of EXYNOS_PIN_BANK_EINTN?

EXYNOS_PIN_BANK_EINTN selects bank_type_off (2-bit PUD/DRV and
CONPDN/PUDPDN registers), whereas the rest of ALIVE and CMGP use
exynos850_bank_type_alive (4-bit PUD/DRV, no CONPDN/PUDPDN).

With 2-bit widths, samsung_pinconf_rw() corrupts adjacent pins on
multi-pin banks, and the non-zero CON_PDN width makes
samsung_pinctrl_suspend() and samsung_pinctrl_resume() access
non-existent +0x10/+0x14 offsets and overwrite live registers on resume.

> +/* pin banks of exynos2400 pin-controller - CMGP */
> +static const struct samsung_pin_bank_data exynos2400_pin_banks1[] __init=
const =3D {
> +	EXYNOS850_PIN_BANK_EINTW(2, 0x000, "gpm0", 0x00),

[ ... ]

> +	EXYNOS850_PIN_BANK_EINTW(2, 0x100, "gpm8", 0x20),

[ ... ]

> +	EXYNOS_PIN_BANK_EINTN(4, 0x240, "gpq0"),
> +	EXYNOS850_PIN_BANK_EINTW(1, 0x260, "gpm14", 0x48),
> +	EXYNOS850_PIN_BANK_EINTW(1, 0x280, "gpm20", 0x4c),
> +	EXYNOS850_PIN_BANK_EINTW(1, 0x2a0, "gpm21", 0x50),
> +	EXYNOS850_PIN_BANK_EINTW(1, 0x2c0, "gpm22", 0x54),
> +};

[Severity: Medium]
Can calling irq_set_irq_wake() on gpm8-gpm22 trigger an out-of-bounds
shift in exynos_wkup_irq_set_wake()?

Exynos2400 wakeup controllers bind to exynos7_wkup_irq_chip, where
exynos_wkup_irq_set_wake() computes:

drivers/pinctrl/samsung/pinctrl-exynos.c:exynos_wkup_irq_set_wake() {
    ...
	unsigned long bit =3D 1UL << (2 * bank->eint_offset + irqd->hwirq);
    ...
	if (!on)
		eint_wake_mask_values[0] |=3D bit;
	else
		eint_wake_mask_values[0] &=3D ~bit;
    ...
}

For gpm8-gpm22 (eint_offset 0x20..0x54), the shift count is 64..168,
causing shift-out-of-bounds undefined behavior and arm64 modulo-64
aliasing onto unrelated bits in eint_wake_mask_values[0].

Banks with eint_offset 0x10..0x1c (gpa4, gpm4-gpm7, and gph6-gpb5) also
produce shifts of 32..57 that truncate to 0 in u32
eint_wake_mask_values[0], and ALIVE, CMGP, and CHUBVTS all collide in
that single word.

A multi-register wakeup irq_chip (like gs101_wkup_irq_chip) or
bounds-checked mask handling would avoid this.

[ ... ]

> +static const struct samsung_pin_ctrl exynos2400_pin_ctrl[] =3D {
> +	{
> +		.pin_banks	=3D exynos2400_pin_banks0,
> +		.nr_banks	=3D ARRAY_SIZE(exynos2400_pin_banks0),
> +		.eint_wkup_init =3D exynos_eint_wkup_init,
> +		.suspend	=3D exynos_pinctrl_suspend,
> +		.resume		=3D exynos_pinctrl_resume,
> +	}, {

[Severity: Low]
Is exynos2400_pin_ctrl[] missing __initconst?

It references the __initconst exynos2400_pin_banks0..9 arrays and __init
callbacks (exynos_eint_wkup_init(), exynos_eint_gpio_init()), while
exynos2400_of_data is already __initconst.  Omitting __initconst creates
a section mismatch and keeps dangling pointers after free_initmem().

[ ... ]

> +	}, {
> +		.pin_banks	=3D exynos2400_pin_banks7,
> +		.nr_banks	=3D ARRAY_SIZE(exynos2400_pin_banks7),
> +		.eint_gpio_init =3D exynos_eint_gpio_init,
> +		.suspend	=3D exynos_pinctrl_suspend,
> +		.resume		=3D exynos_pinctrl_resume,
> +	}, {

[Severity: Medium]
Should Exynos2400 use gs101_pinctrl_suspend() and gs101_pinctrl_resume()
with per-bank eint_fltcon_offset instead of exynos_pinctrl_suspend() and
exynos_pinctrl_resume()?

exynos_pinctrl_suspend() and exynos_pinctrl_resume() unconditionally
read and write two 32-bit FLTCON registers per bank at
2 * bank->eint_offset regardless of bank->nr_pins.

Most Exynos2400 EINTG banks have 4 or fewer pins (all of PERIC1 and
PERIC2).  If Exynos2400 packs FLTCON densely like GS101, Exynos8855, and
Exynos5515 (where FLTCON1 only exists when nr_pins > 4), suspend and
resume will corrupt FLTCON registers and access past the FLTCON block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798121855.gi=
t.me@nyl.ro?part=3D4
