Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145748;
	b=kqpEBOfsOBfb0NgeEhjj/uLElgXbu903fDjBHfR7ehmvo326iJW0izDbW1R8Ze9aIqOt
	 tHNWivxEAi8BGn1S9LU/x1e6OOkngPjuMPOo1EjBuap22OwS3GklVxbKDcoVHPp2bm2VP
	 9SS7TxTj9wcDBluthwa0kUk1/ZoD+TqwqRY6aWL7QwpULeGz8kaE2zvSo+nUwr5jA1CWJ
	 UDLqu6cTRnmGVnTMnRwFwKaYj9Q4rH99PtZdWeIdavay1n/vDnT1C+ExIffpI/5i2HZmN
	 iyWKuhTRczBTnyNtBfTEYGkWI0hQq4m1t8+FvF6pJGb9p4mCn2u9MtEfV/sq/3xmR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Y1bSzB6fj+UDrI3qmMmcUp/0mgpENZgDhk/fHziF24=;
	b=M8c1afa4y85x5K1/KVyQgW6a7vqIjKijL33VB1FPYbF05FsK6d9QcZTx+EeNG+wQQk/B
	 Wq51Yc7yUoVAjtGnVBWIRJ1Fe3CdJ9a2dMd3j3QXkpAW4KBm9M0EXrq5fpxUnK44FDYu4
	 SNe4coAFmM5t2u7ogtvJ8mDb0fFkNNVZD3s/WLuWm0nSsmP14GVPYqJHTLGLLXR37J1s5
	 P+3iomwTbzCD+ffFb324qG/KXstxq4K8vBY3idxdg14nSaIUjzYMP6SEHwGoX+QD1ZWjV
	 H3MPrAQjwjasAziMHpI+sdvXfQHVJMCd1MgXA4i5xyGVm/cbLL7QzY5dXauUbjPWE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I13uNaOO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AD8606A31D;
	Sun, 13 Dec 2026 07:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I13uNaOO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2891F00936;
	Sun, 13 Dec 2026 07:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797145748;
	bh=+Y1bSzB6fj+UDrI3qmMmcUp/0mgpENZgDhk/fHziF24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I13uNaOOxxYygMPndhfM2hkAHjkfcCAj5F5LdkuTV2xcgBF3inGaPfwbIfZH+mGgM
	 63dySstRM7fzyktJGlRgg+7Iwu2nlTvdX00/m9lUvJMMWnRd66L5HjcRKFeYpzDXUN
	 j4ICbsnPIvIBx8jjXUPCIP4stHZsk83Idel/+JYGNrzcYKFqY+OWAE1PPLvqLz+IFP
	 WROl3WoH/5kjv1LSOGzTsZpc/4QS+WNRk095vPtY5fPFrDVscbKrt/KaQOVVMn5gyq
	 pPSvPXdBxzyrrhQ/OwCaZHY/AijDxTfmX8fj3Cy69bbBVkXGnUEFZ4hrULu2R/XAJD
	 M6yNgOnpivlMQ==
Message-ID: <sashiko-outbox-266384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] pinctrl: cirrus: cs42l43: Fix firmware node
 reference count underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-7-17b2f02d030a@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
 <20261212-pinctrl-fwnode-fix-v3-7-17b2f02d030a@gmail.com>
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
Date: Sun, 13 Dec 2026 07:09:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: cs42l43: premature fwnode release without gpiolib
  refcounting
--

commit 9b6c67612929ce1acf9c75b4c050442b94d1acc9
Author: Dmitry Torokhov <dmitry.torokhov@gmail.com>

pinctrl: cirrus: cs42l43: Fix firmware node reference count underflow

This commit removes device_set_node() from cs42l43_pin_probe() and passes t=
he
firmware node through per-instance pin_desc.fwnode and gpio_chip.fwnode
fields instead, releasing the probe reference on return via
__free(fwnode_handle).

> diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/c=
irrus/pinctrl-cs42l43.c
> index c548042625877..4d9bfcd1362b5 100644
> --- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
> +++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c

[ ... ]

> @@ -721,30 +729,16 @@ static int cs42l43_pin_probe(struct platform_device=
 *pdev)
>  	priv->gpio_chip.base =3D -1;
>  	priv->gpio_chip.ngpio =3D CS42L43_NUM_GPIOS;
> =20
> -	if (is_of_node(fwnode)) {
> -		struct fwnode_handle *child;
> -
> -		child =3D fwnode_get_named_child_node(fwnode, "pinctrl");
> -		if (child) {
> -			ret =3D devm_add_action_or_reset(&pdev->dev,
> -				cs42l43_fwnode_put, child);
> -			if (ret)
> -				return ret;
> -
> -			if (!child->dev)
> -				child->dev =3D priv->dev;
> -			fwnode =3D child;
> -		}
> -	}
> +	struct fwnode_handle *fwnode __free(fwnode_handle) =3D
> +		cs42l43_pin_get_fwnode(cs42l43->dev);
> =20
> +	priv->pin_desc.fwnode =3D fwnode;
>  	priv->gpio_chip.fwnode =3D fwnode;
> =20
> -	device_set_node(priv->dev, fwnode);
> -
>  	devm_pm_runtime_enable(priv->dev);
>  	pm_runtime_idle(priv->dev);
> =20
> -	pctldev =3D devm_pinctrl_register(priv->dev, &cs42l43_pin_desc, priv);
> +	pctldev =3D devm_pinctrl_register(priv->dev, &priv->pin_desc, priv);

[Severity: Medium]
Can releasing fwnode on probe return leave gdev->dev.fwnode dangling after
unbind?

The companion gpiolib reference-counting fix cited in the commit message is
not in this tree.  gpiochip_add_data_with_key() calls device_set_node()
without taking a reference, and of_gpiochip_remove() drops its OF reference
during gpiochip_remove() before gpio_device_put(gdev).

On unbind, devres runs gpiochip_remove() and then pinctrl_unregister(),
which puts pctldev->fwnode.  If an open /dev/gpiochipN fd still holds gdev,
gdev->dev.fwnode becomes unreferenced and can cause a use-after-free if a
dynamic OF overlay node or software node is subsequently freed.

Because this commit carries Fixes tags for earlier kernels that lack the
gpiolib change, merging or backporting it ahead of that fix exposes this
lifetime gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-pinctrl-fw=
node-fix-v3-0-17b2f02d030a@gmail.com?part=3D7
