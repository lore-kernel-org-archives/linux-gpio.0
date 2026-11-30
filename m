Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076145;
	b=L4KYWtQKrl4Mu/+NbJlwXPcVszAUZgzLJZPveszJANzlEyRNV+70UPCy2HJ1nat1k0te
	 uhQXY5vsrlsB4bBGYFsj96RdJeJ0TUZsf/gKLhBwXiiOBhVbSZATokAF3BgGjAo0P+XjX
	 cYqPruJE9Cs4P8jDhDqBkT2dbqBBZ5KZlYHbf7ICEGfG6BZhIEa61YTYLHDGjxN1g4Vai
	 hJBC8qmuls4KiO344FVdjYhMQwmzfxrOru+xWJM/qz/PK6e3dS4KjaZUuxJAOQMJOb/0L
	 2OPPuy4CIhsJbvj1/r19PWzi2KkAlg1xHB6IZuFLvImhuD1wHqp4g0m0ZyDyTYGM/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076145;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9tDjbMb/bfdjcwJjMZFbNsBNxygkSMe4hLF66c5leBI=;
	b=TzVpBvk1wtr/vXJiLfYmFbRyGuyZsJoYt2DY5ufqEgwIetZyMKWfd9R5MUbpWa6fjgHo
	 OwaOYkiAFZ3UHa8OkbQN7dOgpurmyFrLt8aNrM3JPDZRlPY9G8Sxu0XfDg+wON74hbxyw
	 4Yf64Zr4DmtVpzlcMh6T6ukVA6u3DcAGGPbhUKPO5MXkdOlQVDRWYPlCxCfwYVlMUW3rU
	 ZoP4CkvrQ4qXDhFayUN6b9DLv10Mhh9zj5djGIELhgPqUfNw9HbjYhRbU8PlslqkWiUjf
	 0A2Lk0JrzjMT0TyeZsNaAa5BRS+HBYvCHmVB6/qtz29UH67xy1//6neRQpoBk2IIsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs2QH8Xq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04C5606A327
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 22:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs2QH8Xq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567191F0092F
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 22:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076145;
	bh=9tDjbMb/bfdjcwJjMZFbNsBNxygkSMe4hLF66c5leBI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gs2QH8XqTD0TZwm1IHqj4un6OyZ0bSsMbsBsvvaisNtl9akntJiUFyHYyAzXvCtGZ
	 PhZR0CMf2FRVHDLrYxLGnI52UfPSdrxTWJ1z2zXaDWm3abKPZlwjKKbbCQ/SB71RlO
	 RvuO3MMkE/Jemi9TbJ083RCK2RAgbOSEo1fKLtJbVxdt8IWqE1mqmArfkeczJkBZFd
	 DWIeqFVYQtUl7Gn9hI1uvZDoNij6R8QRIQwKPRX7sVPiufoC8CthioqcEEgGl2cyiN
	 YpQFNErkg95gYdxLpZpxtip6dESd3ENGS/bQjrAH/5xTJ4WDoMMMH+Kcc66xB22+RE
	 XzYzvDSXAbJ4Q==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso7769408e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:02:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+AfgUvf9Lr4VJt6dolX5BN4SLVmFQ7SdkC+vqJJyV9wZMyZ99Z56Jxir43+P4mH219K17emoRU0jN@vger.kernel.org
X-Gm-Message-State: APuU4Z8yn8UucEZF3R7k9jJo/pMK0Rfah5qT5TrNZ3P1wjSAvX0NRr+t
	JwnS6rdwuERCkHyi0uS+CIf+je4F4da3DNwbSqhyK3sZqLH1pyrFHJOrlZZupOPIyEtev3Gqj81
	i5NR9Rek7E0EEB3Rfs0qxP18pAFWG/WM=
X-Received: by 2002:a05:6512:23a4:b0:5c1:ac31:b0fb with SMTP id
 2adb3069b0e04-5c1bc686702mr10210834e87.2.1796076144108; Mon, 30 Nov 2026
 14:02:24 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
 <CAD++jL=GRrzWy9p43FqK4WXDiTVpP_0n8sxj698csiCaA6mJ+g@mail.gmail.com> <20261126-maroon-bettong-of-energy-455a9b@sudeepholla>
In-Reply-To: <20261126-maroon-bettong-of-energy-455a9b@sudeepholla>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 23:02:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLmprmY66-AcAXHEn5_6i4ah_LCqRQ16NiznE5pfFhrFng@mail.gmail.com>
X-Gm-Features: Aa3M54q2MrUWK7oMlkGfpUBBo04gro8ddGDx1DXvyC8mH-NPEthnLSsvcbwK8XI
Message-ID: <CAD++jLmprmY66-AcAXHEn5_6i4ah_LCqRQ16NiznE5pfFhrFng@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] pinctrl: scmi: fixes and GPIO function support
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
	Cristian Marussi <cristian.marussi@arm.com>, Peng Fan <peng.fan@nxp.com>, 
	Oleksii Moisieiev <oleksii_moisieiev@epam.com>, Andy Shevchenko <andy@kernel.org>, 
	Dhruva Gole <d-gole@ti.com>, Bartosz Golaszewski <brgl@kernel.org>, arm-scmi@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:03=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
> On Wed, Nov 25, 2026 at 07:52:31PM +0100, Linus Walleij wrote:
> > Hi Cl=C3=A9ment,
> >
> > On Mon, Nov 23, 2026 at 4:21=E2=80=AFPM Cl=C3=A9ment Le Goffic
> > <clegoffic@baylibre.com> wrote:
> >
> >
> > > Cl=C3=A9ment Le Goffic (10):
> > >       pinctrl: scmi: report an off setting as not set
> > >       pinctrl: scmi: refuse an inexact drive strength in milliamperes
> >
> > I applied these two as fixes, waiting for someone else to pick
> > the firmware patches (or ACK them).
> >
>
> I have moved the all Arm generic firmware drivers under drivers/firmware/=
arm
> (as you can see in -next). I can pick up 3,4 and 9. If 10 is the only
> dependent change:
>
> 1. Can it wait for v7.6 ?
>    or
> 2. Would be prefer to have a branch with the code moved shared as baselin=
e ?
>    (so that you can take all the changes together for v7.5)

(2) is easiest, we usually call it an immutable branch.
If you make a branch based on v7.4-rc1 and apply these patches
on it, then merge it into your firmware branch for-next/soc and offer that
immutable branch to me so I can pull it in too, that'd be great.

This way both our trees have all the prerequisite patches with
exactly the same commit IDs.

Yours,
Linus Walleij
