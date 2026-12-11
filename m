Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996589;
	b=sg7W9raFS0qERHuuM0NXuawEvxZxRZQauni2aUeg3u+HMbBj5KnI2CgRJcS1uWHTlymV
	 IN7ERymB128YS3dtx2yBR3Vdp1AAgSK8ZZFewCuUJQMD3hMbJTsEOTkLjxybjkTsu1Bh5
	 bEuxhwmwW9LmK+rVHzzKq5+Oq61+lZktyVR2i04uXHFVo4HO2uqHPsuJBSn6zP/YX96qQ
	 upwAfHBA7DTr7x1f0Ua4XZR/K+xEr+b+rraAKz/PO7NJKImhGfax6kPqqd3MjA3Njw6Xn
	 d3DFHmZK7vspWFt2YefEwvX9BVraEV3dmwXbSpcmHjY+/yWkEALzg7s9Ea+fibRP05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rf4Vki/phmvy9tecq7PUJkIAqsrLWactwVIMYiPuO2Y=;
	b=h8zV5kzjhlhrMcvbO02IqaGA/RPrScCjXY/2ix+GFmqB2+qtyMQDhA2s0Fvh/WQ87fCl
	 ctWF8j31Zn+bFglG6pueT2tkQNbcT+vQC84zwtO5UcuSjWWoYFFDLsCIiVrdevSxhYrt+
	 lZ2RjYf0n8mkV0WysBB4hJbR4nrfj/kZNZQWLEER7Pt/AAhrCN+sU3cHTc3J9mH66CjiK
	 0gLguWdl4AhVmPhjJNIqKNJ+k2AmRZGti9cz6UBQyXLbhFdijZFjxdcgQcSFrNrBv5QmB
	 r+K8/guFQWOBBS6kcPrUKo4ExQvKZQQL0uY8XXV3kUa+qJSXgQnJyqagJCimTMuHSqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOUON2vZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB6F606A680
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOUON2vZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 165D51F0092B;
	Fri, 11 Dec 2026 13:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996589;
	bh=Rf4Vki/phmvy9tecq7PUJkIAqsrLWactwVIMYiPuO2Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dOUON2vZxG3ufhtE8yFUbaQkp7wmCZEzFSH11+Bmlis0OewIpYTuyT7JEKyPrzhPO
	 RaWUJoz/O/cq21yNrNG/hXxtuzzloaudSWiiouD131QkeiwLcUdMf9d3qxXmBuVj+P
	 ELrnioWAW0YKrlljyMgLfMDENRiLXs2nG9GFbDmg5sJ9/RfkapDl9TMzqRZAz9KE2d
	 xpVY9dG2RfnioW2VoGlvqKmIw51cJEHanP6Upc1TYX+xV65TUgkpifTIFeaWxf0LKD
	 87zlL0qSvTVAt76IDixxiibdjEyTL7S3mDeA5rEqsKakJcYpz4f89sOK9N7E/j9FAD
	 /dctDgtz3QF4w==
Message-ID: <sashiko-outbox-263545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: mt7621: install chained handler after probing the
 banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-gpio@vger.kernel.org
In-Reply-To: <20261211132749.1379614-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211132749.1379614-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 13:43:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mt7621: unbalanced chained IRQ uninstall on probe
  failure
--

commit b61c453c22486dd8f9d7ef188a0c6f934f518b84
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

gpio: mt7621: install chained handler after probing the banks

This commit moves installing the chained parent IRQ handler and setting
IRQ_DISABLE_UNLAZY out of mt7621_gpio_irq_setup() to the end of
mt7621_gpio_probe(), after all GPIO banks have been probed.

> diff --git a/drivers/gpio/gpio-mt7621.c b/drivers/gpio/gpio-mt7621.c
> index a86f6b1060fc8..99cd7f0f45fc0 100644
> --- a/drivers/gpio/gpio-mt7621.c
> +++ b/drivers/gpio/gpio-mt7621.c

[ ... ]

> @@ -482,6 +478,12 @@ mt7621_gpio_probe(struct platform_device *pdev)
>  			return ret;
>  	}
> =20
> +	if (mtk->gpio_irq > 0) {
> +		irq_set_chained_handler_and_data(mtk->gpio_irq,
> +						 mt7621_gpio_irq_handler, mtk);
> +		irq_set_status_flags(mtk->gpio_irq, IRQ_DISABLE_UNLAZY);
> +	}

[Severity: Medium]
Can mt7621_gpio_remove() now uninstall the chained handler on mtk->gpio_irq
before it was ever installed?

mt7621_gpio_probe() registers mt7621_gpio_remove() before the bank probe
loop, and mt7621_gpio_remove() clears the chained handler whenever
priv->gpio_irq > 0.  If mt7621_gpio_bank_probe() defers in
of_gpiochip_add_pin_range(), devres runs it before this block is reached.

That unpaired irq_set_chained_handler_and_data(priv->gpio_irq, NULL, NULL)
enters __irq_do_set_handler() with handle_bad_irq and is_chained set, calli=
ng
irq_chip_pm_put() without a matching irq_chip_pm_get() and overwriting
desc->handle_irq with handle_bad_irq.

Registering a separate devm action to clear the chained handler right after
installing it would keep install and uninstall paired.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211132749.1379=
614-1-yuanfuxie@stu.pku.edu.cn?part=3D1
