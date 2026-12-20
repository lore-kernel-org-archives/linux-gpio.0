Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747957;
	b=zSEJ9+2vVFCqa6PmIiYEqEzXXUp4nh3kceo+f0tCMECL3sfYtkbEb2jCV/DXU/vhtphn
	 Qq4X+BxZo+PPldrOgXOFKWdUxMGtwB/RO0bZfTaQ3lXRmFA9/QoJ0MwZqsSsYJDx5Pa2j
	 BefTMguWRuiWDCUlcvr+jicFi3WCL5aHI7slNsudDFF0tGOaUts5bJJzC+gMloV05q2CQ
	 aY/vpXpfuKX/109vJXq8Rt/RGuJb9ZvhsJByRQNyu6DB2+Qh9sPPitNQaNKhCRNoynRZD
	 3tAAldiNEjfKpDpswpfce9QztJ32gJlO5/g9JSFTikGZLYMxz14c89t+o0uEOoAn//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sPBvUfhM3KwX2eNICuUoHGtn4gNokhLKOVrmYV8vEaY=;
	b=fukqlXd5oHS0Krr24kLt3xaFHWFBSwzP3ZzwNo4NdESSNaoEVUEH4YidnFrsY+hSqbAA
	 ZtmJ9lkIFzL28m+DegLAk9nXI1lj+f2oCKpEZf2Ehn24Ed1Y0pXlHGBN0NeLvUjjp6AdF
	 whTno5IQxXpaVOetqT+VWaWZMiqAGLuTuGGgFLoSmKmx4hlHdC0M0Usk0G5fhDLsUlo8N
	 qS/wgPEbno7VdIJMnrDCyUwROk04FUqtBHb2h/KP43S01RHsh40uaqfhnuKo/oxPGhBd0
	 4NhwdG2ivzX7uoC73wWZIVaLMM37MdyYUTKGQAvT0I3RdTRnbo52hsYRWDYNk/k2gBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgnjBhZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E84606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 06:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgnjBhZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF24B1F000D9;
	Sun, 20 Dec 2026 06:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747956;
	bh=sPBvUfhM3KwX2eNICuUoHGtn4gNokhLKOVrmYV8vEaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FgnjBhZNq99LaeSsYItcmpBX5vqZFWgES4hy2oTSLYykaELgsPEQ3CYh6Balere+R
	 emMBfq3dFm9Si6prq7Z/caVheFSBskEACGjxekCAehhW45JKDe+ebrpq+JZE/jCFWO
	 EJlSF+wjLAnbHuhBRjipub4/tgRDUr662DcPL4a080UWrmH/x6EBHlE/sFer2DCuUa
	 POvPo+MtmzsqUz/KqfgwxQ3cPfF0cdRDhUZ3HaEUQht7rpe2dOE1hHa7o1jHUz08sw
	 RXQFYZTcpqrlx8tNrqqnYKzDdR6Qw21yONSiF1KwZ+S10NuHjQcUVYQ9/orL9bj/cY
	 r5USLJncFVddg==
Message-ID: <sashiko-outbox-280132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: ma35: check the pins of a group before
 building its maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220061138.1715583-1-liuc63@xiaopeng.com>
References: <20261220061138.1715583-1-liuc63@xiaopeng.com>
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
Date: Sun, 20 Dec 2026 06:25:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: ma35: incomplete pin validation in
  ma35_pinctrl_dt_node_to_map_func()
- [Low] pinctrl: ma35: duplicate pin_get_name() check and inaccurate
  commit message
--

commit 59a9c1f67ad5c43cd259772066fc7fb83171a747
Author: Liu Chao <liuc63@xiaopeng.com>

pinctrl: ma35: check the pins of a group before building its maps

This commit adds a loop in ma35_pinctrl_dt_node_to_map_func() to check each
pin in the group with pin_get_name() and return -EINVAL if any pin is not
registered.

> diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuv=
oton/pinctrl-ma35.c
> index 564ec0aa4287e..4a582347719bb 100644
> --- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
> +++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
> @@ -201,6 +201,14 @@ static int ma35_pinctrl_dt_node_to_map_func(struct p=
inctrl_dev *pctldev,
>  		return -EINVAL;
>  	}
> =20
> +	for (i =3D 0; i < grp->grp.npins; i++) {
> +		if (!pin_get_name(pctldev, grp->grp.pins[i])) {
> +			dev_err(npctl->dev, "pin %u of group %s has no name\n",
> +				grp->grp.pins[i], np->name);
> +			return -EINVAL;
> +		}
> +	}
> +
>  	map_num +=3D grp->grp.npins;
>  	new_map =3D kzalloc_objs(*new_map, map_num);
>  	if (!new_map)

[Severity: Medium]
Should pin validation happen at probe time instead of lazily in
ma35_pinctrl_dt_node_to_map_func()?

Because ma35_pinctrl_parse_groups() does not reject unregistered pins, grou=
ps
with sparse pins (such as 122 or 123 on ma35d1) or banks >=3D MA35_GPIO_BAN=
K_MAX
remain in npctl->groups[].  Reading debugfs pingroups runs
pinctrl_groups_show(), which calls pin_get_name() and hits WARN_ON(!pname).

ma35_pinctrl_parse_groups() also computes pin->offset, pin->shift, and
pins[j] from unchecked bank and port values before this check runs.  A port
>=3D MA35_GPIO_PORT_MAX wraps modulo 32 in pin->shift and aliases onto ports
8..15 of the same bank, so pin_get_name() succeeds on the wrong pin.

Large bank values can similarly overflow pin->offset or trigger signed
overflow in ma35d1_get_pin_num(), folding onto a valid pin with an invalid
setting->offset.  Validating bank, port, and pin existence during probe
before pinctrl_enable() would reject bad entries before exposing groups.

[Severity: Low]
Is this separate pre-pass needed, and is the commit message accurate about
the current error reporting?

pinctrl_register_one_pin() ensures every registered pin has a non-NULL name,
so pin_get_name() only returns NULL after already logging the bad pin on
pctldev->dev.  Since pctldev->dev and npctl->dev are the same device, this
loop emits a second dev_err() on error and looks up every valid pin twice.

Checking pin_get_name() in the existing map-building loop (or using
pin_desc_get() if a single message naming np->name is preferred) avoids both
the duplicate error log and the extra pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220061138.1715=
583-1-liuc63@xiaopeng.com?part=3D1
