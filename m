Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745860;
	b=btHu58f/87Kf9hmj3tLfvhQbltny5FggEKBQqjzdHWUlidH9+K7bak8Nl9rjsdnmC9HX
	 9gk1ytJMGMFm97YeMxarQTaKqHQoJc3Uyc0pxsObXQNX8e6dl9BKxqzOptZL4iFcS/ud4
	 H5vHL1VauMxwKv/HvMgdisRTbJdqREltpUJ3flagQ7hGrBrs9DJYHkZ9FvlfJrqVtel8k
	 9dt8rXmjJsj/lcINIwdCfp4BFY/471CIq2/2BnqBNNb5M5V64XVr9H9iWnU0LWOfwHdFs
	 njzDOGzOaanwJxFeiHET2OLGZpiLHjldIyhqM5a0IsYDEyRkULkN8GLI2Crykt4eXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D4jXQ7wiiB2+2o2debD+n/0QvR+OgrtcDQOmSOVr5yU=;
	b=cUK6bWPhXpW4LZY26lS9AjG0rnkAWBmi/XFo/Ev/akzoNvY2Zk5kHTQ44898eJjcBe/Z
	 XuzoHYYis4Bz7UQiopzlE7Mo+cW6nm8DUlUv7PJomr5z72XW6wA4QfdM3vbbjjSNzylHw
	 UA0iapDtVA7064yA7c/An71jar4Waxhhw0hj8wFjxFiDCtvLsN/0Vtj6Qq85kZP4dHgp0
	 bReNO9vBXeyZQPCqtMT7QETXpvYFWPCt5VG6TEqmacdDV2gRI0KoX0F3WjTwuwjTSDByr
	 fGSxS0vqaOjvwHbdOOKOXAO/BIwH8FSijHgkvwyaSFra1Op20lSZ4LrLnx06Con8L2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzcyCKY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C91606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 16:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzcyCKY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B5B1F00936;
	Tue,  8 Dec 2026 16:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745859;
	bh=D4jXQ7wiiB2+2o2debD+n/0QvR+OgrtcDQOmSOVr5yU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JzcyCKY61Xa9E0fker2hfWNtUa7q8wJyLZT7OCEmUnAscQBKVhhKSz3wvgaCQTNYI
	 vgsOy37nwNQjbbrTfMjyn1NlegGIE7QP3QzRKum2qItwR9Aqt8FEyCOfJ0GtaV6dmc
	 WxK1N2hCE7UnlDFdEaZ9v49xPSeWVIZvXhrx8fzF7z6LH+CPDzHJnDOkQPWrWe5qgi
	 PTYun8aMBMoPfnP+z1zqehRhn43t43oxTcvh/i94aRsLR+RTuaekk3d30Exr9Fok/e
	 OA2of4BIV6RSclgmokXo9gJth6NxvvPE1LjlnJ+3+Gr9WF/SU8uafOHeZrMr5zKZHD
	 Z9GtuTefh45/w==
Message-ID: <sashiko-outbox-256981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/11] pinctrl: sx150x: Register threaded IRQ after
 adding GPIO chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261208153145.1241156-12-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
 <20261208153145.1241156-12-lee@kernel.org>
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
Date: Tue, 08 Dec 2026 16:04:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: sx150x: undrained reg_irq_src after late parent IRQ
  setup
--

commit 18509cff1c2532b51a18d4d9b8437b9a8625c41a
Author: Lee Jones <lee@kernel.org>

pinctrl: sx150x: Register threaded IRQ after adding GPIO chip

This commit moves devm_request_threaded_irq() in sx150x_probe() after
devm_gpiochip_add_data() so that the GPIO chip and its IRQ domain are
registered before the threaded IRQ handler can run and torn down after
the IRQ is freed.

> diff --git a/drivers/pinctrl/pinctrl-sx150x.c b/drivers/pinctrl/pinctrl-s=
x150x.c
> index 76c37c0c2407c..4e1c8c2ad520c 100644
> --- a/drivers/pinctrl/pinctrl-sx150x.c
> +++ b/drivers/pinctrl/pinctrl-sx150x.c

[ ... ]

> @@ -1289,7 +1289,13 @@ static int sx150x_probe(struct i2c_client *client)
>  					"unsupported irq trigger type %x\n",
>  					irq_type);
>  		}
> +	}
> +
> +	ret =3D devm_gpiochip_add_data(dev, &pctl->gpio, pctl);
> +	if (ret)
> +		return ret;
> =20
> +	if (client->irq > 0) {
>  		ret =3D devm_request_threaded_irq(dev, client->irq, NULL,
>  						sx150x_irq_thread_fn,
>  						IRQF_ONESHOT | IRQF_SHARED |
> @@ -1299,10 +1305,6 @@ static int sx150x_probe(struct i2c_client *client)
>  			return ret;
>  	}
> =20
> -	ret =3D devm_gpiochip_add_data(dev, &pctl->gpio, pctl);
> -	if (ret)
> -		return ret;

[Severity: Medium]
Can this new ordering permanently wedge interrupts when client->irq is
falling-edge triggered?

Once devm_gpiochip_add_data() publishes the GPIO chip and its IRQ domain,
an early consumer (such as a concurrently probing driver) can unmask a
child GPIO line before devm_request_threaded_irq() arms client->irq:

CPU0                                CPU1
sx150x_probe()
  devm_gpiochip_add_data()
                                    request_irq() on child GPIO
                                      sx150x_irq_bus_sync_unlock()
                                        unmasks pin in reg_irq_mask
                                    <GPIO edge latches reg_irq_src,
                                     asserts NINT low>
  devm_request_threaded_irq()
    __irq_set_trigger()             <-- clears parent edge; NINT stuck

IRQF_TRIGGER_FALLING is supported and is the default for
IRQF_TRIGGER_NONE.  If a matching edge arrives in this window, the
expander latches reg_irq_src and holds the active-low NINT line low
(sx150x_init_misc() sets SX150X_789_REG_MISC_AUTOCLEAR_OFF on SX1507/8/9).

When devm_request_threaded_irq() then configures the parent IRQ, parent
controllers like msm_gpio_irq_set_type() clear previously latched edge
status.  Because reg_irq_src is never drained afterwards, NINT stays low
and no new falling edge can occur, wedging all interrupts on the line.

Draining reg_irq_src (for example by calling sx150x_irq_thread_fn()) after
devm_request_threaded_irq() would clear any event latched during this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208153145.1241=
156-1-lee@kernel.org?part=3D11
