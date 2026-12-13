Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143059;
	b=3mxMrGCxTguITnBizq0fvn0Iw80+00VmVTqQZPI0GG1j3FNI76jXz+4qXmEvoUhGCuOK
	 5fP7+NLHszB2JWHRYL690HikD/5ltSx7UDqwePO3Ojeu8SK2ipNqZZoMO1XOSGA+PVwYP
	 rjAHdxihZx7w1K+SU9pTuSWH0J18r4LUnGaOv8wY01gRJYcDGIXPczBk4C7nfXBCchUX5
	 8BGvLWRinRGYYZSStRkjT9TIJZGnuqztgR8nOHaVGJQAr+hwB6qcARMSO09nPQconbpsx
	 I8VKF7UMbv8oZYzfGLZwv/PwWRuKQEVbUnDbIRwOZ1UakKRU9FbvvruLasMTth0D3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4dcDtJt0DrglRe5bxeWT8tpROLbJpkIq12bblUHnzbg=;
	b=HEGEpz+ptXcOzym0cDRlJEHalmIOTdBB4+yvoZZSo9v7k0z8ma0vGk6q/vp2glOwwGRu
	 i/AyU/jIOoXU9sAi0v9bQH+q9sR49KqqC46nHeLDVISoLPPrb1V5S5pEsvj6nVrdO23GZ
	 Cue+2Ve++85ikl4vItnIU6z4NWTKr8GR9RjEC3BQgHb92AOtxCYT8fVAKjPxKlPpS65OC
	 aZG3oQRjb9AuaCBKVPN0fOzYia1bM8TcfrqXWZvkhWU+YNaKLVpKyeCiftSnqlIWi6mPe
	 /OhHHT4NHoeFRIPlUKWo17vncmTlJn6S9Y6lg5BUj1BqfhY1GttbFw7kvHz5CjSzJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr0SWQ6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD275606A31D;
	Sun, 13 Dec 2026 06:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr0SWQ6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381541F01562;
	Sun, 13 Dec 2026 06:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797143059;
	bh=4dcDtJt0DrglRe5bxeWT8tpROLbJpkIq12bblUHnzbg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nr0SWQ6QUwydPBmVpPUI4Zgu9GCQaO26GU3DOUWVqrysBZhoryRGCyznTaFP5mdjC
	 jLoL2OrFCFx02k7UwStB4G+v0JIt7YhnjlmO3ZFddD82YI7wivA1+Tqg7WQ09xjrdu
	 gZNevbFLzff4t9cEv5MhnNi1swnzsBqX5W5PXcdq855dwZVtm9fNK+zSDGcStGphnR
	 AFdXpuK/6f7RlgJDxsy8Rkk5gq9FnRgl95Pw6sR8wClQOZT8mZLNz9ZPPKab87KYaG
	 8AJtP751pf4/kJSouo3I9jzdMP304NcnIEdmsxdu1fxYDfX/lQ8ZC/Fs0SnPZbQqyX
	 51b86UXG+sz+Q==
Message-ID: <sashiko-outbox-266349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] pinctrl: madera: Fix firmware node reference
 count underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-4-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
 <20261212-pinctrl-fwnode-fix-v2-4-f5c24be62f67@gmail.com>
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
Date: Sun, 13 Dec 2026 06:24:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: madera: madera_pin_probe() mutates shared static
  madera_pin_desc
--

commit d0371d4bb99efa78c736962a92315e762147e628
Author: Dmitry Torokhov <dmitry.torokhov@gmail.com>

pinctrl: madera: Fix firmware node reference count underflow

This commit drops device_set_node() from madera_pin_probe() and passes the
parent device's firmware node via madera_pin_desc.fwnode instead.

> diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinct=
rl/cirrus/pinctrl-madera-core.c
> index 1d9481b170917..ad49ae87ebcef 100644
> --- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
> +++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c

[ ... ]

> @@ -1049,6 +1047,7 @@ static int madera_pin_probe(struct platform_device =
*pdev)
>  		return -ENODEV;
> =20
>  	madera_pin_desc.npins =3D priv->chip->n_pins;
> +	madera_pin_desc.fwnode =3D dev_fwnode(pdev->dev.parent);
> =20
>  	ret =3D devm_pinctrl_register_and_init(&pdev->dev,
>  					     &madera_pin_desc,

[Severity: Medium]
Can concurrent probes race on the shared static madera_pin_desc?

madera_pin_desc is a file-scope static struct pinctrl_desc retained by
pointer in pctldev->desc.  Even with PLATFORM_DEVID_NONE,
bus_remove_device() removes the bus symlink before device_release_driver()
runs pinctrl_unregister(), so a new probe can overlap an outgoing device.

A concurrent madera_pin_probe() can overwrite madera_pin_desc.fwnode before
pinctrl_init_controller() calls fwnode_handle_get(), grabbing the wrong
parent's firmware node or causing a use-after-free if that parent is torn
down.  After unbind, madera_pin_desc.fwnode also retains a stale pointer.

The pre-existing madera_pin_desc.npins write has a similar race if a
different codec variant probes while pinctrl_unregister() reads
pctldev->desc->npins in pinctrl_free_pindescs(), leaking pin_desc entries.

Making madera_pin_desc static const and copying it into a per-instance
struct pinctrl_desc in struct madera_pin_private, as in commit "pinctrl:
max77620: Fix firmware node reference count underflow", would avoid the
shared mutable state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-pinctrl-fw=
node-fix-v2-0-f5c24be62f67@gmail.com?part=3D4
