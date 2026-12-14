Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269904;
	b=5D1NCF7bKghSUYST6dRwii/AW+fm9u4ZgE4FFtH/adDlfyIV4xi9nNt2hQuOatDP4xv5
	 ZrIwkB6XsLKC8EkMSlMijI6eKHfxHnluluooNqNeCmPqefNnAHESHSWrWe9cmnw+hZs59
	 0woDuJBEtgvK/oVclZTXEWMzlO4czAmDe4Vcb+ZFK1gD0bcFDIpVAUdClwYd3Gp5I4YQe
	 GhhAaYwYiVj7swQIqMNntRNiiSztk+xkz1ULayb+A6mwLOI6Fwz8ysb5m/pSKFzpHavtx
	 BKTsANsqjb0tFs42GOLCkE34ZVRGjPx0Z0gUNivhtemNAP8ma5NipUde0BD4trIBSxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
	b=t7nViXdL3U1izx7dC01beIwxuIecwXqBoYJqu4xh6F/1Eisys7OVCPnsE+GeaEqtMQP+
	 7ZnUAYJF96RVUSlOXm3vG0mL+WzRgyRlltspDRWjXv7F6hSj50VV9PWvJx0WOTEGFK8AF
	 9W346fvRb9bCTmGhMyrSelcxz3UveTalY5sFi2JFVyIIUmWjNm2E6XoT2XF4r9Uxfr98a
	 pP2Z5eX6ffRPHaLbGRcEjJwqWdVe2ffCHjCFKH6LFEprhYezRIYVOuNDWZoY1Rp79FPUz
	 xgq0sauO2upwdmV0gBjxKfrYMjJdSulnLk0mx50QK7u90ZGQynKEvL/0UEvEPMQKEHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+PrMMyO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC8F606A331
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC8F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+PrMMyO
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67be1e468a8so2248998d50.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:38:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269903; cv=none;
        d=google.com; s=arc-20260327;
        b=IyKIeiL7ArAGq5Sfw6Jw1QG1rHwIzKXs3YWSm2bl2LaOwR0YkMTg85pE7YbCE0cIFj
         eeAzu0T/wv4Yel0uHy2y5PUuh1QxpefI0bHUtrm6j+tvoUDWGXX5+tFl07V0qvsDdqrM
         KZi5zwFyDRRkrNc/Zazq4Nf0DcFq1+UD1HbuC9sTUctX0JANKBaALAOeZ5JexZ+nlhmd
         kDHDLGuk2MYH90suXFF7hIw10bdvhQw4JvUUyoCyxMG3+1tY+K6EI0d0OQRyCfzuEHot
         27NDzSTOtMYahWmFssULPafoGIv3yV+dkiIKz9UlfiaMLCTCS9Rabazg/R2neTDK3XKf
         h0Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        fh=uxO+g7LDKt5V5/g9NaWY1oZ/EtTFkVWufS/pkap0fzE=;
        b=OnDJki9+c4J2fcT24358X2ha/uaJQWs5Gur0AyYvwxX88/2hedG3k/hX8k52XPtUOW
         +YeyvcuDVwRmznKjJdNPjbFKYi1urd1QISXcVaOBrtu9KJMtpXZMQWFbZAarxaSU9dBw
         9l6Fr/0h1z7+9DaVbS3zjoW0DyiUZpbuFAGNbBUFc1woQmEqSwxtYfoFjjLDfCHcEaNU
         8mMNwkHLd5WbNeWcLITFvUKM7B7qe/O/syT32jj5XIrGO8sPFrmw7RqNnd894kGzYbnw
         ruWsug2mBKv1P+5jWbCmgmg0dSkBfrWutvbdp21o4EC9UsZIIbLrH78jKo0gS/CXrFBj
         kwIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269903; x=1797874703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        b=q+PrMMyOZiEfBwSGXd3nrSFxmkms1g0EN3UV2sSR1oyLUq8MdzScxqdj1dDFyP0WjQ
         pp+N8lx1a1fG6Susth0yaDGBmRoXWWgkVeVSFlZR5JcdalgDOSa2O1QjwyXKZ3KW6hwf
         W5v8M0SA+Go6SQ5Qeke8iUeQa0b3Nx/IL9pmOKPAc7W8XbQsUuh5c/Ar/nM4R7s7+VB2
         CS4K5nAag5Ii/IJKkLmf/0S9qYna2oUUNtsFIvqpt+lQXAPoc2R2ntRaqhXbpdDCj8wP
         wttl0tyYePS0/wPExE/sy1QVtlkvVm7AcSxWoRlsUkacRiQ8KzZo2Nr8lijdf8voyymV
         5Now==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269903; x=1797874703;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        b=anuwhUfTNrVPDOgkU6s6/TXwduE+o23232nZLcrsAuaJHhr5ctmosPJYeSZsiQsfd3
         vBTX3+rbdSD3CvDJ10UZIXXq0/hH1rAcB2OzicRHfL5e3pS9JOCeMuZV6ekuJ8sBBLjg
         O08ojhHA7Iwee1S/gGEjcDPxLunUccTu/ZG5D9/Go92IB8oY4WNpM44+BbfLYf3pTH5Z
         r5QvQItU7TAcOPKi3sv1GVLe2c4QzCFmM3v7C363W4zW0xNLlv0YS7MHsliHtWEJdp55
         ndf1jSEvw8L/UIMzuANnxHnCx97M5xvGR8G2L1zxCz1dJYivCS2Jl4XOwSaz2VF7QXdK
         TWnQ==
X-Forwarded-Encrypted: i=1; AL+hErEaNF5IA9vlJfr9C/cxeqwWbRLHuIxOoTuZ7/yLaR4wIqxlUXZ6/b+j3dkM34MtyXVLH4rq6XAldaJd@vger.kernel.org
X-Gm-Message-State: AB4q+uE/yJ3tM7yXljhWDYwEpnMnAdCOEG0BHWXuPU/dUxyGUYhXNQdZ
	3SvPorz8RWZe10+ozf8ECoPG0S7harQ10qtZ8W0BOwhsko8vO6+Rdp32UfQIC7FzVGArWXO+Cej
	B2enyUw+/wV39VuMKQr7utRz1xPERfwE=
X-Gm-Gg: AZFdTZfP34SHNSn3fxdRhqyY+7qpNQ6SNIVEGvwUITBfnKxrUL+EI4qg3uTNBuKyHh/
	BfH9rr8dSzivy3FbSlBtDNzCsEVhLHCIVpOHULz85CpzumlWY6WzD/HIGPg01tPm77nez737qXD
	VHcUc0k+tDTxabkSoD94wwiIURpPKLyGF0fBEOeP4Sy5DKcDVHdB66gwYvldPCQ/NaOZAMdK3fH
	i2riKuYunWI9ZwxwF8Z+GUzQ3cshLfW5v6Bu04XroZH/UqEA4xfct/B0Z1Br1ZSXH7pBnZv4EUM
	cfSz5tutKfsKZXQTK4zLyW72TJKn/wnFwH1EoPjQnP20Bt7Dg9HQKxUcJInVbopKAJqJh/kUA8o
	IwrIT7PWijl125ZYM4207jkE6xofi7RPvUwYOPiWZAhAPAsVeuEvX8Cj0eztsc0n7TJTJuk7E3B
	fOR6koX2lQMdGQpYIQGSxdRKa5+HLjwKppjyEMlvf0599LSUH4ESnAmZGUMwwsTm9b3PGzM+FpH
	0E/eLV0RMOprp8tNVgjVteyqP64O/DLQ9XNRsM6vQupUyIoejxlv/P4PkWeeGhjlqvKw9RGwecZ
	9aXMYC8=
X-Received: by 2002:a05:690e:138a:b0:680:80db:5bd2 with SMTP id
 956f58d0204a3-68080db5d25mr1583547d50.63.1797269902924; Mon, 14 Dec 2026
 09:38:22 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:37:45 +0200
X-Gm-Features: Aa3M54q4DFFwz1bLm5nTN-R8NZSgNN8-ZeOrZ_a7Epn-W3NbRaY6ZBBBMlA4gX0
Message-ID: <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> The FXL6408 and PI4IOE5V6408 GPIO expanders feature an open-drain
> active-low interrupt output, per-pin interrupt mask (0x11), expected
> input default state (0x09), and clear-on-read interrupt status (0x13).
> Because interrupts are triggered when an input transitions away from the
> programmed default state in 0x09 (and must return to that default state
> before re-triggering), only rising or falling single-edge triggers are
> supported in hardware.
>
> Implement an immutable irq_chip and linear IRQ domain hooked up to
> gpio-regmap:
> - Keep lines masked while updating INPUT_DEFAULT_STATE (0x09) and clear
>   any initial input !=3D default_state mismatch in INT_STS (0x13) before
>   unmasking, saving any bits already latched on other active lines into
>   irq_pending so concurrent events are never dropped.
> - Mark DEVICE_ID (0x01) and INT_STS (0x13) as precious so debugfs dumps
>   do not inadvertently clear RST_INT or pending GPIO interrupts.
> - Add a suspend callback that disables the parent IRQ, programs the
>   wakeup mask, and puts regcache into cache-only mode, preventing an
>   early level-low RST_INT storm in dpm_resume_noirq() if power was lost;
>   on resume, clear RST_INT, keep interrupts masked across regcache_sync()=
,
>   and clear POR/transient latches (or preserve wakeup events when power
>   was retained) before restoring INT_MASK and re-enabling the parent IRQ.

I believe this is AI-assisted text. Please, try to rewrite *all*
commit messages yourself.

...

>  #include <linux/bits.h>
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/device/devres.h>
>  #include <linux/err.h>
> +#include <linux/find.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/gpio/regmap.h>
>  #include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/irq.h>
> +#include <linux/irqdomain.h>
>  #include <linux/kernel.h>
> +#include <linux/lockdep.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/pinctrl/pinconf-generic.h>
> +#include <linux/pm.h>
>  #include <linux/regmap.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/seq_file.h>
> +#include <linux/types.h>

It's a bit too much. First of all, create a prerequisite patch that
follows the IWYU principle.  With that, some of the headers will be
gone and some will be added. This makes this patch look better (and
previous ones that add some headers).

...

> +static int fxl6408_irq_set_type(struct irq_data *d, unsigned int type)
> +{
> +       struct fxl6408_chip *chip =3D irq_data_get_irq_chip_data(d);
> +       u8 mask =3D BIT(irqd_to_hwirq(d));
> +
> +       switch (type) {
> +       case IRQ_TYPE_EDGE_FALLING:
> +               chip->irq_default_state |=3D mask;
> +               break;
> +       case IRQ_TYPE_EDGE_RISING:
> +               chip->irq_default_state &=3D ~mask;
> +               break;
> +       default:
> +               return -EINVAL;

Where do you lock the IRQ handler?

> +       }
> +
> +       return 0;
> +}

...

> +{
> +       struct fxl6408_chip *chip =3D irq_data_get_irq_chip_data(d);
> +       u8 mask =3D BIT(irqd_to_hwirq(d));
> +
> +       if (on) {
> +               if (!(chip->irq_wake & mask)) {
> +                       chip->irq_wake |=3D mask;
> +                       chip->wake_count++;
> +               }
> +       } else {
> +               if (chip->irq_wake & mask) {
> +                       chip->irq_wake &=3D ~mask;
> +                       chip->wake_count--;
> +               }
> +       }
> +
> +       return 0;
> +}

IRQ core has a reference counting on a wake IIRC. Why do you need all this?

...

> +static int fxl6408_irq_map(struct irq_domain *domain, unsigned int virq,
> +                          irq_hw_number_t hwirq)
> +{
> +       struct fxl6408_chip *chip =3D domain->host_data;
> +
> +       irq_set_chip_data(virq, chip);
> +       irq_set_lockdep_class(virq, &fxl6408_irq_lock_class,
> +                             &fxl6408_irq_request_class);
> +       irq_set_chip_and_handler(virq, &fxl6408_irq_chip, handle_simple_i=
rq);
> +       irq_set_nested_thread(virq, true);
> +       irq_set_parent(virq, chip->irq);
> +       irq_set_noprobe(virq);
> +
> +       return 0;
> +}

Why can't you use the gpio-regmap IRQ domain facilities? Yes, you
might need the MIchael patch series to be applied for that, but that's
fine.

...

Can't you split PM amendments to a separate patch?

...

This code reminds me a lot of gpio-pca953x, are you sure this HW is
too far from that family of I=C2=B2C expanders?

--=20
With Best Regards,
Andy Shevchenko
