Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316079;
	b=H7mS+mhg0ueS196cpUR7RP6AdrjnWx1BzMB8MNGjcX6nBash6/GIQATkKZbwbZAstf7h
	 Iuz0Ci9OLHrGNP8kFvZrJJ/VA5Zn28e719ERNqNw01mfZPoA0BIp4PMwYiK11WW6d+8s9
	 FX3sHF3Lr+roNzy6fUdfw4JCTcpQp2OND9ijgD21EfeNa/s9+fla8djCArFxV+0+isvdM
	 fYHcuRFjRechFbJX8NAxanhN8aXHHiBj8SH239YIlG9rdfORswGPRhCZvu1+8SqAsS+Kr
	 qOX5zbprl2G40c4bcUp102jF/4PvBCg4ZKtnvHO80dW1H6DsvijGaNxow3Hj5kelKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316079;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:Subject:X-Bugzilla-Product:
	 X-Bugzilla-Component:X-Mailer;
	bh=qY340JLnixVJE6wrA5ihXAajtRmxvVeLvma1WuUBfeA=;
	b=Xp9rIdydycSvIK3IShRMMx4SK4cuBTolr9jcFKfcCMirroLy3d3HG1QxUi5y5Js8pOPx
	 rvz2LaFvjGOh4kxyDkC+DzTsqBr7K4DqCPLi6mcRedWs1POFYMzracp1ZfSdO91iAK2wU
	 Ru98BTkXDjDqzZvAyB+iWWgilFzi//YcpYMWOayjUAlmnIvFYVEwLRevk3nztGBqX0yoX
	 +ai31UjQpCbDkFk+0/o/y48s6b2juH862vK1ZwRd9uPwzmP5sq7djs0SJImKjYPMUDrzm
	 xmFdkZY0g8424poMfJcfOwHon3rLcpprPl+k0f+vRQ2M6tIEXmnBqaB2DM3hE2nluHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDk8hqoC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88402606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDk8hqoC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636221F0089A
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316079;
	bh=qY340JLnixVJE6wrA5ihXAajtRmxvVeLvma1WuUBfeA=;
	h=From:Date:To:Subject;
	b=VDk8hqoCAhXYWmOdro+6OFVcqvuJlRUhGB9wmAZJEWqd0KMgba1+tLP6JXSsDzarS
	 /i/y2D3q+TBVZ9StCTI+AWxLXi5cHGUbbya4fCk3UprkOcFb3bZRXVjYDoXp1d/pqq
	 a5bd3ebQjyvNf6AwpprZBNSvTO06RyUV3gskn0vRxe20GP4KK9JvnEMC8c6K7ALnG9
	 A8M3Fpdb8HROaBF9ReQ4fmFCZAoKNS2u1a3nQ9cUUHa/HwOeCdnfYhdNS4O6eCwNe2
	 L+ZAtbHm2JukhDWLppMzQ6GvB2eIOBd6zwPMw0vHWeBPlQP8zO5qW6YSFoy0hQk2QI
	 KoxD7jJekRjEw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A733805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:19 +0000 (UTC)
From: preed via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:15 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
To: linux-gpio@vger.kernel.org
Message-ID: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
Subject: Compile failure on drivers/pinctrl/core.c since 6.6.148
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

preed writes via Kernel.org Bugzilla:

I have been unable to successfully compile the 6.6 kernel series with the attached config since 6.6.148; 6.6.147 builds fine, but 6.6.148 fails with:


  CC      drivers/pinctrl/core.o
drivers/pinctrl/core.c: In function ‘pinctrl_gpio_direction_input’:
drivers/pinctrl/core.c:886:41: error: invalid use of undefined type ‘struct gpio_chip’
  886 |         return pinctrl_gpio_direction(gc->base + offset, true);
      |                                         ^~
drivers/pinctrl/core.c: In function ‘pinctrl_gpio_direction_output’:
drivers/pinctrl/core.c:901:41: error: invalid use of undefined type ‘struct gpio_chip’
  901 |         return pinctrl_gpio_direction(gc->base + offset, false);
      |


I bisected the build failure and it looks to be related to:

f53dd26462b8ecc418421fc972f5fb57b90597aa is the first 'bad' commit
commit f53dd26462b8ecc418421fc972f5fb57b90597aa
Author: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Date:   Tue Jul 28 08:11:24 2026 -0400

    pinctrl: remove pinctrl_gpio_direction_output()

    [ Upstream commit 45d2055b0067739253883dc541f37c86aad45c92 ]

    There are no more users of pinctrl_gpio_direction_output() so remove it.

    Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    Acked-by: Linus Walleij <linus.walleij@linaro.org>
    Stable-dep-of: d3e91a95b2b0 ("gpio: tegra: do not call pinctrl for GPIO direction")
    Signed-off-by: Sasha Levin <sashal@kernel.org>
    Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

I use |make oldconfig| to build new kernel versions; it's possible my config is invalid, however I did attempt to re-create a config in a 6.6.148 build tree with |make menuconfig|; that's the attached config, and it still errors.

View: https://bugzilla.kernel.org/show_bug.cgi?id=222122#c0
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

