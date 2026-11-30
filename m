Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035221;
	b=HDMC8XhP7YMIvm+yzXgYXrBx+JQ3Z0q/kGIJeAnRI2gp4bUGMJFNIMaZAGWhIh3Wji6Y
	 GxWwxNNoAqnz+6Te58ZG1tn4bnPqpPJ/xlS68PV12db7hOMBy2k/zFCQpcpF5JzpEo+eb
	 APY2shrdb4heYOegH+Y3w9Kn5XEArCzXn/TxT0VRTQ7RGHLUhD2saRLZpdi+dikP0ylhU
	 cmDjCI5AuqWrrrmAHjIizDyxnt79WUVi6qug9QYBmDHT+uRZALmXuJlgQ5khk4kC1erqd
	 ShONG6eng9lgoiGVl/Iwm+VdS3oK7/7rtUsObAtvNu6gKuXuwPFY8zJW+Erj1ScvmpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
	b=P1r372K7FJzOFiD4o+skiQnGA3919pNWv29SKj3iqoXM3rzhxXkSGMJQ2UVpKW6woofk
	 n5lHFPh4oiUaiWu2lK5GQbeUF9HVZkAxZ5QP5mZJQPKRBlquBnHlqLKvE7Av/TnXFE6jC
	 dhIBTqHtjbut7oKLNEci/WklUAdCf52VIvEL2Thyu5TQ/8piwQzPQyEWkWWzZRCQwBZ2h
	 BK8ZvMMovHtlr/xSNqxUAdy9iZQkjMpnwwQS5IadyNjR4q5n4CAEkbEqdoQZm7COIHkd8
	 oL1q7MB4rovlOq7BcAnKWQ/8yf39+mim5HlAGaW7jyxgPG9d+QLq/MfVPFgpVOCRIKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OdpwWVMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12DB606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12DB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OdpwWVMo
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1690423566b.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 02:40:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035219; cv=none;
        d=google.com; s=arc-20260327;
        b=jeA6C4+w9DQHW0ih62IB+UwJSpUWRD2PReZE45wbLg0I9hFQFWZvDdA8IzIHLX09tu
         FmgMAs56xsda+PJod3JQ7KuNZL5TcNTz1K7YRuZN0tOWt6aQyzFeRVxRu51G3kb6sjvp
         Rr7ld1snPykEKcEhZgkBerTjnw5qOcVGICb7Oew8vue0mJNnOs0vQPYx9njZQCVB6OXr
         BRq/vHTAjC9lKayXEs1yE6rVMf0UMqQqh2gbFgpUEaOobKB5d6HC2aQ6ioqLarri9zQZ
         hl/fTeN+cQ5i7KIEB6zbq6oKbk9JiI87f+2Q1i2+rq//Q14UUJ/9fQi/7E07fc2gPLWe
         YFhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=NEYVa5uJG7GSyTK8wBBOilgRZasTSnRRxuCHUujIpiZZ83VKGzL92k9TznCI4MbnAy
         rE8g2jp7OPK25dPVDvHKiZ2UcUN8lgH/XU+HeXpz1xyYCaUhncUJkRgPybSIvywayn0W
         9SwxGxZmiSItB++P3dLvxeJnbgCgE5VThdDuv22laqoFguzQzvwuMYfRWk1mQop7n+eq
         ey9M1VlEgY592XTtaRZM8KHY/i6YAG2f58jKHpxfok4pQiCA7e+5hYmidrCRZBF7NDxO
         J4SXuzVp28kYZyGD7aCqnE570BdxL2bywm4HE8ldYUTWvEL8C5HPvYQabnlnRSm4DtNt
         meIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796035219; x=1796640019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
        b=OdpwWVMoEuZztOBbzu4s799SJinlNcLpmR5Adv6bW10o/1i6EtgNQ3MKgOFrpjFRPp
         K9qa2afvE26W5TiUexLNzaS224jRQaHqEqfRT0eRCkbOdCI1PuRLHXmz+g7WNGjrlTKN
         lN7vkzLYA9pn00vsP/hBZJzJ+FNvpQF8ajStCcQUycC9FalPK5UarFxlXZvybf3WIO7j
         BqFxR6Dk93Y7NFpRWSgtjllCku63xL6FZXdAUr1pFKblOeZjEavWBWDuD4yBjt4cSp/v
         6edcsPHE8YEOMvPBK7f51K1O1wNbpQ85LIxut/LRhW0x1TrOn2ONlCe8YzVHhjc9N4Fr
         6pWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035219; x=1796640019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
        b=sxSpX9LaulKhAZjYpLn/fJgUymqOOr1f0jiv1C//P1/9fxPZQy4BG/+33xKUD5IEAK
         6VMNtuOqTcDDcuLUp0Zp0ZvzX/HfiO1QTeWJJ3ZCtVWVTrihEM843gdzKkCiFhmFtwOz
         rsZm2kGmV2TB/oeQ9EusCEEruGN8XKGxNzkePfB3nVdIO37hZe/qXYWUHr9LNQgb5q9d
         ygS9Q+MYRxVVEqies0SEcVjBNV3geeKjuqth3YnnfN+Q+cBWh6o8T0l4qH9jte38Y7+C
         A3OlTEqEJnmsFviMXxTWRSJhaLX5st3jzFRw0XPx5nac3/4UwGpxhRl9DQrw9Lr8uZZc
         Q85g==
X-Gm-Message-State: APuU4Z8LR1zmuxVHxP37JFR/0rvDCpVZW43wrNCgaPIKPXlDEGKBwkEE
	AhB15Iqxhx1KZP4ufGDqx1vIGIN8pkN4BjNMvYdbCqJ+18bT/eSkan4gFYuMRRJN0lhHuY6lmAl
	jaeM8p8E47eODP43lVW4nWuW5wnnkwEoszrrw7JKCkA==
X-Gm-Gg: AZFdTZdygxwVKYVs86O97ijJoAe8VhTZ9u+8SRk5Hc9NlZZp5aS/ljyQTt1VxlxW4er
	ogRkXP3V/TUuPx8CRig7yIV+lSBUYIkCH/+cOCMZlOZObunYlsRzVkz99/Opci4eeicoc/HIJgE
	Ee8h7xpa/dGMXWbl1hjTMpDGI3fez2VksMvJuhYxtrHzyBTmh2r15atd+N5TlowVYUFQkofjKNL
	TZVhJtfc2HabOZz5yldhc9n3VItcCWG6jKz5v4PWjbf09I6AJVbstYG8y6O9/hrI4iYf4ZLoFlr
	0yW+Wof6FIRcB1d+9kblkVKw0r3bNRKCgKq9g+JEV+HMbT8g2XKI10nRjzNZWvUIf2Rl4iI6h/m
	6HkbHtA6Roi21q71PqliOKg+RHx+F8JGlG5sWJ9sWm2lI6R0617FA/jbUWdBLxCpXg3P0gQ==
X-Received: by 2002:a17:906:b758:b0:c2d:bd87:7fa7 with SMTP id
 a640c23a62f3a-c513ab0c35fmr1803842166b.24.1796035219027; Mon, 30 Nov 2026
 02:40:19 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-pca953x-level-reenable-v1-1-a989d2505da4@flipper.net> <sashiko-outbox-240860@kernel.org>
In-Reply-To: <sashiko-outbox-240860@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 30 Nov 2026 14:40:10 +0400
X-Gm-Features: Aa3M54pxvkyvRbfoSjyA1vOLKcWBgZhHsKCocfRtJD5SrJrdWcuMrgthVfe98qI
Message-ID: <CAKTNdwEnh17gsrj=wLX87iKTbdj1FRjY0XPDpX8jQNHYQB1pQw@mail.gmail.com>
Subject: Re: [PATCH] gpio: pca953x: Re-check level-triggered lines that stay active
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:29=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] gpio: pca953x: deadlock with disable_irq() on irq_wake_thread()
> - [Medium] gpio: pca953x: spurious recheck in pca953x_irq_set_type()
>   when disabled
> --
>
> commit 8dd2b0c1488595f3c519717f339414a171ce7d99
> Author: Alexey Charkov <alchark@flipper.net>
>
> gpio: pca953x: Re-check level-triggered lines that stay active
>
> This commit wakes the expander's IRQ thread to re-scan input registers
> after handling a level-triggered interrupt, enabling one, or switching an
> enabled interrupt to level triggering.
>
> > diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> > index 270cea8b4b492..e8ff948f392ca 100644
> > --- a/drivers/gpio/gpio-pca953x.c
> > +++ b/drivers/gpio/gpio-pca953x.c
> [ ... ]
> > @@ -899,6 +913,15 @@ static void pca953x_irq_bus_sync_unlock(struct irq=
_data *d)
> >               pca953x_gpio_direction_input_unlocked(&chip->gpio_chip, l=
evel);
> >
> >  out:
> > +     /*
> > +      * The chip only interrupts on input changes, so a level-triggere=
d line
> > +      * that is already active when enabled would go unnoticed.
> > +      */
> > +     if (chip->irq_level_recheck) {
> > +             chip->irq_level_recheck =3D false;
> > +             irq_wake_thread(chip->client->irq, chip);
> > +     }
> > +
> >       mutex_unlock(&chip->irq_lock);
> >  }
> >
> > @@ -919,6 +942,9 @@ static int pca953x_irq_set_type(struct irq_data *d,=
 unsigned int type)
> >       assign_bit(hwirq, chip->irq_trig_level_low, type & IRQ_TYPE_LEVEL=
_LOW);
> >       assign_bit(hwirq, chip->irq_trig_level_high, type & IRQ_TYPE_LEVE=
L_HIGH);
> >
> > +     if ((type & IRQ_TYPE_LEVEL_MASK) && test_bit(hwirq, chip->irq_mas=
k))
> > +             chip->irq_level_recheck =3D true;
> > +
> >       return 0;
> >  }
>
> [Severity: Medium]
> Does checking test_bit(hwirq, chip->irq_mask) here wake the IRQ thread
> even when the interrupt is disabled?
>
> Because pca953x_irq_chip does not implement .irq_disable, disable_irq()
> disables the line lazily without calling pca953x_irq_mask(), leaving
> hwirq set in chip->irq_mask.  Calling irq_set_irq_type() on a lazily
> disabled line therefore sets chip->irq_level_recheck and triggers an I2C
> input scan (clearing the hardware interrupt condition on the expander and
> updating chip->irq_stat) while the consumer still has the interrupt
> disabled.  Should this check !irqd_irq_disabled(d) instead?

Valid, albeit minor IMO. Just another I2C transaction. I can switch to
!irqd_irq_disabled(d) in v2, though.

> [ ... ]
>
> > @@ -1055,9 +1083,25 @@ static irqreturn_t pca953x_irq_handler(int irq, =
void *devid)
> >
> >                       handle_nested_irq(nested_irq);
> >                       ret =3D 1;
> > +
> > +                     /*
> > +                      * The chip interrupts again only once an input c=
hanges,
> > +                      * so a level still active after its handler, as =
when a
> > +                      * new event came in while the handler cleared th=
e last
> > +                      * one, would go unnoticed: read the inputs again=
. Not
> > +                      * while the consumer keeps the interrupt disable=
d, which
> > +                      * would only spin, as enabling it re-checks anyw=
ay.
> > +                      */
> > +                     if ((test_bit(level, chip->irq_trig_level_low) ||
> > +                          test_bit(level, chip->irq_trig_level_high)) =
&&
> > +                         !irqd_irq_disabled(irq_get_irq_data(nested_ir=
q)))
> > +                             recheck =3D true;
> >               }
> >       }
> >
> > +     if (recheck)
> > +             irq_wake_thread(chip->client->irq, chip);
> > +
> >       return IRQ_RETVAL(ret);
> >  }
>
> [Severity: High]
> Can calling irq_wake_thread(chip->client->irq, chip) deadlock with
> pca953x_save_context() during suspend?
>
> pca953x_save_context() holds chip->i2c_lock while calling
> disable_irq(chip->client->irq):
>
> drivers/gpio/gpio-pca953x.c:pca953x_save_context() {
>         guard(mutex)(&chip->i2c_lock);
>
>         /* Disable IRQ to prevent early triggering while regmap "cache on=
ly" is on */
>         if (chip->client->irq > 0)
>                 disable_irq(chip->client->irq);
>         regcache_cache_only(chip->regmap, true);
> }
>
> Neither irq_wake_thread() nor __irq_wake_thread() checks whether
> chip->client->irq has IRQD_IRQ_DISABLED set, so waking the parent IRQ
> thread increments desc->threads_active and schedules another run of
> pca953x_irq_handler():
>
> CPU0                              CPU1 (irq/client->irq)
> pca953x_irq_handler()
>   pca953x_irq_pending()
>     lock(&chip->i2c_lock)
>     unlock(&chip->i2c_lock)
>                                   pca953x_save_context()
>                                     lock(&chip->i2c_lock)
>                                     disable_irq(chip->client->irq)
>                                       __disable_irq_nosync()
>                                       synchronize_irq()
>                                         /* waits for threads_active =3D=
=3D 0 */
>   handle_nested_irq(nested_irq)
>   irq_wake_thread(client->irq, chip)
>     /* sets IRQTF_RUNTHREAD,
>        increments threads_active */
> pca953x_irq_handler()
>   pca953x_irq_pending()
>     lock(&chip->i2c_lock)         <-- deadlock
>
> In addition, pca953x_irq_bus_sync_unlock() can call
> irq_wake_thread(chip->client->irq, chip) after pca953x_save_context() has
> disabled chip->client->irq and placed regmap into cache-only mode.

Valid, I'll fix in v2.

Best regards,
Alexey
