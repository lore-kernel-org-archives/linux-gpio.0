Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037471;
	b=WKb4xz5oXD8zuIHdd+b76IFXtUE4qAzIBohC2LpFvDp6AFHdIODfOsc3JP7U1SD0vvqp
	 XJeYJyZJEy0TmBfsJp8TINZkc7a/wP0Yyhlrfz5Zbsdyu3ELzkssKb4B7S5XgyG1rkV+P
	 z77/nzk7nKqR+KkX28Mvg1aOiubH1OYDJvBZxns4DIbkmGESBbBxNqMkt5NmQpq+HZWPp
	 UgOViHsmh66yljDiQ70TrxbCgGoKaZTkDpur6htlEZ2pWGKqCTbo/jXLR86vUGDbOgUyk
	 nD/fLyvZkSE/9AeP2qj1HmYdXnh13LcLys73i4yi5zByG7HPrfYWswbK9WMtpF3myjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037471;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mNS8vM7qFviYY1cr4sV61IWmfm9vWv1gbx8b0bsDV2k=;
	b=RkqSrA6uB0Yu+UhHWdAkMp6IlNZHpnCquhjtALPjAmdRNgWjtI5EUNnSSt4cFADdnMqK
	 MZaxKwP2T9s6qA08GUN0k+ymZ+ru9BrSuabP0KG25Bs+8BnrW6/J5riNj5tzYs9cSOiRl
	 znmD0roBl37Xm6s35dtUSWGFJOU6n8tP83qTGaBosFo6SFwoKRYJTvJskqlnPnqrP7UJ4
	 9/7VIZStpQNIT7rw/Sa4eMVZeemgyRlyeLeoCp+AOYFWroOXayaA7+FtttYXF0vv+ooxL
	 u0OrVZMuikwASsD4u44dWe/Cgil33DALizOLLowWLFnvLCCetQEkHl08wQPOWLGLqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIL20n4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D86606A333
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 14:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIL20n4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 100AE1F000DA
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 14:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037471;
	bh=mNS8vM7qFviYY1cr4sV61IWmfm9vWv1gbx8b0bsDV2k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AIL20n4M0hbk0darGSnmA/etZv1y7aUCsnriKpOWxvjYnJal/KZaVrIZCYIlkIfv2
	 TIxl/mZzgzecIa41uJY07VmDvf472gDe05rgaK3amkKCPq71uypxanRw+tGWwmi9/s
	 OlF24sKhh2cGrJgn5+sKzC+/MWTSCshGttwgekx36oxciblgEZenZQkOgMupNRXhWT
	 mjiSEYKTFTl+x184zoceqyYb0LVmDspDSgtxW79+uw4Rke8aci/PM3yGFCI2ZNsYSU
	 ksp7F/p68eylhWrjnVBiwIp0AEFnKlRhwO8xPETdirEZXokxEeOypCC5T8UxLIwTnB
	 IWExoQI0iVjjQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5ae7750ecso988283e87.2
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 06:51:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZytskIIBRUOyttyqSCuaDjKmZwqf33oHK65vwhZqplVxza5XGggJoJOQx6iaOVypwln09wiR1Ungy@vger.kernel.org
X-Gm-Message-State: AB4q+uGh1Dve/OlNMlBGFW8limZvQCxPtM7Dm719DBYWWjVIhe/sGGY0
	LWn0XntYQ6Crd7c+A3E2+61bWEedbyN09iooifrF6tGUnQ+pm+tD31F1M7CDUgXgtIQFqlDNslg
	hJCzvnqVHZPbYQqeG1nCdvxnNPON5/SM=
X-Received: by 2002:a05:6512:3193:b0:5c5:4c60:d528 with SMTP id
 2adb3069b0e04-5c5a3cf824bmr1528125e87.22.1798037469776; Wed, 23 Dec 2026
 06:51:09 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com> <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:50:57 +0100
X-Gmail-Original-Message-ID: <CAD++jL=P4k_KaHu8bfcZaF1k62DUoot-g-xVpYP7+yjxSh64jQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhZX3Pe_aL_8Gz5o_uEZ3VVMofSqhoQTUFnRnl6GnwZbvyjb-NOnewqxw
Message-ID: <CAD++jL=P4k_KaHu8bfcZaF1k62DUoot-g-xVpYP7+yjxSh64jQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] gpio: nomadik: make nmk_chip->lock a raw spinlock
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Th=C3=A9o,

On Fri, Dec 18, 2026 at 6:51=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:

> irq_chip callbacks cannot sleep, so they cannot grab nmk_chip->lock
> which is a sleeping spinlock with PREEMPT_RT=3Dy.
>
> The (naive) fix is therefore to turn it into a raw spinlock.
>
> nmk_chip->lock is protecting tiny critical sections accessing hardware
> registers. It is all quick and straight-forward code.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Surely we should support PREEMPT_RT!

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
