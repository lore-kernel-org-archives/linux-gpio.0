Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074470;
	b=23UUKfwgKyPBJdfnaHqzEHB0PLVwRln4KJweXECiXCkrQYHjKDOGthQX2EDHrsLtirOJ
	 YyppdFcgysASqGnIWfJaNennYMsLoszcUWDSggXzRkoX1oESALwbF/cw/eilXsiU4tO2M
	 7qah+ic1UAenWkvI1XM0MFyS4jVyKOXxgeAUABLHB5Osgm06xoFLVajRZMS2XsEMx3WYT
	 C5sil0R88Pq0AC4KT8C+zFYvyehnfBmJD9S7iEOP9vQqT9m18BruG3TWkdaYQOUscGibJ
	 1uGkHPFLQM0p8MkbwU7+C7XujDfS54mbG7aHVxbgL9iO/hQAuYPpqv5/X0RX0Cx68hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074470;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rl2cslRrfvvQ6DGVSAEqYCtwDI7ogo70Q1VPLlmLr4o=;
	b=CNa6tUZoWaGX6IpD0VLs9CkSChwY3DwvGAaqoASbeTlMIPdxBIcpqncf5GpFdK6Kkmv0
	 BuWMbZnxvsxl88d2hw4zq4M0jYpMKSBeF2p+keRp+zapY1aqQVBVsOibbMa0z4yhSPsoE
	 u/idmX89/sLsPYpjuSdGntJMBUUHmwNYpLWEbvo0mfhVVeSZpstYkvRSQbpiCsOm/QMXf
	 Hsv8JcyLverSg745kIuv90VeQzrTPn8teXRdcF57wW55yY11XpaC0dQhM1pb25R6ArYlj
	 Sf0NIi8nci6cPyGELpnvi38I2VpeIOREekIGtfkChvTx91CLbZya2bbEB9qWOV+upRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GX/325nO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7DA606A339
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX/325nO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EBF11F00A17
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074470;
	bh=rl2cslRrfvvQ6DGVSAEqYCtwDI7ogo70Q1VPLlmLr4o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GX/325nONiHDxHhEjLYRuKKinZ/XtbHT7iuGlEaeyyv/DgMzSF/7pZiMrS1Hnc6bV
	 yBWXXnZrsciqr02jndp9AYKLyzqfLHuAvdv7Y2KXT2/GLt/3cn0EAuFeqsrloHvA21
	 3caqe78f86CWLZLtcbGAMThYDInnnKtJbgw39LPZ70+V5s/uuTglMW/FYk1rcTn4IK
	 zb/bgr3QjK9Ur4RTg3I680FdtuXyv9kkj8AhT8AQiuCbGpVEjNOWWlv/tEbhoKGc+f
	 whKUq4AwglrzRNYzACfGy4lfcxAFrWzXqvfhvcfM5FGxFNSZZgadsxAUdXrxd2E8/T
	 z9hQypk7Cxq0w==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c335ff461aso2123063e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:34:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFyZe0TWu1o11DgNs8AO+eIcid+lcZ1zrDwwj2BGgYV4T1xOuBWWva/3FC5xtXPJV8vsE/jgobnjvX+@vger.kernel.org
X-Gm-Message-State: APuU4Z9RoEo65xMqI7oyMaIzKs6B1iC8gAf5IpLN2BHVgaS0eoisu1rI
	DmJUnq1E2QiPPGwRTSJoYtL7MtsnSY2yqB4nDbsIiBGS2eGmT75AtFUrXCRsGQrrnNPPe4d65m1
	9QCaWQxfh8DoMBdCv0QkE3FFGxuXd/ow=
X-Received: by 2002:a05:6512:b96:b0:5c3:1984:3a33 with SMTP id
 2adb3069b0e04-5c341a355d5mr3762807e87.12.1796074469234; Mon, 30 Nov 2026
 13:34:29 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com>
In-Reply-To: <20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:34:16 +0100
X-Gmail-Original-Message-ID: <CAD++jL=__D-DUhmNOq0kotJYfG=hCdTnNCq3KsQrAAXaW6AZeg@mail.gmail.com>
X-Gm-Features: Aa3M54qu56E-ukpX87NuGYlKfuzpN3YoIQ2i9F92qgdthqJNfyeVa2E8BZchmpU
Message-ID: <CAD++jL=__D-DUhmNOq0kotJYfG=hCdTnNCq3KsQrAAXaW6AZeg@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] gpio: make gpiolib-shared more fwnode-centric
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniel Scally <djrscally@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Kees Cook <kees@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-acpi@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 1:46=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Currently the code in gpiolib-shared.c only supports OF nodes and uses a
> lot of OF-specific APIs. This series attempts to make the code more
> generic, ahead of extending support for sharing GPIOs to other types of
> firmware nodes, by defining two new fwnode operations, implementing them
> for OF nodes and using them in GPIOLIB in order to limit the OF-specific
> API usage to only a few places guarded by ifdefs.
>
> The new fwnode APIs are:
> a) property_get_names() - this closes the gap between OF nodes and
>    fwnodes: OF nodes allow users to iterate over all properties while
>    fwnodes don't advertise all properties in any way at the moment
> b) count_references() - there's currently no way of counting references
>    in an fwnode reliably: using fwnode_property_get_reference_args()
>    does not work for empty references (e.g.: phandle =3D <0>, <&foo 1 2>;=
)
>
> The first patch adds a CLASS() for string arrays. The following 6 define
> and implement new fwnode operations. The final patch generalizes the code
> in gpiolib-shared.c.
>
> Merging strategy: patches 1-8 should go through the driver core tree and
> be provided on an immutable branch to me so that I can pull it and queue
> the final 2 patches via the GPIO tree.
>
> This series depends on the series from Alejandro Colomar adding
> strprefix() as indicated in the b4 tracking.

Overall I like it but don't have time to do an in-depth review because
of the AI patch storm weather, but from a quick view all this
looks good, so FWIW:
Acked-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
