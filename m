Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304905;
	b=WD2WwdYQHtgoJg8sk0z4oHeHzkHo++IeQombEiEWyiosaJvyJiKy1ITB4gKKIoMjKEfw
	 RuFKtrCmI5QemlnclgDZztqHHM5dsE9rkARffcuHtR+VSyBD5XwOEQnpxltyXiKsNgIy/
	 jeZPq0atlURGTVlUy9N3HiEC6KvQq3MOKx/p1a9ptzH0me8MtaG6g/9PZ/6PJwzUruKiI
	 178TOGPKAZ/3CnJaTbXg8zQrVjoVIcIhhBu0p19HCmSS2eBemJtMU8N63XhiGUC0Meitk
	 03S88urJLiQp+CJtpK47Q7scARKfU1H47P8cMgahB8a9iLxDarB9RsRESZ03n9LS1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YHT/dajCKTu9uZ7BUDOMUFDT79qFkXg+EXbo9WGvH50=;
	b=h9o73aYqMSnAIpt/S+HMOmSMC19icE4GyQApaubWJL7v2ZIBo8CtyuHhhs6Ts+z/gWP9
	 cOOde5j+wpxu92DP0BM63LGuFD4SXSQDhP0bfNbbZpGtZqKR7F6XyV/VW0/cyg1dYx6Hb
	 8LTdV5AGQY1UgSmaOmZhWFYfmOO8mBTMiBIlgPo7n3zqInPiVYw7tlEoVbFFN0wquftDz
	 4vjUD8brcrN35rmBoIg0f6h/psYVi+SVdDGevOLXCHeOOKsnKdjsa8uvHRA/2yqzci31x
	 u4BH7FWJh+bzrzwaG65vI45+adXeJGnrCBj7G+ucHr6my/M0LmoiplbbMvq6aCTt31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hs7UlqyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E9B606A31F;
	Sat, 26 Dec 2026 17:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hs7UlqyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EF51F000D9;
	Sat, 26 Dec 2026 17:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798304905;
	bh=YHT/dajCKTu9uZ7BUDOMUFDT79qFkXg+EXbo9WGvH50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hs7UlqyGUNHMFodWJbyclSz1pJXHhjmcis5jwxgIwvHqmTkcaoYA/VogerXC8NMZk
	 3HgnzRE6hq3UCmjTpJvBmJHfwNJOiTgCaQ0itzQQtGZ83LAirvjtvvZ4KBKf9/yA/Q
	 oAl8aB8BRSNc+pPNK+yse8dzPwW6GZ4cScRkxB9KPGzDx/r7cfPpwS+HgaXa9sjoKx
	 POS6ZmDeOEagPkA+GGk68kpiFYWY6xDg5A4G70L3WvdW/zuOc2Nf+TgfB0YOzpJMXo
	 tGxP+BO44x2Fa7v7ExxZhn4LMFt8EhgtSWyIbkMceP7PIjyfv5p5vqwt4CwNniEDh+
	 RMYpV+slPVKCQ==
Message-ID: <sashiko-outbox-289112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] pinctrl: samsung: Allow banks with fixed wakeup
 interrupt numbers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226165841.95848-4-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-4-trijalsaha2012@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 17:08:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: samsung: unnecessary eint_fixed_num flag retains global
  eint_num
--

commit a4e91ad39e786d08b567cb693499cc217b7047a5
Author: Trijal Saha <trijalsaha2012@gmail.com>

pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers

This commit adds an eint_fixed_num flag to struct exynos_irq_chip so
wakeup interrupt numbers can be taken from bank data instead of the
global eint_num counter, and copies eint_num from samsung_pin_bank_data
into samsung_pin_bank.

> diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/s=
amsung/pinctrl-exynos.c
> index 6b8ee7c3905d0..5e75564861f49 100644
> --- a/drivers/pinctrl/samsung/pinctrl-exynos.c
> +++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
> @@ -41,6 +41,7 @@ struct exynos_irq_chip {
>  	u32 eint_pend;
>  	u32 eint_num_wakeup_reg;
>  	u32 eint_wake_mask_reg;
> +	bool eint_fixed_num;
>  	void (*set_eint_wakeup_mask)(struct samsung_pinctrl_drv_data *drvdata,
>  				     struct exynos_irq_chip *irq_chip);
>  };
> @@ -728,8 +729,10 @@ __init int exynos_eint_wkup_init(struct samsung_pinc=
trl_drv_data *d)
>  			return -ENXIO;
>  		}
> =20
> -		bank->eint_num =3D eint_num;
> -		eint_num =3D eint_num + bank->nr_pins;
> +		if (!irq_chip->eint_fixed_num) {
> +			bank->eint_num =3D eint_num;
> +			eint_num =3D eint_num + bank->nr_pins;
> +		}
> =20
>  		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
>  			bank->eint_type =3D EINT_TYPE_WKUP_MUX;

[Severity: Low]
Does struct exynos_irq_chip need the eint_fixed_num flag instead of
converting gs101 to fixed bank->eint_num values?

gs101_wkup_irq_set_wake() is the only reader of bank->eint_num, and
gs101 is the only existing user (12 wakeup banks across gs101_pin_alive
and gs101_pin_far_alive).

Keeping the global eint_num counter maintains two numbering paths and
leaves gs101 sensitive to probe order, where probing far_alive before
alive selects the wrong PMU wakeup mask bits.

Populating eint_num on those 12 gs101 banks would remove both
eint_fixed_num and the global eint_num counter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226165841.9584=
8-1-trijalsaha2012@gmail.com?part=3D3
