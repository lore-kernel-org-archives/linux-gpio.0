Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645696;
	b=1oFfyYUWsy7++g2TwwnGhpEYhl4eGAdKH7ByzDLlIInajBK3FFcWabJpWgJkDPAfUd3g
	 SZ/iHUqBbri4J+esyH/Mww61EC1xVDTQzxNlxb0/IAvbpSuSSzPFfeaBYBWidqBDAzvha
	 fAFA4nLoW4SJFAHMtCM2l3vzgOMEebAARtni++F89Znl8pLtHQ4sq0E5IL2Ph4VbMFGP3
	 cA+l6bgrVUCBiY6RbhoURnaK9WzA6E9ucnp2mbBaI+jnqg55ynZt9BP3wVpNtvQIX3kQy
	 Mbuj9J/B2YAkMLZXIANTPFcXn+yAWtPYkQ47FeegH/Kb7MamPGg6Z7S0/PPhf1A9HBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rCen7zGWQgNjY44KHVkt7T4csiuJIk8fgrodUG/AMUw=;
	b=wL82rj+1q3EE7ep075P5n/kpnAAXHsSB9ppeblr1BKx7XPMoHGcs+A1tKRHqmYBcjEIH
	 On2etucArg4gRCgVtN3NGf/+wpd3VLj96lUOXOFGgJ+fvh9vNfvhtBr2OJDmuE6EgTT5r
	 hFWIcCPqakyxkcp8qoi6haGjnrgwQ9xLLVE9Th6KqxHYo4m9gkktRinni/zzA7Z7LU/yD
	 uRtZlapGffesMTtSaEX0EsI2ESb0M8g+qCJ8RnSP1fWKhezs1O/s9rLQhKkorxbeBWGm6
	 GPrCwjTzFRABFdLPnqn8m4s0pWM2wpvK62mr4xaD7MYoIdahRk9R/3rZmgwnLgatdgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUGkHwB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0D7606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 15:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUGkHwB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133F61F000DA;
	Wed, 30 Dec 2026 15:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645696;
	bh=rCen7zGWQgNjY44KHVkt7T4csiuJIk8fgrodUG/AMUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUGkHwB5KAwhapVsRZcZWbOqgx1WHvwccHttxk7G882dSloDaxy9oSSSFSGYuhFTa
	 e9j8+GPrlIcYOh/jSb1ed7w2hqhTDedTvqXjgUs0y2WXPYXKF9D+L4SIBBRjb/HL3s
	 KyJH6DRzInuhLU1RVhm7OApvL/MkPLjHarzH7FjWdnJdrKB2hD666TZ50+wXr0ulsf
	 QJQ2wGhv9FBc10YLv2crhgsi9pbUZhTQntdQmNxxDrySdWd/cjclSAzONHNVgrKi8v
	 mTEbjadBZOWrbn9Iz1NQIJFjgk4AZ1f8q/SUXwWpK0L6EsyqEn6GDT1iZhWqqMCk6A
	 LDO0LNlVi6vFw==
Message-ID: <sashiko-outbox-293013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] regulator: adp5055: Read adi,tset-us before the
 outputs are registered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230153818.1779-3-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
 <20261230153818.1779-3-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 15:48:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regulator: adp5055: probe mutates shared global
  adp5055_regulators[]
--

commit d860fcdbd2f6304b16ec68cb4221a8c121a7d70e
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: adp5055: Read adi,tset-us before the outputs are registered

This commit moves the adi,tset-us property parsing from adp5055_parse_fw()
into adp5055_probe() before the regulator registration loop so that the
20.8 ms enable delay table can be selected.

> diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/ad=
p5055-regulator.c
> index 2f30362550abf..d73f534d90254 100644
> --- a/drivers/regulator/adp5055-regulator.c
> +++ b/drivers/regulator/adp5055-regulator.c

[ ... ]

> @@ -366,6 +356,17 @@ static int adp5055_probe(struct i2c_client *client)
>  	adp5055->tset =3D 2600;
>  	adp5055->en_mode_software =3D false;
> =20
> +	/* The enable delay table of the outputs depends on it. */
> +	ret =3D device_property_read_u32(dev, "adi,tset-us", &adp5055->tset);
> +	if (!ret) {
> +		ret =3D adp5055_get_prop_index(adp5055_tset_vals,
> +					     ARRAY_SIZE(adp5055_tset_vals),
> +					     adp5055->tset);
> +		if (ret < 0)
> +			return dev_err_probe(dev, ret,
> +					     "Failed to initialize tset.");
> +	}
> +
>  	adp5055->regmap =3D devm_regmap_init_i2c(client, &adp5055_regmap_config=
);
>  	if (IS_ERR(adp5055->regmap))
>  		return dev_err_probe(dev, PTR_ERR(adp5055->regmap), "Failed to allocat=
e reg map");

[Severity: Medium]
Does activating the 20800 us branch in adp5055_probe() introduce a data race
and cross-instance corruption on the shared global adp5055_regulators[]
array?

drivers/regulator/adp5055-regulator.c:adp5055_probe() {
	...
		if (adp5055->tset =3D=3D 2600)
			adp5055_regulators[i].ramp_delay_table =3D adp5055_enable_delay_vals_2_6;
		else
			adp5055_regulators[i].ramp_delay_table =3D adp5055_enable_delay_vals_20_=
8;

		desc =3D &adp5055_regulators[i];
	...
}

Before this change, adp5055->tset was always 2600 here, so every probe wrote
the same pointer.  Because regulator_register() stores rdev->desc without
copying, probing a second ADP5055 with a different adi,tset-us overwrites
ramp_delay_table for an already-registered device.

On a system with two ADP5055 devices (for example at I2C addresses 0x70 and
0x71) using different adi,tset-us values, concurrent probes or deferred
supply resolution in regulator_resolve_supply() -> set_machine_constraints()
can program the wrong enable-delay selector into ADP5055_DLY0..2.

Selecting between two static const struct regulator_desc arrays would keep
each instance independent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153818.1779=
-1-raum.jeong@ucgroup.io?part=3D2
