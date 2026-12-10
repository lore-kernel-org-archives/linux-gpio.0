Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907525;
	b=Ti/Cazt7KUF2j2aoqBX3BqcrGxhP9hVLLM9Mu0OkzVEZZEK1729Za6i+qL+AjDhQovP9
	 iAxvvjcCPAaLl0C6xjEAgAs1uaupppRjfkdXtm27EzgSAQxL+HTHHa66z9bn8wWF1TfPV
	 Y8SpF6ARxlIjuIQEUfUKouvsUPLf1Dya9cPAJX+MlxYmUCDkkOV5Si592P3Xy0C41fKGe
	 Ja6k/S+cevKZlE48BJ48M16CCP3r+sj/gQ3Fyf3hPZDmSKxHk7mvuKVFnX9YUvZnP33Eh
	 j/xE57OizGK9mQTmepAgR6u79IAplh+ZLeAPA2AlhZxPPPuC2M6d64V+YyyZCEUaweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907525;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jhHzPqiNupG1UaAZBAj5df0CNP0M2cXnyRYvQsOfvMs=;
	b=hzVQGv+ZBlq0UPK2zoBIoB0hEPndy9ait6mEwJSntlQGliB7z+YhywJUmeycT+Nfga3t
	 wAng2fG5Br0JVjmBbbis2H/owIeu3acLvl9NZxoRQNnCxRb6xE7QZC4L26w0HwXi/UKYD
	 VyMZoksZEb3VUEqutt7BAgyb6VldT9OiZ/baCTmfMH6ojwQ+2YvyXvKTHQmdZY2e4ERFQ
	 1yOzQcfOLUuIdPBWidxG+XrgvBmItd5Srw3nC41+hq+XyZ1FwkQp5TefjEigSfL5nDhWy
	 ivtghP3P2ZRSNkCjxxIKfjbIb0eK7Y9wMsVIGcgWd3oz0ets0rMN4zQitt+R3WuKigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jstrxed+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D242A606A325
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 12:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jstrxed+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92781F00A13
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 12:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907525;
	bh=jhHzPqiNupG1UaAZBAj5df0CNP0M2cXnyRYvQsOfvMs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jstrxed+tPi/pWOhojTPgB9CtXe159z0ZpuMjoJgBXNofa5OEi1t8R2cG14KE+afF
	 AZzdJfGu2j4SSyV0kW+U+4i1BZQayPYEqicTN3j9UxLhig1/uCkKfeKg0zM0kJGQY8
	 GBs1dvyiDqYJO4hVO7ZTBqI9vEfMhkMm55oZnSCaCjCUgsKIbh4+uRh2MD15yDz8MO
	 +ZbFPhM2mxS5Cfkr2d+VONu17KwDx6YJHVZcdIeRfkKWfvj0tPIeYTY8DzzNkn6MWM
	 8P4Ys1AdXBJ3zm4Tl6AjY1zL6IY4x5Q35ojBEmxSR8Y7j83QnBj1kjclkL7KORY2bI
	 azUkAwzOTIRkA==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2443584e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 04:58:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFCXC1v8iJ+ouLG5lQ5r9U5LCXmtmuPd+kL+TaF3MXXJlA4BAS8Oas6B4wXEyizSV7AfZEV7RWDuY2C@vger.kernel.org
X-Gm-Message-State: AB4q+uHDX9W4daH7r75LeV3cYUUoMPXO3+5uYuwys2KAX5PZRsmchanY
	37Ecu2qrrQ9FcT5fq98lkppjNE+669KqCWVw9dTn8BuOKrGTX5P/arOx1tRgJpR6OA/ynrSO0U4
	W28hBfxvMfBIyvSFEl4ClaK9Zy4l49Go=
X-Received: by 2002:a05:6512:3d26:b0:5c1:606b:ae8f with SMTP id
 2adb3069b0e04-5c3b4a715e8mr1579999e87.7.1796907524492; Thu, 10 Dec 2026
 04:58:44 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-2-wangxiaolei01@kaihong.com> <sashiko-outbox-260622@kernel.org>
In-Reply-To: <sashiko-outbox-260622@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:58:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
X-Gm-Features: Aa3M54qR3sO59Okoy08VUG2Mp2VqRhGsXnJxxlQdgqoq_khvPzXIWkcUBylWD8M
Message-ID: <CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and
 RIO regmaps
To: sashiko-reviews@lists.linux.dev
Cc: Xiaolei Wang <wangxiaolei01@kaihong.com>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:09=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> - [High] pinctrl: rp1: pads regmap omits use_raw_spinlock on atomic GPIO
>   paths

Address this comment in a reply or send a new version fixing it
so I know what to do with the patches.

Yours,
Linus Walleij
