Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903778;
	b=y0e0ZYiy0wYHEs2ky0+6lsN2QQ2gjUPzES7vskIICtlds7RwVQk3iOZ3STrRIFarYaEJ
	 JbU0kuPFGV21YZU8PRUwF4o/npCN0uQbvxe2PIbVW09+1xKizzWYvAdyPf2Fwc36f5EnR
	 fKf9BKwHEy3kjEskE+61kY+tQsNibMgCJDNuohI6iiv9Ic3DWqHTqyjNldbhW/ACqAjel
	 /9TLA7Q/f24edQpa7FW2xsGSrO7casdHQZ4F3cEPMDi+TvKjXtobHIzBVSz2Z/Alqmj+H
	 fpzE80cmN1JUeOdWxjN5/RZ/qhRgT8/3yCFR09DoBgRnF8dVIxxTU/YE2bfND6ZObag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AeiRudFcw7hDnbiMW7GhXRmyP/M1Gzt9p3jj3nCSAqQ=;
	b=KLa63fiaAbaooiIhz5NZ6TKNfOmLcpP/iIxbtiUuRe0BPtaWE6AqFd5OWfl9Y7cE1cFN
	 GfWrK7xPtwZmouQlOK59ZM8voNBXXlWejrMMZjmcGDYVdGlIzga0twUeNI8ylm0MUZw37
	 Ent0Vnhpji7fvQCgXrSbtb7jP7TfTOKofoGHmmFLSF6Ezcm0eN4sYnNE1YUNNIn91+bkv
	 MAftSvL7AAMR2jetn5T1zu0tsePyZG6iy2zRqk/nkhwYzEV/+B9jE0KgexLLz3Ni/7Ciy
	 WOHfMTOMdBLZzJEKV5mf6agqxfrl4ITgThoLA5t2+Puf8Jf2vtOudtapW7Xh5fhPMOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIZccIqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10005606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 11:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIZccIqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBF4C1F00936;
	Thu, 10 Dec 2026 11:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903777;
	bh=AeiRudFcw7hDnbiMW7GhXRmyP/M1Gzt9p3jj3nCSAqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HIZccIqCAyoJFmZB7fNmUDiQ8TK6MclsQlt4YlBWzPE27XOJQznWNiYGwI5q31/Vp
	 VmLv9TG6/FTUpLxYxBCF0+kbcwLpD9MJck2Y+AWRWfKBB+Tu3/9ikG/3FOBQwLs/2p
	 /140o+iCj5aA16PCXcqNUmy14I0AvJS/ESgP372CNO1r3yaIXiIJlKGXc2WwOZVZMz
	 0R0TzFT4ejRJDVtftWTq1TThqaatWncU1opeYaxBjUXgLFyWf5aWsUa2+d970DI8pA
	 7L65tyhNex1b4x7wJnWppIoxn6MVZjvj900JGGlA/M7CVDLIz5KaIqYC3k51IdOUP7
	 aTakEFJ2MmXHA==
Message-ID: <sashiko-outbox-260958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] pinctrl: samsung: Detach chained IRQ handlers on
 probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210113833.117434-2-liguangshuo@mail.sdu.edu.cn>
References: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
 <20261210113833.117434-2-liguangshuo@mail.sdu.edu.cn>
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
Date: Thu, 10 Dec 2026 11:56:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: samsung: race re-unmasks combiner IRQ in
  samsung_eint_release()
--

commit e2266202c85dc732dd42908374a4078bb86c0c0d
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

pinctrl: samsung: Detach chained IRQ handlers on probe failure

This commit records the parent IRQs installed during EINT setup in a
devres resource so samsung_eint_release() detaches the chained handlers
and clears their handler data if probe fails.

> diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/=
samsung/pinctrl-samsung.c
> index 646d3990152fa..0fa4ebe4c1905 100644
> --- a/drivers/pinctrl/samsung/pinctrl-samsung.c
> +++ b/drivers/pinctrl/samsung/pinctrl-samsung.c

[ ... ]

> @@ -1253,6 +1255,37 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctr=
l_drv_data *d,

[ ... ]

> +static void samsung_eint_release(struct device *dev, void *res)
> +{
> +	struct samsung_eint_handlers *handlers =3D res;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < handlers->count; i++)
> +		irq_set_chained_handler(handlers->irqs[i], NULL);
> +
> +	/* Chained handlers run in hard IRQ context without IRQD_IRQ_INPROGRESS=
. */
> +	synchronize_rcu();
> +	for (i =3D 0; i < handlers->count; i++)
> +		irq_set_handler_data(handlers->irqs[i], NULL);
> +}

[Severity: Medium]
Can an in-flight chained handler leave a parent combiner IRQ unmasked in
hardware after handle_bad_irq() is installed?

On SMP Exynos5 platforms such as Exynos5250, wakeup banks gpx0 and gpx1
use combiner_chip as their parent IRQ controller, which implements
irq_mask and irq_unmask without irq_eoi.

If a wakeup EINT fires after exynos_eint_wkup_init() installs the chained
handler and probe then fails in samsung_gpiolib_register() or
pinctrl_enable(), exynos_irq_eint0_15() can race with
samsung_eint_release():

CPU0                              CPU1
samsung_eint_release()            exynos_irq_eint0_15()
  irq_set_chained_handler(..., NULL)
    mask_ack_irq()
    irq_state_set_disabled()
    desc->handle_irq =3D handle_bad_irq
  synchronize_rcu()
                                    chained_irq_exit()
                                      combiner_unmask_irq()  <-- re-unmasked
  irq_set_handler_data(..., NULL)

Without irq_eoi, chained_irq_exit() unconditionally invokes
chip->irq_unmask() without holding desc->lock or checking
irqd_irq_disabled().

Because samsung_eint_release() does not re-mask the parent IRQ after
synchronize_rcu() (and IRQD_IRQ_MASKED is already set), the combiner
line stays unmasked while bound to handle_bad_irq(), so an asserted
wakeup EINT can trigger a continuous unhandled interrupt storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210113833.1174=
34-1-liguangshuo@mail.sdu.edu.cn?part=3D1
