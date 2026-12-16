Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797411761;
	b=45jns3CnAdZgQd8ur8Kr/MGTA8bCwHm3tXui29t9ZCtei+YxhRc7ZOKFv7ssy11huEN0
	 /RJfvgAFHh1TX15BKUrHOdU3/AIaakZf9mPo2QWJtdjDLAj3UdHY7NuIW+3vXRqbRAofD
	 /txltWrpdF3isIXk3Mxq6RbIGN8RVIZ8ttT0REwI8MnwjXqz/STN6ZzoXhpT2N8sBxhqS
	 9Ogc5GQZ1qFOLJvleVHfyUWp6xqrbDt5/XYo9olP+7a0OjFjgXWjcdjCMwr958+znBK79
	 hM/ynVKh/3jEWjatVfSNbsPcqd816A/toGcsh5gLWLKpZ3zKLXai5N8RWYOOBgu/UBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
	b=XW/biWkniEjXgAGr0xstWOHEUSl+9OysWyoXsSxd9x8iMxyP8WALjQHVW7c9XyEGHi2M
	 u3VRyraNWEXPMu1ez3Ns+CH8Ie41ZYovfMh3q5gOcDXGeBjCSYvgX10k/rJHIg+OhkJWg
	 0gyc256SfbrGf6xqm4tp6CI1XfET0v+/cmsQ113lJssw7/rQLAWOAyLN8rWIWzZNXC5gy
	 QjZORIHvUzE7NFYxe70FxKmiTHMQK58HPQnOfMXppDxGo5UM/0V++i3uNDSt6chu0/7ux
	 wYrx6PBZ9EstD/vdtG0mGiqjHNLDDDFXwYm6Eb+plHHDcz5HULPf5Fn51V39+Hjptyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd9Tt2ju;
	arc=fail smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E925B606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E925B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd9Tt2ju
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5e346b658so20065137b3.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:02:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411760; cv=none;
        d=google.com; s=arc-20260327;
        b=KMjrKtEHMbPlpaMefOpeHHI2X8/rc1VwUnfKdQleb6Oj3XB62Dl+GybdPFpjt8ILM2
         1m0DD4IelQE0IK+RvswMsHPzA0+A3ne9Tz7NBTTvx6Hx45uQtphzAHweIuO5tar8cCGk
         P5W6nzPJaPprcYJJkD+y5z6f2BTFZ5Ln49MOxmnP4KVOSygdZmXE5fXGnjMBGMDbUst+
         s6wOpNOswNnC3B4FAQCghoZxg0GKUdlv1lxMgEtALsDZZVzXLgTfPMYEuppVCZiRPjyi
         q52wYeceU4i/eOx86JC4NbNijJ9AWN4WdlBSilTeEfyNXvUdfwl3Wm86XyWsGIF0C7PC
         JwyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        fh=j1gItFC1IUYaOceL7n3uUelVLkhvHYXHsJkH2ObZWkc=;
        b=GgZxwFiMdZPhUZz2txc6TMsseuU+cY6SLJkJuj93zLz1CNTs1sjjzgcNo5+CunM3i+
         UW7adAqXnIFy8C8cNjmLJ4s0P70D71NskN3J8cjgoYnsGw4JCNBLnC4YQpnHCfphB/nB
         ZrcnjszYIgFxJOgRr42fHJgXX9lg/rJeITHKDYVd8i/ulPMz7uL6rcQ3QNBVOWFl9X4L
         IO6i5yhgf3Qg91jIswHKoZ6FDOSPuZQvwzg1yeEfUjEGmr8FJRtDqr5YwgoHj+hU5oZg
         1wT9BM+Qo+oXs80N2eMN2T+AYU6DWHjSsp6Alh3iq5L4EOsZTBHO5hBraZ6Vn8QsVdIB
         jX6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411760; x=1798016560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        b=sd9Tt2ju9BTaCgS7/YeaBPFRWiXx3QEqsxuj40VZQp+spFSoaj1RU4LL0K4MuIoEk3
         6wE4govdSvGs0c/rn+hnqKEtKcCoGOL44eUuhfPJRox2cyeXenw3up7SSWdEmeDuu9Z9
         Olu7taJY3Xz44HRn9x1hJ0tX/Mo0bPkmT26o7GKUR4fxAOEq/aDMK0wrM1NAZuEAnAg6
         xYwtskDC8TWXymsl1Tnu5Cl397NjOYSLMlSIfhcc/rOVv0noLFkuoT4Gl5GiCbfcmVr5
         fmpOu7MKV10YASyejJWUEd366xAkz3542NicimSxN+LjTGaaB4hPSNOhIiMbYjynUQZc
         ajuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411760; x=1798016560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsMrilwiblKFYB/Wq8U080HBIhUh0C6HZKvw4qxeDR8=;
        b=YvUv6jAKyxQDVpAbdcbND6OwGyjqzORLrY31fd0y6hYwRx3qsnyDdOoEMzRYyWt0Op
         zHIHRRN6gv8JCnQMdiLxoviArF/Hol0Pc+l1dRlRefCroP+77r3p6a5SXge8ioissN73
         YQsmJXxqFgSoc6BqciJkScOJ38NMyjw6f3f9onAM4E8n8ZXFUPdHen4R6hdnfRhA8zR0
         D+mC5RLPU7Gq+JfkdfwJF176yQmdzH5CyrNg+BqDCTRnUZ5jMmNNX/ZOezRXnwoSTGVA
         dhaqu3wRp2pTbcJXkVktkm3OU3VGpRxd3sR3D6K8Qsu8a3VzHM5zJujRAFKvXu/SisDB
         HY8A==
X-Forwarded-Encrypted: i=1; AL+hErHB6AaPkjYKcNoBYgSjdnEqg9mW3K5CMV0ERZv7kwh1Q+OzNfXWqxfDEz2Idj2v//HOpVqX4G05vla1@vger.kernel.org
X-Gm-Message-State: AB4q+uHc/cm/G04bDvvV7fmfPwfpqAOffqmIYfkSKG3mPNYPKOM6wjjW
	mIZP4chJr0wDKzAF7LVrdBnvXoL7OkAXksNm+OLJzIwgyhSUgW23/yfQNQdSQtvWwB3NSKdWbMf
	72iSUQ/fkz3MiRgac2SVLeX/hmiIIMVE=
X-Gm-Gg: AZFdTZctE2kPbgdooIJ8k4tL/2+XKKYbv3fVzjC1FFinXFJ8U4E31Or+dQyzxdkRzQx
	Jur08wLJDMh/oNtH7EJP/7UHt7OFlxGl16N6JfliUsVOsJwjZb1/J0yw3KTYbAG40kLkeXWBqsX
	8/cMQrfW8j4SbiySDgRi5yU9ZF0PcHGVxhRPaiBYRqVFuDt8acXcsD5fgn0VhWZdEHLJvxEMnQt
	uCNKJ5d58je8qFRyLVmnhYAnhBPStApcP1e08jROYpVIEiRjQXnARtacOUFUcpdrCMEOwsMD6Eu
	wdIjYdce7x2UuP2QEC6qPogNNf30Y/VjGbcxuUMS+mpQx/Tk9SEsXBzvKFmA4+whGQxtJG276KJ
	ukrTBnmelwzYNamnks3kNZrk9+11srNLOhmO2xxi4qVfrg+X9I1g/lr9SfGs62+mneIROevSWZQ
	1Eg2rwXZ6bGvAEkWFwH1dV5V+D6O7BoHvI4p/YFIjkbzzmwzp0GtgDf7eA+iflceOaU4solQVx2
	i84lsQw4wKxbM3eluaq86jHUr2xpKnfENjIL+2hp8Sztrz8H2ARawkA+BF9RvoYavGmeslJnXW6
	tI3K5Ms=
X-Received: by 2002:a05:690c:9301:20b0:8b3:47fd:a020 with SMTP id
 00721157ae682-8b7bb125c6cmr7532587b3.35.1797411759973; Wed, 16 Dec 2026
 01:02:39 -0800 (PST)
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
 <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
In-Reply-To: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 16 Dec 2026 11:02:03 +0200
X-Gm-Features: Aa3M54pwDKf1k7X0QD7uxA9sQLF-sCrPnznclxTE6cdXwv5MgqDQthwAqO12Mp4
Message-ID: <CAHp75Vf_x5=f+KOYr9=tZSc9q7fx7eykMROinZsK8VLysBm-6w@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Linus Walleij <linusw@kernel.org>
Cc: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:54=E2=80=AFAM Linus Walleij <linusw@kernel.org> =
wrote:
>
> On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM Andy Shevchenko
> <andy.shevchenko@gmail.com> wrote:
> > On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
> > <gianfranco.mariotti94@gmail.com> wrote:
> > >
> > > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programma=
ble
> > > pull-up / pull-down resistor selection (register 0x0d) and enable
> > > control (register 0x0b).
> > >
> > > Expose both registers in the regmap access tables and wire up the
> > > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
> >
> > Ah, I don't think this is the right path to go. The proper one is to
> > consider this as a pin control + GPIO I believe. We already made a
> > mistake with gpio-pca953x to not converting it to pin control at a
> > time, and now the burden is much higher.
>
> I think it's OK as long as it doesn't start doing muxing.
>
> Gainfranco: does this GPIO chip support multiplexing around pins?
>
> If not, this should be OK.

Ah, got it! It seems it's okay according to what has already been said
in this thread.


--=20
With Best Regards,
Andy Shevchenko
