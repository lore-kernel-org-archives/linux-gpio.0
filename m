Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185839;
	b=NrNQ8EDueEHSc+HWs3OD6nbbV27mPaD4nO9ixDQL5/vpmHtPXUx15XT5niACM22K314L
	 Us5e4aICQK2YJBPvvoR6aFFSFzFSXBkUlpgmParI2apEEGOssOXdPZQqFhfIiR3ehtocv
	 0WTdB/FFDS6o9gMjdIl3kyIJJDzxW3dy9kUIo1ljX8N38d5r+jyAVWqqdTSeQQpTRJu31
	 mxetzLbXSvKU4DSf8akC2ul2JfMiUyZpQ2uWre5YwtVne14iMI8lnsW5WYZXP53Mbdo3K
	 mgfZ/FEi+/veGlsKKOSb9eLgc7mg1dywia1Pe50i5jRjGqFRllpxi0Jg/BG+dXABYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185839;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pTcUzVUabxHF1baf1WC9SPewouWpvFe/4cM3AXIHHOI=;
	b=TKIgZ7m7oVxAXboRwy1bXuE1tgfe5+LbIndre2nDh+6sCRo0iRaeBsPdhsnZe1DahYFx
	 iOuwZVfF5qhVX70QYazh1XcQ5KkadzWsb4Rr4T3cTPxOvKsI/9Iig5UHj5LPZaQDAexVb
	 Mu01TlaD2ekYL6mRUod9PcSpPfEWn1zHWW/OkPGHbPP8ulAqnYY4jqw9qjmAeiHEsNqZN
	 u++ET8Cqr8LffmLHdZvOMTck5qtxaDkJ+zsU0HCK9K4lNLjlr0bO3oX/CXOBFLX1K9hsK
	 bpcRfflyyz0DIULKuChKQb4kyabHQkCUAgUDWYoRv6JCvRcIPGV9Bo4mBjwkn6mPROg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L6KQ/NPK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FB6606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6KQ/NPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472871F0156A
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185839;
	bh=pTcUzVUabxHF1baf1WC9SPewouWpvFe/4cM3AXIHHOI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=L6KQ/NPKWKBy1WNg5IDpC/7AOFBQz7crv3Yh7TtAXJJoFjU6AZHz2DQGA67yqpnGZ
	 of2HSMEptCVlmZDqzg2HvGIqi++eiX0HSPkE077KHA7Z24fp3NoLpnJpUbq4tgZmaD
	 LZt1+QNqvvPBEHYoMugNTI5MSBoYGiDMUnfV9bGMCnWnmNlNyuQlvILK9htfIwfQpr
	 bYczZlSry4MgQ9/s+z4IjwmHj8IBiuN6D2ktrzSF8ynKNjPMCsVU+7PO8bB86X19Aa
	 +yTYiU0LNVeCJnWAG9Y24XbPVj9pkwLPipC9r7Vzfn9egY4ms1tS0PehdubULN7o7z
	 BDD1zRe1HatJg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1730027e87.0
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 10:17:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzOIgMHcU0aPX+jrx0mCbobi2aNvC/SJAOGabx9iyfo9V3VMTt2I8bGgisDNdW0IfhkiLUA4bs1Xu/@vger.kernel.org
X-Gm-Message-State: AB4q+uGJnA9O5md0jFf28LyH3v0e8MSn5TnW9IdOGjD4gDMIBb0Dxoas
	Bl55YUoQvNWtRmybQzj+mzT8ANDg1imT5Tkvd+qi4NEuMn35yJNYA+XSsbIXMw3kgOPNSpARrV3
	6Sry3nGdmX6IAQfho7DIHCDwfU/2Gl+M=
X-Received: by 2002:a05:6512:31c7:b0:5c3:a38e:cb12 with SMTP id
 2adb3069b0e04-5c51891eba5mr892813e87.21.1797185838083; Sun, 13 Dec 2026
 10:17:18 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com> <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 19:17:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLkg2bea7dO05erVET+ex4toj21d1NTog8miMfPS4JL0Bg@mail.gmail.com>
X-Gm-Features: Aa3M54pW_o0Bj4YHSh0HxpqhgWPcmpADbJUS3NqD-9ZHPN_B8_0WZoya7Rg8-zU
Message-ID: <CAD++jLkg2bea7dO05erVET+ex4toj21d1NTog8miMfPS4JL0Bg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO polarity
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Maxime Ripard <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	simon.holesch@bshg.com, Bartosz Golaszewski <brgl@kernel.org>, David Airlie <airlied@gmail.com>, 
	Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:57=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> The reset line of the panel is active low, but the driver sets the
> GPIO to 0 to hold the panel in reset and to 1 to release it, so it
> only works with a device tree that declares the line as active high.
>
> Invert the values, so that 1 asserts the reset, and add a polarity
> quirk to gpiolib-of for the existing device trees.
>
> Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
> Reported-by: Maxime Ripard <mripard@kernel.org>
> Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Patch applied.

It didn't apply to drm-misc-fixes so I applied it to drm-misc-next
which I guess was intended, since that is where it applies.

Yours,
Linus Walleij
