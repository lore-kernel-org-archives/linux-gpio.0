Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282470;
	b=PhPW+5CaOCZZcsx7HilaAoQNz25brqP4lDgfFowczNn7TtfJdvgT6AnYUHZVcP1Rd+xS
	 ovGIWZNgW1MyxQ9ag5zcV6ZYm7VhzhBaIcVC5IvDxp3WWDj97D46maDo1I+FUJwhn4FDz
	 5v0vm+KDebH/yaLYKPgvWWS5kwVywQea4vnlSl0A5/fCFRA7DsNIYjauRA4ibdksS+A1b
	 Rn+HNSjxOaiaKSyORcb6RsnQPFyNIenpCqVHX/RBZVbnrlbCsoY8SHct5w/c1nMi25Zbq
	 HCBOuFIKnv7Z9M5fQLdmz/61h1QIReOWmEijzT8RTeVQUQM9MGj2ojudQhtKy4LAEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
	b=iBcb/66IHZOW13cl1tI4l32WOcPZKz+8LB2uVpOtVkJ/19JKHz62EXhRhGI0/2HNAqaM
	 hKziKjr1AoynQJ19wGbyqMf4Z87l/9uxtPp9x7EAu6HgVD7BdBc1Wt4XLPZZBVrwjpd1j
	 Mjs8eFZa57rO88cu/pXGlr5ByP16zCyfH65L9qe10EbmHj9e7jpPmjHLjGmJ1DQlgjTNM
	 9Aufm/FzgVQ+xRXytyt5WSLESUzgGNoV+fJhNl0FQxHz4EZ3Po3VrJ/FJb/bOuQHcRA1i
	 XojrG3qtOyY5DOkZEG+o+PadscIpWsECcUeEOKTzDk1B/beVznRiwhjUSPiFgYZqZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eqq4Bxxw;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9D3606A321
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eqq4Bxxw
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so492165e9.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282468; x=1797887268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
        b=Eqq4BxxwbpSAanmIajBBYU4MTJ7oeb978PlbZUFMteQv7zgZPO5qcwi+5BLivLBpNj
         OelKiWYFkvPWb+95UW2PlgqjuVNJhrfCsCe4XO3xI+5jZ5wmLATEFM6SjVZzM05UaZAx
         121jec1mrAuyL31D/TGPsmsf6uKu6oe/wosrh735Gy5X4Zbc/vpezlJBUdf/h8AFK5yL
         zj0HLb6X57QLVxshZqbxpbVnpx48nknU2NjJ/F4MWC9K6LMYDwJwoVkxYoL/cG60HDA3
         8UMa9+pGqHAJ7C6VqR9S982aULuBqFsy4r0nlrkT256PGxz3lzExo0vkJNAisPQ9GbMF
         hAkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282468; x=1797887268;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
        b=Ae8AC7/Hfl3NZhsryxbVqai9vMaReJB+CGrUqwuC74gXLjwccXCjmrlMznpu1dFB3B
         /4QVCRw4NhOEI1Z2qGZBaH8+h/Bp2qZ7NnR79JC8DORM/uXZDbd7VSciLrKmhf72cixU
         o39UyfGwzikIwxcZLPdc3tb8u1S4bt09p3O3JNq1x414b93Q5TSRw8xbFoZJQlbwtTHQ
         xMmYj6dQc2E7PTqnR2nhOwDXEx9YmQT/mNIEE+RyQXjt56HB5f3+yvQT3+ZKAj6dmmgr
         fMWWSScG46KkgZILUa0vRM+hZuvR8vl1shCGNSAlpOAEOecm/xGoC4ehmtQ1RqKt22v5
         w70Q==
X-Forwarded-Encrypted: i=1; AL+hErFYoJiPWmME5aT53fjJ8NWiVJ56c9BHxfbl8zjRs5WEYMab4PBqF4MrNH2r8L48o/6Fu/Fo57siUA/e@vger.kernel.org
X-Gm-Message-State: APuU4Z9VfQ9obls6kf5rGuAqvhFZRmHyWJXJ9mGaGs6m+YLTvre40bAy
	xlcX7MlJuqzA6W7MvMDDoRtowaOIHbDLo8XIlkWR0mQhZCvlo8/Q4V0=
X-Gm-Gg: AZFdTZfxDIqGZZA33+6BH5/1qt0QzGN09G7qs487bGF9wkEJjQhEL7oDH5HT5WHlKtU
	0Tgl7yjDx/dpdq8gipc+PAcMJ5R01mBMUrlNAWVp0zXpApXy4xDNcjCFQ6pMSNIwwew4Ha+CBeL
	pzy176F+xeoX8xDkYiERfrmnteDeM23vEsyOGiHV3oxDx4o3594gIcbinaaAFMpM2RIT5v8YYSR
	an92Y4jTLW0HUucvZUXAV8RlskGRF8jjFmbhof4VLxFzEWq2NTvv5amY3LTxaWM0/EGmv6ufnBm
	W7VfgqwCIGEQ5bm1ejWnOX6xQxc8Eb7yjkdt4LPALrmPRvavaQfKuiFDw0k5EZ71pF3aXGxOzhI
	tmVMQHy0e7lyUu6Ft1ETLrobEfeApY4ELXTyNNkRpHcflyF+AAPk3DpAgh1Z61IjAugEqpyUNi0
	fMfd6PmsG1ECJgkaurffgfwpCGzJezx32Tw/9Dtts7zqD2F8Nfm6zgFkXFguqWlonNP3uiNMfJU
	x8LmPAT5GVGfS+23/gLXFxPb0v1Wqqx6Zz0oMz5OS2Hvuvyuxb3ayoaxTDXWPydeLZK5UTaoEY7
	KrGrzHTCkMxQCPMyTv6ueBz+tWluO31nHR/ySXB5fmtSVMkG/oLx/mSsFgjyhcTnCeTiSwU=
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr108037065e9.7.1797282468343;
        Mon, 14 Dec 2026 13:07:48 -0800 (PST)
Received: from gm-5411 ([94.32.51.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm85705e9.4.2026.12.14.13.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:07:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Date: Mon, 14 Dec 2026 22:07:31 +0100
Message-ID: <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com> <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 07:37:45PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
[...]
> >  #include <linux/bits.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/delay.h>
> > +#include <linux/device.h>
> > +#include <linux/device/devres.h>
> >  #include <linux/err.h>
> > +#include <linux/find.h>
> >  #include <linux/gpio/consumer.h>
> >  #include <linux/gpio/regmap.h>
> >  #include <linux/i2c.h>
> > +#include <linux/interrupt.h>
> > +#include <linux/irq.h>
> > +#include <linux/irqdomain.h>
> >  #include <linux/kernel.h>
> > +#include <linux/lockdep.h>
> >  #include <linux/module.h>
> > +#include <linux/mutex.h>
> >  #include <linux/pinctrl/pinconf-generic.h>
> > +#include <linux/pm.h>
> >  #include <linux/regmap.h>
> >  #include <linux/regulator/consumer.h>
> > +#include <linux/seq_file.h>
> > +#include <linux/types.h>
> 
> It's a bit too much. First of all, create a prerequisite patch that
> follows the IWYU principle.  With that, some of the headers will be
> gone and some will be added. This makes this patch look better (and
> previous ones that add some headers).

Makes sense, I will split the header cleanup into a preparatory patch at
the start of the series.

> > +static int fxl6408_irq_set_type(struct irq_data *d, unsigned int type)
> > +{
> > +       struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
> > +       u8 mask = BIT(irqd_to_hwirq(d));
> > +
> > +       switch (type) {
> > +       case IRQ_TYPE_EDGE_FALLING:
> > +               chip->irq_default_state |= mask;
> > +               break;
> > +       case IRQ_TYPE_EDGE_RISING:
> > +               chip->irq_default_state &= ~mask;
> > +               break;
> > +       default:
> > +               return -EINVAL;
> 
> Where do you lock the IRQ handler?

genirq takes chip->irq_lock via fxl6408_irq_bus_lock() before calling
.irq_set_type(), and the flow handler is set in fxl6408_irq_map(). Or
were you referring to something else here?

> > +{
> > +       struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
> > +       u8 mask = BIT(irqd_to_hwirq(d));
> > +
> > +       if (on) {
> > +               if (!(chip->irq_wake & mask)) {
> > +                       chip->irq_wake |= mask;
> > +                       chip->wake_count++;
> > +               }
> > +       } else {
> > +               if (chip->irq_wake & mask) {
> > +                       chip->irq_wake &= ~mask;
> > +                       chip->wake_count--;
> > +               }
> > +       }
> > +
> > +       return 0;
> > +}
> 
> IRQ core has a reference counting on a wake IIRC. Why do you need all this?

You are right, genirq already refcounts wake depth per child IRQ and
only calls .irq_set_wake on state changes. I will simplify this to just
update the wake mask and call irq_set_irq_wake() on the parent line.

> > +static int fxl6408_irq_map(struct irq_domain *domain, unsigned int virq,
> > +                          irq_hw_number_t hwirq)
> > +{
> > +       struct fxl6408_chip *chip = domain->host_data;
> > +
> > +       irq_set_chip_data(virq, chip);
> > +       irq_set_lockdep_class(virq, &fxl6408_irq_lock_class,
> > +                             &fxl6408_irq_request_class);
> > +       irq_set_chip_and_handler(virq, &fxl6408_irq_chip, handle_simple_irq);
> > +       irq_set_nested_thread(virq, true);
> > +       irq_set_parent(virq, chip->irq);
> > +       irq_set_noprobe(virq);
> > +
> > +       return 0;
> > +}
> 
> Why can't you use the gpio-regmap IRQ domain facilities? Yes, you
> might need the MIchael patch series to be applied for that, but that's
> fine.

I just saw Michael's v4 series on the list adding .create_irq_domain()
and .remove_irq_domain(). That also solves the probe/teardown ordering
race that Sashiko flagged on config.irq_domain, so I will base v3 on top
of Michael's series and use those callbacks.

> Can't you split PM amendments to a separate patch?

Sure, I will split the suspend/resume changes into a separate patch.

> This code reminds me a lot of gpio-pca953x, are you sure this HW is
> too far from that family of I²C expanders?

The irq_chip bus lock code is inspired by gpio-pca953x, but the register
map is completely different from PCA953x/PCAL6524. FXL6408 has registers
only at odd addresses, inverts the direction bit with 1 as output,
boots with outputs forced into High-Z and a reset interrupt bit in the
Device ID register, and triggers interrupts by comparing inputs against
a default state register rather than input latches.

Thanks,
Gianfranco
