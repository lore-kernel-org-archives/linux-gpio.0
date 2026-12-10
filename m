Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881385;
	b=E9FfjVHkL7WeAXwLRd3NdsWVMvoodJOLOIx+wmmWVimn8cyFp8wrC0M+bzewr9rguejn
	 +5Hiz5TnfppNBsIyUclXgGX9BPZmDOpJQ6v9gVZKnpcG3MYSplZ6/1eje3NlIgz0M/cK+
	 5ggUduWTnnD6FCwgsNcpNn8HaOJ/c8lZFGPwwyT22Wigok1QecrBHkv476oypEwcKP/rM
	 5kd4BQspVUODtTzV7Xfd4IbsZFB2DjIQsExvuogG4UNCw1ZzyuEF7R9dEwrFm4dIVgVTq
	 pgU06FOwE7whdMb5LVgogEGqB+DWkpQi9UY6P4dK7Y043OslDdFgpi3C0xAg8Uw5t3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
	b=pUawplNIdudo68xDhOEwxv0F+5PYBMkfLRbrjL/KkUVI9quRITS0Mu6ECeVkuOUUnHX1
	 EMthM80CPyWjvd4LQ3eGiobBJr/krAAwDPXehYp14rC6BJulbXFBSPHFVXYKwDprT35gQ
	 ceW71FbdtOiQegMN/ICktce1sncgOSB8fWVPllC8CknCVb6y9fsYU7023To/CxaZjernh
	 4J7BRMiqXmo0oepd48rwuCHWQ546/WVyP/epvgYzvp8xTRVtF3uQELqYcFR4ls9Oj5XKl
	 NIwoHtPxE80O0GdezPePEFrUrCB2+snCqT5OhBgtzU0aFmpMJ5T/HuhNxQ6mxQ8xBDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Sb8Dg2ML;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2747B606A323
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2747B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Sb8Dg2ML
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d28f75d62so37399366b.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 21:43:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881383; cv=none;
        d=google.com; s=arc-20260327;
        b=MS+laTvTIWxaWV+vcTNSva4Kf7/14y264afKh2Zsl4lHPWq7/m8JaW6gDENAujn1mi
         YDtowvd/WtCUAXFcAVQj3OYPr7rwpI6ugF8TqVQJn4IHeOuO4Zzq+mpUKuSszixbpmnO
         wkBNgjAFzld4NRR1qJQFTcTX2FQqcdfBq3H5z6/18AvOITr3KT9XS6hkjgrKT047czcj
         k2fkRFl5ACkFoanGUGvsOfy1PchLEniCxXbTz0fEiUeoPYB5ArlLBGcZ2AKu4EzScSbC
         Nhn1edij0aLIINLPreSgGtXVhFe0wCCk7KGpcuhFhgXwffTJoDLS3Nc31fhi1cZv6AFF
         D6JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
        fh=U2uQRzx/7ckffVXbv39ByBCfmagk7Z6QMaKIx60wvbM=;
        b=VRHFTtKiHZnc+vUyXxofxyaDwFWhVyQ41qgJTWqXAgZN4A0vsSRniC2ZwqJZrTfodo
         /L0lk1o+ANeawex4ZDQ3MzIbDlwBKZvGBdEUgBhP7QXo3ThoLTw9gHD2NsAHGXM4ob7W
         7UPvME4TzBb3nEQ1Sv/B0830Bbej1OfyI15lnTXUWErHrb6V3nsTEdzSNejBFrNtaZGZ
         KL7DZDdIiuVAz3FGuYi/Q37Uk4x4gycQL4hOsIlKl90zbYnjpotCg2rEZxf/wdgnZCOD
         4wCW/QzLwhxFNoDp1GsW672o0IVElrQGXv1JQeftHpbb+cNTA/wSc6ILgSv1M3N09Y1W
         aI2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796881383; x=1797486183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
        b=Sb8Dg2MLyARQxdSJwUwAZCkGT1MRQkWYsK8gYpWonTfAbD9vtsiCahYFnfZ7Kny9tQ
         4qFPnWrhcXAYEh6kDMEgxvf6gdFBaeSxggRvMADjm/oKVffVbcNegMWlD3abyJf/3GnQ
         O5wmVaGBvZbNqx4H9pvVGB/AB6zlieGnMjr5wBhH7jkMRVSPvwInh/8vLA+YfXAjFHII
         2AWLoTn5uZSXvH+AikqFu2kVyRrHDKePBM56fG4Vo0HBhUzLy3Al4vX6NUCf8H1fyrms
         ujb1QUGywLDqN+U9utVHPvPSTFmt6SlA8Xjj8gNr28zTRZHkPOf9VWRN74qsp3MdmhfH
         vR1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881383; x=1797486183;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
        b=omWMisYoA4XWhygz9PRD41OjGwvOAaYamLUsW4MscmExUJZqhSg/cg94IU/c1CDaXn
         1alFgu8zRXBjY8yHfm2+qsHF5VfemIN66ge12i5Q10kw9uIdDmMuLCfxPj6utnQv0Tzb
         F+VOzHrZCcyXMtiGH47DtBc5dNlCabbSbnztD9/6i/sQfwLGU/NSMTY6u6d4EwIeDzoZ
         qU+rUR5IpgRn0aXRy9YPftRel1YlByCojAv5LgL9LIIJs4Umunst5eZegg5TZWKey96J
         aQcve0M8uVYEsiJK+pdRp/NI6NOkJAtPhKOhot9oFfRzpM0NWO+8uvY3lMFvjeSGQRSo
         Ku6w==
X-Forwarded-Encrypted: i=1; AL+hErGFZz1EYzOWLKhto3gr0a3rvx5GJ4ZmK8y0o7tGR5oM2GqqqQi3ZmjX67Jw1BdsHR2kjblFs4mOea/P@vger.kernel.org
X-Gm-Message-State: AB4q+uHwlbcOdS8reUXsQSg+tYPotPuwy5x2Z7VfqYm/p/vDXahC8H1l
	UF7A5wNfMTkk6j0qsPHMop8wkYsVbwLUW71GwuMH4qeKp0lWZBrihmUw3/ICcganQCMOos57IzV
	16dKPKQuJEhHiKmmKhwmD63hIS882hBQzX3LwSmqX1w==
X-Gm-Gg: AZFdTZen9xsA52np5oeqG08Ehm5RhOzL++61mlA/5YVog/1dYTelpxFtPGVGZTTubI+
	dBKq2SrSjUWqb4FCjbTuwi+2Z6ZGiZ7W0R4RMiYA/mPx+4tnD8w6ug83nZXte8jm/cnnTV6tMwy
	HaKBd/S1dd5G+Fqye1GQfjIgrJR1/ZYjuTFmV6DVZT3YATFGnl09oDTjyhiFh0hFSbQ1FfEyGW3
	IEllqFKIfO9c7+jaXI8//88doeVGfIlk1jwVlQ7RrJatRu5hxTNRhj2M/uWNs/XsHNxUgYB83mK
	qwRzbaKk6xjtoQSuNIPXrfO4DY+h7wEQOUVK0XgP1S9BrdY4faXZGy8/U76DydPki/5rWFTjL0o
	FNQZPTKFyVmvYjKCZbECaia+G0Mg6QnEdi3eXdBdX7h+YjHxySzhJg24f8QFgy8c9duQIIA==
X-Received: by 2002:a17:907:60cc:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c55965d256cmr370710366b.42.1796881383272; Wed, 09 Dec 2026
 21:43:03 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-2-cc0431b9484c@flipper.net> <axlxJDFl4PtrOx4g@ashevche-desk.local>
In-Reply-To: <axlxJDFl4PtrOx4g@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 09:42:54 +0400
X-Gm-Features: Aa3M54qIDuNQBQpuYpL2bOrR5x3ZKqMpZ8F0bDkISesKgWOvw3GZYgbYwKWt1JU
Message-ID: <CAKTNdwGaZNL0ykkM3uDx_xC_TO0CcWt9Mv3hBGN9cjxzw2w2Bw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] gpio: pca953x: Re-check level-triggered lines that
 stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

Thanks a lot for your review.

On Wed, Dec 9, 2026 at 7:18=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:09PM +0400, Alexey Charkov wrote:
> > The expanders only interrupt when an input changes from the value last
> > read, so they cannot express a level that is still active once its
> > handler has run, or once its consumer re-enables the interrupt. That is
> > the case whenever a new event comes in before the handler, or the
> > deferred work of a consumer that disables its interrupt meanwhile, has
> > cleared the last one. No input changes, the expander stays quiet, and t=
he
> > event sits unnoticed until an unrelated line on the same expander happe=
ns
> > to change.
> >
> > On a board with a FUSB302 behind a TCA6416 this loses the source's Acce=
pt
> > in most USB PD negotiations, so the sink keeps timing out and issuing h=
ard
> > resets for tens of seconds before it gets a contract. A FUSB302 driver
> > that handles its interrupt in the IRQ thread rather than in deferred wo=
rk
> > stops getting interrupts within seconds of a burst of USB PD messages
> > instead: its RX FIFO fills up and the chip stops acknowledging them.
> >
> > Read the inputs again once a level-triggered interrupt has been handled=
,
> > as a level-sensitive interrupt controller would raise it again while it
> > is active. Do that in the handler itself, as an expander nested behind
> > another one has no thread to run again. Leave out interrupts the consum=
er
> > keeps disabled, which would only spin, and stop once the expander's own
> > interrupt is disabled, as disable_irq() waits for the handler. A level
> > left active then raises no new interrupt, so re-check it on resume, and
> > abort the suspend if it is a wakeup source, as a level-sensitive wakeup
> > interrupt would.
> >
> > Have the interrupt thread do the same when a level-triggered interrupt =
is
> > enabled, so that nested handlers stay serialized and never run under th=
e
> > locks of whoever enabled it, except while the expander's own interrupt =
is
> > disabled and its registers are cache-only: resuming the expander does i=
t
> > then, which also covers the lines resume enables before it. Hook
> > .irq_enable rather than .irq_unmask, as the core disables interrupts
> > lazily without masking them, so re-enabling one does not unmask it. An
> > expander nested behind another one only re-checks after its handler, as
> > it has no thread to wake.
>
> Seems like AI generated novell, squeeze it to the point. All details bett=
er
> to depict in the respective documentation.

Yeah... v1 was much more compact, but it drew the ire of Sashiko the
Allmighty, and then the crowd of local mini-Sashikos kept kicking me
in the face until I gave in and made an offering in blood to each of
them both in the diff and the commit message, which grew it quite
noticeably. Oh what fun it is to write a kernel patch these days, hey!

I'm almost missing the good old days of 2.6.38 (but not the lack of
b4: b4 is awesome, as are lore and lei).

> ...
>
> > struct pca953x_chip {
>
> >       DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
> >       DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
> >       DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
>
> > +     bool irq_level_recheck;
>
> Why is located here? Can these two lines be swapped?

Fair point. I've been growing this struct incrementally over the
course of my local iterations, so it's just a historical vestige.

> > +     DECLARE_BITMAP(irq_level_active, MAX_LINE);
> >  #endif
> >       atomic_t wakeup_path;
>
> Also check what `pahole` tells about the layout.

Will do, thanks.

> ...
>
> > -     bitmap_zero(pending, MAX_LINE);
> > +     /*
> > +      * The chip only interrupts on input changes: rescan while handle=
d
> > +      * levels stay active and enabled. Stop once the expander's own I=
RQ is
> > +      * disabled, as disable_irq() waits for this handler.
> > +      */
> > +     do {
> > +             bitmap_zero(active, MAX_LINE);
> > +             bitmap_zero(pending, MAX_LINE);
> >
> > -     scoped_guard(mutex, &chip->i2c_lock)
> > -             ret =3D pca953x_irq_pending(chip, pending);
> > -     if (ret) {
> > -             ret =3D 0;
> > +             scoped_guard(mutex, &chip->i2c_lock)
> > +                     ret =3D pca953x_irq_pending(chip, pending);
> > +             if (!ret)
> > +                     break;
> >
> >               for_each_set_bit(level, pending, gc->ngpio) {
> >                       int nested_irq =3D irq_find_mapping(gc->irq.domai=
n, level);
> > @@ -1054,11 +1101,23 @@ static irqreturn_t pca953x_irq_handler(int irq,=
 void *devid)
> >                       }
> >
> >                       handle_nested_irq(nested_irq);
> > -                     ret =3D 1;
> > +                     handled =3D true;
> > +
> > +                     if ((test_bit(level, chip->irq_trig_level_low) ||
> > +                          test_bit(level, chip->irq_trig_level_high)) =
&&
> > +                         !irqd_irq_disabled(irq_get_irq_data(nested_ir=
q)))
> > +                             __set_bit(level, active);
> >               }
> > +     } while (!bitmap_empty(active, gc->ngpio) &&
> > +              !irqd_irq_disabled(irq_get_irq_data(irq)));
> > +
> > +     /* Stopped for suspend: re-check on resume, or wake up for them *=
/
> > +     if (!bitmap_empty(active, gc->ngpio)) {
> > +             bitmap_copy(chip->irq_level_active, active, gc->ngpio);
> > +             chip->irq_level_recheck =3D true;
> >       }
> >
> > -     return IRQ_RETVAL(ret);
> > +     return IRQ_RETVAL(handled);
> >  }
> >
> >  static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
> > @@ -1402,6 +1461,16 @@ static int pca953x_restore_context(struct pca953=
x_chip *chip)
> >       if (ret && chip->client->irq > 0)
> >               disable_irq(chip->client->irq);
> >
> > +#ifdef CONFIG_GPIO_PCA953X_IRQ
> > +     bitmap_zero(chip->irq_level_active, MAX_LINE);
> > +
> > +     /* Lines enabled or left active over suspend; set by the irqchip =
only */
> > +     if (!ret && chip->irq_level_recheck) {
> > +             scoped_guard(mutex, &chip->irq_lock)
> > +                     pca953x_irq_level_recheck(chip);
> > +     }
> > +#endif
> > +
> >       return ret;
> >  }
>
> Seems like some refactoring is needed to make this change clearer.

Well, it's just "keep rechecking while any of the level-triggered
lines stay active after their handlers, and also recheck on resume as
something might be asserted already". I'll see if this can be
expressed in a more straightforward way.

Best regards,
Alexey
