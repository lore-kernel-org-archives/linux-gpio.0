Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413585;
	b=07yRzWAJoWC4XLDpCVHggNZOdVevz75x6VYoF0Y7vtGRvwyKCrkAg63ldTctT9ru0/Zn
	 zgK/EH8GKSImS4JwWrZoHrtCbITyu23eotN0O75Rhdi3pUMSc28MPJe9R3+GM8z5rETx0
	 zZ586e9PwwpQJzUhxpHu06pXQnJJsCk2dnFT/T/SoMFgh0oVQoIudtkNZie1UME4SskRt
	 GKypA3SQD1qYalCLu4BgPpWUo3oZMK7cL2/528+iM2qwjceDEjne3FxVuEJc0kThwta/E
	 RDRHLJkdRH9H7faDJrAB6pQy9GvH8GMA+xSqlYiM4nTTAcg8niJ48aNlnNY1fjPsGXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413585;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r3Eth4TNpFdIYksBoQ5/IEsA9fAuyqGqLbdxCEW1M+8=;
	b=kMlhF6/1wkwGiwB6JKlQjqCxQjHsrLWzqAnw8bzOsc7TfFLptE+vlQ0Gxyh78mCBBhwF
	 G6knOBAUdBRv+Sa9rThSwvTdFAYqlOf+sL8gKv9sFN4rh7HwhgQ0xxSt6UBmwvClXf1jI
	 3zLm+x1PxVKwG5/lmN7qat7LSnmoH/a5C0fpx39h1ZZkyhhLsK49XgAV/Rdydtf+sHbTE
	 z3egyqNkpXsXqB97rMWG/91NzuPt+dRCGqrU4H6hfHIQhspJA1ELqoS5wkE1PidHv1My0
	 Ay+wRvofG0CHftNsdMh3DW9oAptuf4bdo06XcMbJrDpVgsoM/0YyYqNE4vJ8U9hoI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMZzIVvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7AB606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMZzIVvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991AB1F01567
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413585;
	bh=r3Eth4TNpFdIYksBoQ5/IEsA9fAuyqGqLbdxCEW1M+8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PMZzIVvLLX30m8j82AICIjowGGVSdKgeQUCQj9mHPmmEn2YiYc7j3aPlE6eQ7+UK3
	 LLHUVcC0amU2CvfUtp5J2FZpqPMOXEAYeZqrfk0hK9PRIckj4t4Vs8nl/XurA9hlOh
	 WR0voJCXGX7ZHPtCDOmaWu6/g1nNVp3RITphM510epP1UiCtdlJFxRIxw7/Yj2sJeA
	 nwb8E58om8XFu6B99i2p+1XX7tGi6/7F4BK6noX6rDTUnehwYIg8ArllqkyD2YzhJQ
	 5+txCQnsnBNVGgxKX5MzZEUEpKoD431ZRaeFer2xlZ6lCBrxY3m/k99wEN2OdeXRk7
	 qEhwZ76uetWaQ==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b532103594so13850031fa.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:33:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9uDm5kNwJdmkKvbiaEFpMALq3ym48kNNupNuvHyaERPlQQz8cPkT/8FQHqm1zj5cGJdHL3UrkQNuL@vger.kernel.org
X-Gm-Message-State: AB4q+uGnrLoB/z1EZ2jUqz5Tv6wm75CX2988U2vzkcNNuxruiqLHtBls
	8AfEdkGXjzRgYjNx3L9Zv5c01LKj8Dx0JOpE+qWbFNAT5vzKx3BuTucDR0G/t3GKglYTC7FmRac
	KRlgx62Gjq62BngqTMFb5p1OOzq1ATm4=
X-Received: by 2002:a05:6512:ba4:b0:5bf:cf80:aa76 with SMTP id
 2adb3069b0e04-5c54db59c76mr502008e87.0.1797413584382; Wed, 16 Dec 2026
 01:33:04 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216020641.12973-1-rosenp@gmail.com>
In-Reply-To: <20261216020641.12973-1-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:32:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXS4HJD99_8K6lE8bPfLvipEWOEIz-ZtIjX8097jvQgjVgFgp6IK_oiFc
Message-ID: <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
To: Rosen Penev <rosenp@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:06=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrot=
e:

> Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
> callbacks. They read the driver data, which is the struct mvebu_pinctrl,
> not the soc info. On the usual 32-bit split this makes nregs negative,
> so the MPP registers have never been saved or restored.
>
> Patch 2 moves the callbacks to the noirq phase, as was done for Armada
> 37xx. Today the pins are still muxed as reset left them when
> resume_device_irqs() unmasks the GPIO interrupts. This came up in
> review of a gpio-mvebu patch that moves its line configuration restore
> to the noirq phase [1].

Looking good and Sashikos ramblings are on the low so patches applied!

Thanks for fixing this Rosen.

Yours,
Linus Walleij
