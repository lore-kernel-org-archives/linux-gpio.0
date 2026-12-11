Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999481;
	b=nrcMrKyuTIbs1M3hyUWOcgd6ozXzPEX6SKpW+qjqoxqCNT+/gaCrNocjzHjl827V/rMr
	 xd8I29NwfGJRUR0BDtR2oXpSdVSXgCQeg+MPkCs+Fwc4eOPYC9S6QPOSlfvdqYBIbbBpO
	 ShQY1w64kaJIFGSGr+P/O51UcHF63B+0wO1W/cBhzlzaycvhnrrRuUljkqmiNxNunhVt4
	 m9lQQy/mYIl6ysiKzWxvhyAN3szo9PIKqAVaETek3r3Y4CumAzm927ppHD1XFbwLa1ktN
	 CqfEKApwg/Vqx1mq9eyANBuCVeV0oOTTyi653jh7kSY+audCpasMwlTQocSQSHmYXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999481;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Axd7E4PhO8yKJe/H6+88vFTH8iO0BfhUIB9AS64A1xU=;
	b=zyQq/3/JCgx8CImp8LIsMijgwERlTB0Cgik4SJX08sIF1wC0rpjYhs3iSijewZdzNQrU
	 nPkv/DXnBm3k7nxQUGg6I+/bnPoq0I1srRLuJcYZQvszhlIYyADpa0BZcBK3JxHhcVmGw
	 OmwyVL0iXn9AtOoS/BZqhRhe30n2CirGNldw1jB5t3xh2koC6UIiO1ZlZB5q/jyrz4p1z
	 f0kRV2y0O4RezGu82Brjw8GBuy/1mNIDbvjbE8Ja+YhImYthi3IV6E/S9j/V/qlqn7Ab1
	 94hHJ9zL8YC0AbAfMgwmwTuQZRX4e411pvwUWmuhj3qGdqrGJr/CF6HPsgFLYjMLGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aodWAdVR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2605E606A327
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aodWAdVR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42FE1F01571
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999480;
	bh=Axd7E4PhO8yKJe/H6+88vFTH8iO0BfhUIB9AS64A1xU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aodWAdVRMOkttSRYSw066ga9pfFZZyAIrcTsOTFkbOKVP65kIRYgx5xnmY3yOP5rV
	 vU4Wv/jz1not2c20cl5WZrLWg4MUVFlYPiCYh6LKF2TrjpCbwn/ngo8sjoAKvJUynT
	 PTwg+JFeLCHKTn3GnnxqoNrSrtBiUiLwqyFWEr01UczHleqQ46hK1/CvJf8TNsCkHj
	 1r50ZkdOQIt8zGMmLUbun5Au75mS5msbZ7LKn1egzctcsadCScPlVeCIXj8J+1LD9H
	 i3WdnUKQzbOjSKVz+GOsKtPEfjkVBWUmhBlZh03ljnwSeQ+o0NbtPL4F6UeNXCRsxA
	 2iNIQsUyxtcgQ==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so751742e87.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:31:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmbtaMdQFvK/s6mTXv4VmvkV1wYQ98/AnJ++JhJ3kdsQ0dx9oLAoRSxB20T9MgDtNQ8lMAn6www647@vger.kernel.org
X-Gm-Message-State: AB4q+uGhjuTL/KFBC9u6/CkzuBJMrWr3+WKah559aAFhPmq6PypKhAs/
	8+aaok/Yll347sVr5/v/TWkop63ZIZKrMbSZby+jJobBVjJxc6pqtVfEZBNQdK1R5CqpAxe4a8t
	u2U8/4ELaGLjBLqrziQELB766JXnAAX4=
X-Received: by 2002:a05:6512:224d:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c50553640fmr646014e87.57.1796999479510; Fri, 11 Dec 2026
 06:31:19 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com> <20261211-gpio-get-dir-no-warn-v2-1-6da3cbf3896f@oss.qualcomm.com>
In-Reply-To: <20261211-gpio-get-dir-no-warn-v2-1-6da3cbf3896f@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:31:05 +0100
X-Gmail-Original-Message-ID: <CAD++jLkoAC9D1s4XB8LFEn7GJ4dGe49nC_m7H0rW1xhaB8uh+w@mail.gmail.com>
X-Gm-Features: Aa3M54qf1lOn5dMxNISV-5b4FKNitH-CMaPv4APHNYjUvbwSoveFkGVrjWHky1A
Message-ID: <CAD++jLkoAC9D1s4XB8LFEn7GJ4dGe49nC_m7H0rW1xhaB8uh+w@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] gpiolib: don't let -ENOTSUPP from GPIO drivers
 leak to user-space
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
	Kent Gibson <warthog618@gmail.com>, Alexander Shiyan <shc_work@mail.ru>, 
	Alexandre Courbot <acourbot@nvidia.com>, Andrew Jeffery <andrew@aj.id.au>, 
	Russell King <rmk+kernel@armlinux.org.uk>, =?UTF-8?B?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Jonathan Cormier <jcormier@criticallink.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Jerome Neanne <jneanne@baylibre.com>, 
	William Breathitt Gray <wbg@kernel.org>, Michael Walle <mwalle@kernel.org>, linux-gpio@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:14=E2=80=AFAM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Several GPIO drivers return the kernel-internal -ENOTSUPP from their
> direction and value callbacks. GPIO core passes it through unchanged and
> it ends up being returned to user-space via the character device or
> sysfs.
>
> Convert -ENOTSUPP to -EOPNOTSUPP in the gpiochip_*() callback wrappers.
>
> Cc: stable@vger.kernel.org
> Fixes: af0a33e26c1f ("GPIO: Add driver for 74xx-ICs with MMIO access")
> Fixes: 1736f75d35e4 ("gpio: aspeed: Add banks Y, Z, AA, AB and AC")
> Fixes: 380639c7cc78 ("gpio: add generic single-register fixed-direction G=
PIO driver")
> Fixes: 856ed97af5cf ("drivers: gpio: Add support for GPIOs over Moxtet bu=
s")
> Fixes: 57e30e00bd5b ("gpio: tps65219: add GPIO support for TPS65219 PMIC"=
)
> Fixes: 6219132cad6c ("gpio: pcie-idio-24: Use -ENOTSUPP consistently")
> Fixes: 8d1e84ab0176 ("gpio: regmap: Use -ENOTSUPP consistently")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
