Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411267;
	b=CxFDNoS2OQ6LOEJKxOQ3PLB7SSNWk7aZ7Y90suIe+dMoXjCjGy44fAaCFJOPxIiZArX0
	 ryeB3O2TxKvLAGU5634sCkI6ZPBVYYu61vC8zf3wBx/3UlvVC+IT/IvtFwJLp1mEZZVsp
	 XWqZW8mcS2Oms2OXEVL36YzNPgAH3SHq6ZNmGlTnSVA1eaJhTM//PTfBLKMrBfK8waxoH
	 kJ/0fUZTueCvIxn1h8AEJRLTItr8OGFgPNB6fNvnOcKCBQMxnSC8Wl7hChYMvZH9Bt3sm
	 xMdtfxUjluLviw5WXZIMOoSuSmn3DopHROpR02IjmT2g1zE+Tj8MSqBwpa+M1oiz4wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411267;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OOma7vTTTAR0VEjALYllkv0cjOwyXLoiAA9jOhPG8R8=;
	b=sM7w8H7udftpdtJD0O/OXisPh/Yemju++Mz+fmFqha2aZU96gpWG6aPHztB8yQnefxgp
	 GvfsOee9E+gLwX4Yd3NDQUE8izB6U2iMmvdH7Xm2TtYQhX4tnKgr6FqR0rN+PdnC6SO6Y
	 n0DMkfckqS5gCgi9nq9lEh0QYb1CayH0HZm2X2rddWZr5H69NB9N4TQG6uuMfNCAmuanm
	 M7KN/50IHxil1djNzmqBGeHWu7jiCE2brTVHvr3Wvm1QfqXEbfomARSKnvqn/foPDiieV
	 Q0V6s1bo86WPbHAwh9MQCcZs1LZM2U7e9eMLOv0xhCnFTQYaQtBcXoQ8djDvfn4/E0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+EhFtw1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB02606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+EhFtw1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE3B21F01566
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411266;
	bh=OOma7vTTTAR0VEjALYllkv0cjOwyXLoiAA9jOhPG8R8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=O+EhFtw1BWg3fpUIB4nvmgWY/Y2bpp9DvWaeqUH4OqJVKW8Ge8Vam+XCyohS7SU5y
	 xFCOkTb6cFzDsBEo5FUkOxij+7N/u4x9BX9S83ZuGStkU4tfl0fELt4cyhMrcnEHab
	 0qufcJjrf5fSCZVD4hEYggrr3c8WoCTM6OwcYWlE7c6MSrkMmvUhp3UMoEGHRLuUkX
	 hnsXcMJNVFpJScEDb51zNJ+ugZ3se3P9MNBNhYVDj0bfFWuh72n07OK1KtlsWoU27l
	 RpQUJlhW7xX2T61KNqZ3wLXdV7OHm3c8iva3i64QZSFoZwD3fT6lvP3X2oOyZvqWQz
	 DnK7vZy90raNg==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1103983e87.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:54:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3kUuQbk2UqlJ4rFETc+UdaBeV5J4ANf48UDNNU+5HwNO5dvVV+vYRdrhP41KcrtjnftDPu8DX1UyV@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ3f1O3e9Lme2Pb3QbDvciHBjqtlimHOESUsUQud7zMAm49CSC
	gw9yzuSdKjon7v3lqIhzEWI2DfthfjRRTyU80eHDZOZKrmE0MpAhCV8gr/ptZqvfhj8J8hv2jPn
	/a2PXonRcUTZlali2pg9GO8ugiilNPM8=
X-Received: by 2002:a05:6512:3d86:b0:5c3:a7a7:d896 with SMTP id
 2adb3069b0e04-5c54bfe9e8emr662077e87.44.1797411265726; Wed, 16 Dec 2026
 00:54:25 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
In-Reply-To: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:54:13 +0100
X-Gmail-Original-Message-ID: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
X-Gm-Features: Aa3M54rZb1QLkP47zb9Qu2QV4BMMUiFM9LavXTtxuc1sxpMqJazZ9pv-SXjS9W4
Message-ID: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM Andy Shevchenko
<andy.shevchenko@gmail.com> wrote:
> On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmabl=
e
> > pull-up / pull-down resistor selection (register 0x0d) and enable
> > control (register 0x0b).
> >
> > Expose both registers in the regmap access tables and wire up the
> > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
>
> Ah, I don't think this is the right path to go. The proper one is to
> consider this as a pin control + GPIO I believe. We already made a
> mistake with gpio-pca953x to not converting it to pin control at a
> time, and now the burden is much higher.

I think it's OK as long as it doesn't start doing muxing.

Gainfranco: does this GPIO chip support multiplexing around pins?

If not, this should be OK.

Yours,
Linus Walleij
