Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074676;
	b=PO/GCpJlkAHewFnauTkFzxjnPFAnPCEG+oCM+ZcKq80gf5I2bGMvdHA8WFtGJjjVk+aA
	 TPERsjZuDVRkEL+F3DbFFiBSmBcoB+6aYURPXQBlyVXzsnZv+/u8JJSO+p6dZcmzBngWw
	 u/7pI0tTUZJ+hYkDSNhFB1m3LStNGF0OfjDF+mJenTiPjNlZIoZxKPNZJNjS0Zz/6jb6+
	 uywTB7xIciagbuwBjPgZp0hRLxakSi2JZ6EsTx8KDIWSylLik8qTcmNeng0mP4rhmnppV
	 nUqNtri0SreO0ZonF3c1ny4k9XA3FXAvxF0AyMlmz4z6YZNSKvM/g0rqTi6ha8kzKDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074676;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bFx6h8Rjprqhgw83RX8VUV6ZsU98kgIjwybUbpJSUjM=;
	b=nSsUDc/qJVkCMXX1NZ8GCqNWgO2+B2FiNZS6TtrsqAnrBss50EI6eAQHXmWQ9aKxrzUc
	 P46rl3CzXNvDwlRxBna10b3ArK9yfp3BnQDeuPOK2sz9eiKWAW6zWc8Cu7aoBflI1yWKJ
	 dVrfVcDEJ/bSw+seWWN+jAYLt/RgoyJ/zyf/vivSSqwpRKt9WzbmfqAurN25E0viOxzDD
	 VMv2SRqX9SKSZi5yrf+uxs/Eq3brUP/UAy7dEsYPbGo+KdqxmhdjdawDbevp9L/StwVPR
	 XK48ST7a+3OTmsMDI5rEA1AjK6u6rGzq6KOX0pIL8JMmhL2VzBsSyQ9YJiYOtPijgMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WY/08pFN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D21606A68E
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY/08pFN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6331F00930
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074676;
	bh=bFx6h8Rjprqhgw83RX8VUV6ZsU98kgIjwybUbpJSUjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WY/08pFNk1H++mIvJNZCpX0U/4cfL+8ptCpiSt9kf9E8JhPACDz7ZzL+LQU2kThev
	 Yi0VtF8cXDQKaZdCt+tXeqb7VT80slPDccqb0H5vESwg7ObPq5Ar+/H+j90OLs/ONA
	 QYERkbFqdlHgAYl9mTePBFXY1b5Qbg7vsKq91ISiWoCpEuy5OW84pLTIg657ClsqI/
	 OAwcMN8ounyTj6YVPo5LGRM/bJS+I/2scfIBpRfXWveTQU75ZU+bjveoEkuUjymfgJ
	 GKGuNGxf2IrW2dw3Q1q70mjZBTH7mItHv+GSOm8Zkmwb109Q0P1quJX3iiPCk80efY
	 XOXDDLOXpxy+w==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so105653351fa.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:37:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwnNzKU2CNJdnwD56OsCR+HD3QOAzi40fNE99ShASHUnbsZlVb/E7fip2QA/Zb15NjA920TAtR7ojM@vger.kernel.org
X-Gm-Message-State: APuU4Z+3kjXM2Br6KfKs/t8JaE1mBr9+Ywndd5WYcc+vUKsHnDvRJo7q
	0qSUerrTQcQmVhirXfqZd90QLvbf/I+/Y4WvEpwapviv8X9jWctnHSKukcOPGyWu5a88+wJEQ8K
	IP6GdUvRgEt4EUKv2DI2pMTU199mDohc=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id
 2adb3069b0e04-5c1bc838c7emr8941556e87.7.1796074674939; Mon, 30 Nov 2026
 13:37:54 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121155810.706866-1-jonas@kwiboo.se>
In-Reply-To: <20261121155810.706866-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:37:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLnsdqkKHBamrTctuzJoPORmPjHJ93GCR3sb065QbJQedA@mail.gmail.com>
X-Gm-Features: Aa3M54qKU5pLdn0WE6jp_mIvQp1NrbgF8TNIogQ09YI-zQvYiTQK5_MPrH_QJdY
Message-ID: <CAD++jLnsdqkKHBamrTctuzJoPORmPjHJ93GCR3sb065QbJQedA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Fix pull configuration readback on RK3506
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 4:59=E2=80=AFPM Jonas Karlman <jonas@kwiboo.se> wro=
te:

> rockchip_get_pull() is missing a RK3506 case and instead returns -EINVAL
> for all pins. As a result, the pinconf-pins debugfs file omits the pull
> configuration for all pins on RK3506:
>
>   pin 0 (gpio0-0): ..., pin output (1 level)
>   pin 1 (gpio0-1): ..., pin output (1 level)
>   pin 2 (gpio0-2): ..., pin output (1 level)
>   pin 3 (gpio0-3): ..., pin output (0 level)
>
> Add RK3506 to the case that decodes the pull configuration from the
> register value to fix pull configuration readback on RK3506.
>
> After this the pinconf-pins debugfs file includes pull configuration:
>
>   pin 0 (gpio0-0): input bias pull up (1 ohms), ..., pin output (1 level)
>   pin 1 (gpio0-1): input bias pull down (1 ohms), ..., pin output (1 leve=
l)
>   pin 2 (gpio0-2): input bias pull up (1 ohms), ..., pin output (1 level)
>   pin 3 (gpio0-3): input bias pull down (1 ohms), ..., pin output (0 leve=
l)
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>

Patch applied for fixes!

Yours,
Linus Walleij
