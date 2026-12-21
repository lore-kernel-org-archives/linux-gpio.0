Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895727;
	b=48PX650hWZpkqfoX3OGj17X3Ex01bb99uj7jP+lgQD/XcR5pGZLUGFfc6JYEWCgDpHjl
	 zvLbpaT2/z5k1khcteBoON3fK4CLMqTHTFshVe/M24+U3e2madBLJkjWxtZMTUSpnVmDi
	 rICHYgb7N5FM4h0tNFMP8ivWuxKYFJGiHh3ImOUXqGA4kvDzQlWhQ2na+/TliyXQiYOgQ
	 CG0GzFo6NcFz0Dn+kQLS7eVqXfvMxFHPm7R/wd8+Jh9PV6he+bpcBzoH2ZPFsS9BFUibK
	 CpEfcUqpHtYyXbsod5gAzyzos1s4qGFtbEDniBn3kDN2UYwrN9Mj3HVpYFWUaOEYQWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5rGC92Oq/iXgXCnGCyWx4QJhpfaU9AkyYEtEn7envII=;
	b=uTb5x0XRGdbn9LIF85J1nHlx5tp2rtbJ3TYyV1oF33vJ4VDo//3FdS8xqyJ3BnKbBxKz
	 k630XjPTyxqpW2gElIphG4X774MdPoe04vGKOScgP7eEMhm2hSotQ0YbQ/Fh9Ernc9xzK
	 pgqUh0r1M9evIuVWsuYuPUHw5WnQBCj0QkdYFIoSUVzcRdm/nqcBQQhMlDgOkaD8egLDL
	 uRK2OPrFXI3GQm4SVwn3fu0xRpWzj5lhbEXQtkzQeZEGu/JgZHKE+biruOwky0tTgEFAw
	 avM8wYDsYFP4jQstdbGKhGYC3F5Jkv0gM93JciFQSBxIT9GA3t1xgE/iZ01xTdpxgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENnDL5A3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8960606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 23:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENnDL5A3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E85B1F000D9;
	Mon, 21 Dec 2026 23:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895727;
	bh=5rGC92Oq/iXgXCnGCyWx4QJhpfaU9AkyYEtEn7envII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENnDL5A3gPqPN//RYFX/BRKn7omN8wILzC3Kz+r69Vc97cdTsXr0Fd1WREbQJcGOr
	 6aZDPBYa7UW3qXJ1eXZPMXdJyw4F4fmSHkeHPMaJIEm0iON3/lJ8hK56j6ygLP6aTi
	 F4QZ42jYYc2JW7czRtfeL6pl5SL0ljrbRbIjBiWiI89UdUHtekpH4ozuXXsls6fg2p
	 JsVFoWL11EpdfeqIF4pXwGOiADq2w9lWzR8CBSbqyscoQDu937KfNqYXp0SmCWTyQQ
	 kIuoHjsALTYvrpWIxbFfXjTp+KJGN3KEtd20OiFV7OYbA+eGnzjePWXog88iaawAlp
	 8HWDwNyrWReqg==
Message-ID: <sashiko-outbox-283484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] gpio: mvebu: dispose of the IRQ mappings before
 removing the domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261221231734.26516-4-rosenp@gmail.com>
References: <20261221231734.26516-1-rosenp@gmail.com>
 <20261221231734.26516-4-rosenp@gmail.com>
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
Date: Mon, 21 Dec 2026 23:28:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gpio: mvebu: irq_dispose_mapping() frees active consumer
  irq_desc on unbind
--

commit b6a492f449a4e31585f2baec24aee9398e1ea47f
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: dispose of the IRQ mappings before removing the domain

This commit disposes of all mapped IRQs in mvebu_gpio_remove_irq_domain()
before removing the generic chips and the IRQ domain on driver unbind.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 7333247e1d1c6..a1522114c02f8 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1304,6 +1304,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
>  			irq_set_handler_data(mvchip->bank_irq[i], NULL);
>  	}
> =20
> +	for (i =3D 0; i < mvchip->chip.ngpio; i++)
> +		irq_dispose_mapping(irq_find_mapping(domain, i));
> +
>  	irq_domain_remove_generic_chips(domain);
>  	irq_domain_remove(domain);
>  }

[Severity: High]
Can irq_dispose_mapping() free an irq_desc while a consumer still holds an
active interrupt on that line?

Contrary to the commit message, gpiochip_remove() does not free interrupts
requested through ->to_irq() or DT here.  gpiochip_free_remaining_irqs() on=
ly
frees descriptors marked GPIOD_FLAG_USED_AS_IRQ, which gpio-mvebu never sets
because its generic irq_chips do not wire irq_request_resources.

On driver unbind with an active consumer, irq_dispose_mapping() ->
free_desc() triggers a remove_proc_entry() warning and RCU-frees the irq_de=
sc
without stopping any irq_thread() kthread or taking desc->request_mutex,
leaving a use-after-free on desc and racing with concurrent free_irq().

Active consumer interrupts need to be freed before disposing of the mappings
(for example by wiring irq_request_resources and irq_release_resources, or
using GPIOLIB_IRQCHIP), and the commit message should be updated accordingl=
y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231734.2651=
6-1-rosenp@gmail.com?part=3D3
