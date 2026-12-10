Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912147;
	b=Cdqbm/K2jTdb95WDouGBo/fROofhUo2KYX8srl934OK3RcuQzN8RhKMEN6AzpInF7MFx
	 9GN2P0LIcQM2zkn4Up8mBLOnOEJ8X5ri09dt/E6BMm3KGgfWmzUC8pjjFBbh4DwuO5vg9
	 uDGg6knAwYQz/x/PR6PeKJ8uoi+iqdgN4yF8Faj9q3n8heOeo6MgqM5BTZNcTPy1zl/Sf
	 tTKc4Q6uLyUxGfWeDF5NCZCfKCmiJ+vzHiaWqFlDrZOZ51KnAzlVghWGclZNGry57V0gw
	 F47sYzi/zwTu0b+MNVw6quSsGcb2SZcOFcshmjameFco0Chld7EcddMEzgvoQaj+e8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912147;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wOVDWH/r+uaGxWvlzdyzfjITS0/Kfucs5x/J89v/0z8=;
	b=TfViQXaLzQxo3Kt4FKsU5JpTZDax3XK2rA2TagakbERcPMx/7BRUF9sIzUzB49NaJM5Z
	 JBXzXNvMUzDfM/sfI141jvjCA5e1oM0KW+lDZCoO1zTbWwwjYH+T9cQLYn3IGy3q2SHx8
	 wkp6L7irlJ1GWFzxk+jl2SFOH4f1aNitK4qege7OT3EGIlD9Cp5t6pn7JHCAeoVClfHxr
	 v20M6+ChPchJW7yRsabv2hSmymyjf0lUXIRu3AL6j9WoK0D4OqJUSsCBzZzMoDC7EwNv/
	 6ZkXhpM/f5yk6bf6yTWVwZ9LhyH/68ZG2oxsg2E+zpFkpwIFRo3UZe0DmKY1G57Sa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfZLB1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80543606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfZLB1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4401F00A12
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912147;
	bh=wOVDWH/r+uaGxWvlzdyzfjITS0/Kfucs5x/J89v/0z8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AKfZLB1xGmAQcp/Ss/Gj+wbsdkv/MniDANUBVJWiyqo4ENMMJjKh1q0msBov7gFVW
	 5P+1eJK2Srb7eEMKf6LB4xbE0qJ82cvwLG9T+2VaaaLXYEpljqTIgwg+eAaP/j/CBG
	 N4k2QwfXrdhkQLOWW4CfawZipOMrykn57ovtHNablYAYeiRebH6HG7igx/UeCoos45
	 ODO8nEpZezMCDUGOnYw5/503IxyS3RGZovgZ8tL4FDrMVvZdYWGYQNxLNmmPqo88Ih
	 eYp3COQuQN360zlNY+zi83s2clo76+lQeMJJWjp6b8dtrhzYTCUdCtJxS+u2d5GW6v
	 O4h/KaxARGyQA==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso516002e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:15:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjGqfog/xv4rj627rwzxe0VP6qLg+VLwrL4SkE6OdaAue00dr02F5Ku+gatPeHDhRAiqNS04py8osJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGSChVsThO+co6KnGVb+oZoHjAONOYeKtoBxYipGmapFWGlRAIH
	QncqBZX05iFiu5Sx6QIH4e2VF5a0J0IGLG9g0WtCRTrcfG/2ZQofuS/QhFLjzzTcrHmF/r217KZ
	NeKGG7oV+LoOT5JMXuDb6OpGtZuomkBo=
X-Received: by 2002:a05:6512:33c8:b0:5c3:ab61:26e6 with SMTP id
 2adb3069b0e04-5c3b4a71951mr1617111e87.7.1796912145847; Thu, 10 Dec 2026
 06:15:45 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179634912215.74470.18270513836413876412@163.com>
In-Reply-To: <179634912215.74470.18270513836413876412@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:15:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
X-Gm-Features: Aa3M54o8uewpq7v6D2zeClBprzzkIwE7DsofpwOTIyv44m4hpO55p2scHdPJswc
Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: meson: require PINCTRL_MESON=y for Meson8/8b
To: Pengpeng Hou <hppiscas@163.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:52=E2=80=AFAM Pengpeng Hou <hppiscas@163.com> wrot=
e:

> The Meson8 and Meson8b options select built-in driver objects under
> PINCTRL_MESON. If the containing directory is entered for modules,
> selecting these boolean options does not build the intended objects.
>
> Require a built-in Meson core for these two built-in drivers. This does
> not add module support to either one.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 9c65441ec823 ("pinctrl/meson: enable building as modules")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Patch applied.

Yours,
Linus Walleij
