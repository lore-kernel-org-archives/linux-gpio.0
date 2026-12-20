Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747563;
	b=rN9Q85KZC83ZvzoavmDaBW6S95j0KUf4E+Q2pSqwaDlryXoeJ6Gc8MpQyazSXpCu1Xdf
	 XaDLHJdYewZL/EDM5DRZnommkv6dvQn5uKOphOJXjp94gsYiIhHPpedlzYH1p41q43mV1
	 4vY6VNJ8HZuk4n9Ztn7YSJHPn5Dtk5MEsz62WIFBA/exbOOnR5uOyxT+MuH200+f5muU6
	 rbALjcBYjS5KGiT/s4eOzmHWBg9ySSbR1SqdUih2aYN0nFDoRG0y6A7TvHluMpNCxIuml
	 VzYwhFBulFtHcVJn/y2PUbZi3MgmPsxmwSCoZnr66YJzAderM5DI0xD9J2DFgiMLiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HyY7Lwg6d2FRXZB1oxtM8134Rn9OMVZhX5P5Xpl9AIY=;
	b=4f1o9jZSxr6hsIePGDbPbEso11k15ugz+SZ36uI8ukuRxEXiIm7MPT91YrRejEhLEQTN
	 UivZUykC+DZMPLWbOullEhDxh5OK0KlLav3V6JnFlPEJZVkqqHvdEKhVrsAxn+Q4kU6Th
	 7KVDbyyjDCPwFtaa5zOcB+uNuSLI1wMZ5ceHUOnsEBeWzwrwK5sFeozmEcNscJxoNYcYw
	 nCm2+pCrbK86d8mMOA9pyNLrF2IXLoVzKAFqnDJG28YokZRqYqWWHSgCSVpaj8wS5Dn3p
	 4urMsNXUxS2YPMxmxFTqfXjayqOmo3ejcey+f4bY49NsjI8IyDxOXCsUxT22qP9hZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gqu7i/tE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BC8606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 06:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqu7i/tE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E9C1F000D9;
	Sun, 20 Dec 2026 06:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747562;
	bh=HyY7Lwg6d2FRXZB1oxtM8134Rn9OMVZhX5P5Xpl9AIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gqu7i/tEsqAKLfkjaDE2m48iJL682xYRsisJmK6NTQQYfJPrmbfx3OGp8k5rK6K0r
	 +WKoO1cpUO2nWsV8W1TVUvRwMT4bv9z7T6qpTH+OukC331Rj6G3LhcxS1rfjuSUTOO
	 kihW6bjWkHvGfSbaZCIPjMmjXIQxGjgEHqXVnmb6+hDWY9z9h10eSHRm9rwQSbejG4
	 7qJJYyFW29La6qOtPKG3AYwPFc4y1ymWa+V0i1evbwfvq2TkD9nP0Xv+dL0jDdSn8c
	 WFXyoHCm6V8NkjsKrQC1DonfE6gQ9yy3FifJ3zD9nOU0nKEtohVqaWT4K5f5OE4LZB
	 7VgMeB8M9/5vw==
Message-ID: <sashiko-outbox-280128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: mlxbf3: report one group per function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220061205.1719361-1-liuc63@xiaopeng.com>
References: <20261220061205.1719361-1-liuc63@xiaopeng.com>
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
Date: Sun, 20 Dec 2026 06:19:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: mlxbf3: wrong group mapping leaves mlxbf3_pmx_set()
  unreachable
--

commit 3244bfcd584b233c19ad65d321e6bbc0a1660237
Author: Liu Chao <liuc63@xiaopeng.com>

pinctrl: mlxbf3: report one group per function

This commit updates mlxbf3_pmx_get_groups() to report each function's
ngroups count instead of MLXBF3_MAX_GPIO_PINS, avoiding an out-of-bounds
read past the one-element group name arrays.

> diff --git a/drivers/pinctrl/pinctrl-mlxbf3.c b/drivers/pinctrl/pinctrl-m=
lxbf3.c
> index a588274886641..af16e06ea0e56 100644
> --- a/drivers/pinctrl/pinctrl-mlxbf3.c
> +++ b/drivers/pinctrl/pinctrl-mlxbf3.c
> @@ -180,7 +180,7 @@ static int mlxbf3_pmx_get_groups(struct pinctrl_dev *=
pctldev,
>  				 unsigned int * const num_groups)
>  {
>  	*groups =3D mlxbf3_pmx_funcs[selector].groups;
> -	*num_groups =3D MLXBF3_MAX_GPIO_PINS;
> +	*num_groups =3D mlxbf3_pmx_funcs[selector].ngroups;
> =20
>  	return 0;
>  }

[Severity: High]
Does reporting ngroups =3D 1 for the "hwctrl" and "swctrl" arrays fix the
size mismatch in the wrong direction and leave mlxbf3_pmx_set() unreachable?

mlxbf3_get_group_name() only registers the 56 single-pin groups "gpio0"
through "gpio55" from mlxbf3_pinctrl_single_group_names[], and
mlxbf3_pmx_set() expects a group selector in that range.  Meanwhile,
mlxbf3_pmx_funcs[] advertises "hwctrl" and "swctrl".

When pinmux_map_to_setting() resolves a mux mapping, it checks the group
name against mlxbf3_pmx_get_groups() with match_string() and then looks
up that same name with pinctrl_get_group_selector().  Because the two
sets of names do not overlap, every pinmux mapping fails with -EINVAL.

Keeping mlxbf3_pmx_funcs[selector].ngroups here and pointing both
entries of mlxbf3_pmx_funcs[] at mlxbf3_pinctrl_single_group_names with
ARRAY_SIZE(mlxbf3_pinctrl_single_group_names) groups would fix both the
out-of-bounds read and the pinmux lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220061205.1719=
361-1-liuc63@xiaopeng.com?part=3D1
