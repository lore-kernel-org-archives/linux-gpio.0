Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634893;
	b=OeQH0D8HYlvJJqGcYBWopKj0vUsvvbJCAiw1COD/AeXpsGAXRobVnwR+cGBhbBB3s+Ua
	 hU+1RHOCYoxBCqqwfGh0YvyW3byPXb4f+dXtDx8VZ8CF7yFMsR9wKEUTKpgyL4od8SWcP
	 PKdeTivwEh8hOODkCdvD1LnuiVpYUOTdvPugBJdF7csP2OsVc2cBTWzL2/1dJiUpcid+s
	 gt3rmdkvIgTbH/raQ1Ug5QQSLpUqZl7DS3vn8jWLeHye0ltXhrbcOSEbP0YuH09pMCagp
	 h0ysoqs4b4Tk10TmeaMamKnDqNZRxk69BYY/AnzCE3aSTkb1cHTzMajj+1DnQga0fUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rziqZUdjKTZ1KXXAKz2wsNJT8Q/EXgTAhAygi81IQiQ=;
	b=VRXUV0SAytdDd4k4bZwcTF+6gRvC/xvekgluc5QTs8zbY4yfqTd9O+WuH7RsBrFaWhwk
	 wjzOoj50N5o6AnQTif+kDXaL08ef9IrJbeosU1fjPAC5km8qyYhoOmYnx24oUP7jzOZXe
	 4dK5VTOmxVBkn4YLhbnLhnS7NPScuxhL343O9GH0l8sOxyfqWs9NOqO5IrzO+AW2OIZVQ
	 AfSAMxMFW93L17PAPEsCCVCnM0ADUuQQF1mctxa8b9gH0tGbe47q33yXaz90VK9m/5+iM
	 vZEi6Nu/wcIfXIKPs6yz3G6dDYpfdWZSjoiFt5434NpAmOSXcSuQGdEOfG6hBCxUbOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gd3tWKDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0731606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 23:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0731606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gd3tWKDi
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2881902a12.1
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 15:01:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797634891; cv=none;
        d=google.com; s=arc-20260327;
        b=fb7FvPWUoXgbzxWlQLcE1SOuFLFJ53BJ0zwdGpcxJd42RILYQFr7dORH0rMERmAvct
         R5Niy+GffYaKuFs8O2G3oCBAk9cUZAbpbR+sWPgeLZjYS1RfTPYpZBpJcnVfiNh8PP1R
         i4RJUy8Z9ZbELq0OJXvUiX5sQQuNri/mhUkGtytfb1tOB39Q6MQ7Jk3vGr3YNE9+GwmR
         QmabhLsZHdMzChU32ZJE4cz+KMux3X0+OIRdThzHSuxwWfMA0wyKb+UPQ4eqX1pEf++f
         QGgIM4l6etDP1aCkCTvXRFu/NV840F+nSSHLFUujRqKwZsUOPAG7PHgGwimsOzOoATMX
         st1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rziqZUdjKTZ1KXXAKz2wsNJT8Q/EXgTAhAygi81IQiQ=;
        fh=6gXFHOjOAm3F1zyu/YltwKkraLGhkNNW2nhxsIArLPE=;
        b=HwaWgnyW4V/6mlI3L6Pxqea4d+Tfb5w4cCSuKMlysTFb8RzjQp8s5b7X5eGg85vCmO
         c94ZUOj/qdYmBYmMOeAgCN0JqViFGiei8Bhnvan3FrzXq5ek3Cl1fyoKo7V5RJwESPii
         bTIFMzyBjbXcqNM9Fj388nksl3L2H1/QEc1ECWe3x2mwtvpZZVAQHKxBTZv1yWOj2RHl
         YLl9crkpKm0BvaR631YA68y2t/HTyukUHLNHexPG82z4talHQaSpJ7a43CJjGLFoa0Gv
         8B4uhRLbq6eHE32kgBTXn0GwbDw1C0nm6pDNIrDE2XezdaFun5OZ+dmn+hBBX3pEl8lm
         MDSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634891; x=1798239691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rziqZUdjKTZ1KXXAKz2wsNJT8Q/EXgTAhAygi81IQiQ=;
        b=gd3tWKDiJOKCOJdXeJEnOMuwY3HE4XiJzfE4N63JAz0g7H5vGTznBvHtZR/OwBJBFX
         pY9joOeh0x4k1yBh5qiF2fTWol8XUWKq0EVnpkIeOwSXMGvJCo5zj1BxhhQDVD8hNqxu
         HvSMXKBkzng+Aa+negIdo80qRHYwnMCzBUgePxyd8fVWyvdWc2vFSuQB7TT2iFVqPsYk
         THICJpgd53tXdo5s4QPjjYvWC0n9/gKsY6ih6CFXjf30A0rRQGfvpFtZ8q82IiNoReWP
         2CdkSkB1e5ZRSOQiT7Axj3UV114SSCbM8RKeBjghap3yR5SZCG7lCQgfKeTD2OUTsj95
         dnYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634891; x=1798239691;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rziqZUdjKTZ1KXXAKz2wsNJT8Q/EXgTAhAygi81IQiQ=;
        b=mViG/07Xfn1u0CPL6TKGhkg06AID802ape+cNTo3WaFHWK/hFCcW2mxleOU0CaqHWe
         JQ9j8/g85sn2CfCsF85htIqy381pLnLfHaqSpZDfJJgDPAIZxzoC4dia8WQi9g4TDHlV
         ffSl0ClXHxONcfc3ncWV57EuACQD80dCeVpfFRFIRKsb/15ULl8KUBYrKrS41sDUZ7In
         hNw6EJ8RreTHhLCfcOxxdSvs+662C8ORLGngdee3XjcmjbjWyGQmBEKcr6LB4CBxi6Gi
         5tIhaDAgoLcnnbEuoFkSuHtqSuHokKu2VOb7UTScbQDZgrA1SlpF0PiGaxW1sL8Ug/fO
         IkBA==
X-Gm-Message-State: AB4q+uF6ydJcO19pPQ5umTuk9oYWxjWCcc8VqkFAqBPojHnb811ucRVa
	iNdGdMMiQINroy7+epWihwroRbo3SDPL7e3ukpy9zGTlFdtLZLU6GwDEBhcayE7zwHFw09iQdLj
	aVzegJAEhF0+xFUA1SZxraTG7/H5zmosJUg==
X-Gm-Gg: AZFdTZcLffDQ+bj+eu9YCSL/hC42TOpuAu2FF1obggTJHA4FZyk+sFrRXVEGjvfIpQz
	ZHOVNmU3+7a5on2S00MEK2Usl44nh0nEadphIrel9TBG26zhBPIa7XZOlN4woHvRxpPbSVcuPEq
	LnuGocBQdtXe4lsFLy2bMs3oOC21KxLyXvEsN3ahj9CTeu/eSLXmWuaTfndOnXXgv3ZUzv6v70q
	SbKM7vCfiqFSPGXP3LBiiIfT91kEousBPnq+EgoesaYC/XcNOPngIBqpGMY+NYsCGzv6xLTq61R
	6FtX5QPw+o9ipnGVQFO6Fad2jsuQflXJYteTt5UdXJARijfc6YxZ+6ufP1zVLYbqoatv0AgfW+E
	z6raL27D+m1bi88XJ92i6Ce1YRRiM/VH4Jqvr06SnI6NEqjLjPBcsmD/cht7V356puOQxETQmWY
	tohM7urJBZQ+e2XrzmUneS2/nbHpMsVFAOl6oeYSSJLQRVaYl2LMrT3Ogfz1rRHs6tVYlu/2ox3
	QgJRNtbxIKEVJWCbh93wUckUUFFp0sFH5BQfFpJkYyCfzKoHPNqC2iu6q80hI7yUVWEnve9SWlw
	Xyi8gckZgVqDI42eRoKUrOWCP1djVcE=
X-Received: by 2002:a05:6402:2744:b0:6ba:7be9:ad85 with SMTP id
 4fb4d7f45d1cf-6cb36341973mr4140049a12.29.1797634890804; Fri, 18 Dec 2026
 15:01:30 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217051926.846979-1-rosenp@gmail.com>
In-Reply-To: <20261217051926.846979-1-rosenp@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 18 Dec 2026 15:01:19 -0800
X-Gm-Features: Aa3M54qVi2aeRP_DuP8LIIAJOSbJwLr8GOQ6GQjZuC8lZp-bZXgLjGahmawM7O4
Message-ID: <CAKxU2N-sfRem6KpY9HY4vDDe6pifisVqNrh4W1dv9ohpMy9-VQ@mail.gmail.com>
Subject: Re: [PATCH] gpio: ljca: reduce struct allocation
To: linux-gpio@vger.kernel.org
Cc: Lixu Zhang <lixu.zhang@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:19=E2=80=AFPM Rosen Penev <rosenp@gmail.com> wrot=
e:
>
> Convert connect_mode to a flexible array member to avoid calling
> kcalloc and to combine the allocations.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  v3: remove counting variable. use devm_kzalloc_flex().
ugh forgot to add v3 to the title.
>  v2: add counting variable
>  drivers/gpio/gpio-ljca.c | 14 +++++---------
>  1 file changed, 5 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/gpio/gpio-ljca.c b/drivers/gpio/gpio-ljca.c
> index 53cae92f1743..e7c4ea8d183d 100644
> --- a/drivers/gpio/gpio-ljca.c
> +++ b/drivers/gpio/gpio-ljca.c
> @@ -63,7 +63,6 @@ struct ljca_gpio_dev {
>         DECLARE_BITMAP(enabled_irqs, LJCA_MAX_GPIO_NUM);
>         DECLARE_BITMAP(reenable_irqs, LJCA_MAX_GPIO_NUM);
>         DECLARE_BITMAP(output_enabled, LJCA_MAX_GPIO_NUM);
> -       u8 *connect_mode;
>         /* protect irq bus */
>         struct mutex irq_lock;
>         struct work_struct work;
> @@ -72,6 +71,8 @@ struct ljca_gpio_dev {
>
>         u8 obuf[LJCA_GPIO_BUF_SIZE];
>         u8 ibuf[LJCA_GPIO_BUF_SIZE];
> +
> +       u8 connect_mode[];
>  };
>
>  static int ljca_gpio_config(struct ljca_gpio_dev *ljca_gpio, u8 gpio_id,
> @@ -405,22 +406,17 @@ static int ljca_gpio_probe(struct auxiliary_device =
*auxdev,
>                            const struct auxiliary_device_id *aux_dev_id)
>  {
>         struct ljca_client *ljca =3D auxiliary_dev_to_ljca_client(auxdev)=
;
> +       struct ljca_gpio_info *gpio_info =3D dev_get_platdata(&auxdev->de=
v);
>         struct ljca_gpio_dev *ljca_gpio;
>         struct gpio_irq_chip *girq;
>         int ret;
>
> -       ljca_gpio =3D devm_kzalloc_obj(&auxdev->dev, *ljca_gpio);
> +       ljca_gpio =3D devm_kzalloc_flex(&auxdev->dev, *ljca_gpio, connect=
_mode, gpio_info->num);
>         if (!ljca_gpio)
>                 return -ENOMEM;
>
>         ljca_gpio->ljca =3D ljca;
> -       ljca_gpio->gpio_info =3D dev_get_platdata(&auxdev->dev);
> -       ljca_gpio->connect_mode =3D devm_kcalloc(&auxdev->dev,
> -                                              ljca_gpio->gpio_info->num,
> -                                              sizeof(*ljca_gpio->connect=
_mode),
> -                                              GFP_KERNEL);
> -       if (!ljca_gpio->connect_mode)
> -               return -ENOMEM;
> +       ljca_gpio->gpio_info =3D gpio_info;
>
>         ret =3D devm_mutex_init(&auxdev->dev, &ljca_gpio->irq_lock);
>         if (ret)
> --
> 2.56.1
>
