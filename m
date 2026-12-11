Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986633;
	b=lD3odBJeI4MtKoDP2loVZTvfh1OtV4upISY3s/QkLuUFYWCl6wwWXIcnpobzemWfSghw
	 qR5vBOSl97Qk84+ltRjSuMaRPPBJFaxUKFfbeDmaa8cXlsj3khgTCogCA/QoWAkFdvkuh
	 JF74KM6uVNVQeGdqfJx3WOEzZ1z6HlKobkFaE8/GI08m7V9IzSctjhuCFvespqa0n3xnI
	 QnTRfqV/U5wLwu+MCGOFy8xIhveGIFVsM+Jwi2MTpWoCoef3zMTkq3Zud75Ws7+AeS6+N
	 7LtCHS1QyhoO2GFfAgYUPcH6OVNosM8af3kHc3bDoqRdWkISWkocdFxsAT9Xj1iwg1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fzj5UQgB3vsckl97OWX9DFz76AqViAHAiLLN7DxMBZA=;
	b=EOxfS3dduwkMtLuAo43k6gFvmJXprRyANhkcRuFfYMwzXfbQxKsBe6S3rM1u9dylM2UY
	 8kw7MfXEnMBKn18Q6BXIsZ/a/e0wTHoUfkpnA6UZhg8FkPVScozCMMc12YRQuPhO9OLHR
	 TW2ZuER0Y6e6tVR21fRYr3DL3MW8mjB9pf4dNEtODD14Ya5s4d71g8hM2o0C6H+b6syFd
	 WVElwGCvX0UGJ9F3THKavlsrMn3pFbLZmcwR+nAQN6trS3cixMiu5RyL+pLKSL2EKAtHy
	 +5uaY+QDHstC7gYB0Qxe5r0N0neXRvxcnkm1OyGVSLmmNAyJgbU3OGR2WZJmpn8ssuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdiwOOaA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AED606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdiwOOaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF101F0092B;
	Fri, 11 Dec 2026 10:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986632;
	bh=Fzj5UQgB3vsckl97OWX9DFz76AqViAHAiLLN7DxMBZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YdiwOOaAdbmKIkzhlodl62Xcs0Mkx1zWcaudlyqe9tqlGyc3/lCyfhj1p7PSCkLvi
	 OYtGg9dXUTluEQ7t53SvIjv6AATX6uF6BY7rs5Nl1qpnmg/bZ2l7r+eBMYlrptrMWG
	 vNUjXvXfpMV+SLc1Hk14gH4KjPI+olgCVuN7yU9lLE2YlxmeDqUMbRyynDgAMfr6aV
	 7ci4QPuMMQNz1okDq3ICom2nYiOHv3NomPZeRtg7E6iLlbAVopjYfNEzuaye0eT90A
	 q7ehpJn2FV2wtHPP+L/J+P1Y60lSatd4bnsqITR64urtWz/5atQ+LtRb062FD2zHWb
	 OgMpOjTqVIq7Q==
Message-ID: <sashiko-outbox-263186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] gpio: pca953x: Abort suspend for an active
 level-triggered wakeup line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-pca953x-level-reenable-v3-5-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-5-5faa8dccbddb@flipper.net>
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
Date: Fri, 11 Dec 2026 10:57:12 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] gpio: pca953x: active level wakeup lines missed outside
  mid-loop defer path
- [Medium] gpio: pca953x: pca953x_irq_suspend() races and wipes
  irq_level_active
- [Medium] gpio: pca953x: irq_wake_thread() races with
  pca953x_save_context() suspend
- [Medium] gpio: pca953x: stale irq_level_active in
  pca953x_irq_handler()
- [Low] gpio: pca953x: pca953x_pm_ops omits poweroff_noirq and
  freeze_noirq callbacks
--

commit 1165098a419e5a9a57219796607db08d03f87470
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Abort suspend for an active level-triggered wakeup line

This commit records level-triggered lines that are still active when
pca953x_irq_handler() stops during suspend in a new irq_level_active
bitmap, and adds a suspend_noirq callback that calls pm_system_wakeup()
if any recorded line is configured as a wakeup source.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index c030bd4996077..29e8928a2eaf4 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c

[ ... ]

> @@ -1144,6 +1146,7 @@ static void pca953x_irq_defer_levels(struct pca953x=
_chip *chip, unsigned long *p
>  	DECLARE_BITMAP(levels, MAX_LINE);
> =20
>  	bitmap_or(levels, chip->irq_trig_level_low, chip->irq_trig_level_high, =
gc->ngpio);
> +	bitmap_and(chip->irq_level_active, pending, levels, gc->ngpio);
>  	if (bitmap_intersects(pending, levels, gc->ngpio))
>  		WRITE_ONCE(chip->irq_level_recheck, true);

[Severity: Medium]
Can active level-triggered wakeup lines be missed when they never reach
pca953x_irq_defer_levels()?

chip->irq_level_active is only populated in pca953x_irq_defer_levels(),
which pca953x_irq_handler() reaches only on pass 2 or later while the
parent IRQ is disabled.

When a level-triggered wakeup consumer disables its nested IRQ during
suspend (for example fusb302_irq_intn() calling disable_irq_nosync()
without clearing INT_N), pass 1 reads the input register (clearing the
hardware INT pin) and pca953x_irq_level_enabled() exits early.

pca953x_irq_suspend_noirq() then sees an empty chip->irq_level_active and
skips pm_system_wakeup(), letting the system sleep through the active
wakeup line.

Dedicated wake IRQs armed in dpm_suspend_noirq() via
dev_pm_arm_wake_irq() -> enable_irq() hit a similar gap: pca953x_suspend()
has already set chip->suspended =3D true, so pca953x_irq_scan() returns
false without recording active levels.

[ ... ]

> @@ -1235,6 +1238,28 @@ static int pca953x_irq_setup(struct pca953x_chip *=
chip, int irq_base)
>  	return 0;
>  }
> =20
> +static void pca953x_irq_suspend(struct pca953x_chip *chip)
> +{
> +	/* Filled in by the IRQ thread that disable_irq() waits for */
> +	bitmap_zero(chip->irq_level_active, MAX_LINE);
> +}

[Severity: Medium]
Does pca953x_irq_suspend() wipe already-deferred active wakeup lines when
client->irq is shared?

pca953x_irq_setup() requests client->irq with IRQF_SHARED.  If a peer
device sharing the IRQ suspends first, its disable_irq() stops this
expander's IRQ thread before pca953x_save_context() runs:

CPU0 (peer suspend)           CPU1 (IRQ thread)      CPU2 (expander)
disable_irq(shared_irq)
  set IRQD_IRQ_DISABLED
  synchronize_irq()           pca953x_irq_handler()
                                pca953x_irq_defer_levels()
                                  set irq_level_active
                                exit
                                                     pca953x_save_context()
                                                       pca953x_irq_suspend()
                                                         bitmap_zero(...)
                                                         <-- wipes levels
                                                       disable_irq()

Because the IRQ thread has already exited, the expander's disable_irq()
returns immediately and pca953x_irq_suspend_noirq() skips
pm_system_wakeup().

Even without a shared IRQ, bitmap_zero() in pca953x_irq_suspend() and
bitmap_and() in pca953x_irq_defer_levels() lack synchronization and
ordering with the lockless irqd_irq_disabled() check, allowing a data
race on weakly ordered architectures.

> +/* An active level raises no new interrupt: wake up for it right away */
> +static void pca953x_irq_suspend_noirq(struct pca953x_chip *chip)
> +{
> +	struct gpio_chip *gc =3D &chip->gpio_chip;
> +	int level;
> +
> +	for_each_set_bit(level, chip->irq_level_active, gc->ngpio) {
> +		int irq =3D irq_find_mapping(gc->irq.domain, level);
> +
> +		if (irq > 0 && irqd_is_wakeup_set(irq_get_irq_data(irq))) {
> +			pm_system_wakeup();
> +			return;
> +		}
> +	}
> +}

[Severity: Medium]
Can chip->irq_level_active hold stale bits and cause
pca953x_irq_suspend_noirq() to spuriously abort suspend?

While pca953x_irq_handler() is running, a concurrent
pca953x_irq_level_recheck() -> irq_wake_thread() can re-arm
IRQTF_RUNTHREAD and bump desc->threads_active so the IRQ thread runs a
second time before disable_irq() returns:

CPU0 (suspend)                CPU1 (IRQ thread)
pca953x_irq_suspend()
  bitmap_zero(...)
disable_irq()
  synchronize_irq()           pca953x_irq_handler() [1st run]
                                pca953x_irq_defer_levels()
                                  set irq_level_active
                                return
                              pca953x_irq_handler() [2nd run]
                                !pca953x_irq_scan() -> break
                                <-- irq_level_active stays set
pca953x_irq_suspend_noirq()
  pm_system_wakeup()  <-- spurious abort

If the level wakeup line went inactive before the second scan, the early
break skips pca953x_irq_defer_levels() and leaves the stale bit set.
Clearing chip->irq_level_active on each pca953x_irq_scan() alongside
irq_level_recheck would avoid stale bits.

[ ... ]

> @@ -1529,6 +1562,8 @@ static int pca953x_restore_context(struct pca953x_c=
hip *chip)
> =20
>  static void pca953x_save_context(struct pca953x_chip *chip)
>  {
> +	pca953x_irq_suspend(chip);
> +
>  	/* Disable IRQ to prevent early triggering while regmap "cache only" is=
 on */
>  	if (chip->client->irq > 0)
>  		disable_irq(chip->client->irq);

[Severity: Medium]
Can pca953x_irq_level_recheck() wake the IRQ thread after disable_irq()
returns in pca953x_save_context()?

pca953x_irq_bus_sync_unlock() calls pca953x_irq_level_recheck() ->
irq_wake_thread(), which wakes the handler thread even when
IRQD_IRQ_DISABLED is set:

CPU0 (suspend)                CPU1 (bus_sync_unlock)  CPU2 (IRQ thread)
pca953x_save_context()
  disable_irq() returns
                              irq_wake_thread()
                                                      pca953x_irq_scan()
                                                        clear recheck
                                                        read inputs
  lock(i2c_lock)
  regcache_cache_only(true)
  chip->suspended =3D true
  unlock(i2c_lock)
                                                      pca953x_irq_dispatch()
                                                      <-- runs suspended
                                                      pca953x_irq_scan()
                                                        suspended -> break
                                                      <-- levels dropped

Nested child handlers can run after pca953x_suspend() completes (and
after regulator_disable()), and pass 2 breaks out on chip->suspended
without calling pca953x_irq_defer_levels(), losing both
chip->irq_level_active and chip->irq_level_recheck.

If chip->suspended becomes true before the woken thread scans,
pca953x_irq_scan() exits immediately and leaves chip->irq_level_active
empty, so pca953x_irq_suspend_noirq() fails to abort suspend.

[ ... ]

> @@ -1573,7 +1608,17 @@ static int pca953x_resume(struct device *dev)
>  	return ret;
>  }
> =20
> -static DEFINE_SIMPLE_DEV_PM_OPS(pca953x_pm_ops, pca953x_suspend, pca953x=
_resume);
> +static int pca953x_suspend_noirq(struct device *dev)
> +{
> +	pca953x_irq_suspend_noirq(dev_get_drvdata(dev));
> +
> +	return 0;
> +}
> +
> +static const struct dev_pm_ops pca953x_pm_ops =3D {
> +	SYSTEM_SLEEP_PM_OPS(pca953x_suspend, pca953x_resume)
> +	.suspend_noirq =3D pm_sleep_ptr(pca953x_suspend_noirq),
> +};

[Severity: Low]
Should pca953x_pm_ops also wire freeze_noirq and poweroff_noirq (for
example via NOIRQ_SYSTEM_SLEEP_PM_OPS(pca953x_suspend_noirq, NULL))?

SYSTEM_SLEEP_PM_OPS hooks freeze and poweroff to pca953x_suspend(), but
pm_noirq_op() dispatches hibernation phases to freeze_noirq and
poweroff_noirq rather than suspend_noirq.  Without them, an active
level-triggered wakeup line cannot abort hibernation entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-pca953x-le=
vel-reenable-v3-0-5faa8dccbddb@flipper.net?part=3D5
