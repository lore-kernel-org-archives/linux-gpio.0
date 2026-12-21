Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847746;
	b=v5sx64FBwKSQCoK9AenFboHvZmxSTCs3ScVKTEk1831DZDCrWsUq1YwXEaCH34nKnY6e
	 mEg+q/QRNAx1laof1JFb4s9bMphWOKTIy6IbwBRTPnHbdzTNlzGc5mV389y/kQRWtOeNd
	 FkKWLvhFL75xltZ+yHoUOoljkqPBCz79RDcfkv0N6DxmJ+yX4sJGiKv4SNL6QuEWunB3K
	 Sb9UuSFH3CHU+az83Vyq/x3veW6qh0PdD/kEJOti+LCer36u4cKwqx2BTdX5mNHLkZ7WT
	 X4dReWeriCM22/ppbi5RB92jY7hLb6aSJ21SyTHcC+k0K+SGeFC1SErJoumkHhx3JMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=71asyoJzwIc44Dff24YLlDouyLRXSL0m1QUFRSBJ4vo=;
	b=ZWR6CUwvFis3y3+WQoZ6YJg2Exsgsktjin3ceWC6gEfGmTHH07tJmISgcOsSm+2QwDf3
	 gbFt2QOKgA4dAzB824uOgmo2X8p8c0fC591Pqj6WNZs9LEASXTsXNpbGnDQX8QAI4DOlC
	 Yei1WHxk1iWBkogIRk6ZNeqF+qgo5SzKO4O3ILK3ag3bNuRCL20xR3PKfgm3tMU1V9MOS
	 ZLaWvnuXXZhEl61j1O3r6TMHiR7fgnZ64C1MQAmFlvheJ+ku9adeiO4FLY8yauf8bhhR4
	 Or22aW2XvElCQqzxo8Z9483z8zIfJXi3f8e0GWwcxUzA3n0wNHUp3ouNsX4ExFJ7VbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgA8J35g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC2B606A336
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 10:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC2B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgA8J35g
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680b9ae988fso3709392d50.2
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 02:09:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797847745; cv=none;
        d=google.com; s=arc-20260327;
        b=AFdKDZFXHF1MGvhB/4l8THYyztFOm325MshVqGBN3LytpCoqDciSE9db+rhZ34WoTb
         P1P/wMIP+EyAQMJbaloPebzXTo7xJmFTOFc7dlxYZ4s4bzB3Odatq5Cro5oroLyY3tgO
         AJ/rXAudXsM3Y8Xhg9Xic2xPzTSIr9eIlOujaFVo9PCzOo/xyHHrMHSE46MeXmxEsPrD
         VGqpl9tfn8GtoRlgg4XbQ9hofUD8jG3HsP+yDVSsMtXlvTDANwYmzw8xlu84NDKfxu8o
         4YX6oUe2ub8hzPxcT/I7WWkPZFEJ5A9l1nO/1qu/wPmcqG0bNv3zhxJBOhRxPhKKR5bU
         oqIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=71asyoJzwIc44Dff24YLlDouyLRXSL0m1QUFRSBJ4vo=;
        fh=LbXZOPjH3r66akQyu/AuIVJnvqyq2Uot2lbAnPpx5BQ=;
        b=MWeMPrT/L/eMdoSGAs519I1nZSUhoN9RkHQ2rEqjRrDPkbF4+As7Vyxli9o2fHtCIG
         oLQttq5jQ57dim5ZOueaNZNK8zyvyztMSjPzuOq852XgSEFe7sHxxURhBzdbslYzO9g4
         C6ySyESbxjvq/Fv54XbydMQXTd7gp8RZgoaIRFXcHo8mdonekYqIoW9fbX+5Iv847s7o
         Yz9CD7L484d8UM436YhhUy5fJoGHKHI46XdXxxeBeq3TrumvNPMGUXQnzBibRtIjDK1F
         9Jk0A/r6suElLlm0knxlyOrEr8sF+71u+TUpbp+GDf+q0ZycGrlL+A9n2hIdlG/H2Tqw
         EYyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847745; x=1798452545; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=71asyoJzwIc44Dff24YLlDouyLRXSL0m1QUFRSBJ4vo=;
        b=BgA8J35gvLcc9hEedaaJatOcU5p4PORGekheLRb1l/7v13tjNJUoKzLFgC94svdtD7
         JfZrL/TGXSo7Aw/s+ZEF5FQytWLQ9a6qoKSyXiNAD4R6vq61oE6PG6OaKrrtqBodY/zn
         JQM1yuAfkJsm2BWYlpIP0/VOKjKldhbLAQIdpTOqccJ7/dk3/AxGbTmvFoQYlGWUTiO3
         bRyoc5WKmyKkYykML4BkerNSLYWtId4A07FAgkotamnHAB+wZhO66DV89P0gamLZ+mxB
         NlygX24FmacbKTGO3IdR2aoVTMQykdImAATMepm0NahmqE881fslZ8aGKjgxzhj6yv2Z
         f9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847745; x=1798452545;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71asyoJzwIc44Dff24YLlDouyLRXSL0m1QUFRSBJ4vo=;
        b=IJsYHWnenjOfhLaDqK4Kl0iieNNWA8gO/6fVd938geKqlKnpPM70OWpSjrdbBN5770
         Cc/X8D8eWS9S3vkD7WXNhiUXoZfsCBhmFVd656PbfWKf0DfUrvTQi9o4c/Lo2QHlJG2K
         HmedCMnWPgdsZH2jPo5ChXDhgCibiGg0OSyq7dm1WK0scTyVRI6WKxXG7jLpltuz+Whs
         vLt5wjDAeRw3QVbhgtnYt2bksYhBuO/gcGkg0o62umthdWaDw0rkBnAxLAwj/W4hg0l6
         viev8qclucByQlQgUmVIa5mfil7jA7aHTzueFhacq+3VSrTA4fN8ZYuw9S69gxCfiHQB
         75Ig==
X-Forwarded-Encrypted: i=1; AL+hErEjYxLjMebMIhiekcY7iwxJmXUzDMsqEjNqxI0mZm6vS5cfY+UMIkcKnCvbidQt5mC4CHr4aHqh5dQj@vger.kernel.org
X-Gm-Message-State: AB4q+uET1pmfafRgv0IrBCsyTSHwCvVvQhvEJ+OpzAiBDosGkFJzWgH8
	HeHz3nkOxZi2BO2gJ36ezjWWeYxWfJjTlOiJOpzcctSZrjhZ7vI64k9qUDFdM58b9WLemBU9qL3
	lmnhY7IlEpAZDtcuHWKiE29Hl9jplE/M=
X-Gm-Gg: AZFdTZdBQXV4qRBnSsArxtQKDFDGPQSISIq9ZhxbxTSdBBLIxJzOZ2bl5l0V4lBRMp3
	xAJFc0AsAHfsx1aRXG+YancMUJXA82ZPjF+GQEf+SBxS0h7vPBfQalg7yij16AGd8dJ/kvkTaWK
	N0/bT9G33XNnu4dvmXEecdcOKNTOXsH++Xrs8Ug0TD86AMazbRnd8cxxvkS6FaqAOGiIdlchAtJ
	jZAA/Zl+Jl10FD8CWE7FF7m1PbgcWYJDVKrm15Itz0lcfhmjEyPjL4maqSmComTIYSbgEKbqIar
	IRda9Fchl8vmxKxiuAs7/ei97eBgTZSaw/+6+bBcH0SqqZsVcBJWsuTdPm3Lu1ZC+atp646So9h
	A9sluMN6XQpO2w0JiEUcGeA932N6cDs2Elu20GZyMEMlLCWmChN5RJIp6gsBP0y8dQtP0E48pRI
	+y4F95ELqsD926mfYqCjFr8WlvS5qH+oBZt8Lrn6d2L6PSqdtTp4h+qDaEYgXfU4HHGvkSzTSQ/
	Yi/u5czZW1KYnXVeB940geItGk6eZc8qB3Ua8Shm6NsFxbSzXh3oYhPGbd3cbWn4vhdRtbdt7KZ
	V8+x4IM=
X-Received: by 2002:a05:690e:4384:b0:680:b867:8059 with SMTP id
 956f58d0204a3-681d9f4bf7bmr949599d50.68.1797847745092; Mon, 21 Dec 2026
 02:09:05 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220223921.262587-1-rosenp@gmail.com> <20261220223921.262587-4-rosenp@gmail.com>
In-Reply-To: <20261220223921.262587-4-rosenp@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:08:28 +0200
X-Gm-Features: Aa3M54r0QO8XetdvS9gJeXg4cf82Vyn2noP3-I3Fab7JAzk5z-ukafw0GEDaqns
Message-ID: <CAHp75Ve3D6fdN61_qC1bOARL-i_iNDoOotxMaL==0J-NcTp4eQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] gpio: mvebu: set up the irq domain before registering
 the gpiochip
To: Rosen Penev <rosenp@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:41=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wro=
te:
>
> Probe registers the gpiochip, with ->to_irq() already set, before it
> creates the irq domain. A consumer that looks up a GPIO interrupt in

IRQ

> between gets irq_create_mapping() called with a NULL domain, which
> falls back to the default domain and fails. On unbind the devm actions
> run in reverse, so the domain and the bank handlers are torn down while
> the gpiochip is still registered, and ->to_irq() then passes the freed
> domain to irq_create_mapping().
>
> Move the irq setup into mvebu_gpio_probe_irq() and call it before the

IRQ

> gpiochip is registered. It runs after the interrupts have been masked
> and cleared, and depends on nothing the gpiochip registration sets up.

...

> -static int mvebu_gpio_probe(struct platform_device *pdev)
> +static int mvebu_gpio_probe_irq(struct platform_device *pdev,
> +                               struct mvebu_gpio_chip *mvchip,
> +                               unsigned int ngpios)
>  {
> -       struct mvebu_gpio_chip *mvchip;
>         struct device_node *np =3D pdev->dev.of_node;
>         struct irq_chip_generic *gc;
>         struct irq_chip_type *ct;
> +       int i, err;

Why is 'i' signed? And it seems it's local to the loop.

> +       mvchip->domain =3D irq_domain_create_linear(dev_fwnode(&pdev->dev=
), ngpios,
> +                                                 &irq_generic_chip_ops, =
NULL);
> +       if (!mvchip->domain) {
> +               dev_err(&pdev->dev, "couldn't allocate irq domain %s (DT)=
.\n",
> +                       mvchip->chip.label);
> +               return -ENODEV;
> +       }
> +
> +       err =3D devm_add_action_or_reset(&pdev->dev, mvebu_gpio_remove_ir=
q_domain,
> +                                      mvchip);

Add

  struct device *dev =3D &pdev->dev;

at the top of the function and use it here and elsewhere.

> +       if (err)
> +               return err;
> +
> +       err =3D irq_alloc_domain_generic_chips(
> +           mvchip->domain, ngpios, 2, np->name, handle_level_irq,

Strange indentation. At least the first argument may be moved on the line u=
p.

> +           IRQ_NOREQUEST | IRQ_NOPROBE | IRQ_LEVEL, 0, IRQ_GC_INIT_NESTE=
D_LOCK);
> +       if (err) {
> +               dev_err(&pdev->dev, "couldn't allocate irq chips %s (DT).=
\n",
> +                       mvchip->chip.label);
> +               return err;
> +       }
> +
> +       /*
> +        * NOTE: The common accessors cannot be used because of the percp=
u
> +        * access to the mask registers

Missing period at the end.

> +        */
> +       gc =3D irq_get_domain_generic_chip(mvchip->domain, 0);
> +       gc->private =3D mvchip;
> +       ct =3D &gc->chip_types[0];
> +       ct->type =3D IRQ_TYPE_LEVEL_MASK;
> +       ct->chip.irq_mask =3D mvebu_gpio_level_irq_mask;
> +       ct->chip.irq_unmask =3D mvebu_gpio_level_irq_unmask;
> +       ct->chip.irq_set_type =3D mvebu_gpio_irq_set_type;
> +       ct->chip.irq_set_wake =3D mvebu_gpio_set_wake_irq;
> +       ct->chip.flags =3D IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSP=
END;
> +       ct->chip.name =3D mvchip->chip.label;
> +
> +       ct =3D &gc->chip_types[1];
> +       ct->type =3D IRQ_TYPE_EDGE_BOTH;
> +       ct->chip.irq_ack =3D mvebu_gpio_irq_ack;
> +       ct->chip.irq_mask =3D mvebu_gpio_edge_irq_mask;
> +       ct->chip.irq_unmask =3D mvebu_gpio_edge_irq_unmask;
> +       ct->chip.irq_set_type =3D mvebu_gpio_irq_set_type;
> +       ct->chip.irq_set_wake =3D mvebu_gpio_set_wake_irq;
> +       ct->chip.flags =3D IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSP=
END;
> +       ct->handler =3D handle_edge_irq;
> +       ct->chip.name =3D mvchip->chip.label;
> +
> +       /*
> +        * Setup the interrupt handlers. Each chip can have up to 4
> +        * interrupt handlers, with each handler dealing with 8 GPIO
> +        * pins.
> +        */
> +       for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {

> +               int irq =3D platform_get_irq_optional(pdev, i);
> +
> +               if (irq < 0)
> +                       continue;

Avoid using this style. It's harder to maintain and prone to mistakes.
If the assigned variable is going to be validated or modified, place
the assignment closer to that.

  int irq;

  irq =3D ...
  if (irq ...

> +               irq_set_chained_handler_and_data(irq, mvebu_gpio_irq_hand=
ler,
> +                                                mvchip);
> +               mvchip->bank_irq[i] =3D irq;
> +       }
> +
> +       return 0;
> +}


--=20
With Best Regards,
Andy Shevchenko
