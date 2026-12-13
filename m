Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188910;
	b=EFVop2+IMBSxGB4YgEjJlJpJNpyPQqw8kFGAaZYsV0Tu6UBJitIFC5IXDFvg2Hk6TM5f
	 KT7RvUQ9nsOTbN/q9GMqakzCrqpnsyc0hXXDeGMmOIzKnP28I5wuAP9NS1K4pagDL0nCk
	 E7QJz6ehxHiMor6EUUFeFQdLJzxS0e+bSTw0NExu/EX1lJrs/+PWjfecefydoANeOonkb
	 hGcOHCPwSs4XNKM0AIY624awdvYaKrU2D0zMsCqTMvQLSbggmpm4PovnVfHYC7Q9UnAud
	 Yqb7P7TzD7BwvycZ3j4i+CG9GRsS5Ch3JIeGEWe7Spu8ZBUprIW9udD29QOwpV0gy3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XmwASXOgnOOq6bJnxR8efoqlc1Xsanxz28S41nYO95s=;
	b=QuO6AEZqEuJpzHLjJUshas+oHLNWsiHy2p9WsvfnK2HPtXFrTH/HjOcJtn4H6hWoifGu
	 vvONQBrbiGu//GKyKS9HZEgHwQc4o00DRbe4H5DgrAb02/GiAb3ZlSm+wqBY5sp9eXkHq
	 y28DH3Uo1E5UI+b8hkUmcT25e6acBTmb9553b7U5quUwKxpYBVtM2/uPFLiXnlPk5oyFC
	 rb7jKqL1neOeKuUVSefGx/mv3PwFnWs+tHf8TgwIyUKzmvVxBBSIyIIRxvzVSrtb/Dlsg
	 Y2Rml0nWLvYStOWZ+ASQvsOSfYQyiiABnikANnZqw+CMhTipCoTaWO02KQx2ubS2NAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsV6PaIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C0E606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 19:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsV6PaIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679D71F00936;
	Sun, 13 Dec 2026 19:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188910;
	bh=XmwASXOgnOOq6bJnxR8efoqlc1Xsanxz28S41nYO95s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HsV6PaIGN7wNf2to5ob91ygM9bbawGHx3iCD1Rv7GuDKu/R56frvuEulagsXthP8V
	 I0FX+D5HYgJQO2p/hMuX1PPqcHCBH07Ak8pcIglXU2BJaiCY9z8ymHTMS7krUmq+lc
	 ajTS5VeZCS7q/KNeHnsDWDc6zakYAiHXMpzqKvz4VqaZS2NUXZTW6+jdWDNlTDgJK5
	 PILOZSTwMTn8EPiitEWeaz9YY5rEyCtIUImQP7Nk/oz+qWiD+Ju3w4wcfJJbxfisK2
	 O6LjqnnSauW1qFkug/ntYmmqmhNGCUYbB0N7IdGsW562UDB5ZIrlh4WLPt5bTzXx6J
	 GpQ8Lm9pYwbmA==
Message-ID: <sashiko-outbox-267167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] gpiolib: add gpio_device_find_by_reference()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pufan Jin" <cyan2254650260@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261213185656.204894-2-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
 <20261213185656.204894-2-cyan2254650260@gmail.com>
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
Date: Sun, 13 Dec 2026 19:08:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpiolib: swnode: premature secondary fwnode fallback in
  reference lookup
- [Low] gpiolib: of: unconditional of_gpio_flags_quirks() call when
  lflags is NULL
--

commit 78be5f3643e3c862e4cc4b18244c42a444c2eb35
Author: Pufan Jin <cyan2254650260@gmail.com>

gpiolib: add gpio_device_find_by_reference()

This commit adds gpio_device_find_by_reference() to parse a firmware GPIO
reference property on OF and software nodes, resolve the target
gpio_device, and translate the firmware arguments into a hardware offset
and Linux lookup flags.

> diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
> index 8bc4562608e11..d4c32574fa9e4 100644
> --- a/drivers/gpio/gpiolib-of.c
> +++ b/drivers/gpio/gpiolib-of.c

[ ... ]

> @@ -772,6 +791,58 @@ int of_gpiochip_get_lflags(struct gpio_chip *chip,
>  	return 0;
>  }
> =20
> +struct gpio_device *
> +of_gpio_device_find_by_reference(const struct device_node *np,
> +				 const char *propname,
> +				 struct fwnode_reference_args *args,
> +				 unsigned int *offset, unsigned long *lflags)
> +{

[ ... ]

> +	of_gpio_flags_quirks(np, propname, &of_flags, 0);
> +
> +	if (offset)
> +		*offset =3D ret;
> +	if (lflags)
> +		*lflags =3D of_convert_gpio_flags(of_flags);

[Severity: Low]
Should of_gpio_flags_quirks() be moved inside the if (lflags) block?

of_gpio_flags_quirks() can log pr_info()/pr_warn() messages and walk child
DT nodes for cs-gpios even when lflags is NULL and of_flags is discarded.
of_get_named_gpiod_flags() guards this call with if (flags).

[ ... ]

> diff --git a/drivers/gpio/gpiolib-swnode.c b/drivers/gpio/gpiolib-swnode.c
> index 304994c5c7d02..eca25b954ff64 100644
> --- a/drivers/gpio/gpiolib-swnode.c
> +++ b/drivers/gpio/gpiolib-swnode.c
> @@ -135,6 +135,47 @@ int swnode_gpio_count(const struct fwnode_handle *fw=
node, const char *con_id)
>  	return -ENOENT;
>  }
> =20
> +struct gpio_device *
> +swnode_gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
> +				     const char *propname,
> +				     struct fwnode_reference_args *args,
> +				     unsigned int *offset,
> +				     unsigned long *lflags)
> +{
> +	struct fwnode_reference_args ref_args =3D { };
> +	int ret;
> +
> +	if (!is_software_node(fwnode))
> +		return ERR_PTR(-EINVAL);
> +
> +	ret =3D swnode_gpio_get_reference(fwnode, propname, 0, &ref_args);
> +	if (ret =3D=3D -ENOTCONN)
> +		return ERR_PTR(-EPROBE_DEFER);
> +	if (ret)
> +		return ERR_PTR(ret);

[Severity: Medium]
Can swnode_gpio_get_reference() prematurely fall back to fwnode->secondary
and bypass gpio_device_find_by_reference()'s fwnode-type dispatch?

swnode_gpio_get_reference() delegates to
fwnode_property_get_reference_args(), which retries fwnode->secondary on
any non-zero error:

drivers/base/property.c:fwnode_property_get_reference_args() {
    ...
	ret =3D fwnode_call_int_op(fwnode, get_reference_args, prop, nargs_prop,
				 nargs, index, args);
	if (ret =3D=3D 0)
		return ret;

	if (IS_ERR_OR_NULL(fwnode->secondary))
		return ret;

	return fwnode_call_int_op(fwnode->secondary, get_reference_args, prop, nar=
gs_prop,
				  nargs, index, args);
}

When a primary software node lacks propname and fwnode->secondary is an OF
node, this calls of_fwnode_get_reference_args() with 2 fixed cells instead
of returning -ENOENT to gpio_device_find_by_reference().

That skips of_xlate(), of_gpio_flags_quirks(), and of_convert_gpio_flags(),
so non-2-cell controllers fail and 2-cell controllers return raw DT
of_gpio_flags in *lflags (misinterpreting open-source as open-drain and
open-drain as both).

If the primary software node references an unregistered provider, a
secondary node lacking propname also overwrites -ENOTCONN with -ENOENT,
breaking -EPROBE_DEFER.

When neither node defines propname, gpio_device_find_by_reference() also
re-queries fwnode->secondary a second time.

Calling fwnode_call_int_op(fwnode, get_reference_args, ...) directly for
the software node would leave secondary fallback to
gpio_device_find_by_reference().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213185656.2048=
94-1-cyan2254650260@gmail.com?part=3D1
