Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834724;
	b=HXvjlC0OsOrJHuDzoNUViEjiiMvLZhtiVah/CtxpcoEqSbZGJNIzXSO7s5TqGU6ZJWJD
	 7Svn10xD/F7BFLAJxx07Qa3nvYQHhI7U1V3hwX9MC7OUrfpOQV092k6LJkP+JThxqZiwK
	 vqX16a5AaoQXXx3bme5I8J5DPpM7KfqNGA1DrTNJxmks2wWaklmbJcusn5Oor3i0p385M
	 QGnhW+/WM4nRWHt4KF7kqBmPghSm7NEGhslEH1Szef/neMN8oJ9/a8j3q7KaegvNAz3x0
	 LlcqPOW3HzNtyeGCvBvANf2NfvPEd8qhO7tE/BiexX92EHTdVvz6sdpYZRMJDMVvADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P3rpci84k/IHZHHqomgMWCUCk5ys2eb0XHDHuzbjbw4=;
	b=aQMTPlIao+qxhrHV2UDCu/CQhAiVu4p2O3/nz1ucvY9B+zXnNSMXJdJmP446Xru5wYtF
	 CVvRz0dyZNLPaLXjLjlPLMn9WB6YTueep+2BEkx+jSsVLWrb9Q9z4IdUoD/1epl0fX8DY
	 Ytbe3k29jqj6FVZMLMjPS3zxHiM5mUiPMSS9iQlPEaf8gFQe7GCOCWLAZVVGj5dAki1ls
	 m04lTTDuE3EovlDj2PAqTtwb8Etoi6/XYdTmFRGektRUPHxn7pd66d8oz73NoE8ngetuj
	 lp9LLfbIHa+qCLvn3xsKDV6Gqhvjgx0Lk2j1ulmBJrFMIV4llWlwYns9UoTaL0EqKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In4i2tU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A437606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 16:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In4i2tU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93631F0092B;
	Wed,  9 Dec 2026 16:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834723;
	bh=P3rpci84k/IHZHHqomgMWCUCk5ys2eb0XHDHuzbjbw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=In4i2tU9LSS/lRiBmWwIw+X6fn1R47Dy+uynbpUvqxQF3FTr2sI4FqIq3zE9ogVUh
	 WFkdlMe8ifOAleXQFDELhrrV9Q//ooywXeaC62RhMJvWbyYvkWuJHY/FJz8ZbsNRND
	 icXeyBOzOjZuXTgUHdz6FVrloRdOfgOidURajNtPdNN3xccKFoChn4nbSNFEgkQhs+
	 R/3kIicXwNgvBe3ntji/A/5rlKVy5Vo+b/Bhr66bZ/vgSgEOGSQN8tIPi/oJkfbRE1
	 /VIi9NjIroNvaVAYmZ+WkYFAwUcex+/QBkqHSJ0xF0DDCxli7Q5UH3rQyx+EJcwqip
	 TmB6lHQLQSlPA==
Message-ID: <sashiko-outbox-259181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/14] gpio: rtd1625: create the IRQ domain from the
 gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-5-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-5-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 16:45:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: rtd1625: unsynchronized chained IRQ teardown in
  remove_irq_domain()
--

commit a233eb37c29415cdd0e2db4f7aed8c627b43093e
Author: Michael Walle <mwalle@kernel.org>

gpio: rtd1625: create the IRQ domain from the gpio-regmap callback

This commit moves IRQ domain creation and removal into the new
gpio-regmap callbacks, attaches the chained IRQ handlers in
.create_irq_domain(), and tears them down along with the IRQ mappings in
.remove_irq_domain().

> diff --git a/drivers/gpio/gpio-rtd1625.c b/drivers/gpio/gpio-rtd1625.c
> index cf4f61603dfbf..5306ac1bf9292 100644
> --- a/drivers/gpio/gpio-rtd1625.c
> +++ b/drivers/gpio/gpio-rtd1625.c

[ ... ]

> @@ -524,6 +524,38 @@ static const struct irq_domain_ops rtd1625_gpio_irq_=
domain_ops =3D {
>  	.xlate =3D irq_domain_xlate_twocell,
>  };
> =20

[ ... ]

> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_reg)
> +{
> +	struct rtd1625_gpio *data =3D gpio_regmap_get_drvdata(gpio_reg);
> +
> +	for (unsigned int i =3D 0; i < data->num_irqs; i++)
> +		irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
> +
> +	for (irq_hw_number_t hwirq =3D 0; hwirq < data->info->num_gpios; hwirq+=
+)
> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
> +
> +	irq_domain_remove(data->domain);
> +}

[Severity: Medium]
Can this race with an in-flight rtd1625_gpio_irq_handle() on another CPU
during device unbind or module unload?

irq_set_chained_handler_and_data() clears handler_data to NULL and
replaces desc->handle_irq, but does not wait for a chained handler already
running in hardirq context to exit:

CPU0                                CPU1
rtd1625_gpio_remove_irq_domain()    generic_handle_irq_desc()
                                      rtd1625_gpio_irq_handle(desc)
  irq_set_chained_handler_and_data(
    data->irqs[i], NULL, NULL)
    handler_data =3D NULL
                                      data =3D irq_desc_get_handler_data(de=
sc)
                                      regmap_get_device(data->regmap)
                                        <-- NULL pointer dereference

If CPU1 has already loaded data and data->domain before handler_data is
cleared, irq_domain_remove() synchronously frees data->domain while
rtd1625_gpio_irq_handle() is still using it, causing a use-after-free in
hardirq context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D4
