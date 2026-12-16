Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409685;
	b=PBqRwmvkjEiwufilWTQRYNlJKkvDX4sSgMqjEHcVDU8HXtYgAnLkSuKApkhgEXtqmm5s
	 wSN5SAiT0VbEOI9WKiwGVu/PNMsthi+zJk+14kjKHlnScGNPtqdoeIBbznU+GVsDxrjeg
	 YaD2SGdUm+l/dM7pCOOaLmwpi36R/GqH97ebqsHFmJc/e82A/Ggp0ihfpK7na5CERWvoJ
	 cgAnv2Dpq+I9HBKWc5D1vukYLNcq3HYXLOiA9O5wO5VN6lJfLyBAfzCz50gzSqAmLuKtv
	 c8mH4Iusn3DGIKDdcTN857Pwf9D3AdJO05IzS5/F7Wp76A3WU9R+sJ9xabclY7qtgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409685;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4F3xxX8af3j2de4+P+Go+zD5coZEPWe9snG/XNfQBnI=;
	b=PTitv3Aj37PX3KRBUE8anLjMGLatPDr4sdI/psSXMoE8/psefAOmAbolSeKCxCcl1Xoh
	 S/ncljitqWro4BE+EMX/RSGQ1qBi3WQilGb04fytKUu0dlPVhtTC6brjxM2Ju7dlHNnVO
	 +aRPEWNeM9bXcmGkjb0nnu/XVz3JkDahxzWfadM4zIxiLgiEWueEYHmJqSNzdlxewjmNc
	 qdzx7hNhNH5nS3T2b3FbpemPoJ2FxqsjqmgbI25AdCGnT35AhoDmBusHG6AIoTgcobfCi
	 Ec+oM6f10KfLA31KcRmc5UarZjDvCJd62wmSxxogMy6whr6TVJTaRswEtkaD6L2jmhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtsEpqO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEC1606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtsEpqO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D741F01562
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409685;
	bh=4F3xxX8af3j2de4+P+Go+zD5coZEPWe9snG/XNfQBnI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KtsEpqO4PPr4HzrKlXULGkgu0O9m3pzeZp2IFAVqdqpI6GDnpUj+UWjhzjx9xKBas
	 Lh0KoEE5/ng2Fcd+6kaZE7EEiz77TFMMeELHf7qtqcbXfB4C0xaAoKImzlK4uOKow/
	 hM/fHgy/P7o1ZqvjjM5dezWSMAkh+aCGxJ61TMpTDSeD9OaqexoOe0p2pEROLNftR4
	 ZWOTerMmWXTno0mQ3mHOD9B5+rhnMRgwxwxV+fpAyN7+Y+bQS6wlbEAIXj3ZzBdG5P
	 SQuCGLb9vgqKIX4cYWtIz2eXRPjl9Zfr9DV6KU7YGMGB03VkbL56kvO/oURBvANKKk
	 7aVHbNV9q5fVQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1199393e87.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:28:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHfZdKvrGnDFQvboxkTL6E5yuxM1WFU1mzkR3Rtark3ctVYXAaDimHDI8TG/e4rI9ZL8XUI0jg6A60z@vger.kernel.org
X-Gm-Message-State: AB4q+uGSBLnUeKHvWSLLw3gpkgsvm3c5pOtz9KOkcAopqSCX4p5N+qOr
	RaFBKDzFkkcxhmwqSHl0XavskYhhoM89z/WAPSU5bB28dglgc8yqWI3xXOBKinxSYBI/6Mnr+g3
	ymsUwMaYwzZDnaSNuZZezKSZbyLWRHJA=
X-Received: by 2002:a05:6512:1255:b0:5c5:49fd:1b43 with SMTP id
 2adb3069b0e04-5c54dd11ee6mr508278e87.15.1797409684171; Wed, 16 Dec 2026
 00:28:04 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213185656.204894-1-cyan2254650260@gmail.com> <20261213185656.204894-2-cyan2254650260@gmail.com>
In-Reply-To: <20261213185656.204894-2-cyan2254650260@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:27:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=fp+7C1_=Fy54E6S-OfS4LBojBFernhQ0_vJiyPXwUxg@mail.gmail.com>
X-Gm-Features: Aa3M54qvk3Vk71FLXCuh-u2E7Xqt1xN9bkpdmgV2151kNxg7Xq56kL8RaVNjR4w
Message-ID: <CAD++jL=fp+7C1_=Fy54E6S-OfS4LBojBFernhQ0_vJiyPXwUxg@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] gpiolib: add gpio_device_find_by_reference()
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pufan,

thanks for your patch!

On Sun, Dec 13, 2026 at 7:57=E2=80=AFPM Pufan Jin <cyan2254650260@gmail.com=
> wrote:

> Consumers outside gpiolib such as the reset subsystem parse firmware
> GPIO reference properties and need the target gpio_device, chip-relative
> hardware offset, and Linux lookup flags. Doing this outside gpiolib
> cannot run a controller's of_xlate() callback or apply OF flag quirks
> and translation.

And that is good because the library provides encapsulation.
https://en.wikipedia.org/wiki/Encapsulation_(computer_programming)

> +++ b/include/linux/gpio/driver.h
> @@ -836,6 +836,11 @@ const char *gpio_device_get_label(struct gpio_device=
 *gdev);
>
>  struct gpio_device *gpio_device_find_by_label(const char *label);
>  struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handl=
e *fwnode);
> +struct gpio_device *
> +gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
> +                             const char *propname,
> +                             struct fwnode_reference_args *args,
> +                             unsigned int *offset, unsigned long *lflags=
);

What about no.

We need to find a way for gpiolib to either do what is required internally
or expose the desired functionality without exposing gpiolib internals.

This is just one big hack.

Yours,
Linus Walleij
