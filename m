Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882000;
	b=SxWIV3SMGkxlDMKQWAyzXEYEqik6bsbq4NJQQ0ycRVDMh9bgBkYoMx0ogJSchJNb06ym
	 dptOmJ0U643c3rweJ8g3qvUElfeOsObVjnYyJTaWC4E8iCqyt6+6guqVXpHBy7qG8BPgt
	 uinnMfH7zAQPqk7MvAnEedSK1lnO4WQEHb75Z25azArHQScaIumZuKwF/Xr2r1kThZ4Dw
	 6hxONauTgVc2sNdFGUvP/pdIuU6EbQrQ+YEsijUdvSoJ2drTCk2QibzTnZKGNN5aROu45
	 REMCLKtryHjKDT4VuY/9Gyn6znwC9mpIi2dQnJ+2YTEThIhQs7jvnVbp+AESRP6RyGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
	b=NvyMEAzIKYHk2S3qM3kQTIKmHMEvZEgQnRbGJdKyRqUhTceqUj24Ko4IGmV2vv3/cuDE
	 Waomnp+ZTacQ2Uy2Lo8RdhCC66UyJoJnbYF+kXVx0tHu6nLwLhIeQ3pqnACyFJH30jzsY
	 Eceu/TXdAplL8LBAMvzFxX8AYQjkfEel+KP+k59olRptIbZUKNzybNK8nJ/2/HzH1f3Mh
	 w2j8FnGGOSe9xjoaKAwkhg6w4B7nwa6VRlNuG26+mc0qDcGcyWMDgwA37EM1fRgSkJwb1
	 i30ZD9Jsb5Nf0UWPg7S0O+uo56UtkIt315p1D30/kY7/LBn57ar8wmlNPaRnLCG7CQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qs7LimCn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0C5606A323
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0C5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qs7LimCn
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55435ba668so269010266b.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 21:53:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881999; cv=none;
        d=google.com; s=arc-20260327;
        b=JEOMpGNcdWuJJQv4fedGKbpqrj1ZqR4uGR4ajs/tGiPERFb/h56twyzZ1T5ptv94NU
         5+IIhBCwml9kcIfBONcwOJVOOePoSfAX9zFdV4vHIZGOLIavOAjXIhKMOpU+eXZR5u83
         UDLHEM+EPCH6pg3MJ9THb54EnuzmPTmyiAZY5zPtmJICUR6uXsCl6DzESxINrcd/2wol
         Q6d8WukxOq5rK7QrznNydPpAN0cpTsbs84O/9h74AGUEpSZNpmDR2c0+3/sohRgXRcRb
         yBnPzjsvyqYY0rlgdLzo5dHZE+CLETPugejUr9C/Apvb3y8z+n4zh6Vv5GmVNfJgRxZB
         gYpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        fh=tgq1KSA6p8jf6SuG4UDnYH4ziyp8Bxy+O2iiUtGFtmU=;
        b=d74XYaah6+SfqdXagbnB5TjX0Ncgr+XLS5MQC1PL/WQfpZ0Dd98zqsX2CwY3Troi0p
         avOdqIsUmnbUt7wSltOZoPRqPrhA4rV+Qs0hAbLwJCql3ix9TyvKAXwOzpSeieIEGrOQ
         2z8INnUqMHOFw0mlYFmvk5rad1buv5FBGcipPPOVGAHv85+MOHjJNLg9HhQKBfUE7jQJ
         xUmtDOirsO1gHz6E/JUIquZXseY8LvAQTMBBiDH/Yl3u7Ht6f6c3CeLMWy20+/fskUzZ
         ps3egh9K5sr/Ro+t3xVzPEdT0u2GLjpS4rPaaSBhOAXZ5d699Ca8VU7sK/KPzxylp3vQ
         UZNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796881999; x=1797486799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        b=qs7LimCn8Jy1JMnOLBYmu1Wpwxhhu3Fvac2Wk0AAFBHJU88Bed2x+ribr+Ihts+CaH
         cEcHrKfd6xNlh4VMbACje6+GtpHPov+t+5XdYCQikejVcJefYpXrCjG2Vly4RdnnFxX+
         m0DXNVXve6n9TVeslY+IgvjBPZWai/sS3HDMoPIO+YFWgs2CQmXIq89UPvMVB/0VGF1m
         0QZeWlR1apET25L7XfMI72yi6Q1rkRvvFayrnfHoj7s8YqMtG2jn+5WIc0kfyf66NUAE
         845bq6cpc8jc+uihxF+YioyAv1v8Pl2ij6EvMb8iXcnthECbnquaNz1vtv90GSjLlpgT
         4T7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881999; x=1797486799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        b=MjvmOpELygPq+twD9XdHPF7ioOLuauDiEhmhOpyjCD0+sO2hjSw32wyFjK7NAi46TL
         tw9fivH5BLhkRfRONGSPCeGl+rszPPE2T0yJd6xCAii7K0bVbkXZIeo08yMbXC9byMrT
         jnauJCmmnEIsKO0o9VaLXLY3UWzFjMcfd7+39thqoPUoKknDsbcK6cGzK+Kjr1e28BxS
         NJ03cZsJ2pqf1rQJVdZK6eYqZ4o2PzN77/idGVNQPilie8RSSIS8Ioq/JBSMI2Z+cFMP
         uqyrHVaq2Z2b7YJGyWM4+2Mrq9e0DLFZximEqn8EJzJzc3o4kRPVfjtcVj6ABEvOypui
         r/rg==
X-Forwarded-Encrypted: i=1; AL+hErEXTk8lEG7Lnt+rBTElQTm2yjgO2CecRsHSe5GZvKbYf7cy/fTrsLqS7OrAw7472epvRi5FtZzP7Wwm@vger.kernel.org
X-Gm-Message-State: AB4q+uEqJ4H7SJDrBth3ClVtIlF86N97Ikh/crI3PD+Hbt5ziA9mRNVk
	iS6c1T+xBVJ2ohxQ4rS7+Jc9VXO0z2SgfmffpNZOqwfVXTvksX1tdyYt4o/tvzt0Iwl8oII6USf
	fsg2Gt7LBV7t/2WWzWr58GVRpq6DD1hEXuzSMv9So0g==
X-Gm-Gg: AZFdTZd9eeENk4HEDZ9pJk4uy1FiyLAIeh7far06/OCIBBjpyNztWtNSUWI/DvUSmET
	e3mvHZ/SBsyUZ5FgEuaU5/4qLznxKMyh+niGn+lBlyFd9I9CVvcDAlWZMkeouLJf4TIiv+NBFDp
	jGtiK+mwXdFEI6FfK5x0y+pFWY+8tIcRO+1PMEuD4GSIjcwc+VmPu9p/gSMfTBsm4mbbeyNCuOp
	CYyJ0IaHu1CJtSndbu6k5byGl4cg2YpVAhRrxzHMWtfsYcoz+lt5PU/16EsBRj8uoTIfEUpBvbo
	h9Amk5y0NeGXrl8abYWUSxGMEEdsny/cBTuPDODvxizNpTgTHQFXhiE9diPAOKf/SUeX5GVFKYa
	z0tIgKfqtENtoE3h1mlKMfJ6wwXgTyZNoWA8fhhzaOYgonzyIqDCRv3qRIaqf2Hkjfzo0dQ==
X-Received: by 2002:a17:907:a4ca:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c559645612emr396623166b.11.1796881998957; Wed, 09 Dec 2026
 21:53:18 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net> <axlveP__WUTct3uJ@ashevche-desk.local>
In-Reply-To: <axlveP__WUTct3uJ@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 09:53:10 +0400
X-Gm-Features: Aa3M54oyTtsvJfnla_-kHj2_g4gwSYafvDB3DS11GK1C4lguKNIjQizK9wfEXCY
Message-ID: <CAKTNdwHWELc+E310BjvfesTPqqnFPhP4uhPje4PSeKK_hT3uGg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

On Wed, Dec 9, 2026 at 7:10=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:07PM +0400, Alexey Charkov wrote:
> > The pca953x-family expanders only interrupt when an input changes, so
> > the driver's emulation of level-triggered interrupts misses a level tha=
t
> > is still active once its handler has run, or once its consumer enables
> > it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> > USB PD controller goes through a TCA6416, this loses messages in most
> > USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> > thread [1], the driver stops getting interrupts altogether after a burs=
t
> > of USB PD messages.
> >
> > Patch 2 makes the expander read its inputs again after handling a
> > level-triggered interrupt that is still enabled, and when one is
> > enabled, as a level-sensitive interrupt controller would raise it again
> > for as long as it stays active.
> >
> > Patch 1 fixes a deadlock that is already there: suspend calls
> > disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> > takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> > which made it far easier to hit, and patch 2 relies on the fix.
> >
> > Patch 2 does not cap the rescan. A consumer that returns IRQ_HANDLED
> > with its line still active storms on any level-sensitive interrupt
> > controller as well, and a cap would drop a level that is still active,
> > with nothing to retry it for an expander nested behind another one.
> >
> > Tested on a Flipper One with the FUSB302 interrupt going through a
> > TCA6416: Ping floods from another board at either power role, suspend
> > to RAM woken by a single Ping and under a Ping flood, and USB PD
> > negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> > nested handler to widen the window, v1 hangs in suspend under a Ping
> > flood, and v2 does not.
>
> Do you need to add anything to the documentation?
> Documentation/driver-api/gpio/pca953x.rst

Not that I can see. The documentation file describes the hardware and
the driver's intent; my series here only closes a couple of gaps at
the edge cases of that intended behavior. I believe implementation
details are better explained by the code itself.

But let me know if there is any particular aspect you had in mind -
I'd be happy to expand on the doc, too.

Best regards,
Alexey
