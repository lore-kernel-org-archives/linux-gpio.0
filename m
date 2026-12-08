Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689550;
	b=FWXbGvW34EnRwo+fph39XP15fDO3yD4BOi0RbD7FIit4wrXnmFnBGWxbaB4/cT2KLM9z
	 CMKwRmPdt2tvalHdcK6/5Ga/yoVcepxPSiPta1tf9fEeG9WSP2kdMx0AMC9F8fZ/Qor1b
	 qLqGdHEW2spglD9UQ/upcCriep+XuM9wPW5HPY8NFLwvsZP0RRm76NRWkZcn4C4IwnUrA
	 LmRIBHr7oVRteO/4MeAIsgoN4H2UKm5KjS8MEkXaZ4jBKP+Omw7zCv+SWsoAeSOqdhjC8
	 7ubsZtXkV/78dDw5jR+OWbN2h2YcojgT6Qb0vHqgv2ywxoiIDc4ZVPjNAj0hZT6sGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689550;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=;
	b=r2JecX66SZIKH1I/5EeNM+cvAi3fJODEvB+cLDOeWENg9p2n8gDUE9Jt0ZjIaxVnn71A
	 zYTM6GrRMkqGTTWDY+ANek0da16gFF9DROA+HduiSeVgr9pyn4AUTeYUGqOt8Dl0Eqbxz
	 wyERu8MowaYXOHH93uMjknoS9qPakWxR0QvT4EoxTVbJSedqRW06cR4YRbtEGy7SeHOEQ
	 yFpnb3aWeULHHpNlZMPwSM3oJkC+hBXG7OZFiD1ISe3+QC6pWc7E1q2oC8tnblcnvsH93
	 re9SPtyf5U+2X3uK4/MKxuco3Ossx9mG0UpD+GRXc3OqoqsMif5Jo3uzhtXP1DbXf0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLAA+rF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D033606A330
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLAA+rF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7FF1F00A07
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 00:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689550;
	bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dLAA+rF6TwCKNi/hSdlLqJD0wmU/WOQCQXFH+momD17EfZg6w1Kmm/dZDNpYwq1/L
	 ZtFXx77McfjRq7a1LmBlk+6ZIvK3uHUylkM87ywmo8jofKecDQ3F55L0KzWMM/lAUM
	 cH0Ja/ccNOV5WY3ruznKc0V1dLW1KkoB1DAbwou37d2VEqXMp8D4aUqmFNKSbvmiWv
	 C/KURTkClhbvm4VEDHNEX585s9eeWQKvuOegi5QMcXVpHOk8272+kYhsuNs/MM8Vd2
	 kuZxDZJ99hkAggW4JpiCB39C1tVfZg2xd6bd9sVV0tfItOme+AidT9MDVDZTpXYSRn
	 8jt0uJarkrPsA==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a20a4fe5so1184694e87.2
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 16:25:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH51PucJYbbvMRloMNyW8fFLcEEK4xdzv6EIZ8RoEiOiXgiE82RoUXbfUr9M2CgQ5yyQFEPsLKGvCYO@vger.kernel.org
X-Gm-Message-State: AB4q+uFSkCWyII9/cIfIYPGcQKO5BsXReMKPubIcKQgksgkqpPs2hNuj
	drriUyXdP+jt+zOTf2+/ogfn/HQQag7uh0gNsTCFBamCemRlfLq3fPNX4ySK8XtpeK2hTmtubJ4
	bVooe3gh5msWB3RC9s6dcYgIZo4/H6G0=
X-Received: by 2002:a05:6512:3a81:b0:5c3:9ca4:bf60 with SMTP id
 2adb3069b0e04-5c39ca4c13amr1480504e87.15.1796689548765; Mon, 07 Dec 2026
 16:25:48 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207051459.576858-2-krzk@kernel.org>
In-Reply-To: <20261207051459.576858-2-krzk@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
X-Gm-Features: Aa3M54qhjQKbRn-EC_CZOsVRUx6Sb_8CebcG5pZ6slE7OBJq4MNy13nRTghhrno
Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
Subject: Re: [GIT PULL] pinctrl: samsung: drivers for v7.5
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sylwester Nawrocki <snawrocki@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:15=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:

> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/samsung.git tag=
s/samsung-pinctrl-7.5
>
> for you to fetch changes up to d795f062a8d693600b8bda45ad820ac39ef2b9e9:
>
>   pinctrl: samsung: keep bus clock enabled (2026-12-01 06:00:04 +0100)

Pulled in, thanks Krzysztof!

Yours,
Linus Walleij
