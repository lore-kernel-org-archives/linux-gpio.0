Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269354;
	b=WWO3MW7iiTjGiRh+i+6dMY+1Rr/25GM5MScone6vGkUp1Nqx5/pGC9aHtEPQEMaJ8S78
	 qqPMhPQwzAZ+Mr+/DuMNZTqQH7h4A3GbmxZfaNNH7YlYxgfV9EaiPM13M1cYEocRNwpEt
	 BH7+6kshvjQeMEXXG6I84W2uXcrN5Hjh7ReQpKGDv4MCSTCcZXp4IJYtlVRaw3sLdPSlm
	 UQMgh/dLzyP9ANNuAzO/Ph92Mpn1r+bCfaAEi4yJT45ktTB24fDZOboNQzq/kO65/JVBB
	 Pg4X7oAPjDEQhHvwWiR3oB2ork37OXrDounSMlYOkRRZtTzJnAQ4tvHyqK0xpaANINg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
	b=TV7H5eeKJol30/rS49OTbZv1PSkyYg1XhozE5hCcH6tQ5wvxXvExDSOeGpeflrpb6Mdg
	 ZyOmA2gUeQLI5vy2QoCiCa8rLjhKK5MhFuwmGVTvwHgheUd51xk19vjIVKNFSiM5gkEqJ
	 krlAUxKMGvF4Mzs/bE8xvE953ZTNekHvGOucj7PqVe8NWkQrW74bKikuimlIXQ7sqfdm+
	 V/bl03kp6wQjPz6gAKWlcJ4LlfTYMNDd+7BTBvNyvwN9Elqf9aaZZnvwOwNybBuVx+cUa
	 xwjewfcKjqDP0erlCfYUG6LVfVcQQx7KwblblkFcgFnkgapdACkBpzhEsS4KhJZGKEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLOfOaC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBA7606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLOfOaC1
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso29337237b3.2
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:29:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269353; cv=none;
        d=google.com; s=arc-20260327;
        b=Ywni8dXW1lY6ApetgXR/cVhOJ+SZoqx0U5wY7FyLXhGH/YtRq5xyfF5geRSfmATF/+
         cytdx086k4QDX21EgGRujXnAENyl/rQxdclLWJUwWxMs0Hd7ZYAxQzOyDwsQnUq2ZN9/
         FahNfwJbTo9XOC8TUJJoO0Xwj5aUtbyf3YoA+z6CkzfKOKQcGPUNmL0FjF8px6lP9uID
         o6gqxlJq4FkrWYltqmSgzuMmhPzZ+CkNjsIP/BFAPRETadDC2Q9tN7pcpHFlDYUq7P38
         XZ8WaCOQVsxXKv8LXRgSoIPk43q5Tv/WKuCDm64ZzPz/3xa7sG0k6lvtGBfi1edQ5NCI
         P8uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        fh=m1b3uiLeVukiVo39TqU9NRW2qIq6+J4KxYjGBS9z0xM=;
        b=b+sDCSutF3tBiRTiBTACIG7bdboH2C7R8zP8PvZmpFwUJ4RvcCflijMr/qYkMAXLhS
         1rwxy+zrMJo01qrAILhJLiyY3tg58jUcA0I9jhq8rvMt6YPnthCXXyUpfrr2p+zcRJjq
         offWmdpofj4FXUN0L05l10wf+G7a+uWkijw/h6MUr2hsjpVG+G7sxbzMPOIx3hC0Te+G
         Rr1MAaE9Ly8S6ejXQes0RXbuTJ0dRsVaTA6aIwAWmgK9SUq/ILZDzvUnDNAcRru6kmyJ
         LRYSMYQ4kruAYUf81YQN+Cm7VBzSH+4/690qoDCRX6uiss0N6ccVeWx55Uuq0k6HeRf8
         AvYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269353; x=1797874153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        b=FLOfOaC1HxorwTUKDT8KPbu222y2WeTDfN925IA5fjpO/OeaxCDdk1qxrCKg+BfuFk
         waE5DAvpgX+muq2tfFp4N0qnfLapXVkV8v9/oR/oYmLdBQKOWARqLRou2YrBTv6am2Rm
         wbmgB2pMb0WwpTj/1kK2f2wAZa4M7JFWTCC+kk0P66lma1ePVoq2Qh4KXykIGZwDYwFN
         7uRHVd/jz2lxmXiH2lPNhePW82qA7D+ix/yGdoKxnHjdwDLQyGGJNMTk5vgUMjigG/nJ
         NzjKB/Sv5w9l1ONudbATCR6/s2z3PAqR47BCCVD+WneeZly+VzHptSAD4TDS8k7x1A1X
         EXEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269353; x=1797874153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        b=cYpGdLZ/IwIjCWrqSoGAhpTb+qdt+nQh5aNUMrFzfnSbMNaV7joFH0g2nkuF95L78s
         8+SBXpkfx73m2pWVk011fCyB9PtApIpejC8pinbi1I4c6QOKpLrCBaCfExi+J9WwsrIw
         v9uX3c3lMDqg1IoVbbrZoOHBWUNd0bnkZ/VWE/lNSpFIjUEyq2hNhZexJaJXWmYpHgQM
         MCOXRRFUZpi4WghgRQr/tJFElCkZ2EfNBywdeTWKaz7JGj0T5OKu6sPvYFEfHdmr1aP2
         R4EsYvIZRs7dD4ee5r1Qx3IVDke+kECvL/fOgyDLW0bHjhnyTqgLWQEyH0pCy5cQCzyi
         PbAA==
X-Forwarded-Encrypted: i=1; AL+hErEbxTMdN6IxYwANkHMt4azWdxuyfaOAPUnigwjm85EHvzHdx+ewuItLn2RrQanFVumdvSxbwuZ6msk3@vger.kernel.org
X-Gm-Message-State: AB4q+uGmUx5MzoLfSlzoz6oZLVZEfUJdmEauiijAH5F6AQZC1hLuA3G9
	0OLoQaVdJnkKJn7+0A2Pu1rD3OR7Q25jVfbR5vc4QYy+EM08TW9Vgj12Il/5oc7CViUeukL/8ca
	gPVr3zAIlFtWpsYeT9OG02jtqY6qj5Qk=
X-Gm-Gg: AZFdTZe/hyC+vmSy7NGt1Of2KTrfue031h31jMGdpZkU9Sej35v2TxSw3d+ahny4rd8
	oxm0sPtct6qaRoNcwbnxeQzI3q4oNbb0kFP9loxNLUzwk20YBSSkvCmY6y2YH6M/UOheGpK9Ao3
	Fn2xjhC2vYaleAf9dkKsdFgwHFTXCHnz8MD8BH8MdRBwizcUdEUYobq8VpkkuaOnqKrpV5pw1T9
	eJu+PE6S2F5OIQ71gTwr83brFMwnat+6JoT6QwW91HXOx/2TgbmGm65gIfHYn6f9uKAKP7gHFAi
	cV34CuC6/5avcym3HxVp8NoRFkPKArBR2MZWpkwqj60d96oieFdB4qtD/9FeaIr5eIUkPa32xC6
	HiGseoveg1BVeYOUJ505/AGWI/lEbINk/rHpW8T4aK1MZKu8xK2PC9TR0Z3GZapk1uFZs6JKDjn
	PKn0BAgkskNSKeCFubo6OjzSyWSVVJ0JWyrJ+7rjsvsu+dUzfpjnNWA6JpOdB5g3lP5ZcuVIkPE
	BLW+KYyV78NZsBams0M86qusSoPqcUck8997adpxCDBNzA1Plf0MXW9V63s9iwRF2qlHBsg8y8v
	234dxgY=
X-Received: by 2002:a05:690e:169a:b0:67d:b729:eee4 with SMTP id
 956f58d0204a3-68064380f0bmr3587515d50.1.1797269353411; Mon, 14 Dec 2026
 09:29:13 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:28:37 +0200
X-Gm-Features: Aa3M54rnQZNIZHBX-jCLPoQzkxoCY_c3he71Pz_xn6E9RRxc0EyuQTEE5YMpnL8
Message-ID: <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and
 reset GPIO
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> Enable the optional vcc and vddio power supplies and pulse the optional
> reset GPIO (minimum pulse width and recovery time of 150 ns according to
> the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
> regmap and reading the device ID.

Since there was no support for it, just use reset APIs and reset-gpio
driver instead.

--=20
With Best Regards,
Andy Shevchenko
