Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492548;
	b=C5fEDEdllruKqlMqASgTpW73yjEWjsTdDFgKuy/ZpoMRWIU99o2DYX4962cRZzwyuIZX
	 jvcxAIP/aI6CiNj3qrbyHgfW7lSbCX+eh2/P/Vsfv3n8l4yaSJr5dHBKWIkhprcwbSlBL
	 rmHQMV3YZYpyG8HGWJs0ON4ZPHdtOlpNco+1qsBE1xxsCCZLQlRSiLNsNxDMGFD9CSwPW
	 bwVhdlnP+fhAPMO5MGfsmZ4ywuLr2a29Ocadq+Y4KV9igALdVtltkqS1P2VQcvGrP8lhq
	 MtEBGflxzInltQJOPwf1IfuR9t3DJqVpQB+fAAjJHWUYoW5s+ci3zTLP8ztF+Dtu2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HyYqdXV93tyLWW6U3n8wA5tWLBNm7PyW6SnallGHfp8=;
	b=Ce36+AQvTe93XdaAKBW/5GdZVoJ2w9Irx8KnGIXplRlOYplvgde4h7qItQqqRdPXFCZX
	 DKgvpJM2HPLBfMYctJPosSFC2fZ6MONd1NpyKOexH7Uw61khbp6gf7VPCnrMzfYOJU7WH
	 Cq0FYaEiXmcE5C84FVDk6486A17J9/mmaqWkm0Say432vyvx8mqa/BX72aYnJ0xbTtrar
	 GWW7LPhshkuBY0oPtGDgMYSk4BLhf5GbkrsTll1Q2Au9buDBdb5NAX5EFfZkTVZoa4mnC
	 B492ayaXmmQtKnev8+ST8k+l6B0UY67O45+KPWYreE46yxAvudZWIF5pSopJxgFlKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zbrsrnkg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E7B606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 07:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zbrsrnkg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F1361F00936;
	Thu, 17 Dec 2026 07:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492548;
	bh=HyYqdXV93tyLWW6U3n8wA5tWLBNm7PyW6SnallGHfp8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zbrsrnkgx74M+g/diFOZxgUKQIOumR9UUvuUcUknVF+Tppnq0x6J6nMRIDf5eJBD3
	 fU6+6jNnw0287Y4sI1tIF8CVe3bLT2V5xIN/vgKHLaRegmate5qYxIkOYqqiL/ISKs
	 36koAcSD9EhUUBFWegmR+UikS18qRco2ua50VZ1Ir7XlduaY8VK56pIT3yfeRccRxP
	 IGA3hztbq8jP9HfSuL/BShg47TmtTQwbB1UorVSG48VTl//h91j2AxxuN91k/CC5YP
	 x4DjAGH/sFwFpTnVC0f+7inhEXI01m7Bueje9mVRG0tQLJ+LLs7Rk4q/ZFdG6kng+W
	 kFDge1yBipb1w==
Message-ID: <sashiko-outbox-274686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: rzn1: count a group only when it has pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guo Zihao" <guozh23@xiaopeng.com>
Cc: linux-gpio@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261217072123.2323163-1-guozh23@xiaopeng.com>
References: <20261217072123.2323163-1-guozh23@xiaopeng.com>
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
Date: Thu, 17 Dec 2026 07:29:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: rzn1: rzn1_dt_node_to_map() fails on skipped
  non-pinmux child nodes
--

commit 820398490d7d005515aa6a82bf0cdd5114f709b9
Author: Guo Zihao <guozh23@xiaopeng.com>

pinctrl: rzn1: count a group only when it has pins

This commit skips child nodes without a valid pinmux property in
rzn1_pinctrl_parse_functions() so that it matches the count computed by
rzn1_pinctrl_count_function_groups() and does not overflow func->groups
or ipctl->groups.

> diff --git a/drivers/pinctrl/renesas/pinctrl-rzn1.c b/drivers/pinctrl/ren=
esas/pinctrl-rzn1.c
> index eaad981af3614..408bde671666f 100644
> --- a/drivers/pinctrl/renesas/pinctrl-rzn1.c
> +++ b/drivers/pinctrl/renesas/pinctrl-rzn1.c
> @@ -794,6 +794,9 @@ static int rzn1_pinctrl_parse_functions(struct device=
_node *np,
>  	}
> =20
>  	for_each_child_of_node_scoped(np, child) {
> +		if (of_property_count_u32_elems(child, RZN1_PINS_PROP) <=3D 0)
> +			continue;
> +
>  		func->groups[i] =3D child->name;
>  		grp =3D &ipctl->groups[ipctl->ngroups];
>  		grp->func =3D func->name;

[Severity: Medium]
Should rzn1_dt_node_to_map() also skip child nodes without RZN1_PINS_PROP?

With this change, probe succeeds without registering a group for a child
node that lacks a valid pinmux property, but rzn1_dt_node_to_map() still
passes every child to rzn1_dt_node_to_map_one().

Inside rzn1_dt_node_to_map_one(), rzn1_pinctrl_find_group_by_name() looks
up child->name globally in ipctl->groups.  This either fails consumer
pinctrl mapping with -EINVAL or silently binds an unrelated group in
another function that shares the same node name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217072123.2323=
163-1-guozh23@xiaopeng.com?part=3D1
