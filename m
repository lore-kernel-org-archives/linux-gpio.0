Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796987306;
	b=2Fb3ntgoinMrYPKGkht76Gbl6XW6mytSxyf6ThxrIWE1B59i8AsuV7sZHNHvp0tP9v13
	 a7Eix3vChl8Fg/n5UfMgP+QTPqQ/aFfxRQxXJwKoH5GY6MpgNsBllgx4XmstABf/tzbSR
	 PVuP0gpvM1jdfzfq8PQySwanh8eb//9Ria/vR7Z/Uj/byFutSPodHBYG/hz6SGvS+OQ58
	 ZT8jnJvOUnzDQB3dTTHGd5Fx5mFPdEz5/ezG3V9L40uODq07XqQK+t+xcOdgpcBvG9I+L
	 kpRRxyzYEV4Xf4upCrutDbRlq+VOVgQQyzT8khquRY7o6OIt8YK8lIPuI90Qtust8Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
	b=CxLa2iWLaSAIIXeX0tA6UBUxudL+L8Pqw+O6nMwtcF1ENDdvQ/M9fVBwLI4k2hW2lNKJ
	 h/6kaWYW32/D8xnWQ34yh/B3fJ9wQ5zs7vGg8ntuF/gHff6IpIpA3/pmH2THDJyI6zZEj
	 sgMEFD1jsisu03ezNNypQcjWNIpa4zB2C8kjONHviVeqq5NuwwmXJ1wwRVaN/z9lILxl8
	 98Ol2bJTQA9HxP9oc0XAnrzM0wkuLwHbw0pGlI/dxV2M87A5/S3/BWq6lQB/rOzNcNgW+
	 KFCidcdoNa8EOATaQKCIaSaV7Zdv3GdX66A9L2z1KsgLDGpX952KcuBS6RMahrzXWbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=k5WVohMM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACA0606A329
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 11:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACA0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=k5WVohMM
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55995a9ca3so89481866b.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 03:08:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987304; cv=none;
        d=google.com; s=arc-20260327;
        b=Ipf1eILI312DjcM+/sGEHHpQNtkkR4dsmqyfnhsaVsOKZRU7r+9eUbCgBw7qkBUKsu
         teQXVyjmLemmQYJEgX3b7xYZ969G3RRYXtyMlCWIuEaFJbAHd4/T99/5moMRVjwhpVia
         yDpno58Rv2zvAxg4YH8MrV6r4u/seZc1IwyfwGd2Zo1dqYxzclEnm2G1AJL0ShhYrWCj
         zQrEd6PmEbQvIHZi5f0m93dCfmpXehO7rAoTNPhoDcArRmjLQoYYC5zuGjb1Vz4dIWfz
         wklzttsCB92jROBeEX1Ovh04ZtcIMKPaCcLyJv3ZNAgtj44ziR9n8hOWpY0FR/VMShVR
         sx0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=p4s+/SlqOyZOHddBSmFAWiXJui6ZKU14TUHftOrLbjXklqA23HaGR052R3TNJ0Ut+j
         Bc0l7XI1VNxvi/VyGxFBrwNzMUnKlf7U0zHI86GadSebnu09kYQU3bY5iBFjvuRLlrqV
         ul7u0hVWvLPHglp0bjOSjZZD9Pw7mrJHL6DmMkCnaLJW6r6DULchlhCwne/BNx77I+Um
         h7TaeQ8x4ewK+yI2CVDcSoP0GgggOvIAUkCXh7mc/Xdqb0HcDvbFzpgyzOrvT65Imsnt
         9FrwvnCk+lVstoqeaneji1uH7pS1sbJYFqOjzF3HtbStaoDRWp3hDOAp3DU12FGuUJMe
         jB0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796987304; x=1797592104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
        b=k5WVohMMKDoi9pzD6JR495STFT4oJZqWsXqi7BgguXX1tENq9YFtcJhGLWcat/gEVk
         JvipWOcTmrT2Lmas9aNHQzXIpe77rVAYK5TtzEZnQJI9m0500fbUbAmpg9beY9MBuSYt
         k5lRaO4CUJU55sN0WeaxKy9Rk0RaJZ55QOhPWDbUNP7Fg+mlhihxO2kx8+5GA39RJ02M
         mwBMgmwO2rNQFbF3fGAoNtnc5nAawioOpcBkCGvkD4rQxfHVDzS6tqLGSQojdOHNrSic
         mlh5sRsGE1oU1wxqqAr5BnQV9i1/boV4/S6uDKF+Hb27stSJ99iwqGOHpb0mftsX7Crb
         GF4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987304; x=1797592104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
        b=Zzi5JgEcqf6Jg5NUnBrZjU5oFaq+9aL36A7jdX5ltNAB4WtjBErECE+XkAHwRO2f74
         WH8wfCKp4nUhE6w/0PP1o3JBhLf8hFXQ1fyF2NfOI2ClmilsmKn+ANPLTg6C86f6M/eA
         wcEaYuv+yVIFBObzxPxGEVAo6dD9iOs85mHA6vRy54xRlFBOIqIQV8RKPFNNPQYywRFr
         mRWfR5mRIQ/CSCQCvrQnG9pw+2GhET8zeRhqOIBwjzg7PswSCo7EjU4Z9uIyYsyQJMjX
         xSpFp5rgTWLD0Y/IEywmV260tsDqVhLNqqomtuTwdXxUPa9z5NYSAqeq6CaF9QmzMA1H
         ESvw==
X-Gm-Message-State: AB4q+uFtPZA5691dWGqplAWa4vNPAv83UpaxPCUVwujw1LMCF5hV8Gny
	64Im920IamNx6EYCkxJyaMSlKFAgKch+f1Vf1EM7/p8xzK6x5SWmDq6y9uJfF8DkdMdO4DYtPiW
	kzclBvfkF0zd/uM2ZkV2RtWG6KZN/DLmddR34xqGPa7BPzyS25GaM
X-Gm-Gg: AZFdTZfsJKm3osLMmkw5UEQt4s7lw5zNbms0cL7KA069YVPZSAhNTuE2RHsDwO1xrEq
	Zsrgoujs9xl+BTozU1DJlX4ai6U9Pro6CmlEm4i627+wPCCzb6zpGsUkG/hUsdOlRRLk+zl24r1
	P0r1bJanAoiYyqViftMd76+VIoA+Bo2BgFKOpkPa59WNFPFJl37gnmSlr7hDWYZ7tclhesH+Ex0
	cA8Qn11vZs/CSUi9Nhz/YnM16Ri/86Cwatr4DGLjzBK+SmzFOWQApfk5T4tOuLAmrYmU/VWXgSM
	PVd0OsHzSuo0EW7UCOhPwPMo1Dmm0JLnQ5QjobvOKrXfodxq5I611YTusNSxuphdiDmgTrtu2aS
	lNmC8gIPAL5BYGr6jF3Wvyxap71D8C5H5sS5HCFhaxCntOKqCr65phPgiwxfzjvf0x+FFZvuXqX
	NBSR/OTP9dG1eT3pE=
X-Received: by 2002:a17:907:3fa3:b0:c55:5185:3a40 with SMTP id
 a640c23a62f3a-c55d10b0976mr146984066b.11.1796987304319; Fri, 11 Dec 2026
 03:08:24 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-4-5faa8dccbddb@flipper.net> <sashiko-outbox-263104@kernel.org>
In-Reply-To: <sashiko-outbox-263104@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 15:08:15 +0400
X-Gm-Features: Aa3M54o5NcogD4fVqyQ2_hKuzPIEcdrhUAPCx6TFQRYG0u_W-c54OdntFrSRkuM
Message-ID: <CAKTNdwEYnUL+HY-EZkBXym0GAuAOebnsg9x_4uyPpiZaD-7Tvg@mail.gmail.com>
Subject: Re: [PATCH v3 4/6] gpio: pca953x: Re-check level-triggered lines when enabled
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] gpio: pca953x: premature irq_level_recheck write races with
>   pca953x_irq_scan()
> - [Medium] gpio: pca953x: pca953x_irq_bus_sync_unlock() wakes IRQ thread
>   during suspend
> - [Medium] gpio: pca953x: pca953x_restore_context() clears suspended
>   before enable_irq()
> --
>
> commit cf09543fce4b89238f9b750398777a610b5946fc
> Author: Alexey Charkov <alchark@flipper.net>
>
> gpio: pca953x: Re-check level-triggered lines when enabled
>
> This commit adds an .irq_enable callback and updates .irq_set_type to
> schedule an IRQ thread rescan when a level-triggered line is enabled or
> switched to level triggering, while deferring rescans during suspend.
>
> > diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> > index 28b3ec2d0061a..c030bd4996077 100644
> > --- a/drivers/gpio/gpio-pca953x.c
> > +++ b/drivers/gpio/gpio-pca953x.c
>
> [ ... ]
>
> > @@ -841,6 +842,17 @@ static bool pca953x_irq_is_level(struct pca953x_ch=
ip *chip, irq_hw_number_t hwir
> >              test_bit(hwirq, chip->irq_trig_level_high);
> >  }
> >
> > +static void pca953x_irq_enable(struct irq_data *d)
> > +{
> > +     struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);
> > +     struct pca953x_chip *chip =3D gpiochip_get_data(gc);
> > +
> > +     pca953x_irq_unmask(d);
> > +
> > +     if (pca953x_irq_is_level(chip, irqd_to_hwirq(d)))
> > +             WRITE_ONCE(chip->irq_level_recheck, true);
> > +}
> > +
> >  static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
> >  {
> >       struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);
>
> [Severity: Medium]
> Can setting chip->irq_level_recheck here (and in pca953x_irq_set_type())
> race with pca953x_irq_scan() and drop the pending recheck?
>
> CPU0                              CPU1
> enable_irq()
>   pca953x_irq_enable()
>     irq_level_recheck =3D true
>                                   pca953x_irq_handler()
>                                     pca953x_irq_scan()
>                                       lock(&chip->i2c_lock)
>                                       irq_level_recheck =3D false
>                                       pca953x_irq_pending()
>                                         <-- pin still output/masked
>                                       unlock(&chip->i2c_lock)
>   pca953x_irq_bus_sync_unlock()
>     pca953x_irq_bus_sync()
>       lock(&chip->i2c_lock)
>       ... update direction/mask
>       unlock(&chip->i2c_lock)
>     pca953x_irq_level_recheck()   <-- sees false, skips wakeup
>
> pca953x_irq_scan() synchronizes on chip->i2c_lock rather than
> chip->irq_lock.  If an interrupt on another pin runs pca953x_irq_scan()
> before pca953x_irq_bus_sync() acquires chip->i2c_lock, it clears
> chip->irq_level_recheck while the pin direction, PCAL953X_INT_MASK, or
> PCAL953X_IN_LATCH registers are not yet updated, so the newly enabled
> level-triggered line is missed until another input changes.
>
> Recording the recheck request under chip->irq_lock and publishing
> chip->irq_level_recheck inside pca953x_irq_bus_sync() under chip->i2c_loc=
k
> after committing the register updates would close this window.

Seems valid, will add in v4 after waiting for any other feedback.

> [ ... ]
>
> > @@ -1490,6 +1514,7 @@ static int pca953x_restore_context(struct pca953x=
_chip *chip)
> >                       regcache_cache_only(chip->regmap, true);
> >                       return ret;
> >               }
> > +             chip->suspended =3D false;
> >       }
> >
> >       /* Only once the IRQ thread can read the inputs */
>
> [Severity: Medium]
> Can clearing chip->suspended before enable_irq(chip->client->irq) leave a=
n
> active level-triggered line unhandled after resume?
>
> CPU0                              CPU1
> pca953x_restore_context()
>   lock(&chip->i2c_lock)
>   chip->suspended =3D false
>   unlock(&chip->i2c_lock)
>                                   pca953x_irq_bus_sync_unlock()
>                                     irq_wake_thread()
>                                   pca953x_irq_handler()
>                                     iter 1: scans and dispatches line
>                                     iter 2: pca953x_irq_scan()
>                                       irq_level_recheck =3D false
>                                     stop =3D handled && irqd_irq_disabled=
()
>                                       <-- true, enable_irq() not called y=
et
>   enable_irq(chip->client->irq)
>   pca953x_irq_level_recheck()     <-- sees false, skips wakeup
>                                     pca953x_irq_defer_levels()
>                                       irq_level_recheck =3D true
>                                     return  <-- active line left unhandle=
d
>
> Once chip->suspended is false, a concurrent pca953x_irq_bus_sync_unlock()
> can wake the IRQ thread while irqd_irq_disabled() is still true.  If the
> level line stays active into the second iteration, pca953x_irq_handler()
> can defer it after pca953x_restore_context() has already checked
> chip->irq_level_recheck and returned.

This looks a bit far-fetched, because it will need a consumer to call
enable_irq() before its provider resumes. I can skip the wake in
bus_sync_unlock while the expander's own IRQ is disabled, though -
that's reasonably easy, and also helps somewhat with the next one.

> [ ... ]
>
> > @@ -1511,6 +1536,7 @@ static void pca953x_save_context(struct pca953x_c=
hip *chip)
> >       /* Only now: disable_irq() waits for the IRQ thread, which takes =
it */
> >       guard(mutex)(&chip->i2c_lock);
> >       regcache_cache_only(chip->regmap, true);
> > +     chip->suspended =3D true;
> >  }
> >
> >  static int pca953x_suspend(struct device *dev)
>
> [Severity: Medium]
> Can pca953x_irq_bus_sync_unlock() wake the parent IRQ thread after
> disable_irq() returns and run nested handlers against a suspended expande=
r?
>
> CPU0                              CPU1
> pca953x_save_context()
>   disable_irq(chip->client->irq)
>                                   pca953x_irq_bus_sync_unlock()
>                                     pca953x_irq_level_recheck()
>                                       irq_wake_thread()
>                                   pca953x_irq_handler()
>                                     pca953x_irq_scan()
>                                       lock(&chip->i2c_lock)
>                                       suspended is false, scans inputs
>                                       unlock(&chip->i2c_lock)
>   lock(&chip->i2c_lock)
>   regcache_cache_only(..., true)
>   chip->suspended =3D true
>   unlock(&chip->i2c_lock)
> pca953x_suspend()
>   regulator_disable(...)
>                                     pca953x_irq_dispatch()
>                                       handle_nested_irq() <-- powered off
>
> irq_wake_thread() does not check irqd_irq_disabled(), so
> pca953x_irq_bus_sync_unlock() can wake the thread between disable_irq()
> and setting chip->suspended.  On the first iteration of
> pca953x_irq_handler(), handled is false so stop is false, letting
> handle_nested_irq() run after pca953x_suspend() enables cache-only mode
> and disables the regulator.

Same ordering violation as above. Sounds reasonably easy to fix
though, so why not.

> In addition, once chip->suspended and chip->irq_level_recheck are both
> true, pca953x_irq_scan() leaves irq_level_recheck set, so every later
> pca953x_irq_bus_sync_unlock() while suspended wakes the IRQ thread and
> runs irq_finalize_oneshot() on the parent IRQ controller.
>
> Setting chip->suspended before disable_irq() (or synchronizing the IRQ
> thread after setting it) and checking !chip->suspended under
> chip->i2c_lock before waking the thread would prevent both issues.

Ditto.

Best regards,
Alexey
