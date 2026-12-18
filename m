Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556626;
	b=aLC8M1FMMyHxBMcaMQ1r4f1zW1QDQU9dF/wAqxGzNt31/0LryZpXxhYbs6AvPraa9T5f
	 eSlHYCmsUasEoM6DIu/w8hXMkzZi6/VYBEvUp58J2TlqKikQh3bSMrHTVAZOkeDfHP83q
	 Q3Z1rWeECbHQ7EbY2LrzVpVLotpYcP7we3eh2wMNp1n/3iLBo2KFuboiQqFN6tVMVh6Lz
	 8uV7doWk3RVlKKLUHBkhxwZHl5RMx8aWNmgh5yf9Kv7XoegGkp4knbv37gwvir6W1HiTY
	 Y0XA5DD5G6LHYu2IYju92cCuKwwqglPl0G7wTDd53IHzgxXsHRGXEFe5pL6TfRvKZKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uazvgzZog66/a2ZxZSzS2o8BBCct30H+J7cO+xcKZww=;
	b=O6VZrlF6aXXRcpzc/XUK2Jd1yY/eSiC+uDgBEHBgi2s2E6qN36YugT74KH9eRnY+z0KZ
	 C1gGtbs5XXMpJloxQiiobGfXP4L1ebrGrh1NWjP2Qu7OK3JD9kUwaQ+OOHhXxLvqDDtTp
	 Q9K7/k0UWJAzAOLtTk5Wj7tpTOV9bvoF9vtiXd2xHVN20NlDwQZYW/3EpWLKZp084zWF4
	 YgW3sgkJrxJIIL8QFR+OstX/R6gvrnPcx1F8iaEqR1Zc2TmM/Dp0I2rUnJjYi++xltdYH
	 CzCQMc9sIeDQf5rvL+jZa9V+vqM2eTsNo0mWO0J9bmzjHmmLohp8OfpI+7vCH8wdjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5pIAh2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E3D606A31D;
	Fri, 18 Dec 2026 01:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5pIAh2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3841F1F000D9;
	Fri, 18 Dec 2026 01:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556626;
	bh=uazvgzZog66/a2ZxZSzS2o8BBCct30H+J7cO+xcKZww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H5pIAh2ON/vLBDMDypZbjrbSobsefCkxLANA0zo+mb1LXBG1gHBPgC86dxDjYII+m
	 UR/W/6vtxqHs4OuBKZg7qeb4CbptrYLqojZhnxEpGeMb6iLHurSshzjA62VpYbGVVK
	 y0TK0zmNdY/6AbKoPSnzbLetw9DfLaa4A2G+KKa58CK1fcysjSOMX4xSIFFALJZ4Ig
	 FGsRxOPgNygq7UDxECBroWWO8cmhwPK2EGqfhVaaTvhyTtMtq0QyqtXhL7Q2XG4hWz
	 jGgzmZDMbmgXmh2+zcvC/0ekewsmC7u0Fr+eU5Knr9SF99Yqe8brQnTYD7pB7W1uW4
	 zw7AG2chJpYww==
Message-ID: <sashiko-outbox-276505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: imx-scu: mark the chip as sleeping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-gpio@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261218011013.1668682-1-sashal@kernel.org>
References: <20261218011013.1668682-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:17:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: imx-scu: commit message misstates gpio-virtuser atomic
  handling
--

commit ed6889954cf1fff6108b8e3ad0966ea6bf30ebf5
Author: Sasha Levin <sashal@kernel.org>

gpio: imx-scu: mark the chip as sleeping

This commit sets gc->can_sleep =3D true in imx_scu_gpio_probe() so consumers
know the imx-scu GPIO callbacks may sleep.

> Set can_sleep. leds-gpio then uses a blocking callback run from a work
> item, the aggregator uses its mutex and gpio-virtuser refuses the atomic
> attributes.

[Severity: Low]
Is this description of gpio-virtuser accurate?

gpio-virtuser does not check gpiod_cansleep() or can_sleep anywhere.
gpio_virtuser_create_debugfs_attrs() unconditionally creates the
*_atomic debugfs files, and reading or writing them still queues
hard-IRQ work.

In those handlers, gpiod_get_value() and gpiod_set_value() only emit
WARN_ON(desc->gdev->can_sleep) and still invoke the sleeping chip
callbacks rather than refusing the operation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218011013.1668=
682-1-sashal@kernel.org?part=3D1
