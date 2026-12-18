Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589390;
	b=n1UUHCUNe8DW3kxxLPLqZ6oSCqoBAtnMaZFCO9jy/RDgmY3kMyuOMlcFmSfKuIUzj27n
	 /FGMnUEiTzljxTHaxutdzqLUgmCuVzx6N1Pu8xRWG+mCJ5GImnBtpCZCnc6YWfgB2H338
	 uFoya2sOYlGLbBp0FHsqBJNO5vbZynttBejTXdOdGf5jEi6fRw1Qil9NpNlePpPSLvely
	 jJhFlZdmOJiiAFb+9NK96Mtv3IEVKNVwN06M8Tq9TpyXlglcF8U4kNi1s0DocbfkVlJtE
	 jmqWiPDPzI0qNiYRzJaXD8oodkb7ftOnU+K8MV96srjva2vFhKvmX0hEswynn8WBWXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cv/D/HSUWv8inJ3YURK9mjEcz6lqNAwpuVXGq6F6MlA=;
	b=KA85dQYZOhDq5D6m8e1zAOes4UWXfEw2ikF98AonNPNmkNdJfn8rqBh9VrHtBvBYUCFD
	 dDw0CjkzfCYWCyykQ/8ijUWt1A8Xpf/Ew/NVdAnnhh0wdJeLg/qJvG9EFFRMsVlzOWMD+
	 mTr2E7nyeghK+ph79rvuUkf3cKH4D+tsKk537sSTUBlhh1yQWq3kU4P7oclwOjkTl03CO
	 2Jk5SUPcxZE1pKvBggSaNzJHJ2R9OxMtRuY5h/7yahqyukYGBXjwypjKhCtLCm+qnqvRh
	 4FtljA/S9OgxxNx08dSp0aDeMGuUVpedsV0UzONQ8YX2rvTKXuiFzpAsEc+SE9ZQ7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eo4CufOK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF33606A6A1
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eo4CufOK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB161F00AEA;
	Fri, 18 Dec 2026 10:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589390;
	bh=cv/D/HSUWv8inJ3YURK9mjEcz6lqNAwpuVXGq6F6MlA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eo4CufOKErs6zIcFZRzxDjG1egA07m7HCIpVsqzzZ7V4rfh2kc6XXRZiRJwcbKkui
	 23KjChmx/L5gNqPwDwg2EvIGZkYlQMX4ZbK1Dj9A25Eu+BFgOCtqE6QacGf13zPvWa
	 kc8jLVRS0LCCJwTljD7vOypLFRw+mYBoSm5U4gsORYIXB5Zagej236EfCoeP3w1VUH
	 6a/orAPVbZQkbhR5Y9txx17XWfgZLph4h2+DmNXJFSXPvIFn7Q0PwO6HQsfESitWpb
	 n4Y6S4q6i8gQFw19ScLSKhd6IVufAmqvWM5PJtBPDzPdRysZLj4ZAHs/zIcYrRfBlq
	 tnbsDirYNDcTA==
Message-ID: <sashiko-outbox-277296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] gpio: shared-proxy: make the module built-in if
 building the onboard USB hub
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
References: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 10:23:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpio: shared-proxy: if !USB_ONBOARD_DEV blocks =3Dy when
  USB_ONBOARD_DEV=3Dm
- [Medium] gpio: shared-proxy: default y if USB_ONBOARD_DEV=3Dy leaves =3Dm
  when modular
--

commit f85742181aea9688e2f6b9a1876643d2693f6072
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

gpio: shared-proxy: make the module built-in if building the onboard USB hub

This commit hides the Kconfig prompt for GPIO_SHARED_PROXY when
USB_ONBOARD_DEV is enabled and adds a default y condition when
USB_ONBOARD_DEV=3Dy so the shared GPIO proxy driver is built-in alongside
the onboard USB hub driver.

> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 221f48e6c2768..2c046e873e6e5 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -2223,7 +2223,8 @@ config GPIO_SIM
>  	  driver.
> =20
>  config GPIO_SHARED_PROXY
> -	tristate "Proxy driver for non-exclusive GPIOs"
> +	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV

[Severity: High]
Does "if !USB_ONBOARD_DEV" prevent building GPIO_SHARED_PROXY into the
kernel when USB_ONBOARD_DEV=3Dm?

USB_ONBOARD_DEV is a tristate, so !USB_ONBOARD_DEV evaluates to m when
USB_ONBOARD_DEV=3Dm.  With CONFIG_MODULES=3Dy, sym_calc_visibility() leaves
sym->visible at m, which rejects =3Dy, silently downgrades an existing
CONFIG_GPIO_SHARED_PROXY=3Dy to =3Dm, and still allows =3Dn.

This hits arch/arm64/configs/defconfig directly since it sets
CONFIG_USB_ONBOARD_DEV=3Dm.  Using "if USB_ONBOARD_DEV!=3Dy" hides the
prompt only for =3Dy, or "if USB_ONBOARD_DEV=3Dn" hides it for both =3Dy and
=3Dm.

> +	default y if USB_ONBOARD_DEV=3Dy
>  	default m

[Severity: Medium]
Should this also force GPIO_SHARED_PROXY=3Dy when USB_ONBOARD_DEV=3Dm?

When CONFIG_USB_ONBOARD_DEV=3Dm (as in arch/arm64/configs/defconfig),
USB_ONBOARD_DEV=3Dy is false so Kconfig falls through to "default m" and
still permits =3Dn, contradicting the commit message.

Because drivers/usb/core/Makefile compiles onboard_usb_dev_pdevs.o into
usbcore whenever CONFIG_USB_ONBOARD_DEV is enabled, onboard_dev_probe()
can still defer indefinitely if gpio-shared-proxy is disabled or not
loaded in time.

If built-in is needed for modular USB_ONBOARD_DEV as well, use
"default y if USB_ONBOARD_DEV!=3Dn" (with "if USB_ONBOARD_DEV=3Dn");
otherwise, enforce a lower bound via "select GPIO_SHARED_PROXY if
GPIO_SHARED" in USB_ONBOARD_DEV and narrow the commit message to =3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-gpio-share=
d-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com?part=3D1
