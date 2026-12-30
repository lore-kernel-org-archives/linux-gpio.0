Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655192;
	b=QWLIttq7pM/HzHQEd/1/WTY+hm9Nnjlw9eigZLDr9UiiwwduiZyDohyqgYPVbsHHY2/g
	 POkmPOsTxCkyPUx3vDLi+4k274ZeaAoQjazPjhfuSvC8cM4NsLc9dCfMK3ETdhz4G+0I0
	 Oby3RSS9kxhYUaMP381gpAjV1KzPCzaqz4H3i/WXidIRa4bg6WOONtch4zvEBBKqk8vuK
	 /Ao9VHv8nRftEswu5Y1nIfBZjH00RBzLuXZPZBypVcfQ1XmBvtgVctKPf6AMwXEoiDhOa
	 tXtkLEvRKTAo8rptpC1i6Gg9hmc1ELMmbJVWE5UWY69LDABo0SaqdX9hI7WAP1Y5ayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i2nkHdLL8YUW/B74BAitq1kEo65MiIaHZSVzyEdti2E=;
	b=5GcNZ3Frr9cmI0/XokX3plC25tWkQh0dJ4SKR4rduK/idUMP02DADO6sEcr05GmmP2Mn
	 ss4HqxFm8Y63lXYHcBFJqUlkEY8qeyF1X7fSkc6b0TZUOXpjtjJ3aYL1GFtUi2GnrTeMy
	 ynBE0jUDhJ4pcTBSej3xT7f53dS6ZIg8x0aBFg3jtY2WLObknhLx+i/9fWaStbiZMEabd
	 46vss7feB6vzOgzxe6kb4sxjE6V6iC2HXKkjzUpAA+5IGKbzkfotCija2MQqTR8p7yfX0
	 kIpFT8r/MMzb4x8/HtWI0cX80yN7IIdKTkS6u16ZF5Xs3QNqeNtTVsUWoHZf0I5GRYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kdhnvind;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C4606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 18:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kdhnvind
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C731F000CE;
	Wed, 30 Dec 2026 18:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655192;
	bh=i2nkHdLL8YUW/B74BAitq1kEo65MiIaHZSVzyEdti2E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kdhnvind42UYaTtGL3MWy3IG0dnh2ptY6H7jRYbX4HPeX+gRKFMIfb4eZAIS2J5bW
	 jYQ2om9bHs1F5L4qOA0m0AZEpZA4jBz2EQx8AvnuZiILSnteYRdP4GVjVhfnwT8ORO
	 H7fjtszhohUlP/Fxun6hd/nlBYH7AC6yy7qasp8dBUNmdCQvFDgwEFkydfvsHf7woA
	 QD1ybEZ0fJsUgNVtQl7GHZN+AYGNdc9k2rRfemeZi4XdvY6u2jsoQlLdEL4RJHs4f+
	 SlGqJeBaHcI9DTnnIlroZQt3HG8h7AE8EUnHPf5EAZ+o5c2c5oiliEvmp7EK4E17/c
	 cY08MlS0T/fUg==
Message-ID: <sashiko-outbox-293190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] regulator: adp5055: Fix double put of the enable
 GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230181612.669-2-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
 <20261230181612.669-2-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 18:26:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regulator: adp5055: fwnode_gpiod_get_index() breaks
  CONFIG_GPIO_SHARED
--

commit 47887039c3303ff9f6974274b1189e8249640fe1
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: adp5055: Fix double put of the enable GPIOs

This commit switches adp5055_of_parse_cb() from devm_fwnode_gpiod_get() to
fwnode_gpiod_get_index() so the enable GPIO descriptor is owned solely by
the regulator core rather than also being released by devres.

> diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/ad=
p5055-regulator.c
> index cb7314d57cc52..2f30362550abf 100644
> --- a/drivers/regulator/adp5055-regulator.c
> +++ b/drivers/regulator/adp5055-regulator.c
> @@ -205,9 +205,14 @@ static int adp5055_of_parse_cb(struct device_node *n=
p,
>  	id =3D desc->id;
> =20
>  	if (of_property_read_bool(np, "enable-gpios")) {
> -		adp5055->en_gpiod[id] =3D devm_fwnode_gpiod_get(config->dev,
> -						of_fwnode_handle(np), "enable",
> -						GPIOD_OUT_LOW, "enable");
> +		/*
> +		 * Do not use devm_* here: the regulator core takes over the
> +		 * lifecycle management of the GPIO descriptor.
> +		 */
> +		adp5055->en_gpiod[id] =3D fwnode_gpiod_get_index(of_fwnode_handle(np),
> +							       "enable", 0,
> +							       GPIOD_OUT_LOW,
> +							       "enable");
>  		if (IS_ERR(adp5055->en_gpiod[id]))
>  			return dev_err_probe(config->dev, PTR_ERR(adp5055->en_gpiod[id]),
>  					"Failed to get enable GPIO\n");

[Severity: Medium]
Can switching to fwnode_gpiod_get_index() regress shared enable GPIOs on
this tree when CONFIG_GPIO_SHARED is enabled?

Unlike devm_fwnode_gpiod_get(config->dev, ...), fwnode_gpiod_get_index()
passes a NULL consumer to gpiod_find_and_request().  In this tree,
gpio_shared_add_proxy_lookup() rejects a NULL consumer with -EOPNOTSUPP.

Commit 23cfadf96e14 ("gpio: shared: convert to using software nodes for
GPIO shared proxy lookup") mentioned in the v2 notes is not present in
this tree.

When adp5055_of_parse_cb() returns -EOPNOTSUPP,
regulator_of_get_init_data() swallows the error and returns NULL, so
regulator_register() registers the output without config->ena_gpiod or the
remaining parsed DT properties.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230181612.669-=
1-raum.jeong@ucgroup.io?part=3D1
