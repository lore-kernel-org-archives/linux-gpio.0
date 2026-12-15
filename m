Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325047;
	b=zbvc8CQg3OBZM75kUas4WHhEg7/GmeTvl1L+NyDCmJxFgh+87h+0eb8h0nTV3EEKLqZR
	 T5vvIPACzwLJTao0yI2WNJDKDzGZGO9upRmDsqHnwrErEQsM/0Pmq1e5SO3b0FcMBYZqn
	 fAxqCc9JGctcsOhDBQ+Z0480oiZQnzjPGgeMXckjuBIP04+BisdPYgBjy7pHD/2tiuzBA
	 R+1NTUb+68/oqwjGxbZXTC+3Hkv2KcE5hc0ek8sIpSTjeJ4BiscFGygAuVVt+h2ivsVUN
	 Otuqv1/3p1WRJTtcHoJxIdAfiFPPza/4M9ViGKmbo4jPK/Arp9mc8Nlj9Vd5WFzQhtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
	b=fdoT1Byx2JAl/0Q7Emu/2c6TxvZfT9CdlJy9+Z9dR++CYkZm+A/ZG65hf1Yv2gtXMe2Y
	 2LYwSPOg05SYRekdiPtzM9VPGWbGI+U2819EvFfXL0NNMBv99ud642c5YTYe9LnO3h6eI
	 OEA7jDD4GijjLoLsyUj6Dk+Bf3588CyLYCqP/K06XIOHVnocHIlmOg7wolfmFVOMsghy0
	 ddN3VYts3RdczjBHSRNonD2MDa4RWAhxsCL6MSNtkOgH+jaEQD8wxDVmSs/nk0O/BocIv
	 kbbathIJS/e7I1WEWAIf1FMZ6nHH5WbZ+z1Du+/oNZdnHLie82arxVIWiYvI12GN36Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OkYAkWrh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017F9606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 08:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OkYAkWrh
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5588e01920so155820866b.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 00:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797325040; cv=none;
        d=google.com; s=arc-20260327;
        b=oX68XENJHWcNT3wqYCB5VcSXVpsMsJE+Xeh12G27p0YXABre9txPY6q77t6NSOWnuC
         wYM6HGBNf+Fzl5ZXEYUu1HdUcPmcCyjUy1mtQbjRRpaWjHhi6Ncq6Y/fQzfEBc80auxp
         tGsSv1tjxZWAobHLLMHw/WLWxrJbilEhiMz+2QwH91GYRxM9ccaRxHL/Htfb/u3C/Lq1
         6cvAkLM8maCB1fYpGGwZ00S6tcQX1Y7kYRTohvvd6/ZzFuq0CWa+efJKqK9xHLoZzF57
         rvgoc8CRPk2xhEr5D2btpZ5krWbvTs7xp5oN4irvVhtvW5Y49D0bsjPOjeNzDlkHBqwp
         gTTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        fh=MfH4Nll/iMcRU5m+2fV4vuPQRG8exKcEwJcPxn/R2rY=;
        b=CoSAbkm9Ktw8d+U7Crrc7cyrXicg8gAbyOM8oWpQr2mo4cCBVNxjl1WYKi1yHHCnBo
         +7+4ybyAtsUmnNJ7X4U+e6vydxpMKGs+yFVuBp8mNB8gHKyEVqlwv1bzTwCyNu+o/Ty0
         DrHXfzOVCZTqsBRdxj5KWZ1ADUhZkv8p4Yg/FTOTIyF/uqzCqgu5wt2LMkItX7FnrqtB
         xm03rMmzHy60d/1HPbL/AjmOVawA1EBAaTvEbLGlh50FXAQpoEusqE05sZPiYnsusXTc
         BAjekqPEa51cuTuQesguXEUZDQV27bLrHf0v1X4kLBqTWI6WPodLSuOm86oV1MkidULn
         +jUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797325040; x=1797929840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        b=OkYAkWrhWfgI3E0WnpkMojN6uFIeulfKi9CvZdLJLCfeP6b/l8VMehgbXFVaU5eDG2
         DLU0uq5Mu/ixiPo0jVrLPMgfnQ4QYXz506+1VR3X7PyR3sqRe0r+bu0PB6fwR2HhE8UJ
         fA3CWYjoDM9C3Do7W9gMvmRoMwFOImUOStARlVxo4/qOwYwyHhCC8EWWu0UbGY4NhAo4
         8y2UepcRRXF523D397kclKFu9O/bR8mTcSbTAXGw+ZfAWqlR2t1B/jYz1NiBGrK3/zk+
         n4FGd25NoTkz597AIjoGJun6CMyWQ5RA/BEeNl2IZyg6T8WRbDsthr4dd9f2Yr/e2vfw
         N7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325040; x=1797929840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        b=qzqCvfxk+OX45JGxJMgFOCOPoptGmDNmzU2PzbP3EWebWl5G4LZSBmhKu2E4OlOWKw
         3L3wU/Vh3Rh6vRaQ+YofZUD5CqR5s4uoEs78XdICTrBmmhdmViUXhhIRxste8Aa1x+dF
         ub/dBPfwiaF5/SDfmebaaCU2GJgf6r1hp2I+yQGsXHdjm+5RU45zSCD9Ab3wtmkry1i3
         7CCZspkA5B/3IlDsEUFWxI+0s+TOB403+s4LObZa6ufN/FkwsSSR7eXiId3/ATzADrtv
         g72TzfMbrM90aUA3uK4Qlqppqz0ptbg3jHEYBK9+hZJWlPH4wBbvRVoetY5XZeT0Dwk5
         g6uA==
X-Forwarded-Encrypted: i=1; AL+hErGrWy2xfsng0ubYEWaaUi0aTTFQ2QJF3MA1J6PxAXIvffP24bJeiJ12PE3fH76XAFo+m0Rmp4BpCG0X@vger.kernel.org
X-Gm-Message-State: APuU4Z8bfpDpInN9L/ORBMjkqNFnGJw0CkyvzpwVbpzWpjJyPcnwPaCw
	3LZyoJxOYEEZsNp8cmaFvvIGFKd9wJdQ1cfYaw84O+IPEHRhmqSpptDt0v7cyRLk6tGHT8ykVR4
	YbYR+KZz4hGyT/swbxVhdk+h4KQP6dSub8bNqrVpvsA==
X-Gm-Gg: AZFdTZdybNETDKPDr2bdP3bUXvd7OWy/xUMT0WkbDjV5KJ3AMkU+FyEkeVya4bXIMcn
	w9gv+jQxcT2i0hYk01GbEERbJuFlKg2X/eJNn6QGzbJ6pF7zYX0fqhiM5AlG3BsE4gY/fcWNq9y
	g13tSXUEPX9/hxMQ70WEYDHmzdALZwCF98F1DjMJNPsvcXwV+AAzlK/DT8mZIEOGe8LubhIOjM8
	zaBt5W5r66pZT3cwEHwlcc3VXspn/Ovg3gqp54vO6fkeU1SlL7opxvj3+wv4EmuTmmElbGZv6D2
	0GddEzITbje79wK1OnxWXsBQgDh5FUWl5MbdV7RwuvudjBPGyfNueIOSglAyJRaTAojYD7bOggy
	9wFVt7Du++FIqA6WqDmwp/VUnWki1chzo+WhZmSVCe3fjVdIkfjxc6SZie6miA0q23jVQR3sGK8
	pX81ovZ1NLI7g46DM=
X-Received: by 2002:a17:907:1303:b0:c56:2d8b:e701 with SMTP id
 a640c23a62f3a-c564b36c697mr80814566b.9.1797325040348; Tue, 15 Dec 2026
 00:57:20 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net> <ayBEa72RIKTqoOkb@ashevche-desk.local>
In-Reply-To: <ayBEa72RIKTqoOkb@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 12:57:11 +0400
X-Gm-Features: Aa3M54pSRsm7zzKQmen97xQj9L1hMr-PqSs_2VKBof7YyLs5fxRBQgn51xAtilg
Message-ID: <CAKTNdwFtBM5h9kO0SR4qmAeeS1g9_+VWAuMsrKT6vAPOt5tEWQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/5] gpio: pca953x: Re-check level-triggered lines
 after their handlers
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:33=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Dec 14, 2026 at 07:09:31PM +0400, Alexey Charkov wrote:
> > The expanders only interrupt when an input changes, so a level-triggere=
d
> > line still active after its handler raises no new interrupt, and sits
> > unnoticed until another input changes. A FUSB302 behind a TCA6416 that
> > handles its interrupt in the IRQ thread stops getting interrupts within
> > seconds of a burst of USB PD messages.
> >
> > Rescan the inputs from the handler while a handled level-triggered line
> > stays enabled, as a level-sensitive interrupt controller would raise it
> > again. Stop once the expander's own interrupt is disabled, as
> > disable_irq() waits for the handler, and rescan on resume instead.
>
> > +             scoped_guard(mutex, &chip->i2c_lock)
> > +                     ret =3D pca953x_irq_pending(chip, pending);
> > +             if (!ret)
> > +                     break;
>
> This tempts to get some issues in the future as it's fragile against movi=
ng the
> piece inside the scoped_guard(). The better approach is to have a wrapper=
 that
> issues guard()() and calls pca953x_irq_pending.

Sure, can do that - thanks for the pointer!

> ...
>
> > +                     /* Unbinding frees the descriptor under RCU */
> > +                     guard(rcu)();
>
> Oh, this looks like a hack.

I had to take Sashiko's word on this, as RCU is black magic to me.
Having to do this in a driver, though, _might_ be pointing at some gap
in the core. I'm happy to dig deeper into this, but that will probably
take a while, as I've never dealt with RCU before.

> > +                     d =3D irq_get_irq_data(nested_irq);
> > +                     if (d && !irqd_irq_disabled(d))
> > +                             rescan =3D true;
> >               }
>
> ...
>
> So, do I understand correctly that the same issue is basically for any I=
=C2=B2C
> expander that emulates level triggered interrupts?

Yes, I think so. The expander only reacts to input changes, so it
doesn't natively keep its interrupt output asserted for a
level-triggered input, as a "proper" level sensitive interrupt
controller would. Add on top the sleeping I2C bus, which forces
threaded interrupt handlers for the expander itself, and the level
emulation then can no longer enjoy the benefits of a hard interrupt
context which would have kept a lot of things out of the way. Thus the
rescan inside the handler itself, and early drop-out on a consumer
disable_irq() call to avoid it spinning while the handler rechecks
inputs it had just been told to disable.

Best regards,
Alexey
