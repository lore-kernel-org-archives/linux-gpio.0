Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453828;
	b=qgQaj7pk0x2j3E2jO4dlBinaYXVYzsZ660IDDjHTe9ZsdYRg7nv/jcKUuyQW0YJEtGs4
	 ahprBT/2Xm2ATcneEbT1mnPrtWV7CmOQMaixlxA8jpfDD5NXyw49eX7u/po4sHVHfKj0J
	 GFMLCtNY77cp/80tjK1CfIqaAkvjqHv33jSgoFXXzHf6UEJXqqZ1E9xmZR5IltSRvWJ8Z
	 ETYaimPkmw9JdkAfm1kkKsKfAF+ckXdM++nQ8xranA/EPSwgpwbtvpm7mP9KhvFtwyaWu
	 l8TWBI9jN8RumpRwalvHFNI1VFzSabn5Wi1yGLcwe16UhgFd6EehPfbK1cAglef7oKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Icexxm6jp51H3tHUaKcNaWn9ovY0bFdaljlFTcB0fY=;
	b=YES2eML8tDumzAKakRQdlxno43oslHBqEfLYDn4/R6jK96Fi6R7lBXbqgeYcipUlJqIC
	 1OGbn4xYyN3cWe5wUPn9JpB1Xgo680hxQesnpNUfvAwSUBm1q2pmFbWQYNXEC6/9afUGZ
	 KUdA0ZSkGvkP+NcTsmKek7HX+uGOMGR+m6uDNwnUG2MVG/jy4zfJIZFqe52cedKmn2q40
	 HYnOXimKbyt64S06c1sMQ3pIQ49Vyd6/XdjISd09HCakt5I6pwsACDxuv74lNSSAj3MMn
	 lRELC0nWZyRQgVc6x737kMolyt44HNWCAZb5IqL1+saMBPdrqn6VaxpNJsW6+bmy2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+q0S4ML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18254606A31F;
	Mon, 28 Dec 2026 10:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+q0S4ML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEFC51F000D9;
	Mon, 28 Dec 2026 10:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453827;
	bh=8Icexxm6jp51H3tHUaKcNaWn9ovY0bFdaljlFTcB0fY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i+q0S4MLtpE261gI4ezAFd/MCF95IUD3p6PowNie8uFSoztfjmYrIOZS1GfG6BQ95
	 +sy7S7TEmnoifLcMvaqRMDHThoqNOZP1ajipVS2K64fHr+2HA1m2XMZKHhRjZdG3ya
	 7b/+2M55sNObet2s3Cf0BjOyNsRvLlrAHOHc8dRFWKOSTGnBWRvSw+ZzDNW6N6iPMZ
	 YjWD92ok34IlrwjRF+TgvyAOxDdYKLDwQbD3kBRDe7jD8uuSMMmY7/yhT/XHOPL7Z/
	 3A7nb4XZaRD6GMBCbE+6HciogMp4sVcVurpfWSTZsArc/1u+U271fin4YR+C+BCag5
	 JYAhZ0h9clM/Q==
Message-ID: <sashiko-outbox-290226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] pinctrl: qcom: spmi-mpp: Make direction changes
 exclusive
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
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
Date: Mon, 28 Dec 2026 10:30:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] pinctrl: spmi-mpp: pmic_mpp_config_set() output-disable drives
  OUTPUT
- [Low] pinctrl: spmi-mpp: missing PIN_CONFIG_OUTPUT_ENABLE in
  pmic_mpp_config_get()
--

commit d67827d4c2615e021c9988ab0aa77801ebcd34ce
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

pinctrl: qcom: spmi-mpp: Make direction changes exclusive

This commit updates pmic_mpp_direction_input() and
pmic_mpp_direction_output() to disable the opposite direction when
switching GPIO direction, and adds PIN_CONFIG_OUTPUT_ENABLE handling to
pmic_mpp_config_set().

> diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qc=
om/pinctrl-spmi-mpp.c
> index b429957c2ce99..e91fe10db9b31 100644
> --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> @@ -450,6 +450,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pc=
tldev, unsigned int pin,
>  		case PIN_CONFIG_INPUT_ENABLE:
>  			pad->input_enabled =3D arg ? true : false;
>  			break;
> +		case PIN_CONFIG_OUTPUT_ENABLE:
> +			pad->output_enabled =3D arg ? true : false;
> +			break;
>  		case PIN_CONFIG_LEVEL:
>  			pad->output_enabled =3D true;
>  			pad->out_value =3D arg;

[Severity: Low]
What happens if a pinconf caller passes PIN_CONFIG_OUTPUT_ENABLE with
arg 0 (such as output-disable) when pad->input_enabled is false?

Because pmic_mpp_config_set() is the public pin_config_group_set
callback, this now succeeds instead of returning -EINVAL and sets
pad->output_enabled =3D false with pad->is_enabled =3D true.  In
pmic_mpp_write_mode_ctl(), when both input_enabled and output_enabled
are false, the else branch still programs PMIC_MPP_MODE_DIGITAL_OUTPUT
(or PMIC_MPP_MODE_ANALOG_OUTPUT), so hardware actively drives the pin
while pmic_mpp_config_dbg_show() reports it as an input.

Handling (!pad->input_enabled && !pad->output_enabled) in
pmic_mpp_write_mode_ctl() or keeping the direction change in an internal
helper would avoid exposing that mismatched state.

[Severity: Low]
Should pmic_mpp_config_get() also handle PIN_CONFIG_OUTPUT_ENABLE to
match pmic_mpp_config_set()?

Because pmic_mpp_pinconf_ops.is_generic is true, debugfs pinconf-groups
queries PIN_CONFIG_OUTPUT_ENABLE through pin_config_group_get(), which
falls through to -EINVAL and omits the output enabled state.  Matching
the PIN_CONFIG_INPUT_ENABLE case in pmic_mpp_config_get() would keep
get/set symmetric.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-spmi-mpp-f=
ixes-v1-0-6892b3a73c69@linaro.org?part=3D2
