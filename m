Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287351;
	b=JzzfXCbuk6TmeLhPSYOQVU1pEAQHirN7yqw6gSh1mAS3EGXQU5CjI7bBoTXXDb74DJNM
	 VhyyqyqR4zW6DFvU6MLdm0wJBnATpM5TCwjirzV9uj4hEu9VW+d6F9dYlYs06t9gKOl48
	 Y6+8C1qPgVEWmDKJ82w9Eaf+f8ldEIimOj3eWZRGjSD3eqejENkwHffqEnwpeN+5doycY
	 fkFaYeqT3axdLfHLP5eNE2NIL7K5Xqxo9WwkqDROjFTac/W875v73HzBQ9RvtNkzHcaoZ
	 Zr1R7k2lDvK9ljGgIx0FD23oU8h3+AZOhmOjhBRDD/AkbnK66n7RSA2J6P50NU1kGWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zWNH/urgbF6K3PIMlpfBoCkJO5ML9K28PwfM1A6EYAA=;
	b=KDVj7ZNbmtD3anvZu1vldAMmIXFRiNjeCCW8KLWnS6Ejw5PjHzul1hlejjCITNhrKft1
	 vZ5s/eYPBgk+iEM9QiYvJOuZWunZk4h5sXE55KI1tHIbTH5UBlCWbqgeaCzoL6YwgwA0U
	 t4SwlB4tG3qzJPSJTXV+Mz2oYVpzqxRxAagSc/lhTgExSTIRAN5zHAzaCFT78vAYUdYr/
	 nH9vqMP6GYmeLIL1LbixAQydl2MalAOX3OKylIv2yXlZGQQuAzYxGlHl3yd3JDz6W59W/
	 xNrMcNwujj6YNxw6DK0omi/ZY+XR8i6eKooatlIcgDcTft0mLMv0amrMzMBFG4NSwOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJsmzIxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BF0606A31F
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 22:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJsmzIxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072421F00936;
	Mon, 14 Dec 2026 22:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287351;
	bh=zWNH/urgbF6K3PIMlpfBoCkJO5ML9K28PwfM1A6EYAA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NJsmzIxj4BRWPO+73oqayV5z3E1N3J9hz9WB7MzlzQLntQvxu63ZiqChGM6cH6c1A
	 F0vBygurVmmSKqO1oKQrIqE90w7dQxCT3nL1jWhoGLWcjoU/qcx3caKb55Qeu3f+oZ
	 jXiem1gMWoyfEgx754ogbQwVkAuqxr8Z5YOIRM9JKcnMNVdzQHP3re1TxYRaAXK04D
	 2ixy9WHPrRl8dFjtbWlvRzPx2lSgFPJWl4hhw14tpa1mX3+PgSKN4BNfpDSPDz+lDO
	 kjMCjVd8V70TilGCbeShEmkQq1eOMmkYaznYpFic5KYx7Ia8hMhygeEdpc9bgdwgyL
	 djhueagNZEMgg==
Message-ID: <sashiko-outbox-269543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] gpio: mvebu: convert to noirq suspend/resume to
 prevent interrupt storm on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, linux-gpio@vger.kernel.org
In-Reply-To: <20261214221310.98932-1-rosenp@gmail.com>
References: <20261214221310.98932-1-rosenp@gmail.com>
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
Date: Mon, 14 Dec 2026 22:29:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] gpio: mvebu: noirq resume runs before legacy armada-xp
  pinctrl resume
- [Medium] gpio: mvebu: noirq resume zeroes per-CPU IRQ masks on MV78200
  and Armada XP
- [Low] gpio: mvebu: missing Fixes trailer on resume storm bug fix
- [Low] gpio: mvebu: commit message has factual resume IRQ inaccuracies
--

commit a05743d98529eba7be74f60276ae0a70552e54c0
Author: Rosen Penev <rosenp@gmail.com>

> gpio: mvebu: convert to noirq suspend/resume to prevent interrupt storm o=
n resume
>
> The driver uses the legacy .suspend/.resume callbacks, but sets
> IRQCHIP_MASK_ON_SUSPEND on the irq_chip. During resume, the PM core
> runs dpm_resume_noirq() first, which calls irq_pm_resume() to unmask
> interrupts, and only then runs dpm_resume() which invokes the driver's
> .resume callback to restore GPIO registers (GPIO_IN_POL, GPIO_IO_CONF,
> mask registers).
>
> This ordering means interrupts are unmasked while the hardware is still
> in its reset state, potentially with incorrect polarities, causing
> spurious level-triggered interrupts before local IRQs are re-enabled.

[Severity: Low]
Two small inaccuracies in this description: dpm_resume_noirq() calls
resume_device_irqs() (as the next paragraph says), not irq_pm_resume(),
which does not exist.

Also, suspend_enter() calls arch_suspend_enable_irqs() before
dpm_resume_noirq(), so local IRQs are already enabled when
resume_device_irqs() unmasks the lines, rather than still disabled.

> Convert the driver from legacy .suspend/.resume callbacks to noirq
> callbacks via dev_pm_ops. The noirq phase runs before resume_device_irqs()
> on resume and after suspend_device_irqs() on suspend, ensuring GPIO
> registers are restored before interrupts are unmasked.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

[Severity: Low]
This fixes a resume interrupt storm introduced when IRQCHIP_MASK_ON_SUSPEND
was added while the driver still used legacy suspend/resume hooks.  Should
this include:

  Fixes: b67e64d4eb97 ("gpio: mvebu: add wake-up interrupt support")

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 4273d0957cd8c..d47716d14d732 100644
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

[Severity: Medium]
Does moving suspend/resume to the noirq phase leave non-wakeup GPIO IRQ
masks permanently cleared on other CPUs for MV78200 and Armada XP?

dpm_suspend_noirq() calls suspend_device_irqs() before mvebu_gpio_suspend(),
which clears mask_cache_priv for suspended non-wakeup IRQs because
IRQCHIP_MASK_ON_SUSPEND is set.  On resume, mvebu_gpio_resume() runs before
resume_device_irqs() while mask_cache_priv is still zero for those lines.

mvebu_gpio_restore_irq_masks() then writes (saved | cur) & cache to every
CPU's per-CPU mask register, zeroing those bits across all CPUs.  When
resume_device_irqs() runs next, mvebu_gpio_level_irq_unmask() and
mvebu_gpio_edge_irq_unmask() only write smp_processor_id()'s register.

Nothing restores the remaining CPUs' per-CPU mask registers, so non-wakeup
GPIO interrupts routed to those CPUs are permanently lost after resume on
systems using the mv78200-gpio or armadaxp-gpio compatibles.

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

[Severity: Medium]
Can moving mvebu_gpio_driver to noirq resume invert the resume ordering
with armada_xp_pinctrl_driver?

drivers/pinctrl/mvebu/pinctrl-armada-xp.c still uses legacy .suspend and
.resume callbacks, so armada_xp_pinctrl_resume() runs in dpm_resume(),
after mvebu_gpio_resume() and resume_device_irqs() finish in
dpm_resume_noirq().

On Armada XP suspend-to-RAM, GPIO registers are restored and GPIO IRQs are
unmasked while MPP pinmux registers are still in reset or bootloader state,
risking wrong pinmuxing and spurious interrupts when
armada_xp_pinctrl_resume() later rewrites them.

Should armada_xp_pinctrl_driver be converted to noirq PM ops alongside this
change?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214221310.9893=
2-1-rosenp@gmail.com?part=3D1
