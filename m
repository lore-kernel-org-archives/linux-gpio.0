Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796963541;
	b=j+ZRmxctrakHa9s3rcwWvU6L+wjuowhi2n5TlPEQkirAm/3EL22JwVTtDNkcqDtyhDOu
	 zxDZaplrsZePq59fMA25MzdEpDH5VCHp6m0jR3lEsRXS8wbfEPKaMc6DA/B+YiyLfm9WF
	 53TiffBJGVG17whncvcDkfJ/dHi9LzU4cYLD77OXi3thQtcs43ho1dd+rJmhvov7rcSBv
	 9mnFHG5k2zQWZxDQk3Y1vYrHBzGK4hPwK+LX3874ngfjunx5s43DUGVhpvWQO0pdhEA64
	 yQCflfNODzET7Nhnq0tornU46FTfpzO5NEyC/MDsdcr50AQVVdoNItTQVjg3PXW8SHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
	b=ptXf6iAujOVT8fbRniEUCqtA8NFNBfvv2DHm2JZVJYX5pgaqDbMTYDdr7Io/tKQudxat
	 7kOrPx6HcbBy3uilDKY2oFeCFeBS8AYHdOViAIyfe5dRvtSM0IblK0W3Vbc25IASNdEuz
	 ZwbiDsiQrpx/PWSwXOXbF8nn2F0wRto8I/cPa0uuTcAQjXxcQlMSpiaj+c6b3APsc1no4
	 Y1aSFT3ggfj6/Er5WVmah6YvnKpgKtrC54aNyHFRtEy0bvDzCW9R+RAm0yWKz7ac5oOpw
	 zhg8ri5CvQm+qHHK34/akzobZeenfz9/IdpjfvjCnP7eSDu/VQ58IYQWHf9EFdb3Peg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AmWGOWYI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C1C606A334
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 04:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C1C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AmWGOWYI
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db8985419so537581d50.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 20:32:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796963539; cv=none;
        d=google.com; s=arc-20260327;
        b=LYXwVoUeXVYTn1RhODE9IY3lSAZuUe+xvYfspcaClGI/cjkxJMawD5eCB1EWwolzm7
         XA8bvVLrbYhvqByUz4LMb5Yn8FkzP288g/K4apnJQWHCRcSi2ST2YLbcpPpmGGu1aUAi
         EfW2Q6cvbZILi88lxOUfkHYH2bC2u3iubn5dO7nHldyqUvXPsgNxFEy7lX0AVGg107Hp
         NaAorEipLtSMSMBU5dqgjyOpKDdbkGF7WKA9tk1fhOo96FdYqnXc7pMtbTuCDu4Uzkdf
         zbVjCSaYRZBilNf04r5nQaGr2uzSe1ex5ENhZH2v0z+fGjSMoVUob8x/5kosZIEPFdLz
         4Ofg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
        fh=Ej+2Qzc8gu0L5FJsnk42OB+p675qulJwP7WLaTEizwY=;
        b=Ym4N6E919z/wfwkBTXVZOkIOLuWgG85umT6hxeTLKS0PB8WR5FL/myCjEylj/dz1/k
         3uKQIxB0KtLoIyUBMWPz4H6r8n+N3pXFXVW3XksXtvepulmXqaFlAiPyD6cXFtZBt8H6
         SvXEQNBpiVwhZ1u8XnNtPuOye9Z2nG+Uv4oqjsEmk/U7ccvSe4zoLQFUaeZXzY4nm73R
         ZnPdRuFuTAuOgo0Cz8oaJBFqn4aQTkb7D0a/xqVwGTXFKfKzFTTbT5HF63WsVAQtNz8S
         NWyV911V7oDAPRQ9jMB2CQYtnSLJ0gulydl+X186ZlUmRNNPod0pHhjBeT05utQauw5G
         qO5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796963539; x=1797568339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
        b=AmWGOWYIAZh6jOZWFwJ7uZJBu1SoxAU7XPq+U46JLBPWJDp04MaLsPKk6xYNW8N0jf
         CF13yI2dowDby23Cf06d89LXZPh5tMrZD65Olm5SYgHMnnW4Jj/StU1jRYS/heDpvhc1
         bmvcW7yvvLT1F+4nItv0w6EumoF1d+GBA8nEI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963539; x=1797568339;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
        b=vGnrCOUhvjNlsnfpHhZs32diBTJ9jQ9j/mVvu2baDkYPy+GHpvSBhaDOXe/wDU643v
         sVikPZnWRxAUKMz/mTdmDfyulrRx+7tKwNTJuOnsYq269GQaGHdUVrkbdzZV8AcWs+Xo
         Uvv6I72obUXngn3N4K+CPs4sxkStlsrPf6E+tyzf8ERp0ZwDeVQ9ZKJHMwS0a/zkDF3E
         6tqlstiCwspEGF8URL+AdV8gzQsm9abGkGRMUD7pAIeRdr54F3HdX7l590SDhaNXYtpu
         wa9d+yU2D/SV1KHJ0bztdFeZM+0XS9TPExBCcSrYghkvQGKokdcSWorgO4K/krmWFf+9
         rHMQ==
X-Forwarded-Encrypted: i=1; AL+hErEw9TuDzno3eospcsqUaxmtvCd16UTSRmXURqu3cJkdRm/ROyKG29yVEmP6WZVeXIODb0Tc/hx/XfGU@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mq4EwrhpClY2pSk6zJzalUG5cPFWAiaPPyG8MznIbPNsl+rVp
	kIGwDDYS6XJ5TXYNcQb99N2rDnuHJGatTFuW1QkZ40fQtjDNeECADKipEnDv9dQlosnr4Z384Yq
	2r1XWHxHQm06kQfoS8tNGEvBGNX6cXv8xoO7wLs+3
X-Gm-Gg: AZFdTZeNajddayBjaMerI/aI9hyyTab5e2mR2lmGD43u3vv1DB4GDxg/QwioTAtEcSb
	57DDaQWyIo/IlLRKpFaXXa05smEeXEbPLWNzZ6bdz2+BEoY6Eg+7WBTsylnyZDGdJD3h0uWZwJ6
	J5ph4bUjkloRB8BSyzh57K7tVvocX6kpeKfITAkqxJAmakobpulz5sHx2E/Ayuczw7tOnBSqHZq
	wyDwo+ohdSU4YVBpq5DfmKrAFtqUkksAQEWtX+K6CGPTSyr7ugF+ix5OU+90Lg8hfWLUHyPVPKT
	gF15J/LOaYBHtwBbixk1nTRXzqxoGUxDTfNXZJV4EQNj/YAAnCvF/ECRRSxJX3uaHKilGlFcESv
	lJqzVJudTI6ufkzJv49rvX2i76zVKHO8L1L8s4ztbFcw/0SHGSNVrQncB5zk4aJ8Rz8bRVZseDr
	vOrG5iwYN8
X-Received: by 2002:a05:690e:c83:b0:67d:aaf8:956b with SMTP id
 956f58d0204a3-680500ac3efmr945538d50.42.1796963538902; Thu, 10 Dec 2026
 20:32:18 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com>
 <ffoqr6mve6fh3btfob5zffakx7w3mnhmb3no7emgxtihghossy@khjz2wsezkcd>
In-Reply-To: <ffoqr6mve6fh3btfob5zffakx7w3mnhmb3no7emgxtihghossy@khjz2wsezkcd>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Fri, 11 Dec 2026 12:32:07 +0800
X-Gm-Features: Aa3M54qsu7g81lUbf07P4mwADEyEKp66maEWXbMF2us7SQ3-F_r8uEXRGZozVyM
Message-ID: <CAGXv+5FKu+Uxjpz+AquEkzakWT6evydf+iqBZ8ReNuzo+NrSTQ@mail.gmail.com>
Subject: Re: GPIO_SHARED_PROXY default m?
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, 
	"open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>, linux-usb@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:00=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:
>
> On Fri, Oct 16, 2026 at 12:52:04AM +0900, Chen-Yu Tsai wrote:
> > Hi,
> >
> > I just ran into some issues with GPIO_SHARED_PROXY=3Dm and onboard
> > USB hubs with shared reset GPIOs causing infinite USB hub probes.
> >
> > My device has a USB 2.0/3.0 hub connected to an xHCI:
> >
> >         &xhci {
> >                 usb3_hub: usb-hub@1 {
> >                         compatible =3D "usb5e3,620";
> >                         reg =3D <1>;
> >                         reset-gpios =3D <&pio 44 GPIO_ACTIVE_LOW>;
> >                         vdd-supply =3D <&pp5000_a>;
> >                         peer-hub =3D <&usb2_hub>;
> >                 };
> >
> >                 usb2_hub: usb-hub@2 {
> >                         compatible =3D "usb5e3,610";
> >                         reg =3D <2>;
> >                         reset-gpios =3D <&pio 44 GPIO_ACTIVE_LOW>;
> >                         vdd-supply =3D <&pp5000_a>;
> >                         peer-hub =3D <&usb3_hub>;
> >                 };
> >         };
> >
> > I have:
> >
> >     CONFIG_USB=3Dy
> >     CONFIG_USB_ONBOARD_DEV=3Dy
> >     CONFIG_HAVE_SHARED_GPIOS=3Dy
> >     CONFIG_GPIOLIB=3Dy
> >     CONFIG_GPIO_SHARED=3Dy
> >     CONFIG_GPIO_SHARED_PROXY=3Dm
> >
>
> Would the following work?
>
> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 221f48e6c2768..b9fc4c1891268 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -2224,6 +2224,7 @@ config GPIO_SIM
>
>  config GPIO_SHARED_PROXY
>         tristate "Proxy driver for non-exclusive GPIOs"
> +       default y if USB_ONBOARD_DEV
>         default m
>         depends on GPIO_SHARED || COMPILE_TEST
>         select AUXILIARY_BUS

Yes it does, but only for configs that don't have GPIO_SHARED_PROXY set yet=
.
I guess that is expected.

Consider it

Tested-by: Chen-Yu Tsai <wenst@chromium.org>
