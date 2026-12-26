Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305263;
	b=ZpVzfVZymTM7vURMSMFbJvgtXFPFTE9FxkqVLR/zHtdH0NECJn5sq8l5FHySf+Q5HMYk
	 cf3f8NvpSGmYQB23Om3RHP3UdkhhWAu+r71zmCM4GbP8lvg5JerWOtOiXSLNBrc9GdC4I
	 +3DWBtjEyfyp3Qem2FQWzEKxaIdz3KIC7kS2jdB4sD1WxQiPNUdXoM80Yt4xKI0K+9yIP
	 Z+p+MVtrnqlCsXL0ISNEKrWXFrkgN/QoK7gWKd55Kgm+ciio078uhOW2MsY8V1GhkZ7ba
	 R9xGSdGPiYak/mHmjZzJUpxy8Wc7EsiYLmAHKMBfisajVMIZstKmiFQQ0tv/hyio9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kD7RdwIY/cpA3MzeKN/3gF+QKd9OMuOcR15WEaBY/vo=;
	b=e2gFyw88g6MpqPRH13HItY6c7jHTt8nUPNLxG0I/tqI4T6OlcCkkfSDdL9BJvpbB2AS3
	 eQM89xW1z6xsLBuhB84VzUAglh3wmPx7HbJnIm8W5QaOAglRBBhUX2gpHtQrC9jUDUNJc
	 g93fllhi07e7EPv8CvlU7aluFUTYmIxn6w5Ro9F8ceksTT10oe5wj2ffscb4WcMulTRZf
	 Gvoz7r874E8ZCj7zNikbcjwaNubNTfaSNxQL7NEKmHYNt0XYtp0S5YShFnxjPNNT24T+X
	 NIH3DFWrD/CENOoPX1mD2Yz2Ni2NFW5z+6KwnlxfmBK5diqU4bTzEI/EXjSYsHbcz3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQjAUYL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A7E606A32C;
	Sat, 26 Dec 2026 17:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQjAUYL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76221F000D9;
	Sat, 26 Dec 2026 17:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798305262;
	bh=kD7RdwIY/cpA3MzeKN/3gF+QKd9OMuOcR15WEaBY/vo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQjAUYL06RV/DGFaa0MVtcNSMNX2iX3Bw533mtAvToLTiWg7KJWvVMnfb98/XuQaw
	 g1M5ZpVaC58q+39I9/v4gIJ17PNTPQFS2gdR1JE1lbXyfVnbEnX8nDNA2qRGVblmKY
	 G/7OlovfwijeA4S3pN12IQPrYby4jZNe4MMmSZaLOCslOpAeJxSBLk6lfl59jJF+EI
	 sfYId5W36U2cxSKAbg5XFWrPp/RaSdA3KMmwk/04iwDu1629PumcFwRiwPi8ZBXDEp
	 ptG4xcBcO+KflCA+PvMI3zQHD+3qbTfA7B+Mg5N3sjjKVhDEG9MHd/zNsCKfPYrf6t
	 QJTqIkAahEv4A==
Message-ID: <sashiko-outbox-289115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] pinctrl: samsung: Add zumapro SoC pinctrl
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226165841.95848-6-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-6-trijalsaha2012@gmail.com>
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
Date: Sat, 26 Dec 2026 17:14:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: samsung: active dev_pm_ops alongside syscore_pm breaks
  sleep/resume
--

commit d8e9fcc25c0c6df24c45406df43414eba97bc33b
Author: Trijal Saha <trijalsaha2012@gmail.com>

pinctrl: samsung: Add zumapro SoC pinctrl configuration

This commit adds pinctrl bank tables and wakeup IRQ chip configuration for
the Google Tensor G4 (zumapro) SoC, along with optional syscore callbacks
to save and restore bank registers around the noirq sleep phase.

> diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/=
samsung/pinctrl-samsung.c
> index 05d7abd75af27..6124fa184530a 100644
> --- a/drivers/pinctrl/samsung/pinctrl-samsung.c
> +++ b/drivers/pinctrl/samsung/pinctrl-samsung.c

[ ... ]

> @@ -1256,6 +1261,12 @@ static int samsung_pinctrl_probe(struct platform_d=
evice *pdev)
> =20
>  	platform_set_drvdata(pdev, drvdata);
> =20
> +	if (of_data->syscore_pm) {
> +		drvdata->syscore.ops =3D &samsung_pinctrl_syscore_ops;
> +		drvdata->syscore.data =3D drvdata;
> +		register_syscore(&drvdata->syscore);
> +	}
> +
>  	return 0;
> =20
>  err_unregister:
> @@ -1276,6 +1287,8 @@ static int __maybe_unused samsung_pinctrl_suspend(s=
truct device *dev)
>  	struct samsung_pin_bank *bank;
>  	int i;
> =20
> +	drvdata->syscore_resumed =3D false;
> +
>  	for (i =3D 0; i < drvdata->nr_banks; i++) {
>  		bank =3D &drvdata->pin_banks[i];
>  		const void __iomem *reg =3D bank->pctl_base + bank->pctl_offset;
> @@ -1331,6 +1344,9 @@ static int __maybe_unused samsung_pinctrl_resume(st=
ruct device *dev)
>  	struct samsung_pin_bank *bank;
>  	int i;
> =20
> +	if (drvdata->syscore_resumed)
> +		return 0;
> +
>  	for (i =3D 0; i < drvdata->nr_banks; i++) {
>  		bank =3D &drvdata->pin_banks[i];
>  		if (drvdata->resume)
> @@ -1374,6 +1390,30 @@ static int __maybe_unused samsung_pinctrl_resume(s=
truct device *dev)
>  	return 0;
>  }
> =20
> +/*
> + * For firmware that resets the banks in system sleep. This runs after t=
he noirq
> + * callbacks of the consumers in suspend, and before them in resume.
> + */
> +static int samsung_pinctrl_syscore_suspend(void *data)
> +{
> +	struct samsung_pinctrl_drv_data *drvdata =3D data;
> +
> +	return samsung_pinctrl_suspend(drvdata->dev);
> +}
> +
> +static void samsung_pinctrl_syscore_resume(void *data)
> +{
> +	struct samsung_pinctrl_drv_data *drvdata =3D data;
> +
> +	samsung_pinctrl_resume(drvdata->dev);
> +	drvdata->syscore_resumed =3D true;
> +}

[Severity: High]
Should the dev_pm_ops suspend_late and resume_early callbacks be skipped
when syscore_pm is enabled?

Because samsung_pinctrl_pm_ops still wires samsung_pinctrl_suspend() and
samsung_pinctrl_resume(), zumapro runs samsung_pinctrl_suspend() both in
dpm_suspend_late() (before consumer suspend_noirq()) and again in
syscore_suspend().

On s2idle, syscore callbacks do not run and drvdata->syscore_resumed stays
false.  dpm_resume_early() then runs samsung_pinctrl_resume() after
consumer resume_noirq() and overwrites consumer pin and EINT state with the
stale dpm_suspend_late() snapshot.

The early dpm_suspend_late() pass also calls gs101_pinctrl_suspend() before
consumer suspend_noirq() arms wakeup interrupts, prematurely switching
wakeup EINT filters to analog and writing a stale wakeup mask.

On suspend-to-RAM, samsung_pinctrl_suspend() runs twice while
syscore_resumed skips the second resume.  That calls
exynos_retention_enable() twice per wakeup controller for one disable,
leaking exynos_shared_retention_refcnt and duplicating register saves.

Skipping the dev_pm_ops suspend_late and resume_early paths when syscore_pm
is set would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226165841.9584=
8-1-trijalsaha2012@gmail.com?part=3D5
