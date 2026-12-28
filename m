Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453686;
	b=sa8yt0rZMbhwEPqXAIre1xaR4fEnj1mpWpuvIkr7ID/DPrVszy6Fj3WYA1s7ErqFN2K6
	 utmEWWosR54O3bUq7xGvR5kbBMR3J/PrYKRTu7pmcDI+xCl8vL13Vt47fR3Hw8jJ2l0UE
	 rMaIiM+re2T0QXFELOKNsY2tCngeqxmEJfoBrNGb401dJQm16UVxDFcdCZSWGNY5c9PHy
	 Jee7gyqdByZHSOdkUb/JNl99MBGUR/F/jOt+Jg6ssMaZdhhnkCq8QekvJgHOm5HBvukv0
	 jc59yN7xFsGvCGw5AxhGTglOFciE/zWHYCXog/zMkBR1PH97Og0IZP0ibb0ZD6Y+TrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rX/n5XneRYZDApKomBHoOYYhoap8OUwZeJFMlcKgAWc=;
	b=qhXIkm1HO+FvF1+aMPoG2hfQc4WvQ5seRtg7qIOi1eHJirlpMLZ9MYZ27qTmP3d+gMth
	 WAIqG6Sm1gSoU4whs++sNhyuxGOdWyNiwXGkq3PPhVdW+uS212vgGJJ1eRtNAZHpFvPa5
	 fcwG1s3vCjTwKuu+O9N0TSfpSNfSL3KVNxcLyQiTHsMgJvq/o8OdQkbWdT4wmZ6XWmJzR
	 atsHyPqj6Zh9QLtNz7+Fi5M5pxjkRsGVvM2Vrj6LOSgTszfmArvT1HPqLLAx6RIvBx81z
	 xlBiPin2g2Y72IVXLSJJkhczQa8R3tkX/jtyeBFoWHplOcxYl7fZPJnsLtZUyIGAcXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFtw6A7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA06B606A31F;
	Mon, 28 Dec 2026 10:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFtw6A7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155961F000DA;
	Mon, 28 Dec 2026 10:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453686;
	bh=rX/n5XneRYZDApKomBHoOYYhoap8OUwZeJFMlcKgAWc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FFtw6A7T0hX4bDt6A6JNN1Y2H74qCYLULKrjXcBuN6EFCezGpN0DLdJ3AGGNHxAko
	 HqtRa9xLW4GagH1FK5iuCg6vggdjen4BaXIYqeL6eGcKLsL8HW4MKFlfn8OgjXOiQ9
	 dVnOXMrsEpw3PkQgkBZYSylBhgaBwZ++9KdxtKdCn7PupOjeqtAeFsnAbTQgivnjw8
	 hxo67xfc25azC+/nS36rKf3QkkHyLojUls9b5KsmdOjA/ljx31Y860D6+eF/5WnugU
	 klhZHcCrPeY0baZnnmDpWHk8RmW9EGjIFXWXug2RWUTWmoBXgm5GgWLhcmoHWH4QfT
	 d9DsQX4i3S11Q==
Message-ID: <sashiko-outbox-290220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] pinctrl: qcom: spmi-mpp: Don't add the GPIO pin
 range twice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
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
Date: Mon, 28 Dec 2026 10:28:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: qcom: missing Fixes trailer in pmic_mpp_probe() bug fix
--

commit 8feb255c4b7792fbce91ebdbddafe480aecf631c
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

> pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice
>
> For device trees with "gpio-ranges" (required by the binding nowadays), t=
he
> gpio core already adds the pin range while registering the GPIO chip. The
> driver adds the same range again, so it shows up twice.
>
> Only call gpiochip_add_pin_range() if the property is missing, to stay
> compatible with older device trees. The SPMI GPIO driver does the same
> since commit 149a96047237 ("pinctrl: qcom: spmi-gpio: fix gpio-hog
> related boot issues").
>
> Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>

[Severity: Low]
This fixes the duplicate pin range registration from the unconditional
gpiochip_add_pin_range() call in pmic_mpp_probe().  Should this include:

Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-spmi-mpp-f=
ixes-v1-0-6892b3a73c69@linaro.org?part=3D9
