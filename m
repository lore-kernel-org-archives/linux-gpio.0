Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985241;
	b=RW2++MuehfG1mEe0A79/88uyhiiMPprGJ/+4aqQ+ePA/qH6jbaDC6uFAPmfGEjWwhVsc
	 ho9VXmnDaliWutkANwIjKCH9npg/ni7WW2ZJGQhm45ACa16Qf73O8LVDjuEFI0huLMtNw
	 8AP8RN7nMgqYFsFTwaAKzJUI5JJoWT4OsjS5jWKRWjhCJ8vgbk5lM+mJJroX/345Nk07h
	 4EDtqKkyrWdDQ1a3V/ThlvPDxPc/2MlmVqbiYOBNvp0KPhay3oVkg1wRuxjTupXWlE4dy
	 Uag8JfX45NPcH60dCfGwBI15gLWYSA/Rsk58GGzYnBsNalkFJINhXtSam/lFV3xtmvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e3twXkZrBG+wSZjxCt+JmZgA1RC2CBtLDbOoGXRDw6A=;
	b=Xj3o2WIyLVeQ7FEZcpAhIiVCzKZNvqcFmQRRtRPVWUF0dCQBF0+c6+tTiGOd1VAjETp7
	 IpGYnTJo8MKo+15AQjLPRJoQl3aoDJhrSVa5mf26/rccA3t6g89ZhloAw0P76nKHe/Bis
	 Hy1k07u5RIqHMwwMnP+g+Hb2UOud+7NTFvHdvacB1Qhu2/5jn2COtIKerweANuQlqoxdq
	 +fMcLn3cbRlC2X8/guXp7DjA1bGyFlnM3oDlEDLmgwhArBiobcAssqOePRb/3K6f6ZGxX
	 EU+lYac7Hcn0p5VlRPZ43Dxge9gREbS+6+9geYLBgwReUDBVxAgB3qDFgsgLgRR9ORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MayDx1Iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D3A606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MayDx1Iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0A7B1F0093B;
	Fri, 11 Dec 2026 10:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985241;
	bh=e3twXkZrBG+wSZjxCt+JmZgA1RC2CBtLDbOoGXRDw6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MayDx1IuWGhe/bhf2WRPXKJw+6uDSk2rdUSvww0WaCLQQ70Zdn1u2N52+o0LOhjK2
	 kxqQMNzOHGzdro/gMyEZgE/83Hpl0ff0eabmRxEimE6xcAMb78iXEC+9GwJx+74WXm
	 bwwkm+NtR5jKwsanYzHY4G3mBtXzKpPfPn0uPoMKzgPanMe3qSJxNI7qU44N9lWcsG
	 AD6qavtQZ7ZPvIy3OrxkIujRn+pg8HtxQP9+Iioe8HRyN1JigGClY6XIeowHNwi/qF
	 FpI3M4PCpye92Mmx247YpZAUS0o62MD++K3+6om9ME7x9VAzJTljbMvpjelGKHwSGR
	 DG8CalFbyZvWQ==
Message-ID: <sashiko-outbox-263104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] gpio: pca953x: Re-check level-triggered lines
 when enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-pca953x-level-reenable-v3-4-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-4-5faa8dccbddb@flipper.net>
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
Date: Fri, 11 Dec 2026 10:34:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpio: pca953x: premature irq_level_recheck write races with
  pca953x_irq_scan()
- [Medium] gpio: pca953x: pca953x_irq_bus_sync_unlock() wakes IRQ thread
  during suspend
- [Medium] gpio: pca953x: pca953x_restore_context() clears suspended
  before enable_irq()
--

commit cf09543fce4b89238f9b750398777a610b5946fc
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Re-check level-triggered lines when enabled

This commit adds an .irq_enable callback and updates .irq_set_type to
schedule an IRQ thread rescan when a level-triggered line is enabled or
switched to level triggering, while deferring rescans during suspend.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index 28b3ec2d0061a..c030bd4996077 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c

[ ... ]

> @@ -841,6 +842,17 @@ static bool pca953x_irq_is_level(struct pca953x_chip=
 *chip, irq_hw_number_t hwir
>  	       test_bit(hwirq, chip->irq_trig_level_high);
>  }
> =20
> +static void pca953x_irq_enable(struct irq_data *d)
> +{
> +	struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);
> +	struct pca953x_chip *chip =3D gpiochip_get_data(gc);
> +
> +	pca953x_irq_unmask(d);
> +
> +	if (pca953x_irq_is_level(chip, irqd_to_hwirq(d)))
> +		WRITE_ONCE(chip->irq_level_recheck, true);
> +}
> +
>  static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
>  {
>  	struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);

[Severity: Medium]
Can setting chip->irq_level_recheck here (and in pca953x_irq_set_type())
race with pca953x_irq_scan() and drop the pending recheck?

CPU0                              CPU1
enable_irq()
  pca953x_irq_enable()
    irq_level_recheck =3D true
                                  pca953x_irq_handler()
                                    pca953x_irq_scan()
                                      lock(&chip->i2c_lock)
                                      irq_level_recheck =3D false
                                      pca953x_irq_pending()
                                        <-- pin still output/masked
                                      unlock(&chip->i2c_lock)
  pca953x_irq_bus_sync_unlock()
    pca953x_irq_bus_sync()
      lock(&chip->i2c_lock)
      ... update direction/mask
      unlock(&chip->i2c_lock)
    pca953x_irq_level_recheck()   <-- sees false, skips wakeup

pca953x_irq_scan() synchronizes on chip->i2c_lock rather than
chip->irq_lock.  If an interrupt on another pin runs pca953x_irq_scan()
before pca953x_irq_bus_sync() acquires chip->i2c_lock, it clears
chip->irq_level_recheck while the pin direction, PCAL953X_INT_MASK, or
PCAL953X_IN_LATCH registers are not yet updated, so the newly enabled
level-triggered line is missed until another input changes.

Recording the recheck request under chip->irq_lock and publishing
chip->irq_level_recheck inside pca953x_irq_bus_sync() under chip->i2c_lock
after committing the register updates would close this window.

[ ... ]

> @@ -1490,6 +1514,7 @@ static int pca953x_restore_context(struct pca953x_c=
hip *chip)
>  			regcache_cache_only(chip->regmap, true);
>  			return ret;
>  		}
> +		chip->suspended =3D false;
>  	}
> =20
>  	/* Only once the IRQ thread can read the inputs */

[Severity: Medium]
Can clearing chip->suspended before enable_irq(chip->client->irq) leave an
active level-triggered line unhandled after resume?

CPU0                              CPU1
pca953x_restore_context()
  lock(&chip->i2c_lock)
  chip->suspended =3D false
  unlock(&chip->i2c_lock)
                                  pca953x_irq_bus_sync_unlock()
                                    irq_wake_thread()
                                  pca953x_irq_handler()
                                    iter 1: scans and dispatches line
                                    iter 2: pca953x_irq_scan()
                                      irq_level_recheck =3D false
                                    stop =3D handled && irqd_irq_disabled()
                                      <-- true, enable_irq() not called yet
  enable_irq(chip->client->irq)
  pca953x_irq_level_recheck()     <-- sees false, skips wakeup
                                    pca953x_irq_defer_levels()
                                      irq_level_recheck =3D true
                                    return  <-- active line left unhandled

Once chip->suspended is false, a concurrent pca953x_irq_bus_sync_unlock()
can wake the IRQ thread while irqd_irq_disabled() is still true.  If the
level line stays active into the second iteration, pca953x_irq_handler()
can defer it after pca953x_restore_context() has already checked
chip->irq_level_recheck and returned.

[ ... ]

> @@ -1511,6 +1536,7 @@ static void pca953x_save_context(struct pca953x_chi=
p *chip)
>  	/* Only now: disable_irq() waits for the IRQ thread, which takes it */
>  	guard(mutex)(&chip->i2c_lock);
>  	regcache_cache_only(chip->regmap, true);
> +	chip->suspended =3D true;
>  }
> =20
>  static int pca953x_suspend(struct device *dev)

[Severity: Medium]
Can pca953x_irq_bus_sync_unlock() wake the parent IRQ thread after
disable_irq() returns and run nested handlers against a suspended expander?

CPU0                              CPU1
pca953x_save_context()
  disable_irq(chip->client->irq)
                                  pca953x_irq_bus_sync_unlock()
                                    pca953x_irq_level_recheck()
                                      irq_wake_thread()
                                  pca953x_irq_handler()
                                    pca953x_irq_scan()
                                      lock(&chip->i2c_lock)
                                      suspended is false, scans inputs
                                      unlock(&chip->i2c_lock)
  lock(&chip->i2c_lock)
  regcache_cache_only(..., true)
  chip->suspended =3D true
  unlock(&chip->i2c_lock)
pca953x_suspend()
  regulator_disable(...)
                                    pca953x_irq_dispatch()
                                      handle_nested_irq() <-- powered off

irq_wake_thread() does not check irqd_irq_disabled(), so
pca953x_irq_bus_sync_unlock() can wake the thread between disable_irq()
and setting chip->suspended.  On the first iteration of
pca953x_irq_handler(), handled is false so stop is false, letting
handle_nested_irq() run after pca953x_suspend() enables cache-only mode
and disables the regulator.

In addition, once chip->suspended and chip->irq_level_recheck are both
true, pca953x_irq_scan() leaves irq_level_recheck set, so every later
pca953x_irq_bus_sync_unlock() while suspended wakes the IRQ thread and
runs irq_finalize_oneshot() on the parent IRQ controller.

Setting chip->suspended before disable_irq() (or synchronizing the IRQ
thread after setting it) and checking !chip->suspended under
chip->i2c_lock before waking the thread would prevent both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-pca953x-le=
vel-reenable-v3-0-5faa8dccbddb@flipper.net?part=3D4
