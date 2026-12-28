Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453751;
	b=vpaG2bEFhvOOHmpzNdTfvKOThtGbb4ROUuaz67vWiA5rdsGY5IUYKmxSh905OpTlX15O
	 tLjBDJkR/+IobBBdRf91T8/mcy8LRqTPtU2ZzvBWQ4ohiqLrRNuk0UZUsk3kB58fg2TCS
	 prOrMWARjZ748IaG0ILJWq5JqmZW73H+dEccraN+oCTkbsy2kc3WQ3iaVlhGRFMCw+gTM
	 SVqtVL3AUxug0BLcIDbU6uYIU15YSaVPqh/vMbevBKmK0npAgPODk2nLA9hwvOaqkwmRz
	 5p3AHZD7AFox0UtS1nQD30Xu+4JOhqp8PSEmQok4qD9onn4vthuAHI4C9IkUnLRYlpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3EDZd707Hwg9bUYpY8cWxoCHJRGcdz0V6h0a+ZNP68Y=;
	b=lAZ5l6b40JRVGWYtCopjV/mHJZYM61LtfnESkMtZpx4a9XmTMCb68GpwiiBmy+103c+k
	 kUv6UI8/hzqZeq2ibP+cOcQwvqxwF4LyNPYRMXgQoSl332/Qd1hcMpLsI7BlscGk3OVDZ
	 MenrdXCWhzqeEkAEa+llMUZthMUWE+PgdyKjL+Yu1BCvN6RC2hxuLPC3tBtq6ZEni3heW
	 xnX23U0wRtabKILoGhwCNwSO0/sFOtKVp9ATaVsuniPnVCesMVstZWUDIbtL0qgrGEv14
	 eJIs1BeqGXhHpu+t6+vefMsRyXfxg7zLNHwnNDND4SGDnSu2xVGgAs0VaE6isIIxfIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UyDu/q1o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDB3606A31F;
	Mon, 28 Dec 2026 10:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyDu/q1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E4C1F000D9;
	Mon, 28 Dec 2026 10:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453751;
	bh=3EDZd707Hwg9bUYpY8cWxoCHJRGcdz0V6h0a+ZNP68Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UyDu/q1oWqAKaFeAwsxP7htqf87AGIDvu/vUTH1MU3H/QxusXQanv1EiiijoPmrJU
	 uneptWm8L4wiEWpFjJP9YNvFdzNoGiO69i+PXZQu4ybmggD5u7Jct85coeeLmM+GBV
	 pTnt4p99pu2bQlIfctDm4/nVMdvnrTCrQgxtWWy4CGrAjCR9qABeVn/Cf9vuALNznM
	 R5R3Ix0IWUPV2l9VIBMCIFQgZhblX5pIrLoRbNv0SqxyW33Iit/prxKz08OXs0iS7h
	 KMCdENaiGv4dBdFixNLiKg/LFVF3sHFUkxkGJWNM3/m+BCvv2RV47Zjp13QutF7yL7
	 kpSIjNxNwJy9w==
Message-ID: <sashiko-outbox-290224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] pinctrl: qcom: spmi-mpp: Don't cache new config
 until it is applied
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-spmi-mpp-fixes-v1-4-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-4-6892b3a73c69@linaro.org>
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
Date: Mon, 28 Dec 2026 10:29:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: qcom: spmi-mpp: unlocked whole-pad RMW races in
  pmic_mpp_config_set()
- [Low] pinctrl: qcom: spmi-mpp: mid-sequence write failure desyncs pad
  cache
--

commit 3427966c725a2db281d9ed06f89cba8e03f09821
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

pinctrl: qcom: spmi-mpp: Don't cache new config until it is applied

This commit changes pmic_mpp_config_set() to modify a local copy of
struct pmic_mpp_pad and write it back to the cached pad only after all
register writes succeed.

> diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qc=
om/pinctrl-spmi-mpp.c
> index 98bc53f472c4d..bf13689ce77f5 100644
> --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> @@ -406,12 +406,14 @@ static int pmic_mpp_config_set(struct pinctrl_dev *=
pctldev, unsigned int pin,
>  			       unsigned long *configs, unsigned nconfs)
>  {
>  	struct pmic_mpp_state *state =3D pinctrl_dev_get_drvdata(pctldev);
> -	struct pmic_mpp_pad *pad;
> +	struct pmic_mpp_pad *old, *pad, cpy;
>  	unsigned param, arg;
>  	unsigned int val;
>  	int i, ret;
> =20
> -	pad =3D pctldev->desc->pins[pin].drv_data;
> +	old =3D pctldev->desc->pins[pin].drv_data;
> +	cpy =3D *old;
> +	pad =3D &cpy;
> =20
>  	/* Make it possible to enable the pin, by not setting high impedance */
>  	pad->is_enabled =3D true;
> @@ -514,7 +516,12 @@ static int pmic_mpp_config_set(struct pinctrl_dev *p=
ctldev, unsigned int pin,
> =20
>  	val =3D pad->is_enabled << PMIC_MPP_REG_MASTER_EN_SHIFT;
> =20
> -	return pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> +	ret =3D pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> +	if (ret < 0)
> +		return ret;

[Severity: Low]
Can a mid-sequence register write failure leave *old out of sync with
hardware?

By the time pmic_mpp_config_set() writes PMIC_MPP_REG_EN_CTL, up to six
earlier register writes (including PMIC_MPP_REG_MODE_CTL) have already
taken effect.  Returning early leaves *old stale, so pmic_mpp_get() and
pmic_mpp_set_mux() act on outdated fields until another call succeeds.

Updating the corresponding fields in *old right after each register write
succeeds, once parameter validation on cpy finishes, would keep the cache
consistent on partial write failures too.

> +
> +	*old =3D cpy;
> +	return 0;
>  }

[Severity: Medium]
Can this unlocked copy-and-writeback clobber concurrent updates to other
fields of *old?

struct pmic_mpp_pad has no lock, and pinctrl_commit_state() invokes
pmic_mpp_config_set() and pmic_mpp_set_mux() without holding
pctldev->mutex:

CPU0                                CPU1
pmic_mpp_config_set()
  cpy =3D *old (PMIC_MPP_DIGITAL)
  pmic_mpp_write(...)
                                    pmic_mpp_set_mux()
                                      old->function =3D PMIC_MPP_ANALOG
                                      pmic_mpp_write_mode_ctl(...)
  *old =3D cpy  <-- clobbers old->function

Previously pmic_mpp_config_set() never wrote old->function, so this
whole-struct overwrite is a regression.  An IRQ-context pmic_mpp_set()
(allowed since chip.can_sleep is false) can also lose out_value updates,
and *old =3D cpy creates a multi-word data race with pmic_mpp_get().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-spmi-mpp-f=
ixes-v1-0-6892b3a73c69@linaro.org?part=3D4
