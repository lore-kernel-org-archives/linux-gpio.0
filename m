Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005991;
	b=lQJc5of3wgp8GaUzkaokPruCzMsUohT+yTJQe+vAv9zlnY9ZrvHr+42ZKx0Wy11qoxwy
	 +64IjVy8tCynk25frHxEEqrNM60e96CLLH4TgqOUnw2BaYJry4w5thzGaTvQ8raia1qPb
	 rfZh5KeFTPwYQIy+AkkiiKNWizZV+zxQKqFVDeZ16z5JFMNQ4TcDwjAGPkT+YvY5o84I3
	 ied86TB2JwDU5INkFzTG5f/bhOIZX2WdQ7CYEmoZ5zENnHO3lDZavNFVIpw7ZDHGIRrX4
	 X2IH1lXpjbWIfxEjEzYK8GMyYfy/eOwUiQMoNRJxZZiiIXcgYy71gF7b7n7vEkh3ziw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
	b=E/TMov+qof2/W53i843S1HI4BVWTXg9CrgYn+K49w2/kT8hcWicPK7XOR33JhwQabwKG
	 bG1IuMNZOzyb2ozfgMVLsLCiu8YdOpTTGK1efwuQ8N36kp582ZLGzUHbFXAZw/R2+HTqb
	 jRN14gclhN6uvK6h2wxauhiR3Gv9wAXdeRpkdWgnp6MZexdleRLcJoM5dn1VO9oCFUIHC
	 Zt7MwEx/XXLnno5yGt98SuVQR1Ngs/HJG5PWIHLx9/qXyAjBxGH72vESLg/dgEzjjcj6t
	 xlgJ7Khjaeq+5yIBooyLD8+/l1dWqRcBAARN2+tFzHhLHiGvurmsonfxy4gg1nxG1Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7NV7TvmA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D75606A334
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 16:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D75606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7NV7TvmA
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1423537a12.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:19:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005989; cv=none;
        d=google.com; s=arc-20260327;
        b=nYwv6qlbrsQ9GI/1qiRKFVpH27f5AQtIGGFAJ5QoYjzILvFsvhdP9cMCXm1FYTJrI1
         78d+9ZUlrsUpAKtpcj+/BF8v9JKdHHurVTX8JGzXYQqJ2sOBYfMjif5y/vEcXS7nasXb
         DLNjEpIJRXfrMQkQ+oRcIuJItUTOLVkoVovxYCXxSPFT9FdNrgggNeP9XInAQSzqpxs+
         +Qo0L94q0VfKcfNFyxZIDhMBSWxFB4eGrXRmD3QOeD7GyIq/wRhFoWYGdY1CDBgbsAjH
         3L2gSIjZCIGiAqgKmNcO8suCsr5n97OOuW31z0oSF3u4p6j3KUMFEbizIIoI+HyM4m77
         Ak6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        fh=qoN07x19jdm5mgiW66Po8JcjpWIyyupS8O9nN57D4IY=;
        b=oBqIOiftSKYRBvNqep6yKsSHydndtZ1zDsR4Uy+3twQP3uOVnBIy468zAERv6MLYUW
         Snl4imEwYU/XM1EZWQHFouWdpiijDOrJDiAEt19HmOOA7ipeXQvXXVRf1BNRn3VFYS9+
         AHFd4sjcDyOkmh/luVaT0BpIe/bM3RgplFC+ZRgX2VyZAWqXbuthqhogKohCc/kJWtsa
         tM1zy98lY6XQivfWe0SgweExS4l9INVndGpMzM4Y/QlwHbm3Q6okS8e0sklkfdlzJCH7
         wgsII7k3LDjjlgmerchnkME7gE7CKoDKAbFXbbZwJAFcwYkD4TsNFQ92jv/sx2k5V0e8
         TPeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797005989; x=1797610789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        b=7NV7TvmAjyn2PsfKZnMGSE7f+XCDwrWqM+i0OLxF0wkBmRs1Y9QX5D50UXBiqgXYfR
         d6S7kP9gnol/CG+HYG1sX2gRTNo0pr8klmCPO07M0Ew3R/FgZE4dw7pEorgWXM8WPMXT
         BHhlxeJLn9u7pORv65s4xD0Aon0ceBqyCGJePiFHyr3e0/FBwCD/W8twFWgXPAXHMi9Q
         4FANbV0Si4f/yd6n3mXrOrFSnKx8KAj14NMPbtrNtXn6DqeB6jWe7pphDnJm3NhwNIn+
         /j1L/qz2N/kjKI6VnkIBJ9MMwWZVteOZGuSs7QTuxTzulaIzlV0cr2gBRKhweUCHL9RA
         wHzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005989; x=1797610789;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        b=M90jjwKxn5a4s2c7c5bZdHa4G0as1JLVx5iloz/97sDzhHTv8ppgsPIHeeGm1l1Vzp
         yb9a5ZST/5/wD8PY6nXXfo9/8XmqF5bcoy2O92PQ2oWdrL/KFfE1AR6HI2Eb06ULsKMy
         3CNw570UVeW4xR9SEqhNzeiSj912G7dDdF85m2QXIaqQ9+2127/bK0hQOXQEeWEcOPCM
         sxdcHrGoQKYYGGApaTM3qYY35blElGyIN53ROCI6KQj6+i+BV7qLXurObMd/VsstsCV3
         ubB+S+gA0/L8hd2asF7zyokpMld1q1LBvT1sHckKTN+l+YxaWEfsl6gNMm5lb+sXOfrn
         NaIQ==
X-Forwarded-Encrypted: i=1; AL+hErExZjLPH/1sZftLfhn0bdCoDohBrPrQhEUb8C7qcGy7dSBgzDNm1MTss86w2AUghiByvcsUmJKBfT4k@vger.kernel.org
X-Gm-Message-State: AB4q+uEUWNDn4XYhb4nV8IE8ckF3QpEPrYSfh0keJ8eEUnjQPLdvgCuy
	JTGVsTlEoS3X2wy1Y1INXI9JRMnJOPJWFzVhVBkU0hnLCmHfbysjCchjmPlfy+rXfHO+6eWXIWX
	+rSS7H6gIKMYgdpklQO8c7AjUpoQYy6D9wJdXZzzgLA==
X-Gm-Gg: AZFdTZffnB2N/PCi0EzsxTIUhVIfFOBv17fwaNDDk+jOd0nMc1qBY1EilcfM4t+qsD1
	N46gdzEkQUr6St8tM3ZjgRKThJB11kBWWJB3xLsAcBDxAP8dyDhplDmyo+zvw/v+TmMnadCgGl7
	pMKh94X7iC1AExjJl3JFScRK+RD7xYCnZ0NksZXal7GFKX3iiJCuv+CxioBSIOChVIdaKBIirlY
	12FG8biAVDw50rXihziDe9VNZ9IQuqFGDh8MGsqC5oHp/xokLK5iq9uceK09m+Pw7l6jr8eHSID
	sgnHkk+D+rKIZM/2Nt1FXf/9MkkIpjZW/qO0t6zw/tJVIKQUp/2C7OvjPlrDLXVFACr+yes2X4v
	nQ3XYuIZ+hEwnWraP/bAfq2z1hAzVAEBiu63FNchbWxTWnGCsHq0lq099qi9B9VHTSE0Nmhpo+P
	RVFjMnJv4Mh0tTzYA=
X-Received: by 2002:a17:907:da5:b0:c2e:4397:7c82 with SMTP id
 a640c23a62f3a-c55d7b2995fmr155409166b.6.1797005989151; Fri, 11 Dec 2026
 08:19:49 -0800 (PST)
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
 <20261211-pca953x-level-reenable-v3-1-5faa8dccbddb@flipper.net> <axwReOHVfbXb35LH@ashevche-desk.local>
In-Reply-To: <axwReOHVfbXb35LH@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 20:19:37 +0400
X-Gm-Features: Aa3M54p2DdJr9ujpq37yvZFVTm12hytuJk10Em7Ok5C8KmljxakML1GNJuvho_0
Message-ID: <CAKTNdwGjdknqfip4ohvqSVuh0L0Xt9qLCm+9zWok4mAXuLpW8Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:06=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Fri, Dec 11, 2026 at 12:39:32PM +0400, Alexey Charkov wrote:
> > pca953x_save_context(), and pca953x_restore_context() when the register
> > sync fails, call disable_irq() with i2c_lock held. disable_irq() waits =
for
> > the interrupt thread, which takes i2c_lock to read the inputs, so an
> > interrupt that comes in between the two deadlocks suspend, or a resume
> > that fails to sync the registers.
> >
> > Disable the interrupt before taking i2c_lock on suspend instead, and
> > enable it on resume only once the registers are synced, so that a faile=
d
> > sync leaves it disabled rather than disabling it again. It still stays
> > off for as long as the regmap is cache-only, and a still-asserted
> > interrupt cannot keep the thread spinning on unreadable inputs before a
> > failed resume disables it.
>
> ...
>
> > -     guard(mutex)(&chip->i2c_lock);
> > +     scoped_guard(mutex, &chip->i2c_lock) {
> > +             regcache_cache_only(chip->regmap, false);
> > +             regcache_mark_dirty(chip->regmap);
> > +             ret =3D pca953x_regcache_sync(chip);
> > +             if (!ret)
> > +                     ret =3D regcache_sync(chip->regmap);
> > +             if (ret) {
> > +                     regcache_cache_only(chip->regmap, true);
> > +                     return ret;
> > +             }
>
> So, this can be written in more traditional pattern

Indeed, this reads cleaner, thanks for the suggestion.

>                 ret =3D pca953x_regcache_sync(chip);
>                 if (ret) {
>                         regcache_cache_only(chip->regmap, true);
>
> First question: do we still need this since we don't call disable_irq()? =
Is it
> just to restore from previously marked dirty cache?

If context restoration failed, it means effectively the driver hasn't
taken over the registers yet, so GPIO accesses should still be in the
cache until the next resume succeeds and syncs them in the correct
order. It's not directly related to the IRQ itself, from what I can
tell - so yes, I believe we still need it.

>                         return ret;
>                 }
>                 ret =3D regcache_sync(chip->regmap);
>                 if (ret) {
>                         regcache_cache_only(chip->regmap, true);
>                         return ret;
>                 }
>
> And second, with this, better to split the whole body to a helper and cal=
l it
> here as
>
>         scoped_guard(mutex, &chip->i2c_lock) {
>                 // find the better name
>                 ret =3D pca953x_restore_regcache(chip);
>                 if (ret)
>                         return ret;
>         }

Will do, thanks.

> > +     }
>
> ...
>
> >  static void pca953x_save_context(struct pca953x_chip *chip)
> >  {
> > -     guard(mutex)(&chip->i2c_lock);
> > -
> >       /* Disable IRQ to prevent early triggering while regmap "cache on=
ly" is on */
> >       if (chip->client->irq > 0)
> >               disable_irq(chip->client->irq);
> > +
> > +     /* Only now: disable_irq() waits for the IRQ thread, which takes =
it */
>
> s/Only now/Lock now/

Ack

> > +     guard(mutex)(&chip->i2c_lock);
>
> + blank line here.

Ack

Thank you for your review!

Best regards,
Alexey
