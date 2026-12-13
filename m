Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185943;
	b=V0RIGg6OCkX+bnEp591EsC45ChUe9q9K6bi2Uk7mSmsyh0Tv8hH7bdRgGBQ05cCMTmg8
	 /uBL2v/bB7kwmP7q/pfT14iGIYEsXnZ1C2HKd/TFMeMKlhiZbfP8IftyOlU5Zxf6zO8Zh
	 hb3pRThy4LLYvMDl4Xf3LRsWquPu7NGFo/KxIrtb2RC7zc55DLOmlZ9EQoBtIaOwFjjcN
	 E3ldIanHN/YfJr2Kyk3q0vyxDUFnG+bBfwsJH+zIS3qdTGMVReGlry+ZHoga+KRX2fQEK
	 uoqxyPruJIsVlURFSDw1HkH1xhVxsuhnu2Cb+k8zRRGZQTGhwGpk28nB1aUTpoiRvSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185943;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4HkbraVOyeTbTeHZXzDSzwJaBdS0l86SAYQsY1OXLYI=;
	b=i+7fT1gOZI6+v3iptEu+8szHbyijyNlGII0AE+fhUnlAZSP+hzXjm4EiN6E40YL8UhjY
	 5tORZaEXkGQ8J5g+Oio2aUDqsdDkEqLEd0DaAlD+8DrQWIM+uCILKVFtb9KvQntyYspL1
	 Xm+NITIA/TBVZqkQVybAViGUfHw38g1RbGreJ1tjqfFUMdvFgbxxrQxTHsnoPBsaGTwej
	 E7XcPzhHjlpLay0QOhTPyL6W5J5ymF1idJgBgrGhY9n7CFAzqvpFMkAhDvPI/dqX9CS5x
	 LODzllw0TOYdyN9UFcj4lRLN9E3XiUSgMl0vyAWdJqYyg5W9YsjhuEWLgI9JxMFYTGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMQETUI2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2032C606A32C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMQETUI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6ED1F01568
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185942;
	bh=4HkbraVOyeTbTeHZXzDSzwJaBdS0l86SAYQsY1OXLYI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NMQETUI2fzI5eGSUtLLRk/XgbMQFU6IpAezge4fUDB+9QQIaJ4Oyh4k3PLN4MC0tb
	 Y+Ef9nlJ/XrKOgpNIEIugt/wvx+JE8lAE3tKauAyiv1FZMt1x40CeCv3+hvFLoqkiS
	 386M5/GhVlkXKys4xThjGdWeokb04D8H7tiSRtTZqWw0EfxAidwb20AUMgGPAoEpCd
	 V5Jx4yJQcuQ2dwrNcIayW/gfkJsEJSTER33O3jA1NXZ7KzhH4JM8rKY4XPEzghQyRb
	 2VWhiPyGidhIjYlixqrjxJjoAV8X7VEZ/QjryhqosGsgg4ZnULqcDNUQzppjAK+jRS
	 XQOg0BbKPvHpQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso2366436e87.0
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 10:19:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEgLkhqg1TvVIO18sZUirnf/hdcrSSgIrxVfN77WTRJ4ITmvEK6Nh49HLPcoMKL5EQvxk9ToAoyudXz@vger.kernel.org
X-Gm-Message-State: AB4q+uEAJsOzFERUKcRiBGDJS82qSycIl1WvOP9P27zy86XduReXBMGx
	dkzTxtd0TphdFvIouk+j8nTHZ1bk/k4nKoy77dOidIPrdPDNj7sCRu9pskV42b38T2lKfzlgMXl
	7I0Zcto74IIRPDOyDVm37E7lgxPYgUYc=
X-Received: by 2002:a05:6512:3192:b0:5c1:b29a:1ba3 with SMTP id
 2adb3069b0e04-5c51891fba9mr863531e87.29.1797185941482; Sun, 13 Dec 2026
 10:19:01 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 19:18:49 +0100
X-Gmail-Original-Message-ID: <CAD++jLnpD2FS-mfO8zety+FzAzPk6npXHhOvcLLwFvr3SOKN4w@mail.gmail.com>
X-Gm-Features: Aa3M54q67lPWulKl9BvTHrESPTOvT2X7eGS-uDHGa9dVyGPvB1z2j6gITo1tdyM
Message-ID: <CAD++jLnpD2FS-mfO8zety+FzAzPk6npXHhOvcLLwFvr3SOKN4w@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:55=E2=80=AFPM Gary Wang <is0124@gmail.com> wrote:

> Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and missing groups and functions data for
> INTC1055 & INTC1057 & INTC105E.
>
> Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
> on the AANT0F04.
>
> There are no compile-time dependencies for each file, all pin groups
> functions data will forward to set default when pinctrl upboard probe.
> It shows an error when run-time dependencies are not mapping to right
> groups and functions.
>
> The pinctrl-upboard is provide additional driving power and pin mux
> function through native SOC pins->FPGA/CPLD->hat pins for flexible board
> level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.
>
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git/log=
/?h=3Dfor-next
>
> Note: this patch must be applied to [1] for testing functionality.
>

Patches applied to the pinctrl tree.

Yours,
Linus Walleij
