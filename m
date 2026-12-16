Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412523;
	b=zYgu87vUzxIu6Or08us0gibB/prK1B8iO0NkcHyIF4IBA+Dxy+dEtQqAtNGXN9w/bnIq
	 o66j9GDun4C3G4uH5AK1Gixmh8p1Yjhg9r809HK205AMH0C8FJ+Fw9rQzWisjh5AcAiRP
	 m1MhXKuj2eW7tEeouvSjlBpw3eb55dt7weVrsEInLldm1fkmWMJl1XLGE/1cuAhbm+wps
	 5N8nHnmg3FvcGU4ZDHcbz7bNH83xVir8RO12+LrZplh7d5B1aknzJslBQZL1n20JInuDV
	 hvbWi0mRijIhWXxSXA8D3eJthEp3bytbBGxC7eWwvGCRitLqGCWOTYa5pm3Z/CHklDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412523;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BjMjpKEZ8jI2oFavMiVIGT1z8fUi0pyVFixuhvfvCJ4=;
	b=lxxEp3fNGj+kzijnJwLAMECctqLaR4TVvCD1qckrO6yZgutm5JZgIg7ndqHMcEtLr9Td
	 Ht3Ri9k+qCyQ0oCGwa3soVRI+rlkJ2ob+5/fE6jCUHZw49QX3JKQ3S04Zm06XF2qO2xHS
	 UTHxcMAc7PSEcqqErhG7UWNwcNuNe4Ssg8KxQ6b6yeOv8EXxA//QWkIrTTYu8wBxj8fVK
	 3Rx85VMt/Kvg+y8Us6th4puhCHZtpFBgLCjyPKGTc5FMFr32fF5g3f79tBqlwq2Z+NZk9
	 W6U5QLZ2vLij//Iv2ytVrI8kJGVSlhsSGTHOEnmepM/ykltKLuTq0jmkBQF8HskOYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftqjAvhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5C5606A327
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftqjAvhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32D941F00936
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412523;
	bh=BjMjpKEZ8jI2oFavMiVIGT1z8fUi0pyVFixuhvfvCJ4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ftqjAvhBssvPx6unjpq+NktU9/FVJ7d4dBM2tiDHAPyPl1lOa6GuQYas9jlzb36Ap
	 q487Y5GuQVpxQOPVRxh/OAwHO9Aa7nonfHmE/cBFscrnj5Wd7F9p5sPlNBVhqOguq0
	 BHTxT8DfNSssvAR4bw35jF+Fq6PiRXjbD9kj7T0xDPS3ZyqCnDVO1DqdCCwkXEOn5/
	 jMO6r4q+P2C5UgCL55O9Ce0/E30FZn4ANSDWqC09SdgnMNhw6lapO0pWsO5bELpX6B
	 x1vJW26qQhzctd9oXDu2HHzyDZDSQQu5h5YM1/ZQ/Dhoftg9EEI+tdBekW32nnM3+b
	 maxDGz+hUStbw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02426c82cso17370491fa.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:15:23 -0800 (PST)
X-Gm-Message-State: AB4q+uGrXxd8qkwBUdt6zNuuCaxIZ2xxqxggqRUcuk8zasF9CeG+fHV1
	AnZDU6qIctuly6gQBnqCvTMzPx0ymw0cFFoyD4GwVK8Ese2yrzFbUQS9DUAYbjl2+sfOjrxFLLA
	Pms0K3GjZFMVwdFiT+gwiugIO4iYSENI=
X-Received: by 2002:a2e:a983:0:b0:3b0:4264:9886 with SMTP id
 38308e7fff4ca-3b9c9aefc10mr6610241fa.6.1797412522035; Wed, 16 Dec 2026
 01:15:22 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayJUS4GXFLCTinHc@black.igk.intel.com>
In-Reply-To: <ayJUS4GXFLCTinHc@black.igk.intel.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:15:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLmpwJ5uVLXJfJ4pc4PHyNi8cA8uRSZkMkNL_R3-KqvMpw@mail.gmail.com>
X-Gm-Features: Aa3M54qTBHgLEm1xGXM4ffBL5DCDM8rIHUCOsVM9rtrZVcv_IsA-85VLi_0vrgI
Message-ID: <CAD++jLmpwJ5uVLXJfJ4pc4PHyNi8cA8uRSZkMkNL_R3-KqvMpw@mail.gmail.com>
Subject: Re: [GIT PULL] intel-pinctrl for 7.5-1 (take 2)
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linux pin control <linux-gpio@vger.kernel.org>, Andy Shevchenko <andy@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:05=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:

> Hi Linux pin control  maintainers,
>
> A set of fixes, cleanups, and extensions for Intel pin control drivers.
> The lot was at least a few days in Linux Next without reported regression=
s.
> Please, pull for v7.5-rc1.

Pulled in, thanks Andy!

Yours,
Linus Walleij
