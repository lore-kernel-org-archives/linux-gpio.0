Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341210;
	b=2XW2TnZSm8BhFOOkFePLKOlcIw2DfrESe9KcY2xdSzD8039V0zFEuNOi9rWDVfdVx0kK
	 dE37kmZr9fGC6bH0LEV/2S4MEBRiaLuend9vBmXC2SRXG5eAeX7GHUcA8DN5weJ0LZwqL
	 Ba/69oqNWT64Z7YdZjPYBZGfMZ2CNURC8KtRDXhHeHoR8VRj07ADY4n4oDRtmikvJrVpo
	 6YUrEStpROTRKtWf6oLtJ7N8ClTOf/w4Du4QxxplGOhxE7hafrXO/Vs6ND+m1utQ+GfsL
	 0GQ39NacBAhNSR1NPlA0ouluklobvd0v+0Q+7eDoDk1Bdf9RjjzhFVYBN/GFOYmxJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9VDkUIlR1G/WcSt/uMceOyT2iKvySLLmvX+nkdcvPaw=;
	b=a+LockuVIXQdhXaAuQGsrSmy2luqvxFpeFPPWZHk25AFZ5LmhMsUKgRbEv3pdo+Mrs5C
	 pJk73ZhAldxxmESxVT3ppqhy5b9DjboDaX8P+z6HbrymH3n31sS2L0gxSi+Lc5o79BNX5
	 bezQLaRwKB4kMQHgbBBjLCJNE6DYRJmvRJdti3SIGzwexNALTRDOkVYGUpUjnq7y7wF5X
	 sMsTGDzsPY2cutCB8WCXth7X0LNzsQF01Vd9IUcZ9BkuRMA+qSdw3uNpZv5WqUNGsvjaV
	 wm9ZjWnHx1tTr1S0sJ3A9IpYK9fj1zWlhUgSz0WzoN1KGAllQi0AyD8NqIMVi1zGEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEKBnyB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6775606A31D;
	Tue, 15 Dec 2026 13:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEKBnyB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995071F00936;
	Tue, 15 Dec 2026 13:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341209;
	bh=9VDkUIlR1G/WcSt/uMceOyT2iKvySLLmvX+nkdcvPaw=;
	h=From:To:Cc:Subject:Date;
	b=WEKBnyB+lSu/GESu+qPcIwhR1yoRaAp8Tc+4uuL4Is5c/BPZ/4/jIiOvF3pJ/iXH8
	 cPwp22Fuh7oZs/+13mx07GpzJJjt7it+t/y95E7ECy9pNpoo2ajG0/VspFYJRFdBip
	 gH4tx72ommECqqFHqxhiwHDl415ak2shPvq/Kn79M+EfS3fMoBZuX/ChgV+nNTTIKr
	 T1ZS63H5Rj3eWax1DggeEZWdaOZGhJJRFcwFvd7xct1FegyFsnSWC5Q1/WzkVrU1lB
	 ujrKN94K042xBYumY282l3nu366QaNJL0FU5SVNNzyew/h+Cftkgq1Oa+5s6gEywth
	 JIwmTPb5FFcBA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v4 0/4] pinctrl: berlin: add Synaptics SL2610 support
Date: Tue, 15 Dec 2026 21:06:17 +0800
Message-ID: <20261215130622.17101-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds Synaptics SL2610 pinctrl support. It is a subset of
the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

since v3:
 - make PIN_CONFIG_SLEW_RATE reject arg > 1 with -EINVAL
 - pass dev_fwnode(dev->parent) through struct pinctrl_desc.fwnode
 - check platform_get_device_id() return value

since v2:
 - add comments to describe DS/IE/PE/PD/PU/SPU/PS/SL/ST meaning
 - convert the 8 bit form to the 10 bit
 - Rebased onto pinctrl/for-next (which includes "pinctrl: berlin: use
   u16 instead of u8 for the offset")

since v1:
 - remove "pinctrl: berlin: use u16 instead of u8 for the offset" since
   it's merged now.
 - remove link_consumers patch
 - add suppress_bind_attrs patch to address the unbind issue per Linus
   Walleij suggestion
 - fix sashiko issues of v1
 - check 'enabled' before updating *configs
 - address David's comments about PIN_CONFIG_DRIVE_STRENGTH_UA
   implementation.
 - swap drive_strengths_ua and num_drive_strengths to reduce padding

Since the v4 of the above thread:
 - split as Linus Walleij suggested
 - address sashiko reported issues which are related with pinctrl


Jisheng Zhang (4):
  pinctrl: berlin: enable module build support
  pinctrl: berlin: add optional pinconf support
  pinctrl: berlin: suppress sysfs bind and unbind
  pinctrl: berlin: add Synaptics SL2610 pin controller support

 drivers/pinctrl/berlin/Kconfig          |  18 +-
 drivers/pinctrl/berlin/Makefile         |   3 +-
 drivers/pinctrl/berlin/berlin-bg2.c     |   1 +
 drivers/pinctrl/berlin/berlin-bg2cd.c   |   1 +
 drivers/pinctrl/berlin/berlin-bg2q.c    |   1 +
 drivers/pinctrl/berlin/berlin-bg4ct.c   |   3 +-
 drivers/pinctrl/berlin/berlin.c         | 317 +++++++---
 drivers/pinctrl/berlin/berlin.h         |  23 +-
 drivers/pinctrl/berlin/pinctrl-as370.c  |   3 +-
 drivers/pinctrl/berlin/pinctrl-sl2610.c | 769 ++++++++++++++++++++++++
 10 files changed, 1065 insertions(+), 74 deletions(-)
 create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c


base-commit: a0987aa7885d85c73e85e509507f029d971af1c1
-- 
2.55.0

