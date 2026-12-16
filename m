Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411044;
	b=asge/O3A5z7VDdcVJ5AXKjCxUJqyA8uR4PTSOu7ob+YTkuiOQ6S1gOujIfRf6BtngohY
	 baDfV7hKkDG2trocqaIe0fk44e9R7irnEP8/KvdfUp9b94QjqnhWqxkAdWwvMsX/+aFLi
	 NZFHlhvsyjA7Yunt+sIuF49IFZ0bbCS/pDnZ568tukx8rmZXtfyXfqzEK0lDuMHX1DZco
	 xo60d7Lpp+yTwVfvfNel8sA8Hh1ydKlTRrYGsHX71qw2B4sqqGY4KQKhi8ScEFwjBmSTL
	 SWekfPZdC08kKmWtnK/fJS/09HhLPSi6lH77/XKFR9c3htSKBvEcpq3eUq88XN4Y6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411044;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Sq+4zIw3ebDcIY0w9ClntFd0BjvpxhTvaSoIFoBTwU=;
	b=tZYZFjC6Xfch0w+r4nKdE87Cv6y5rI23MuAyOqlHoB9W4leNhsquiNCp2ppepPvPO/J+
	 sXEjxzg4bTfbD93FS+JvlArrGv9hZiN4MOs/saTgoKIXbkk4+dNTQLOWmpG4li9Zc3FB1
	 h2Hu2BAKohr/3GBm9E7KPXfQ96an0Kb8HO7jwUrMgkU5F/N9WJG4RR3MutxZrhcYn+O92
	 EMpj/sMrb7B6DAA//smkioUV3TLI2IgQIiV2ZbMPR+RVjPw25Vz9K7notraHUsp9ZFJPL
	 n77xIyMykyAw+eYFL0cFrSi+vWrCbsqqS239yz2RbeyV1DZX7f5vxjUbrGPZEoaOCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="clGkt/0L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30156606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clGkt/0L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D094C1F00936
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411043;
	bh=+Sq+4zIw3ebDcIY0w9ClntFd0BjvpxhTvaSoIFoBTwU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=clGkt/0LYd/+I7sGuob23zfS7loEpqkD0XxONOuJNLtpDwxpQ3v1yC5I0sdorhSaw
	 Q2E/9ky6hDo0RwTiYFiobj7pG9QWnLPRUdkxFxQ/Hh9l5Kd6q009o67ICNYiAdu471
	 iwL6Jgk998iostkDE/jrwB9CAjKqTM8KDw08Z4dIw8fNKcbLa2kwGkHoRPD+dd20NH
	 j8scyQR1lOYWgU4qXB049+giMqs+rQihNC9HufuRWeUcGCIg2N99FGTZ+yxNlo8OKT
	 k9+9qA78J9MlSRKc+zRCVFNKAGOweRbS9QI8hYuCNFon8Z8woHLINYMcZnCWoreyj1
	 0gCtBvMiNCwFw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso1075209e87.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:50:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEglL71iRzoQsck9kozQ3SetmG/4c8hnqF3b4HqMZp2urg/lPSnSAEcjYcLFFYMl8io4anT6S0yB6Mc@vger.kernel.org
X-Gm-Message-State: AB4q+uGKTVl6XJ7A25wEqboFKmDpIs7HCyZgs96MpYk9b9zEQESxm6xq
	l9jsoMei6Dqe7zih/jIbUkJUWrS4tH9Id2A6n2hMrRKze2rXdGXChxVCU6QHBOT4iSQs26i51qE
	Cuu3ofj20NyB92tbjDOw4EAvfXJEuVpU=
X-Received: by 2002:a05:6512:31c2:b0:5c5:4010:121e with SMTP id
 2adb3069b0e04-5c54dd11fdemr448971e87.19.1797411042662; Wed, 16 Dec 2026
 00:50:42 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214093925.367529-1-mwalle@kernel.org> <20261214093925.367529-10-mwalle@kernel.org>
In-Reply-To: <20261214093925.367529-10-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:50:28 +0100
X-Gmail-Original-Message-ID: <CAD++jLnJ77pPA5b4UXVbcW3_TqC3NksAtnfFjCE=SWUM+mXLSQ@mail.gmail.com>
X-Gm-Features: Aa3M54pzFULTatx44GvzsblRLIZR9fu-hWfToy-vnWPnSEM7N597JLOnSxxNaHw
Message-ID: <CAD++jLnJ77pPA5b4UXVbcW3_TqC3NksAtnfFjCE=SWUM+mXLSQ@mail.gmail.com>
Subject: Re: [PATCH v4 09/14] gpio: idio-16: create the regmap-irq chip from
 the gpio-regmap callback
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:40=E2=80=AFAM Michael Walle <mwalle@kernel.org> =
wrote:

> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
>
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
