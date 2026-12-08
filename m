Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724849;
	b=HxRScWL+/EIEEHlkxISj152mW4c8WfNREHkOC+MzeMvZr3QyOshUQ/5rjzXLScjBIiyo
	 H+nCxwYXDOdq3FW7m6weUjvtbwvXcD5oUaCGhcwsalWy6Vfhub+SmDt1uSb+GWMl+o38v
	 gnLR7uRECaz8Nsc9Blhu2SYfoFNHljtn17h4AuR5JQ+Vl5MQR/1d6tPdg6sUbb2ga63T1
	 1Znjryx5wqruk3M3Vx5LewYEy7uGXTLwYu3eqdKSI98oGMW+Y0xeWmB9YjemC0Ca+oKRu
	 lv36U1SHKm2zlW4sWYngEmZamsHpO35BwQbTftKSe0TKSm9gizguUOn+1GXX3ba9BwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724849;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:From:To:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=f8of0OzTkeKRjKVqAocpoKY0vjSOn3f/AxDsF0cOG3c=;
	b=uOui6dJ6LvYETJjEETBF6T2PWB8F+n8rL422ztiVVmaB5vktVgpfmduaXH1upHMDvS9N
	 CJvhYU3vE9FzMPYX/mtFmibDOwaj1WIDt4dYQgcJyJHsZ96TrEZprrIHiRftEx97Od5BG
	 ihXaecaiPDU7Y6Hewr/mQ4hIavTXYl24+nm+nKec1JTlwd+20JTfqGSzsHvnQLgJ3Vx33
	 4PHgNFh+I32HkZDvnU9uoyRHgO2TGlUhm+fcN4YFxU+n8VdQDdoKq7gvTVphvOvzT6s8m
	 v4/g6JGVg+Y0Gco6fs+Om+ABvVNlaR1ckzWJvkgWhE01PStJV9JgVBiMUhPKelKEw2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n9mLyvAX;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC882606A32D;
	Tue,  8 Dec 2026 10:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC882606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n9mLyvAX
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3EB20C08C92;
	Tue,  8 Dec 2026 10:14:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9723360259;
	Tue,  8 Dec 2026 10:14:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B916511EA0BDD;
	Tue, 08 Dec 2026 11:13:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796724844; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=f8of0OzTkeKRjKVqAocpoKY0vjSOn3f/AxDsF0cOG3c=;
	b=n9mLyvAX2aNKlofSss1stjSrd42r2xA3YzqKUttqcdov5AsloHeTo26cP89L1mgfo32iSm
	drmKrv5D/194cTG/m9ez7opcaVHGvfmqT3KKfKEMhAtq4I5rZyiqnChSORoHSwvsQRKa09
	dAV+mZ1eZtCX7yTuQL3j+gJyvZIAppZ11VJCJDDjtQbIh+mdxUR9MyBOkMvZOeIueU8FEk
	aOAmcrRL3rKQKectWeN2xpfxj1Vh2XXao6632HrzhR9eeJa7zw9rGKHv8XSFtCTL7lQ1nE
	fxoWaEZttGmd6sZQXJxaXhGDm3Db5k3h4Z/S8pevM3YF8xoVhvBWvTWNH49PMQ==
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:13:55 +0100
Message-Id: <DNF9SQO3NW1E.3UJWU45EVT20F@bootlin.com>
Cc: "Bartosz Golaszewski" <brgl@kernel.org>, "Haotian Zhang"
 <vulab@iscas.ac.cn>, <linux-gpio@vger.kernel.org>,
 <linux-sound@vger.kernel.org>, <patches@opensource.cirrus.com>,
 <linux-kernel@vger.kernel.org>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>, "Support Opensource"
 <support.opensource@diasemi.com>, "Linus Walleij" <linusw@kernel.org>,
 "Charles Keepax" <ckeepax@opensource.cirrus.com>, "Andy Shevchenko"
 <andriy.shevchenko@linux.intel.com>, "Laxman Dewangan"
 <ldewangan@nvidia.com>, "Richard Fitzgerald" <rf@opensource.cirrus.com>,
 "Lee Jones" <lee@kernel.org>, "Joseph Chen" <chenjh@rock-chips.com>, "Heiko
 Stuebner" <heiko@sntech.de>, "Herve Codina" <herve.codina@bootlin.com>,
 "Christophe Leroy" <chleroy@kernel.org>, "David Rhodes"
 <david.rhodes@cirrus.com>, "Nikita Shubin" <nikita.shubin@maquefel.me>
Subject: Re: [PATCH 11/12] pinctrl: max7360: Pass parent fwnode via
 pinctrl_desc
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-11-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-11-8589cbd35fb2@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sat Dec 5, 2026 at 7:38 AM CET, Dmitry Torokhov wrote:
> max7360_pinctrl_probe() calls device_set_of_node_from_dev() to copy the
> parent MFD device's OF node onto the child platform device. That
> mutates a live registered platform device during probe and leaves
> dev->of_node and dev->fwnode out of sync, which leaked the OF node
> reference on kernels between commit 7b5b51b2b05c ("driver core:
> platform: count references to all kinds of firmware nodes") and
> commit ff4e64e69415 ("software node: ignore primary nodes in
> device_remove_software_node()"), and underflows any secondary software
> node attached to the parent OF node during platform_device_release().
>
> Drop device_set_of_node_from_dev() and pass the parent device's firmware
> node directly via pinctrl_desc.fwnode.
>
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---
>  drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-=
max7360.c
> index fdf2ac8276af..dd2ad55b78c6 100644
> --- a/drivers/pinctrl/pinctrl-max7360.c
> +++ b/drivers/pinctrl/pinctrl-max7360.c
> @@ -14,6 +14,7 @@
>  #include <linux/mfd/max7360.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
> +#include <linux/property.h>
>  #include <linux/regmap.h>
>  #include <linux/stddef.h>
> =20
> @@ -190,10 +191,10 @@ static int max7360_pinctrl_probe(struct platform_de=
vice *pdev)
>  	 * This MFD sub-device does not have any associated device tree node:
>  	 * properties are stored in the device node of the parent (MFD) device
>  	 * and this same node is used in phandles of client devices.
> -	 * Reuse this device tree node here, as otherwise the pinctrl subsystem
> -	 * would be confused by this topology.
> +	 * Pass this firmware node to the pinctrl core, as otherwise the
> +	 * pinctrl subsystem would be confused by this topology.
>  	 */
> -	device_set_of_node_from_dev(dev, dev->parent);
> +	pd->fwnode =3D dev_fwnode(dev->parent);
> =20
>  	chip->pctldev =3D devm_pinctrl_register(dev, pd, chip);
>  	if (IS_ERR(chip->pctldev))

Reviewed-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

