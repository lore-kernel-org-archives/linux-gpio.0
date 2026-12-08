Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744918;
	b=UyL1nb726lUDuSKjweo4ApOGhHFOE2f8Z5GeI7PQK3TMZ/WOokk9OxHK19Xpq16uxjlx
	 2JtsLRsNNdoiFQ3CkfR821iS0AY2GVkX7CkvzTQnNK6MrccSEB6dQh95TVnpEy6tcCYR7
	 oEbqiBFeNQUss4K2+DT/+CbnH9QtbUo5GDt0VSIvA/vLRS6XFEmW06RPblR2abB8ZNs4A
	 ti2N6wgO0jhcyXCnZK/9CrBwqelHDDGKMESZTjiCzl3ehWsGGgswlY6L5VmgtyYHlk7ST
	 AVXeSYKABeoh4CX6GWyYJbM3vnteM6zH365OsgRiuRRBCRozlNf33a9z80NWyaDZ4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0quh83l+FzVo9gii08ewKFIxHn963ngnqyOk4w9uCKg=;
	b=YICwNaHJTvM1q5px1/H43GS2qsZ+wnhdcScQ/ogQH1hGOPR39H++I2iGLpRbkkujEAuL
	 0oWUsHoZ8Qe35i4UKgyEs7RV7MRKKyXAzSRcNwjXCL/IkCHyyUDnVQmvnozgGVb/ZHWdr
	 VOX3PmqBb18W4fKQvE4ZoR/6db1TDF+wMlI+8E/kwWlZfpc+lXr3e+Z2oUMx7LKt8sYBW
	 4y6UbeZDsTLJr/cPVfjAKPofUHqDPKc3yOoSYX54urTx9y/5UxSCf+9xXmfIiV0LWLbPg
	 NmvmVcGMBdDeSBThuTcnKwKuyc+07OhgpE1ScrBqn+GK+zyKx7DGbDV5qkjVHkXdEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJDoK4Y4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC27606A31D;
	Tue,  8 Dec 2026 15:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJDoK4Y4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3FB51F0092B;
	Tue,  8 Dec 2026 15:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744918;
	bh=0quh83l+FzVo9gii08ewKFIxHn963ngnqyOk4w9uCKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EJDoK4Y4pBBcJB2ZGe0Ff9lLWrpS9bKzWRudRl9VA9SI3GOvKW2liJTYKRK6kixF2
	 sZXZkoNnBOnqbqlAvP3dFP77/0A1okGkf6dI1uOCujU7Rl32A+zuWiFCki7/ZUfq3h
	 BXZbpfWuLtbAvYQg3VAn9OKVM+fB/8T2AbsGixYMBnps86iUQc1XbzCE0JjoWCm9Sl
	 d57QdC4L0hKX+dBOdxhWYc7fnK7DdvGS7cJhITq4l20sFdzD+aFi5+OzoWTccHbq6S
	 F9nnb+kuOz/Dc2ADYAE8q79b5EeE1USVatyqcTpm+MQLsS42OWPzb+WhdaRnY5c6gg
	 Hng8/v0nYfgrg==
Message-ID: <sashiko-outbox-256938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/11] pinctrl: imx: Avoid inserting uninitialised
 pin groups on parse error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org, imx@lists.linux.dev
Cc: Frank.Li@kernel.org
In-Reply-To: <20261208153145.1241156-5-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
 <20261208153145.1241156-5-lee@kernel.org>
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
Date: Tue, 08 Dec 2026 15:48:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: imx: missing devm_kfree() in
  imx_pinctrl_parse_functions()
--

commit 218a664bf317ebe8ad43546fa56baff6e96064c7
Author: Lee Jones <lee@kernel.org>

pinctrl: imx: Avoid inserting uninitialised pin groups on parse error

This commit parses each pin group before inserting it into
pctl->pin_group_tree and only registers a pin function with the groups that
parsed cleanly, freeing failed per-group allocations on malformed DT entries
while propagating -ENOMEM to abort probe.

> diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/fr=
eescale/pinctrl-imx.c
> index 0a825f58448f9..1f127b1b91d36 100644
> --- a/drivers/pinctrl/freescale/pinctrl-imx.c
> +++ b/drivers/pinctrl/freescale/pinctrl-imx.c
> @@ -664,14 +664,6 @@ static int imx_pinctrl_parse_functions(struct device=
_node *np,
>  	group_names =3D devm_kzalloc_objs(ipctl->dev, *group_names, func->ngrou=
ps);
>  	if (!group_names)
>  		return -ENOMEM;

[ ... ]

> +	if (!i)
> +		return -EINVAL;

[Severity: Low]
Does this early return leak group_names and func?  When all child groups in
a function node fail parsing with a non-ENOMEM error, imx_pinctrl_probe_dt()
ignores -EINVAL and lets probe succeed, leaving both devm allocations pinned
on ipctl->dev for the lifetime of the pinctrl device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208153145.1241=
156-1-lee@kernel.org?part=3D4
