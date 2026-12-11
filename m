Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999533;
	b=3GyoZuNwN1P77+E4iQNdYDUcUnHCOEd0sOM0Ky8Ln1PQ+UD+HpD+KO5+6HIcXgU2rIPg
	 ZIHi9IXGCjbbLVJJSgYmnEUsVv2TR43qRB1TTq0Z0XPNJDxqITiJVeAhPPE7JC5RRrYB8
	 s9OLGjt1hGHZjGRaCI5t7Wn8xuBKOGu0sbSWSPv8b/rT7EpE2GszmpdtPAWajObv6+zvF
	 uTx9M9IUeWB89SzmVvh60XEZNOkxNw5Y4QlrML92r9/Gq7+cWIyz2umPV6+WL2TgSX1s2
	 jkmvL5QZOiONRJaS1To8yohtMOWqgpqDT+5cvZ0kZrc3AxzBG0X9dQaRMiwgXlRb9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999533;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PeddOIwz3Rx/TkxtZjGtWFTziI4nlZZu0yo5lGsqyD8=;
	b=ChJj0yqCS5/fHsEZcS9fSijxZyB5JRHPesNP/NT4JuJPqhdgL4SsO8CkCEvwen25DMQJ
	 Sov4zCfg+wtuVFbEH2ZicAet8niBSD+o3vFHJ06Dk9lwFqNML4jhM9k2o8tu+hcwKbssU
	 zpsaYWgMupLtNerTNBDlA/T49WL1OMtXvG7xRg2ofHtrTh58hqH29JZ958dBMR9D8XGdp
	 Q9+5dsikjNgNCt4JiX/zZ8Zf9fW+reM/sR5EcelvpLBzQS7bdK5qfA6pN1/KpK30Igwv3
	 +0QQtq7fidHeqPUZM82lkLe1rIhsP0VtfPJILw1cCt7hSQRowV/4tiAnms1m0sLUeSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hL9LepN4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8184606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hL9LepN4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620041F01562
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999533;
	bh=PeddOIwz3Rx/TkxtZjGtWFTziI4nlZZu0yo5lGsqyD8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hL9LepN4wGRmj4zy3Qj1yzQJz4HQ3nrY6wezzu0uK5ktXifzMQxj7T9S1eh07V0p2
	 Zkb/bGzcNd3pHJ1rKzWEnSFI4zsPJZdKW9QDqgjKicd2F/MeB2rEwuCwmHZ3tCwy+E
	 kKSE/ubkZSPPihpd1wo608DJ642KtNhpg/pTBZjFnUPKMrbQmPrvUlo3VE8SdZxwSJ
	 18nfuDK1dreFmEn6m0B3Y2NkLX/2uYhDHuLtgZyUcugnncYUx9ye4UNjqmvnjiInWC
	 8dzQw4CDguWWvFpxjQb2Bclj24VHaj0XJZQQ3i7AUYXlYVLo02NQGtmZrM8AITnFvU
	 Y3lte1XEat0mw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39d5028deso694562e87.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:32:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGeYnszC7RfYJuSG8kOv46n3/OtDn4ro3aLQyEt/Ya4T08OVb9DKiUV9Sx+fV3UjfgIVobuco3eFNev@vger.kernel.org
X-Gm-Message-State: AB4q+uHnB/T0swZBEPn/HcDJPXxg3zzo6YtoINl22d1cgiIJY+IuPXtq
	8lrxQerv8YiAbkuJKgMNauYirDiBOynWaTXp/K0KYh9WS6xmPqNPH7pEZ5Pr/VjOEkXs+k/ATXl
	iXC5VWMBucSKjWVMxw+N0PbvBJl5Y4BQ=
X-Received: by 2002:a05:6512:10c4:b0:5c3:4a63:c4ab with SMTP id
 2adb3069b0e04-5c505571ac5mr639437e87.63.1796999532205; Fri, 11 Dec 2026
 06:32:12 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com> <20261211-gpio-get-dir-no-warn-v2-2-6da3cbf3896f@oss.qualcomm.com>
In-Reply-To: <20261211-gpio-get-dir-no-warn-v2-2-6da3cbf3896f@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:31:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLnRYb8TFEdbNu9GRO+2PstRA+P5eTuUtwGug8X_dOj8dw@mail.gmail.com>
X-Gm-Features: Aa3M54ovdRpDf0z8NcpZh1jDNxw11nT5vxfZTqyueEVeIXcGalC-uIkMPuQoxGg
Message-ID: <CAD++jLnRYb8TFEdbNu9GRO+2PstRA+P5eTuUtwGug8X_dOj8dw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] Revert "gpiolib: remove redundant callback check"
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

> This reverts commit 471e998c0e31206ff0eac7202b2659698cf9b46e.
>
> It's become apparent that we cannot reliably provide the
> .get_direction() callback for all GPIO providers and external users of
> gpiod_get_direction() trigger kernel splats due to the WARN_ON() in
> gpiochip_get_directon().
>
> Restore the non-warning check in gpiod_get_direction(). Return -EOPNOTSUP=
P
> instead of the -ENOTSUPP used before, as the latter is a kernel-internal
> error code and can reach user-space via gpio-virtuser or gpio-shared-prox=
y.
>
> Cc: stable@vger.kernel.org
> Fixes: 471e998c0e31 ("gpiolib: remove redundant callback check")
> Reported-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> Closes: https://lore.kernel.org/all/20261205165253.4264-1-25031212351@stu=
.xidian.edu.cn/
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
