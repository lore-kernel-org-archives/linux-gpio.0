Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237625;
	b=cBfZcXr+qNw1nBNEmVNSgUoKbsj0Nn/N1P/Ycwrs45sXcnbAjHcW1zptWzrGwt/8iigr
	 zIg5G/+2A5x8FQPHf0vtYxhj0AxPjhb9H4hTvZw02enPtXyd479AyQN4JPUx7joQ1GFFr
	 ryqpGUx8ckUbk4MXQkaf21f8XD9pAJkeeXwDLEomDFgwHCh9qbKFNGZJOHPYT1IlmXyeV
	 4iUHsZKlF+tgR2GSnBMRXwwpEgWQyMBrEvt+EvLqCHxeX98SU0FZDPYkp1W9R3kWti9+C
	 9QwCXFtB8BxUzF7xdDtO+ASMxFSVE57hv4IsuRPWvkA7NpHfQjAkT1D227FfP7TGS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ogywZF8nLD2w6wAGaxDvdBgPcq5Dt+5rI6UEnhlO24Q=;
	b=Z21xtFdSCuew4hELTRqdIMAa8tVoI/hFTSjZn0531wC2I6B1/p2A0OrVnQ21fmB/io9g
	 QXo+1ib7Cxn40/+qjwdEKr6pXfyTg2ehTnfWc15hZejhef7U6/Pmstlck1O89+FuJkcHY
	 DukGSZfe2vP6/U+O/N47lnsZX2Hs9XDMxD/b9+zutLQNo5AGEWx2jDkzzXrLtDawmGkLC
	 iGb2GyS5dh4QUUO2uXp2YB66JytvE1cTrNet28HVW+6J9HDQCaAMpZqtqn+pxEr5fFno/
	 ZiOT4W+iK8JNUS3D202ZVCuerYol5L2txELXHWTvZxjT2ybZArOx9meKR/sCy5ccgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoyPSFwM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91279606A329
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 08:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoyPSFwM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D511F00936;
	Mon, 14 Dec 2026 08:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237625;
	bh=ogywZF8nLD2w6wAGaxDvdBgPcq5Dt+5rI6UEnhlO24Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IoyPSFwMNj8u9Qax1iJJU+5P4zafPoEtlOHlNc73vqKbiZZtW9MD5nIsM0LSsVqqZ
	 oqAOVT0Cbyqs7tHa7rQoTwFZTio1VUNbc7jicdwH6j6TmCo3AwTxFNgxRl+LGwjzEF
	 t/728jXgI5vFTDzJOIUQbg/87m/5I5oahBPPbKS+eQNF3BMENK3BCuOeuRb2siQWsL
	 quwDm711wIaZ72bKa4H4ATP0+GhUqvnHpBg17eJavN7AyV0fQP6KH/TScFaSmdCfJq
	 YY0nqJHt9vacCKO2S5iHokfGrguM1oUYZnZwUkdrnwZ38sNMFQd0XSko1ynbpIAnR9
	 kZukWO7BVxfSw==
Message-ID: <sashiko-outbox-268135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: st: install the irq mux handler after the GPIO
 banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-gpio@vger.kernel.org
In-Reply-To: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Mon, 14 Dec 2026 08:40:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: st: unmasked REG_PIO_PMASK hangs __gpio_irq_handler()
  on probe
--

commit b26d5a48bd8e3da2c72650cada94fd9a3b346b77
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

pinctrl: st: install the irq mux handler after the GPIO banks

This commit moves the irq_set_chained_handler_and_data() call for the
shared GPIO irqmux interrupt to the end of st_pctl_probe_dt(), after all
GPIO banks have been registered.

> diff --git a/drivers/pinctrl/pinctrl-st.c b/drivers/pinctrl/pinctrl-st.c
> index dc23599764e2b..7890356b35874 100644
> --- a/drivers/pinctrl/pinctrl-st.c
> +++ b/drivers/pinctrl/pinctrl-st.c

[ ... ]

> @@ -1667,6 +1664,10 @@ static int st_pctl_probe_dt(struct platform_device=
 *pdev,
>  		}
>  	}
> =20
> +	if (irq > 0)
> +		irq_set_chained_handler_and_data(irq, st_gpio_irqmux_handler,
> +						 info);
> +
>  	return 0;
>  }

[Severity: High]
Can activating the parent irqmux interrupt here still hang the CPU if
firmware left a GPIO interrupt unmasked in REG_PIO_PMASK?

Neither st_gpiolib_register_bank() nor st_pctl_probe_dt() clears
REG_PIO_PMASK after mapping bank->base, and girq->init_hw is not set.
If firmware leaves a bank interrupt pending, activating the
level-triggered parent IRQ runs st_gpio_irqmux_handler() immediately.

In __gpio_irq_handler(), bank->irq_edge_conf is zero so REG_PIO_PCOMP is
never updated, and generic_handle_domain_irq() cannot mask the interrupt
when no child handler is installed (and bank->gpio_chip.irq.domain is
NULL for irqmux banks).

Because nothing clears REG_PIO_PMASK and the return value of
generic_handle_domain_irq() is ignored, active_irqs stays non-zero and
the unbounded for (;;) loop spins forever in hard IRQ context.

Clearing REG_PIO_PMASK via REG_PIO_CLR_PMASK in st_gpiolib_register_bank()
(or via girq->init_hw) before enabling interrupts would avoid this lockup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082919.2497=
310-1-yuanfuxie@stu.pku.edu.cn?part=3D1
