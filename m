Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893769;
	b=Y/VKU/+ekYi2OpEKLr8mfJ/4JcuCGHpJUaZohMdAbMLO9aY8f+E6hZynTQ+x+uu3r3tm
	 NCdUTXaAmA6lH6fuyOcSsJjwXN8DvJSFyHXPVTUSH5B7ez+0Xqli3tdUS1jljn338ywuX
	 E2IcSRn9YNaqaXDGXhz+7cgKzNPUGbtSNwE/GHzSa860azX25LfDBiwRB1MyNl/TT/g0e
	 4P/qh71OR7K9FP+BuRa7aeV88Z/ATp1VMfvcyg/h20rYRb6f42h3nDA5RzzMVF2fEG497
	 jQ1UOCQ0d+dwA+uaP8V2LxM4DkeUW+OqGYWbTf/g63dUjJjS/QdUODhKkm2xvGhCq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DDjkvbuiIMtvDxWBl+aH+xZJIubE6w6OgkpenosO7FI=;
	b=xfeYqoOmhKeHjWYd02xclQh4MARszSueXGQw/N674sB8QRjIhbYvK99nmkJi63nxKAz+
	 vew7nLmUOeqqx/9m52udhPCH4pWj7jy5SV3vNTGXII35tCPcRGqaarSgD5+FAXRwdfJh5
	 wyzPksvva/TzpUaxiyOpwCX9+FOI77ia7sCD0Pm40+l1DQdnPpEyb7i5d8qAlTY+gCozy
	 qmtuJNaAl1AAOxPPeXpcxGi5p+JhGqwrmbFqnJRiWct+MLNF6H9TLh2G3le5I8PgUSmJp
	 7MCGd3QlOCH+zPMxbFqhAhRsTHHpzaR+l0M3LxYrI9E4tq2W6tHm9GeB4yodFUVuYfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwzKcgXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0452C606A325
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwzKcgXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C111C1F0092B;
	Thu, 10 Dec 2026 09:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893768;
	bh=DDjkvbuiIMtvDxWBl+aH+xZJIubE6w6OgkpenosO7FI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AwzKcgXgs5DFzjY59c1QV7NvSZXdcZDkojqn+3GrTTMOrVsvJ0SQXaz0B1MBCqD0p
	 H5zbUliDFr6UlpeeqflRa5IbTwGjGkzGyaEKsRHokLLJmNYF9h9jpd87g8BELWG5Ke
	 pxkY6/0ExxfFb1HKDwAB6ETkH2Xppz2nxwqRmC0LEJMXLAg/V6Zsa+HqmzFuRDghMs
	 SV7DeaeHuN/3OznezJH90Q0vL1uAJ0lbkc+WJCxOEdjBWL8AVMKcpCiu6cDMbHJC1v
	 fSFmPMNQ3lM1kaVPNdK1aVkBxM2QL1eUAwexG/3ybqxPvvUXKh8tgNNuM9arfJN4Fb
	 lPRfmpBGP2loQ==
Message-ID: <sashiko-outbox-260622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and
 RIO regmaps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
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
Date: Thu, 10 Dec 2026 09:09:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: rp1: pads regmap omits use_raw_spinlock on atomic GPIO
  paths
--

commit b57ba977d10765df027754f408ac6e176a905acd
Author: Xiaolei Wang <wangxiaolei01@kaihong.com>

pinctrl: rp1: use raw spinlocks for the GPIO and RIO regmaps

This commit sets .use_raw_spinlock =3D true on the GPIO and RIO regmap
configurations so their accesses do not sleep on PREEMPT_RT when called
from atomic IRQ or GPIO contexts.

> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index ae251c244b151..3a2ac308923d5 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c

[ ... ]

> @@ -1710,6 +1711,7 @@ static const struct regmap_config rp1_pinctrl_rio_r=
egmap_cfg =3D {
>  	.rd_table =3D &rp1_rio_reg_table,
>  	.name =3D "rp1-rio",
>  	.max_register =3D 0xb004,
> +	.use_raw_spinlock =3D true,
>  };
>
>  static const struct regmap_config rp1_pinctrl_pads_regmap_cfg =3D {

[Severity: High]
Should rp1_pinctrl_pads_regmap_cfg also set .use_raw_spinlock =3D true?

Because rp1_gpio_chip is non-sleeping and rp1_pinconf_set() does not
support open-drain in hardware, gpiod_set_value() from atomic context
reaches pads_regmap via gpio_set_open_drain_value_commit() ->
rp1_gpio_direction_input() -> rp1_set_fsel() -> rp1_input_enable().

Without .use_raw_spinlock =3D true, pads_regmap still uses a regular
spinlock_t and triggers a sleeping-in-atomic-context splat on PREEMPT_RT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085905.3478=
639-1-wangxiaolei01@kaihong.com?part=3D1
