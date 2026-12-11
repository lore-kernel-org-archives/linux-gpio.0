Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984845;
	b=HcrFlTlCVx4MhRwFi0VBDLMtdUcL7stWAM+y2BlCLyV2/+XuQ1tLkDUgc5xQNtFb2GkR
	 x5tkkPfWZu5jpKiI6UOn93wR7m7Ygf8AxjL730Jq9UOQJ4mvOLtEAoqsbR10vLvjFD5vL
	 lWMlcK6bGYBZKwq300Cn9gNXNIJ8s4fMvDJv3b/1piyfH/+ML9eYsOIRE/+cjLHBKbdI8
	 ld6ublYK2y0BQRh47Dw7S9PeYzoZ3Vp5IVYIvfr9hdVFp+YgBDgTHyPLPiw4TN99enZt+
	 6VhbTomWQ+w6B1s2/YBXduHi2b3KoRkT+lWQ+F7CPLJbYiQgHrfEwdWiOjF5X5N06Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PNruKvS7XhjjXF0PTNmkgGzqSXEx+Yp5VFdVLMEagIg=;
	b=2YgHcEstHcVOXUp9d67bxcUDIfuaT4TGIgPVbF8VQFI846+kedgBJRrYipU/aBsQf9hy
	 eq0CIDItjV/namCgQt0cA3Mn5rhzAFMpcD+boeguMRt1fGOY+lOpK1wDUXfbp4jAtGb8b
	 9NmD22U6cgf/YAoMvt6HIgRb8gxBfs/8hiylDkWokSoVXIPc7ydCU0+hotKqMIj5LlY3f
	 oaCKdwQjgTFI7Ln98DyQIEMWGXgzVhnZ552D1gRH1v9NhZZqk4gReD/KZYBjttMBg3kU8
	 Q1K9syy+wGp6YBA7K8cdpg1NxWP1UOIBW017+4+Qg94tLaTMLFgW3uOyWLejPCzSvcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXmtMU7Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941E3606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXmtMU7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E09E1F0093B;
	Fri, 11 Dec 2026 10:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984845;
	bh=PNruKvS7XhjjXF0PTNmkgGzqSXEx+Yp5VFdVLMEagIg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lXmtMU7YKqT05wrL5q1RELF3vZD0jq8QLdTXRRVTHKvFRPxL5CuTog8qy7kBxGLby
	 jOhuPhPEc/JXlwwR9q7IsrCQubDNDWctSqWJ8tyqX1zlW+bsjcyZpzGrgrtWYEwAdR
	 M0z54X1Kx4wS0BS7t4DnjsImMrMUVm0eGIdxdJFpd3PMhgTq6C/Zii51x7KuWrg5Uh
	 B0LzgFADITFOUB34+D+HFZJK/LPE8LKdheHahO/sdguSaH71fSDs9Glw8MUbALUquU
	 0ET4nAJdVld/uz/+kefxS4vBxig2C2LbsrilMF2BheY1EZOivMs8OsdpTpbzM0QABL
	 DEeBrtJmPovtA==
Message-ID: <sashiko-outbox-263086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: pcie-idio-24: mark FET outputs and isolated
 inputs as fixed-direction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com>
References: <20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 10:27:24 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] gpio: pcie-idio-24: missing max_register for REGCACHE_FLAT in
  idio_24_probe() [1]
--

commit 863130da4f60606c77e58341c73501695ff3129b
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction

This patch marks lines 0-47 (FET outputs and isolated inputs) as having
a fixed direction in idio_24_probe() when configuring gpio-regmap.

> diff --git a/drivers/gpio/gpio-pcie-idio-24.c b/drivers/gpio/gpio-pcie-id=
io-24.c
> index 8fb34398053dc..b1667a7975a52 100644
> --- a/drivers/gpio/gpio-pcie-idio-24.c
> +++ b/drivers/gpio/gpio-pcie-idio-24.c

[ ... ]

> @@ -298,6 +300,8 @@ static int idio_24_probe(struct pci_dev *pdev, const =
struct pci_device_id *id)
>  	const size_t pci_bar_index =3D 2;
>  	const char *const name =3D pci_name(pdev);
>  	struct gpio_regmap_config gpio_config =3D {};
> +	DECLARE_BITMAP(fixed_direction_output, IDIO_24_NGPIO);
> +	DECLARE_BITMAP(fixed_direction_mask, IDIO_24_NGPIO);
>  	void __iomem *pex8311_regs;
>  	void __iomem *idio_24_regs;
>  	struct regmap *intcsr_map;

[Severity: High]
This problem wasn't introduced by this patch, but does idio_24_probe()
fail before reaching the updated gpio-regmap setup [1] because
idio_24_regmap_config uses REGCACHE_FLAT without setting .max_register?

During devm_regmap_init_mmio(), map->max_register_is_set stays false
since .max_register, .max_register_is_0, and .num_reg_defaults_raw are
all unset.  regcache_flat_init() returns -EINVAL in that case, preventing
the driver from binding to any supported card.

[1] https://sashiko.dev/#/bug/linux-935a4d5e-2a01-40d1-be7e-9575cda13a37

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gpio-pcie-=
idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com?part=3D1
