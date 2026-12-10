Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942216;
	b=PKfNpO90a0ODnU/pyf6h55arD/76hOOnVWVKewd2ADfmUEyV3G7X6Q/1DaUyYfc9opKt
	 W6+/5bGV1D71rNQ1NmAXwXpxlw6ECkFXk1vJG+ayaajhA1yJqLupLpMh5eHOJhAMA3xIc
	 a11e9ff0YkH+0s7Pplyya9p7bWiISXeS/JqVornXZlo2t2LzmaqFhJnr+k8yzbf7BlEFJ
	 fxhh0jx0ddDOf2ZJrAsXSBLeCzOWZDWyl/nC3mSJgM/01pgE8Y/ZsnRAvfgWxGrLm4fqZ
	 OrivDkJyUpFj88o0mUo0oe9rUVKKQDWVnzkEMHo5Ve0nVqKnYtSwr66vYQE9IDsTfig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942216;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8VT2XTH4b257jUKM9vcw7rp30n3gbRDm8O+EYj41kNk=;
	b=fWgopU3d1DeWVAW/WecDMZc8O4jV8s2sjk0yS8VcvPRMaPZtjAw6hjQMaz7K1Wmks+g7
	 DwTNuaaBXvbamgLP9ijhYYttnYWozwv26dgm8lBdkqJyymwSKkAMlvexJo9lp9k+PTYbg
	 bPs/zwioJI5ogI1XFIvMLtkzj5TbS0R3WLgdf8jqIu0zLg1WRjOKF77ZyIO2eIeRg9rY1
	 74F3416UK08fnsgwLhWrffBX/W22tlf8taRnWJBCYLJhC4xZyQxw86J9bwS8Rr3l7D9I0
	 uKi1cL8XfNBsc3ULQWuRCxUfYIxgqlmbAFQ3nND8aSo5NHmJ4z3w6CUsvUL1Ar+JuIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNrRs3KH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68C0606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNrRs3KH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3031F00A10
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942216;
	bh=8VT2XTH4b257jUKM9vcw7rp30n3gbRDm8O+EYj41kNk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KNrRs3KH0NQpJbQtpAg+SaUIMyh/zvLDly78IHZOPCJFVXu5VOOmatvUDip3m6lda
	 8Yc4D1LLtci+Ulkjinx/TOhzPI202QMwrBpRxHbtdnrZxPlyTCt5+ydk18TI/nq9Lq
	 RkY/vqcWk3E9MPGoIDAi28eY38Ox4rDxlbEyl6aRLZSq+BOER10Y/FhGkQa2oTD+u7
	 jxVI1nJnTPsRWzWKkUOLN2RMC5YG5w/XVnPLJmCyQOkA3JeyNtgJrpRe7SpAySmxM2
	 Vye5w0n6h05pvGQx7AI+/7CjzLp0BUR5GPI/ULjV7PzZ8P922IhafzF6v1lqXdk8CE
	 +F2voejY768hA==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b00804c30aso953061fa.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:36:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWdZlyZkOwL6gXKADcwjLbWftfubK+RzDiPpK2gqQPWqUd2Kdq4dRHIyNcc2v2sSyUoCXLVlvDiyF3@vger.kernel.org
X-Gm-Message-State: AB4q+uHoLGsbHJDJF2QuoNMSipWdtAsa6uD2z8VWXuGwbrrtlrXFpYJs
	SZqoVK/yeTy0mazUiPlmebWeKqPPpAzkj5cTTMtYMbV78qgTyTwfGeQ8vdU7GQgVQZ6XPJCzMi3
	1PlfFcDnmlozbLJXXOo53124FbtHu9Bs=
X-Received: by 2002:a05:6512:ba9:b0:5c3:9c32:696a with SMTP id
 2adb3069b0e04-5c506e6caabmr18087e87.32.1796942215029; Thu, 10 Dec 2026
 14:36:55 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-4-mwalle@kernel.org>
In-Reply-To: <20261209155314.2686390-4-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:36:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>
X-Gm-Features: Aa3M54oRoitKvaVy5oIb8zGJvq6nTtE0V07r5Oiw96T2z4aesYHms23XQSFao6I
Message-ID: <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ domains
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Long Zhao <zl020895@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael,

thanks for your patch!

On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> wr=
ote:

> @@ -545,6 +556,16 @@ struct gpio_regmap *gpio_regmap_register(const struc=
t gpio_regmap_config *config
>         if (ret < 0)
>                 goto err_free_bitmap_output;
>

Maybe insert a check here like this:

if (config->irq_domain && config->create_irq_domain) {
     pr_err("passed a domain and also asked to create one?\n");
     return -EINVAL;
}


> +       irq_domain =3D config->irq_domain;
> +
> +       if (config->create_irq_domain) {
> +               irq_domain =3D config->create_irq_domain(gpio);
> +               ret =3D PTR_ERR_OR_ZERO(irq_domain);
> +               if (ret)
> +                       goto err_remove_gpiochip;
> +               gpio->remove_irq_domain =3D config->remove_irq_domain;
> +       }


Yours,
Linus Walleij
