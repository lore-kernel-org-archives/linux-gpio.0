Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942407;
	b=cvZqr1vMS+Znz2CjXSKeG6GMe1bYV1t5vJ1rCAKsxlU71Bemcl99xTU7bYI6joHgluZ3
	 R6645FiBvD8QELd/fwhTXgnbww6geE8sjhFCsQJ07kXzVQrt9EiiXamiyOkfGpL4I44FP
	 6mY3enrMnT8BnjL2bdtnKgRlJ4SBzyBXHWdBNqsUwLoLpBNTGg4fceWGLbYT9IdBffa/S
	 xQNrkwy6m0gJXrzn02ZMah5Kb9Q69XwCKkMkq4abPSnZn6EkXSpNHaQidgJAHq0+k345t
	 4ek8wiGfzL1bWh60KEjFWdqDxrwU1lLLcY/bGtpzQWStYqTxQ4JDNwjnYEb7ZnUr43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942407;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+AAK2oWnVnx/V7YB+t4on5L74clIOvXSbcxnOpWA2+c=;
	b=ilgQ/No/U8TtWnuyFgprMjJWsITyvQY99MX5atvHuVQt6nlvHRjnGsjwMsTXLLC/T6KP
	 Qgz+OHPuaFfacEzTyiKr9J1ZVY0MoKgV8gkjJte6B5oRXW4aHKnR8IECjjBUJLjFJ72D5
	 u+2yULjy/hdV0ZbcolQB9Hq7KvzrLnnbCKRMM9wx70nddNq6BZ5JI0UUl4hVpdOiOIObA
	 eF5a3J+BVZKHssKJRN6pJ4q/5p7DH1SxKMC9EHkK6EIoykbBDoQGJCG/mZhge5l3+7dt2
	 Br6pSFJgkOdroXBjcwcnUpE8MVKulm3Jy4nXrmb7J+xvGZAtMIHhiB5jWvLbE++U3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XdmQu/rm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5E6606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdmQu/rm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48F5A1F00A13
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942407;
	bh=+AAK2oWnVnx/V7YB+t4on5L74clIOvXSbcxnOpWA2+c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XdmQu/rm9V8yZOaJJt5odNO9nifXd0Cj0qPRrfHJnQgrNxOvD/Z9RoFpUQmfB9e6z
	 R7rWYulhe3ZQuyqPxDIxVYZb5j7GGfUcN2UexPJeROZzxC2YDgW3qfAvIQWmXFMDUR
	 XxFpGk/y94O9uRFFWD+Ip3BMKKQv9kDD4aoOQqtqixronHoId11w71r9ty0ZF+bHhD
	 gBVQAMZGWR1WjgC6FwVFaoQgy+9Pyssfy+VehICtmrNRMlIXmL1KB9K2n7ijCy9TGD
	 rM3ilHadH2KX5TkcNomLvbA2pX2Vcy5CvYd+xn8dRuoLNHykE5lCvpyv7Hm7aukQAu
	 K2B1/+Zoisq8g==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso189859e87.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:40:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6eFOVu7fX/aMLPHsxPDEzMb46kw9MIbkYaQFqqO4Lzwp5J0bbeZ1HCDdTXSfNfFrhISvBuCsrp8MI@vger.kernel.org
X-Gm-Message-State: AB4q+uFuRq5imUcdqtAtpYQo0URMxKdwz8ljTDh3oC7oxK82KCR3JQsH
	+aG+Ex0Cps/MQiLAybgXjfLxHJBZEm8rJU5yJgyljiPfmiyNQCTo3WiEskXZl0P/bKO1z0iEZ58
	pxZZ56yscFkvjZ3bUieKwOERuwYYfVus=
X-Received: by 2002:a05:6512:2244:b0:5c0:a4e:5ceb with SMTP id
 2adb3069b0e04-5c50555cd08mr156342e87.42.1796942406066; Thu, 10 Dec 2026
 14:40:06 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:39:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLnSZZhL29_L7_yEeUgkDn4h7GzDcKCMmoUxYq8cAyneyw@mail.gmail.com>
X-Gm-Features: Aa3M54p9JiF5RvC6mfuj5R5o3X8fWmFhfBxuLNaDYAPg7mRuaaYNo5cAf0Zo5Xg
Message-ID: <CAD++jLnSZZhL29_L7_yEeUgkDn4h7GzDcKCMmoUxYq8cAyneyw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Lee Jones <lee@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Bartosz Golaszewski <brgl@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:44=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:

> There are handful of drivers perform the same check in different variatio=
ns
> over and over with a potential to make subtle mistakes. Unify the check b=
y
> providing a new helper and convert a few users as an example.
>
> Changelog v2:
> - fixed typo in a new helper (LKP)
> - fixed OF node cleanup in gpiolib-shared
> - collected Linus' tag
> - based on previous patch against gpiolib-shared
> https://lore.kernel.org/r/20261208171828.403210-1-andriy.shevchenko@linux=
.intel.com

The series:

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
