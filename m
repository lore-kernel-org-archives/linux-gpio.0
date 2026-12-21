Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847168;
	b=BZBvFb6GeVFfYd+AtlRNtefgGhx6W4HVvisSf5FYr581MspC28UIAFS2JtHYmPI3qOB4
	 o82TUw+NK4w8RWC8CTDCNmRWQYUpgG5vgg12Zi3FfpnvpfKWG/SX7Qk80qo1SAq5iLzrf
	 xjUc3bX/GdbVlvw9+AayGIeQQLZf9DNj0RlLlWkkoqMEhA5pa2PKEdneBOpK24YNddJ+C
	 1anvlmwBlxo7lx0B/SnQaKGgnQqJVXYx8UUsXycHHsxOa53EAeAs/Xz2i/PGNmXcd71Ll
	 2hUoraoW44ecjrUrhuMOkcWxh73MKAEq/7WKFTm6Snk9rIQR4iA2erNqeesaNPeiZog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bJ654FTMC3IsW5FruQwjGgXg53GfDCrPhm4fcZnrKVw=;
	b=ra+3s9Y5H4m2xZ6BvcmRjxCh15ml2QYQ/+ATFnCG3UTjYgvIMho8T8mlUXCd6DxgIQyY
	 TwYBlwCSlpJoZBZG/ZWyj3nt4Kogw8pgUCzyO8avNMSZ7jDJaZiZY1bU/8KTzKbdQMG8z
	 msm24Tekz+RyIDcsh2wHCMQo/1gDnJLMfIKGUq7aAMPl+gU6vvL9Vwl3Jl1D6sMx4/Azm
	 YKa96le4VWT1E9iYd5+ht+DJhLnNIxdzFQlhldV4wB+h/8eF/G8qES8HjSkekseiz+kKH
	 1tYdXBNKcJl0EzjdsAiHLrUwVjwe+uR6AG5z8pM3quQLd0uWK1r2OrHvkx6Ru2RtUlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LOnfeGQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEFF606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 09:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DEFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOnfeGQ/
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681e81eb8d5so733504d50.3
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 01:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797847167; cv=none;
        d=google.com; s=arc-20260327;
        b=q8C26JogZhx5Gkjf8fPLaY0FODUh/W+LoncLcTuEcyuUQgD8kDvXNV/cQslL2cE6Fm
         ti9Q5Ep8jRf6ZWA6jNG3Axc2zsZZ2S3EpcOdhKyPf3yxTFge/Gp3V8d52KWZ/hBUjCj/
         adn5zn8ELhM5oQKRV/QMTNGsbmMrSS3NXUvT1A7+2353502GjwFmMMhLn1+9MF8XBFwn
         jCWp29biv0dBqH7Znpkde5yBgRIpwj8VZO510b/8/WKSKRQlaCJ8s77zUZB5qRnYdHRb
         dmC5NNrCJ5+IF667yPPWnblZNExd0VAaLwR42VHhml3jQH7b5+8unelF3Ewpd+g/M7De
         pdqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bJ654FTMC3IsW5FruQwjGgXg53GfDCrPhm4fcZnrKVw=;
        fh=G3GxtGs/2imoeqLXrDf/EcwsINOO/tfxZOW3z5uOd4U=;
        b=SjA/o3SWLlIhGC9PMS/3ulTWIClpz6IIRVZIwqzdH/8T4EJWnKKt/QEFD9rCJmI7AZ
         F1z7a9cZ5iYVrX5Ug41rZCym+f2I5VrQFfS6g9gftWZIcQjpbHBIBKlCxnK4h8srA0ry
         KYl5GGai20Y/prRRncAUVe/3C0rG3Nmhun3bcjC+qZ58bWWL0q4II2bLUDpZohrmR+Y4
         0jrM0vIe5eJshSuTnQ+w/sJTaZx8qX4+BF/4DEd8ori2vy+fjNgAlLV1/2C79O0djH9E
         s92tOXWmDsSrTHtyV6TO8F3W/nPQUHVZZT6WbSzNZQ6rqNuCdLAhsr8e8KxvA+TWM4p1
         /INA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847167; x=1798451967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bJ654FTMC3IsW5FruQwjGgXg53GfDCrPhm4fcZnrKVw=;
        b=LOnfeGQ/FL+8axZ/tUiQLXqlVw05tr+kETfUBDRu0SAS7A7U1rwyqzUtRx/pAFyxpL
         u3nQEnefzMQhcZVVoPtTNcQK9rR/NRLfvof5VZB7b96OX3QUWsCMMEydBD9JPBer89WU
         dEmBOakHMDgB8WFtFR9+afbjvSbb6Z7MLwIOylbEgGJpJLSKTVANE9guJEL2+l+JILun
         aVx9ibyr6hF2i+N2TW7E+UoUMAhM+6jVtoLgVR4hUD5/oVRJ0wr30bQh8zliSY+ZanRt
         dRqaiKml3s/hXNgH9OPle67gpMBLmsWnmi8hHzUqe+/uyinN+uYv/CMXGCyK2CLyCmtW
         zMZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847167; x=1798451967;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJ654FTMC3IsW5FruQwjGgXg53GfDCrPhm4fcZnrKVw=;
        b=hy+HAAKGK2mCvq8NlxHC3jGYI8ulIJ1JKsqX2R8L6IbMmuQJ8c1Fi0FnG2vsESyl+S
         FV5ZhyxH/IBDVJrjbRUUIhmpAT5gWAD5p1ygcwdEXXZUhDZI4dMskYZiVdUYZJ4QhoYk
         IMajPVDFflxgntrAY0Z7nvxA6IX+7wMeNxDGFrVKEidOmvcTbI/7SlTb090NdxR40Tx5
         jzse4g/k9WGWJY5Wkn93td4T2KRkCRXQANvEG4V2t7Ibs0s/DZqVEVaFwLip4OZZlSSL
         ouWeGXU+X7wn40B4HOfg0O7Sh1iy1v2ov71pp3yHK6YLs0XrRchcYmS7wByZkBWFA9kX
         QsdQ==
X-Forwarded-Encrypted: i=1; AL+hErHVRvE+VSIOVkrLdHUFoxH1s+K94dvALmf5VkmjaoFJSWHu7NTWzIeq8B2rWkEgnBhaKtgdVwtkIi/I@vger.kernel.org
X-Gm-Message-State: AB4q+uEVrIXmExXo8c6orYXkgF3MT0QdYaBpMsUYd20gLx0lGIpBou9h
	ppCyC++J/XD22U8qurPK7/b7eBZJ3+rRTJgYA03dtAg/sW8zIb6ejNkDGnGcnFY8/4FeykFJZMx
	Jl3zHuqJ9+j26dcIFwILIUxs6itsj9rg=
X-Gm-Gg: AZFdTZfcbSGJ+38ILZvoD+zgzVBQQASYUv+jzPYwpN+ioh18X7kvAGCaQ4nEE+KY/xA
	BWhuXPIEuRMI9skgmyA+CsdAHgVQZJTI6P0gviN7sTg3WPszF+iWGwnRcwqNdx732lMzA6SARvA
	ujnwJ/duQ+Q24Zjh6Z2qVOTQ/mL1gkMPFINGWeJOmM/L8X1e7zxxwenjYg0lg/n7gUN0ykvm3cy
	PU0befUedpqlAB3SEawkExfAGTEnIQnUuigJntqXWW1C2F/j6sxFzFShGzqTuw6FwxLMGNsk4Rx
	iSp/LQAzmPpaUue2Xe4wb/gFMEFiruKezNmCnidFqCNMJ3qI9pTsLsY4ylwsRmwf7rU3i9/42PW
	45HAIf1FtK74atkG88p/PCAMIaVCmmBy5YhMxA3W0qHdT0xUoxcMtRDzOHwk3KEm3uAAFWcfyfa
	8MJ0L1YwVy/qhulOJLE/sWoOchcFQmF9ijBKBz0luM0JJ1+u4soQxqrMf7NEk//y9ex01iefwRQ
	N6K8BDIf/ZiM0G72nO4BgR7yu9AyfuLRBSRgVQ9Vpt8eHfyfqWH2Y29UI+e3b6Z03hpHD/zI3GT
	cPSFkxw=
X-Received: by 2002:a05:690e:4804:b0:680:a869:9b0a with SMTP id
 956f58d0204a3-681d9f8168emr1548339d50.94.1797847167056; Mon, 21 Dec 2026
 01:59:27 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220223921.262587-1-rosenp@gmail.com> <20261220223921.262587-2-rosenp@gmail.com>
In-Reply-To: <20261220223921.262587-2-rosenp@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 11:58:50 +0200
X-Gm-Features: Aa3M54rGX1rw2Cq_C_ROmBvsPKFD1utMMBkclV9aQuougxwPso-CsMhcauVaqDs
Message-ID: <CAHp75VdJkpGz9F42qsaxARxVKeB89r=+NrPrRGpOQppMDFr0ow@mail.gmail.com>
Subject: Re: [PATCH 1/3] gpio: mvebu: remove the chained bank handlers on unbind
To: Rosen Penev <rosenp@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:41=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wro=
te:
>
> Probe installs mvebu_gpio_irq_handler() as the chained handler of each
> bank interrupt, with the devm-allocated mvebu_gpio_chip as its data,
> but nothing removes it again. The driver can be unbound through sysfs,
> after which a bank interrupt still runs the handler on the freed
> mvebu_gpio_chip and irq domain.
>
> Remove the chained handlers in the devm action that already removes
> the irq domain, before the domain goes away. The action now takes the
> mvebu_gpio_chip so it can reach the bank interrupts; an unused entry
> in bank_irq[] is zero and is skipped.

...

>  static void mvebu_gpio_remove_irq_domain(void *data)
>  {
> -       struct irq_domain *domain =3D data;
> +       struct mvebu_gpio_chip *mvchip =3D data;

You can add the 'domain' variable here and assign it to mvchip->domain
and avoid changing too much below.

> +       int i;

Why signed? And it's local to the loop.

> +       for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {

  for (unsigned int i =3D 0; ...) {

> +               if (mvchip->bank_irq[i])
> +                       irq_set_chained_handler_and_data(mvchip->bank_irq=
[i],
> +                                                        NULL, NULL);
> +       }
>
> -       irq_domain_remove_generic_chips(domain);
> -       irq_domain_remove(domain);
> +       irq_domain_remove_generic_chips(mvchip->domain);
> +       irq_domain_remove(mvchip->domain);
>  }

--=20
With Best Regards,
Andy Shevchenko
