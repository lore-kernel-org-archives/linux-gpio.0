Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505368;
	b=im/OkM1/yfUz/OOJxUBiXdAt8MxaiaFXBpZVzM41dicGAl/CQRDimJq+R/8c1ICys6tN
	 9tkVQUyMQrGzQQhAISbz2ijCs9JEYWVZdI//oB089qbyUs9JX9PQjKVeC3v3HUiG5ITgF
	 +MO/DfGvtD4IZmsPcsMsgLPZdVkLU5qQ4++KnEaUGWOU2oKZmzoCJsgBXkJRoxQRQhLud
	 6llqWeARH07YlvgltZrVwf+wX3xlFHASDYs3pr8qXS9QmP/89/U4SvDjJo5XgcIDD1XF8
	 W7BP5MOa531kqKpJToip0Ye91iv1WlL1RIqk1vf6v1d4FJ5o7FOJ3ZUqEoNWFuQGT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505368;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=alLo2jWqOdEPbEoZhub78l0cA8R67bfDpyp2rUSF52s=;
	b=heT/Ob4wvGUJSE6ROvWZcN72+oAfkTZBwabsqwBouqKFATbX74u5S76L8A+qkOogRiLc
	 FB4xfJfVf9sFIdH48In/bjP4WUsagAWKaE9tuvcGbFcJ8oYSH6UR86ZIKDLLxkwtuheZW
	 dFsp5OeLXeVZg5/soOOzEy7xS7l20kkpcMKOjhI7sFWH5LVaOSv09HFjFKAfSlv3SjG/f
	 ClaE8M/X8JwaaWO4qlioWXJUune71cYFg19ApVL81EX79c6z9WvhRdXlTYB2zq1Va88xS
	 +6Tvg7H+Dr1dxY5HGZMHOAcWt9J3v1aEuxdHk+CZ3e6hk6fyOZAynErEah67k2TO0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqR8DIov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE388606A337
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqR8DIov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B33C1F00A22
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 21:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505368;
	bh=alLo2jWqOdEPbEoZhub78l0cA8R67bfDpyp2rUSF52s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MqR8DIovaRz6ko2bDa2tdKgrjjMZVFt4E1GIhzJ1vWSN8FBvurfit2CaAfHDXkHy4
	 6BhR0y036iOAze207xN/JDzaqzZyEv3+CO5T5wuX3iktLj9iEQFucByAPLmDjTAFc2
	 0RJsaUn1YHqxJvIWtTc4T3kIun5fRIxfFbQg5P7L6mAJiAYA4cPZJaZadtJcWVSibg
	 kSrImL/b/aLICksOgPceK4K6ewO4cjxmwc409L7sPrpMhKnmeE6+thPrJ5riOcs9lq
	 QZ3U0eK7UDyU7cRR/LHAb+nTT6eb1KWzQVFSBoM/3zuYmob7/ixH32Rirc2ZSPVbEf
	 t1/58MtgilfeQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso2173710e87.1
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 13:16:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEN7aEPmSX1UPwwfSxSxmCPqqRhDxaMGUqg/l6OwbT9rj+SAZ/2WqwUPwC77e3/P9tAQuOY2LZQojT+@vger.kernel.org
X-Gm-Message-State: AB4q+uEU9+4lvcIKheUHS86sbwyfn6mqErybJw0AkzjvRfKb8fzASLLK
	eiwDoDqspBjAWkF/0d5CWCAYt/cXO643pf/Pa64ce9K0L6XTKuDDQhALQaPm6ne4UfChuFSyfrS
	3Q3zFmLCVToHrkwmQ7f1gF0Ppr4/epzA=
X-Received: by 2002:a05:6512:4006:b0:5c0:6a:3fd5 with SMTP id
 2adb3069b0e04-5c3861de687mr1219723e87.22.1796505367118; Sat, 05 Dec 2026
 13:16:07 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-5-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-5-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:15:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLm3tZotoLypWubijtmfLTq3F6iD3bZ+w_eXEWDfapK9iQ@mail.gmail.com>
X-Gm-Features: Aa3M54rVv1MCqNZf2lxHEJX9SMDEZyX9jIfhvdz7V86fHKaBM9FVY0KCWBnpjcw
Message-ID: <CAD++jLm3tZotoLypWubijtmfLTq3F6iD3bZ+w_eXEWDfapK9iQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
To: Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Ralph Sennhauser <ralph.sennhauser@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:11=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrote=
:

> mvebu_pwm_request() calls gpiochip_request_own_desc() with mvpwm->lock
> held and interrupts disabled, and mvebu_pwm_free() does the same with
> gpiochip_free_own_desc().  Both can sleep: requesting the line goes
> through gpiochip_generic_request() and sets the direction through
> pinctrl, which takes the pinctrl mutex.
>
> The PWM core already calls .request and .free with pwm_lock held, so
> the spinlock adds nothing there.  Drop it from both callbacks.
>
> Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Good find!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
