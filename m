Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992932;
	b=5IPss9n9Q1fNGMwJCLKAsb+CZ2xUmYWAnQKZks/H3TymFEthKoZNLepDLRT/YibKVY+s
	 LNjBs4tJ+DYXDGetuF4NVOhYwxmkEJbcNdZw/6bECq5KqEb/lZykqkXJeCP0SHovpjRgy
	 Qvmoeu5KxnS+a6gzT/puFnOe/9rHMUy2xRwNIi1Tm/5kxLQeINFcll3I4aQF8AqJgrLYu
	 7PLq44IyHJRVOLdOrOw/lhLXlhA6MC/R4iHHWXhiTrGnD4rIFPeSY7XeoyVKCSldj15UJ
	 /OjRrh/mQaTichuuHT4f7Zylo+GIDQ/QMlgFVo1bGP2J1bX3kE5zrr4Ubahvo8kJiXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992932;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nTz6Ozr8JXYKE+Z2GA7bArePdGzZAKGHS8hdHSXq/l0=;
	b=Vgb98rNaa4kQzBzzR4nr2rpfPWKCd9DrhUxWKfgs4diWTfqko19QKlBsIgvE1KByJ9IC
	 LN7cZ5GlfnLFHYA8ixhoGtQmPA+zNbsOR0sbKXT/ZqomAIvCw/1AogHlmGe5Bwwey3YSb
	 F0Tnxm4tMwNMgdyLUFmLku11879lSZI+Ub7jLPLGtE/6NCkK9QyLO2px8+wH8q+gPgG0E
	 prthn//nQ5XAC4T7mt0h20WuPcbPQca/Q8wrQI13OuwgpXj9lJFqxPYGXv5nbxGVymU8D
	 AzVb9PeqPWfvSrWRb+iqZ7H8FqEa6t+gJ+Hq0gItVC9k8scv9CsMFlbkeifzoHfJP8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIhhukMJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54540606A31C
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 22:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIhhukMJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9841F00897
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 22:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795992931;
	bh=nTz6Ozr8JXYKE+Z2GA7bArePdGzZAKGHS8hdHSXq/l0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZIhhukMJP/SAvyHGF5uASy6ao/hIYNKlHitvXwGkRszKi1KYb5sxpGgUlYKPF9Wn6
	 mZHYIEAGTMVX2YGhSaOFIJR23aOBGEezicc6REQPayACzablesdGMWO6zT/2NqCCnY
	 XL7mWSBWsUMMmCe644lHSK6jFh/ek3ZYfmQilNCxVH82e9aJ3F/7ljLYRiQ3rmyV0i
	 3W0/NWjmh+bdsMCD1GBBpnusNxAg75Hj8G2yHszhpexoYWBMBG8drpah8e8B/dLxQU
	 4ssQ2+yOakpr3wmQivZlwoE8zO+fAk2wNEyqaPPeJ8uZKdzNHKddojAnhOJSXE8Gm1
	 fZxj8e6EbUuQA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so6185228e87.2
        for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 14:55:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9fwx+3at2bvjmjwU5m871lHs2XgrMYf+0YBJDUX4WFh39BqJxezitHguXvHyc6woqaHet7J70f2lW@vger.kernel.org
X-Gm-Message-State: APuU4Z9EXuCc6PoKLJS10Dh+824UkvFyObXq5P97bnhCunGIDy00s2qu
	OzrHfDOE43/uOQFm5CdOMsQF/pIwakCOYALJapHkzff8xvWxjNKY26NtJ547RLT0f9fGgv1aB/V
	IHRghq3PppnmhAt136o4VeGllPh9UwkI=
X-Received: by 2002:a05:6512:ba6:b0:5c1:57d3:1770 with SMTP id
 2adb3069b0e04-5c1bc663cadmr10557248e87.7.1795992930648; Sun, 29 Nov 2026
 14:55:30 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116-gpiolib-chip-removal-v6-0-aambrozewicz@nvidia.com> <20261116-gpiolib-chip-removal-v6-2-aambrozewicz@nvidia.com>
In-Reply-To: <20261116-gpiolib-chip-removal-v6-2-aambrozewicz@nvidia.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 29 Nov 2026 23:55:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=j_Bb0daaK+igeWBNRcGCgbaTUr-RJJdbehWFvb9etvw@mail.gmail.com>
X-Gm-Features: Aa3M54rkEcXRGLr1Ubt_FocAdo7VlrVvB1aPNrDOUWXzmwG6CdmtilIH3svHEH8
Message-ID: <CAD++jL=j_Bb0daaK+igeWBNRcGCgbaTUr-RJJdbehWFvb9etvw@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] gpiolib: free the label of lines released after
 their chip was removed
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Kent Gibson <warthog618@gmail.com>, 
	"Paul E. McKenney" <paulmck@kernel.org>, Herve Codina <herve.codina@bootlin.com>, 
	Jia Jia <physicalmtea@gmail.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 2:47=E2=80=AFPM Adrian Ambrozewicz
<aambrozewicz@nvidia.com> wrote:

> gpiod_free_commit() drops the consumer label only while the chip is
> still there. A line that user space keeps requested across
> gpiochip_remove() is released when gdev->chip is already NULL, and its
> label leaks:
>
>   unreferenced object (size 32):
>     comm "gpio-hold"
>     backtrace (crc 7ff222d9):
>       desc_set_label
>       gpiod_request_commit
>       gpiod_request
>       linereq_create
>       gpio_ioctl
>
> Clear the label before the chip check. The ->free() callback, the flags
> update and the line state notification need the chip and stay under it.
>
> Reproduced with gpio-sim: request a line, set the chip's "live"
> attribute to 0, then close the request. kmemleak reports up to 30 such
> objects after 30 cycles; with this change, none after 100.
>
> Fixes: 35b545332b80 ("gpio: remove gpio_lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
