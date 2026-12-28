Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501644;
	b=xjM1aMTMd8VCrMMsu2kBMyq3Qg17ogMtCesj9CjMD5uE53dceeNiCSrEfQBhIO69TJa0
	 Vvs/7x89/rR0aJoPCJf6JSGuDO0cnJhXRZu8zEwhlh0vd2+DrnuFLLNDlMq7vzSwsr+vh
	 UmwFGOW8FipvGknwes8xLMDxr4e6Zl9fkWL7YgWs2+RaOZkC9sz9RkLpsIo3x9Ar1GLRE
	 gVcRxFnriqMIG1KADxcsO1k/ncw3/15lsV1mKNAhnmITbEgimNJ5CIY0gGQdZyPibKC84
	 0SdVIyZeoICNBGqVJy5+3q8qvD+p4LsL7ORe6qEAKFFZBWxXkSHirmAaK6V+t/60Lpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4nA4o1TLiKFpayoVFjrfrMMq/9Rvnc6dmh8SAFRXQmg=;
	b=viMxIuApXDHJbv7JybMfunI/yE80Z9YtWFZgX06a/XvdoVd7Ffq0HaU6nIqD3Xmw0v4u
	 5XyMT8Uu0OA338Gdnle36k5/WGUimAiP8smNlWRJrE3QJzsDRiR7gtyu8hNiIhd4N0noo
	 iaRQgymbYbnGBoQV49Sy18dWg6vj9KszoLVZ85eVdMnImAQWOO/KPsVQYSVKulBYMqeCD
	 9zJxVVF/YjG+pEyGKPDrIYmtLmzsphtrJLILlpVfGJiNIZTrDpFyfLP9pgV8SykF0zWUl
	 DZ6IcGrypSgLIaqp6WX/cHUpwRlZYttbUhqFWXhi0obCkLs479WvPDi37En4D7ym9FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbXzBMhv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D024C606A682
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 23:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbXzBMhv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3B31F000DB;
	Mon, 28 Dec 2026 23:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798501644;
	bh=4nA4o1TLiKFpayoVFjrfrMMq/9Rvnc6dmh8SAFRXQmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DbXzBMhvBnF2XoYPRVyuMyeDwM0l5mLylTSj+puusKVb113XSmSRMfnZtA3BZUvdf
	 SNhl11AE+EY1jgfZlSUynd+SjncTiMwKZmXkanlCHXbIRjJ+HS+fkQGEWcNI4GP5Hp
	 3lX2/n55tfhbylUg5d4SDizbC3lg6ZqgcJwaz9RuSSpthskSH5DEbNsbPdYjwCufjZ
	 6+Kbake2FWTqkGrfPo0teRtWdwJI/fU75ITaquV48I14QCUHjARslRE3rfBZ377Ebq
	 2HET2yqzw8YRtAcMK0JGiV/swbTuh8AyOW5jefu3XO40KzW9+YPiY1Iw+KFbu0BOiG
	 XxA3ERYerWnRQ==
Message-ID: <sashiko-outbox-290997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] pinctrl: amd: Don't lose INTERRUPT_ENABLE over
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lenart Kos" <koslenart@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261228233641.171128-1-koslenart@gmail.com>
References: <20261228233641.171128-1-koslenart@gmail.com>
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
Date: Mon, 28 Dec 2026 23:47:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: amd: unsettled MaskStsLength window in suspend
  debounce loop
--

commit a9aebe917e649589453773d22e1154c5a5d581ee
Author: Lenart Kos <koslenart@gmail.com>

pinctrl: amd: Don't lose INTERRUPT_ENABLE over suspend

This commit moves GPIO debounce clearing into a second loop in
amd_gpio_suspend_hibernate_common(), after all pin registers have been
saved, so saved_regs[] is not captured with INTERRUPT_ENABLE masked.

> diff --git a/drivers/pinctrl/pinctrl-amd.c b/drivers/pinctrl/pinctrl-amd.c
> index 7bc8505d64874..5ce68b13151f9 100644
> --- a/drivers/pinctrl/pinctrl-amd.c
> +++ b/drivers/pinctrl/pinctrl-amd.c
> @@ -1069,12 +1069,23 @@ static int amd_gpio_suspend_hibernate_common(stru=
ct device *dev, bool is_suspend
>  				  pin, is_suspend ? "suspend" : "hibernate");
>  		}
> =20
> +		raw_spin_unlock_irqrestore(&gpio_dev->lock, flags);
> +	}
> +
> +	for (i =3D 0; i < desc->npins; i++) {
> +		int pin =3D desc->pins[i].number;
> +
> +		if (!amd_gpio_should_save(gpio_dev, pin))
> +			continue;
> +
> +		raw_spin_lock_irqsave(&gpio_dev->lock, flags);
> +
>  		/*
>  		 * debounce enabled over suspend has shown issues with a GPIO
>  		 * being unable to wake the system, as we're only interested in
>  		 * the actual wakeup event, clear it.
>  		 */
> -		if (gpio_dev->saved_regs[i] & (DB_CNTRl_MASK << DB_CNTRL_OFF)) {
> +		if (readl(amd_gpio_pin_reg(gpio_dev, pin)) & (DB_CNTRl_MASK << DB_CNTR=
L_OFF)) {
>  			amd_gpio_set_debounce(gpio_dev, pin, 0);
>  			pm_pr_dbg("Clearing debounce for GPIO #%d during %s.\n",
>  				  pin, is_suspend ? "suspend" : "hibernate");

[Severity: High]
Can this second loop still clear INTERRUPT_ENABLE in hardware on a
subsequent debounced pin?

When two or more saved pins have debounce enabled (including GPIO #2 and
GPIO #4 in the commit message's own probe dump, where 0x51ce0 has debounce
enabled), clearing debounce on the first pin starts the MaskStsLength
window during which INTERRUPT_ENABLE reads back as 0 for all GPIOs.

In the next iteration, amd_gpio_set_debounce() does a live readl()/writel()
read-modify-write on the second pin without waiting for MaskStsLength to
settle, so it reads INTERRUPT_ENABLE as 0 and writes 0 back.  That leaves
the pin's interrupt disabled over suspend and breaks wakeup delivery.

Releasing gpio_dev->lock and returning from suspend_late while
MaskStsLength is still active also lets concurrent hardirqs in
do_amd_gpio_irq_handler() or subsequent late/noirq suspend callbacks
perform a pin read-modify-write and write INTERRUPT_ENABLE back as 0.

Polling for INTERRUPT_ENABLE to read back as 1 while holding
gpio_dev->lock after clearing debounce, as amd_gpio_irq_set_type() does,
would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228233641.1711=
28-1-koslenart@gmail.com?part=3D1
