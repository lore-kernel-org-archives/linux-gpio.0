Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839291;
	b=VMVI2fJnqWMoa6voM01/0hDPJjNRCVEmbnsVlfXFpVkKt0Dv08gwDFxznaJvBfaHYu80
	 +I0JaJtGVbx1R56IpiNLTzv/V09073YIUIemONNIbeWQxbRfl64DZDXGUe8ZWMyFCCXZa
	 f+T+Myvq1dMVH6NxcwJ9SrpwzID2l4jwS/QKVV4N2vqge9Dzpu+XKCzikeKkhzLTKMJ3O
	 TTqb4hm8b4c5ObzgixX4kvGu1IfpF1wtq86UN6AXPIxttFHwqGWZ2LaknyVabhafs17Nh
	 OqqoZE9GAVXBTYwp0ZqdI/43PNrwPaFHN04IV6TKA5NDvWSCy848/4OXd5fVi02U2Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3MMob43LlF/qyvXmHKsbkIJouxR7IS0XEt5ZtpsO2y0=;
	b=hHC2D/Q6qANZfc3HkPJD9VLsx8J+NZSxYQMSDzEOWPBtX1ZW7sFDP/uBE9LTMRDkxMTQ
	 f/5h+YUAmdxyUE70Go2eczIpfKGa1aE/6y2pQ7cEw97X3Jdm3gLWxvdsq1ctec9tODZKy
	 cNA/8V4YPeAui/pi/6Uo4bCvpo5nd/nTqfgcmR/39LbFdCb17nnSmkTco2Bqe6WyU552T
	 seePcpMm7+oNU5R2+zXRHex3063ocZTFzM3gacq9NRdk2T19ngCTKUbg9NVA4ENqz05KX
	 KbGTFVcpV1H4JMbklUU3FVsrmNMOj9VBefaHWHPZbpd/Bxxt46Xhb0L5jb6YlVhfZig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6T4+KUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480C4606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 18:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6T4+KUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEBE71F0092B;
	Wed,  9 Dec 2026 18:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839290;
	bh=3MMob43LlF/qyvXmHKsbkIJouxR7IS0XEt5ZtpsO2y0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B6T4+KUBdl41MCpzx9iu+VN6dKjoMvt4wpBugIyS27gUhMSLTzVoKyi998faf97nN
	 1PxhevSVlSgGulTNwWc7TtC5/Ho1SY72p5Tb0nci+AZGG+Dkg+/VbeUcbZyJdD6A7h
	 SMym1ESG2lV+9M5ts43zkYhnIZeCcqOZJJZNNZ7SLCgV0GnFHXO23sQi/tEPR5NMlK
	 HfcYqx2SzId26esY+hK7DI2hClGqUg1G6R6UjK5mnaR+F1KK1CEjWsZr6gumCSLLFv
	 T2nzU9nWV3WKzGrJ+OPbo1+Ag4mPXbAJeFUAr+onKPpT3g605MuHfqkvox8cK+GNpm
	 VVlnNiLuiZxiw==
Message-ID: <sashiko-outbox-259323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/14] gpio: pcie-idio-24: create the regmap-irq chip
 from the gpio-regmap callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Walle" <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209155314.2686390-11-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-11-mwalle@kernel.org>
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
Date: Wed, 09 Dec 2026 18:01:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: wrong commit rationale for
  gpio_regmap_add_irq_chip_nolock()
--

commit f7c53d1658199d0eb9f0445f119ed777533c91e8
Author: Michael Walle <mwalle@kernel.org>

gpio: pcie-idio-24: create the regmap-irq chip from the gpio-regmap callback

This commit moves regmap-irq domain creation into a gpio-regmap
create_irq_domain callback using gpio_regmap_add_irq_chip_nolock().

> Use the _nolock() variant because the hwirq don't
> match the GPIO offsets.

[Severity: Low]
Is this rationale for using gpio_regmap_add_irq_chip_nolock() accurate?

IDIO_24_REGMAP_IRQ() populates idio_24_regmap_irqs[] at [24 + _id], so
hwirq numbers 24..47 (IIN0..23) and 48..55 (TTL0..7) already match the
GPIO offsets 1:1.

The actual reason gpio_regmap_add_irq_chip() cannot be used directly is
that gpiochip_lock_as_irq() calls gpiod_get_direction() on this
non-sleeping chip, which reaches idio_24_reg_mask_xlate() and fails with
-ENOTSUPP for offsets 24..47 because fixed_direction_mask is not set.

Leaving out locking also leaves the bidirectional TTL0..7 lines unlocked
while used as IRQs.  Either updating the commit message or setting
fixed_direction_mask and fixed_direction_output to use
gpio_regmap_add_irq_chip() would address this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209155314.2686=
390-1-mwalle@kernel.org?part=3D10
