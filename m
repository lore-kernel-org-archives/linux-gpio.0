Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265280;
	b=HsWx1Ast8lKPGONmFxZqlY4h19eKEnpRhoZA60SnVZUrJxShmonjU5WoLPR3IPjLvD1f
	 Gpfl/0UbhwsTSQ72Hh4O8YrHIaqobCIvId49Q1YQGRxTdeJn8HpPsrsg7UnnsQqi4QWO8
	 W2pYfRo4U6Uljqlr4bHNs4DCWMbSCJFKDmkIm16huWmlhAXiY9t+q+fVNJnNjmyI7wX/M
	 UduvJXPnkgSYmGFqs+acJoE6N4UCbNglHkEsVj/D6g8JFGywEWv9FndS1Fhm4tjIY/l3a
	 Ur0AYYGf7/jd5p71fGauKf+jq6d+VtF0M6HLVkfoSeHVNQSIxCdphz/2jXyKmGJLWbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=td89j5cySz5AmhIRZ9BRLVSAPBCEuT0dyAJf5Nx/L58=;
	b=wYkodOvqv5zVtNDlvZcgb1wd02wuN+IdDNo/ACa87WTBj0bxxri2lj1PbL41sFsfXh/+
	 3QngnKjTQezK1G7/mUqpH9BBm0rq8HhCe1K/UJG08JMHfi8lmS23tRv8d45SSaLvO6LTG
	 UmLKazVEzVP6uZZZJeXFNIMgUV6PRBxmWb8dIgSFYvaUPXZ5iM5l3guW/rKwbFVIPtNuP
	 EQKR2jGdP5RP8syrL1sgYylW2kymfQM/eICRaFOtbc9H1fClyASJaY3jUr12aWAzjvvx9
	 20o21wrXwjSi3rHcFvHQI2UJ6EnBfwrVKC9DEGNleFSDrEC76PqunXFFNTgTOECyHLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6XPoq6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8AF606A32C
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 16:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6XPoq6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C19E1F00936;
	Mon, 14 Dec 2026 16:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265280;
	bh=td89j5cySz5AmhIRZ9BRLVSAPBCEuT0dyAJf5Nx/L58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W6XPoq6qvowofaHCO9LL/KGlcKGRFAcIZqc9Fx408xA6gABikn692LL4CGJDc5rix
	 kfBSiPqvDlP0S92WhsK6NgIS0XXyOV8gEiVrv8xPxtswKZTaDtLfOd+/eGorOvc07y
	 ZU1vQLztdf3rNAuH2YSApVX45dJxBvr5l3fbYpAAmCGTCAGE05VB0kHiUR6IP+Y979
	 I4QY6QeR4zBe7W3u3xq0JJ7vXC3IjFZVFZOuAO/zQbUxsqoHbI33OnnIfpf4cjQd77
	 5272z1nZN0TGJv4z/XHLw+JMFrT5v4J6JqKaU4YJ50XCggGumq4dmGAZ1Jd3TBJgF3
	 9fm3ONoNY4I2g==
Message-ID: <sashiko-outbox-268989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] Documentation: gpio: pca953x: Describe
 level-triggered interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214-pca953x-level-reenable-v4-5-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-5-8ad94586bc57@flipper.net>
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
Date: Mon, 14 Dec 2026 16:21:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: pca953x: pca953x_irq_suspend() relies on stale
  chip->irq_stat
--

commit 0c7c1f0519adc961fce3e945d1cc453f8dd95a8f
Author: Alexey Charkov <alchark@flipper.net>

Documentation: gpio: pca953x: Describe level-triggered interrupts

This commit adds a section to the PCA953x documentation describing how the
driver emulates level-triggered interrupts and the resulting limitations
for polling, cascaded expanders, and system suspend.

> diff --git a/Documentation/driver-api/gpio/pca953x.rst b/Documentation/dr=
iver-api/gpio/pca953x.rst
> index fa4a57aa82a74..c637970c35f4f 100644
> --- a/Documentation/driver-api/gpio/pca953x.rst
> +++ b/Documentation/driver-api/gpio/pca953x.rst
> @@ -598,6 +598,30 @@ level change at read time, and may not be attributab=
le to a specific edge. This

[ ... ]

> +- A level-triggered wakeup interrupt still active when the system suspen=
ds or
> +  hibernates aborts the suspend or hibernation, as it would on a
> +  level-sensitive interrupt controller.

[Severity: Medium]
Does pca953x_irq_suspend() (from commit "gpio: pca953x: Abort suspend for
an active level-triggered wakeup line") actually work when chip->irq_stat
is stale?

pca953x_suspend() enters regmap cache-only mode in pca953x_save_context()
before pca953x_irq_suspend() checks chip->irq_stat, without reading the
hardware inputs.  chip->irq_stat is updated only at probe in
pca953x_irq_setup() (leaving output pins at 0) and in pca953x_irq_handler().

When a consumer configures a dedicated wakeup IRQ with IRQF_NO_AUTOEN (as
__dev_pm_set_dedicated_wake_irq() does), pca953x_irq_set_type() skips
setting chip->irq_level_recheck and pca953x_irq_bus_sync_unlock() switches
an output pin to input without refreshing chip->irq_stat.

As a result, suspend or hibernation can be spuriously aborted by a stale 0
bit on an inactive IRQ_TYPE_LEVEL_LOW line, or sleep through a wakeup line
that became active while masked on a PCAL chip.  Reading the current input
levels before entering cache-only mode would avoid stale chip->irq_stat.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-pca953x-le=
vel-reenable-v4-0-8ad94586bc57@flipper.net?part=3D5
