Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942530;
	b=X5eC/zjktg/FZot+CRIV6TFLJpOkdte3d8hJ+E3oWtvnfbaIkWg4oLh5vIiReA8Goaze
	 fpFsIpjIzcjo0KaxR4MQKqIkMHUlh2a21K/Ge4zDvFdX3NHdtpRjg96eeS5rgQf53HLVy
	 uZ1jSQtiDfZUwUPIQGRg5/CkpMQU0Cy17hw7661MmFpcW2mMzTfQM/uNauJC3EzbNgAgk
	 A1rHNiV7+v8+ir9+cLj1OtVdPXAWy2ZgAwI2YMb4UI2jrjLClY4fKzdrgooAlQIxlDEEY
	 PtLISBGRfAkpLrzq87kW2SkYfN+y7dY9mb2l2w+0h2aL+yapHe4U03rnJvbTA0c6Z/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942530;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2oOwJdvGUpz+jJBjUIAAwq4t3+pAyMizitVNs7UYmoU=;
	b=SLlTr/8bBlK4VcP8ZWT2ImxnAC5amPslcHvBJFCE+C95DlKncp2jC+EG8uZsDOgeMHr0
	 cXTOM2HYk4sUtKqRl2zpOyNk8s88t3XRPoro6hZJ2GTRevR7ddoN+1PeN4ItQa8DvroQR
	 1XwVbfZdh6+baDDJ9p5Hf2MlxDEtB/fxD5jcOJfHDlo+vTkclMAXnnGBEXXwwwbNihV0m
	 6+ec/bA0qK3q13k2uwoU8wfcXIb/eH9Ryeo++27UYKwH5HYFDe0btbTOUyQnz8+RKdFJI
	 PvXRh8MpTpOmQ8pkekoZYA1yAAUB1rpTMz/hewsD+pBsoasHNQz9EUPg4x+6Eas0KVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGNfoTlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C863606A334
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGNfoTlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573F81F00A15
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 22:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942530;
	bh=2oOwJdvGUpz+jJBjUIAAwq4t3+pAyMizitVNs7UYmoU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AGNfoTlw0n3KuYDSLawUXXUpKHhsctn+E0RcLVTv/oJW4tt0qTCTmz8b/80se92b4
	 JQNRR7hXNjJWb9LT8CWPFJNN5QhnOmuyWoSNZ6EVBqfAYMcP1B7OFNFn7wd1tBOfUz
	 f4HoyL9YJU2zvU3eAowgaBTPdhjWOD071AfK4Aj/QeJJIjQo0u/KSMRftXDrdu/80R
	 kCEtAjnfG499Y7hBQGBnoQXFZzeXPLYmNpf3ArycF9jajowd2sewwfa22g9iVrEOw9
	 LJoqjS1BsQLcNHCtVrEcfD+qAqD64FR6pzz5f4Pc9FcZbr+gjnn7Gadj8fZG5guwF0
	 41aeWAz2Bu35g==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso3083891fa.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:42:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFP3YOxIUxjbp0w6r6cWGLAVX2eM/JVjzlPqQXbcF5w4ty32SL2j4BBI06AvPpfl1lghfNTZ1X8GcpS@vger.kernel.org
X-Gm-Message-State: AB4q+uFEdufqc+Jj80K23TkYJiN86aI2h1uQZ2bIl8sOE//j0Tavbcrd
	agwnUK8iyKpEBWIuNgCPHNTohN4tF0oC+08JMbv8NrmJF0itZ+cpuidsXqWCZE9SODQRHbTiuNP
	/TrNnSk3gIUZRIIuaIprHF+EgrUfGye8=
X-Received: by 2002:a05:6512:3b89:b0:5c1:465b:ebe3 with SMTP id
 2adb3069b0e04-5c5054e5cf9mr141938e87.13.1796942529132; Thu, 10 Dec 2026
 14:42:09 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com> <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
In-Reply-To: <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:41:54 +0100
X-Gmail-Original-Message-ID: <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>
X-Gm-Features: Aa3M54ppSQ1WBAMKp3TRUakGijyMIYx3ShKoA9sDZ_vMU_UYQz1CLLsnsJYOIuU
Message-ID: <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Lee Jones <lee@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:26=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.org=
> wrote:
> On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:

> > There are handful of drivers perform the same check in different variat=
ions
> > over and over with a potential to make subtle mistakes. Unify the check=
 by
> > providing a new helper and convert a few users as an example.
> >
>
> Does this series have any dependencies? Sashiko failed to apply it. It
> looks good to me but I'd like the clanker to sign off anyway.
>
> BTW Linus: is it ok for me to take it through the GPIO tree?

Who dares wins!

I have other patches to these drivers so it may lead to conflicts.

What about, you try to merge it into linux-next for tomorrow and
if that conflicts please merge the base patches for gpio on an
immutable branch based off v7.4-rc1 and send me that branch
after merging it to you for-next and I will apply the two
pinctrl patches to my tree after pulling that?

Yours,
Linus Walleij
