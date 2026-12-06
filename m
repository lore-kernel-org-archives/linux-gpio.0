Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575553;
	b=J7x5vTGU23rBrwtaU3F/SXU9xIuP2sNAeE0G0Q0pxVd4S8GATtZul75Ix3u/GsZYnIsu
	 5VOf5V8PVOpUjTIYx7wWvJ1vMpDlVWx2+Top9gQ524QjQN13CpwTI3lDmQZujRN7F+xky
	 jqGqHlxA3rL2OwSra8iRnJS6Nn1zobKVZtJx0joVGwmeFAHDWat63ChFs+SFlxEegE/zi
	 lKKHQmf8GZCxNSXNlmemS9ha0wfeAhP+6X29dPgyOCS9HWXzQTYmorprWqwCk5vs4isq9
	 Kr99UCINLXq4KLbpnipM53ar/yY1qq0LcJRQoln/EFv+lbkSzds5fRRN0ofTCECfmeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=j86hxNBdrOiUfBKvk21dSvDTV0KfCSzEJ24+kpueGrA=;
	b=Gh/gUS6Es/5lDPQMmImmyXqMyoZLMNctp16p38uxmKZVAaJgj2eN7cBRMLTVvdhIAxos
	 pf8IDHfor8BQKbeGJoc5PgY/vzYMaCheVnPBKGU+mdUfNMZcyYsCW8XI/92s6/UlSdMdl
	 AKQ/weIAk+aGgEWg+u5tmLFKeaAUGpiGpQBLbmJgbp/sSiYRN1aKvZRsRgt7KGCYgFABz
	 LuNKndkiLxFNpdWFpVx9y4dKBR1NVKbbSJ/irhYaucOI6rKm4O0IsZ5B08r3DExCTzsVD
	 7sVYUfY1xTY0RCb6+mVKTl2ePdO8qqIwHFwCWYyoDh14YCLjjVZUkbeRZ1kK00jHkEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooLnaktp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F240606A321
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 16:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooLnaktp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2091F0093B;
	Sun,  6 Dec 2026 16:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575553;
	bh=j86hxNBdrOiUfBKvk21dSvDTV0KfCSzEJ24+kpueGrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ooLnaktp6zH4OWcUlumnjoPr7KGxDOUOYSQIzgk9P87HSoCOH9E7tZSFtZVUOR/vx
	 qO2tUiU8h9NtKaq32kHF7qfeZk6FN24AHA9dZ7i55itloPWu1ABVChR+S64w0/Rn79
	 Kseb0Xna71sd754j2q739AyFBY2xV8N35Ya783+QYQpvtDBsGnvKRlpmLjSrp0s1jh
	 AaMrzReOvCbc47BFWhtNuLoP957IZGFSV8J2Lcog7f/27Q9mlwycZB6ocfUSCeiDV8
	 HFXskAkqiaatns9v0SeZHufiG1hYlPnMekYBCyh7MQG2zoqmlmccOGmVBMWyc1g60A
	 ucREOtV44GdzQ==
Message-ID: <sashiko-outbox-252555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] gpio: mpsse: return -ENODEV when the USB interface
 is gone
Reply-To: sashiko-reviews@lists.linux.dev
To: "YuanZhe Liu" <25031212351@stu.xidian.edu.cn>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
References: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:45:52 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: mpsse: disconnect() works around devm_gpiochip_add_data()
  lifetime
--

commit 850ff0bfb453a13705a9398ef5b30d88496e9460
Author: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

gpio: mpsse: return -ENODEV when the USB interface is gone

This commit adds NULL checks for the USB interface and its drvdata in
mpsse_bulk_xfer() and mpsse_read(), and takes priv->io_mutex in
gpio_mpsse_disconnect() while clearing priv->intf and the interface
drvdata.

> diff --git a/drivers/gpio/gpio-mpsse.c b/drivers/gpio/gpio-mpsse.c
> index 61c5ca96314b7..8a74dc5de7eb8 100644
> --- a/drivers/gpio/gpio-mpsse.c
> +++ b/drivers/gpio/gpio-mpsse.c

[ ... ]

> @@ -731,8 +747,15 @@ static void gpio_mpsse_disconnect(struct usb_interfa=
ce *intf)
>  	scoped_guard(mutex, &priv->irq_race)
>  		gpio_mpsse_stop_all_except(priv, NULL);
> =20
> -	priv->intf =3D NULL;
> -	usb_set_intfdata(intf, NULL);
> +	/*
> +	 * The GPIO callbacks hold io_mutex around all bulk I/O, so taking
> +	 * it here waits for a transfer that already passed the NULL check
> +	 * and keeps new ones from submitting once the device is going away.
> +	 */
> +	scoped_guard(mutex, &priv->io_mutex) {
> +		priv->intf =3D NULL;
> +		usb_set_intfdata(intf, NULL);
> +	}
>  }

[Severity: Low]
Would tearing down the gpio_chip synchronously in gpio_mpsse_disconnect()
address the root cause more cleanly than guarding priv->intf with io_mutex?

Because gpio_mpsse_probe() uses devm_gpiochip_add_data(),
__device_release_driver() runs gpio_mpsse_disconnect() before
device_unbind_cleanup() calls gpiochip_remove().  Until then, callbacks can
still mutate cached gpio_dir/gpio_outputs before failing with -ENODEV.

Using gpiochip_add_data() in gpio_mpsse_probe() (with priv->gpio.parent set
to dev) and calling gpiochip_remove(&priv->gpio) in gpio_mpsse_disconnect()
would drain in-flight callbacks via SRCU and drop the workaround locking and
duplicated NULL checks in mpsse_bulk_xfer() and mpsse_read().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206163150.3310=
-1-25031212351@stu.xidian.edu.cn?part=3D1
