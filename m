Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960318;
	b=apTqfncztjFsdPuAm1fkPdpbSJ4vccG6wHoS59lPjbz2992vN6L/qVuP0BDPyyBPThr9
	 DxI62A0FkoHT3dK7DXymDeNeyyIZUaFiBWowMeViPnA2bP62jdMExcAw1zdED72qy2THc
	 IF7T4LgmXfktlTXvUaPa1bnTsIVJcrJf4kKzQumTXaXkCxag8B3d3X4qfkm5pwq9hUt21
	 IT/kFHZ4dMLTp9geqfVOmyOLltc/FDeHWKXO1E+8WYgUr1afsSADfGYPdxg/OXSsEz25f
	 2I8TsBhTfZQKQ/ZUc32ZV3EREBnc2HTiMk1SpdMujouSBzruUr9WKdXjQmpDxslmEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pDQ6j1wjlPegd6O3Uu567Ylc0NEVSEnn5E1PWpJKjGg=;
	b=eM9dHiYBL+rImPAQKquZdpA34anrLwmGr8kMRukfbGk9e3VGSN6/ZNu7Xb3QmvZMdT1j
	 NsHOPla6RgUbMxFCBVWyiEYLPnAdVAVpTTDaWtWrED9tMCARB/iiJ254Km1s39ah50A5t
	 F08Vd+/q3w7c5dZuMIe0hAR3qQZRDCZ3Xy3a4rzqyJM4FpMBYaNxai83uW5ckfltpX+5k
	 awTJI+nGyrfwIR5l8WR69/Q5W7H0rHV5mfpueDPa5XztqB16pvsbrXXg05zHjuumR2ZFC
	 4CTqy8YPV7ZaCh0CzZMwusxoFZMtqVnYy8HcGJZ+V+3e5ITKZntdz+63TwPCT6RfRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy3qW1vh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE87606A31A;
	Tue, 22 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy3qW1vh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B801F000DA;
	Tue, 22 Dec 2026 17:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960318;
	bh=pDQ6j1wjlPegd6O3Uu567Ylc0NEVSEnn5E1PWpJKjGg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Zy3qW1vhWaOZNMluQDIILrpM9YstdfWQnRDGsbgfd0CgKfNiLd75Hzn1CDwwBr6nR
	 xERK576WGKdablwR6rPzkG3lWvUBfKchDzvFeFytseMrUMAerI2SPwZ0CYsGVQDztN
	 KYu646UM0L04z+hHe9QqaySkTowwbiQ8N9S7ohE23hDrU6xOhhsphj/B0Wv3+L2ywp
	 u+lboIie2gIWpj3RgucsVWfioDh1bBC9CVG99n2tbYFwHdtURLRlbx74Ik9k0lflEi
	 dT5rY6ONpKT550/nAIQNOES8kk6AxSpmx5d3XnJ6cZLT60tQOwrH1Bm40R5ocpStVN
	 p2FHuFqfw2mIw==
Message-ID: <sashiko-outbox-284721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/4] soundwire: qcom: Honour the irq trigger type
 from DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Szyprowski" <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
References: <cover.1797612032.git.m.szyprowski@samsung.com>
 <CGME20261222170718eucas1p28ad7cd180ddfdf890ba297be3df76ee7@eucas1p2.samsung.com>
 <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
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
Date: Tue, 22 Dec 2026 17:25:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] soundwire: qcom: level-high DT IRQ mismatches pulse mode in
  qcom_swrm_init()
--

commit 5017ef2a54f834d1bdab5b44b2fccb3225cb9fd9
Author: Marek Szyprowski <m.szyprowski@samsung.com>

soundwire: qcom: Honour the irq trigger type from DT

This patch removes IRQF_TRIGGER_RISING from devm_request_threaded_irq() in
qcom_swrm_probe() so the controller uses the IRQ trigger type from DT.

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index e48baf0883f12..a2ce7ea446536 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c
> @@ -2048,7 +2048,6 @@ static int qcom_swrm_probe(struct platform_device *=
pdev)
> =20
>  	ret =3D devm_request_threaded_irq(dev, ctrl->irq, NULL,
>  					qcom_swrm_irq_handler,
> -					IRQF_TRIGGER_RISING |
>  					IRQF_ONESHOT,
>  					"soundwire", ctrl);
>  	if (ret) {

[Severity: High]
Does removing IRQF_TRIGGER_RISING leave the GIC configured for level-high
interrupts while qcom_swrm_init() still programs the controller for pulse
interrupts?

drivers/soundwire/qcom.c:qcom_swrm_init() {
	...
	/* Set IRQ to PULSE */
	ctrl->reg_write(ctrl, SWRM_COMP_CFG_ADDR,
			SWRM_COMP_CFG_IRQ_LEVEL_OR_PULSE_MSK |
			SWRM_COMP_CFG_ENABLE_MSK);
	...
}

Because the IRQ is requested with IRQF_ONESHOT, the GIC SPI remains masked
while qcom_swrm_irq_handler() runs.  Unlike an edge-triggered SPI, a
level-high SPI does not latch pulses while masked, so any pulse emitted
between the final SWRM_REG_INTERRUPT_STATUS read and unmask is lost.

Dropped controller interrupts can cause broadcast command timeouts, missed
enumeration completions, or lost slave attach and alert notifications.
Should qcom_swrm_init() select level mode when irq_get_trigger_type()
reports a level trigger, and keep pulse mode only for edge or unspecified
triggers?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797612032.gi=
t.m.szyprowski@samsung.com?part=3D1
