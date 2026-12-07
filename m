Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629125;
	b=1At2Hnau6BM99u7ttfpymcFnhV85YazUVxBVjr67ixUUgMaZ9SsDriDMkclB2s9MI/e4
	 0/BrC2NHiCUREagQmDE5KisVdfqI0ZehelfuOg3XFj3KckIWHAcvb35dHNkmiaE6Fsj1d
	 F5FeumbE+6xwyzbhFZCBR2Xfdxzan1i9dHclaF/V1Y8vLu7MI/fW1JqU7h+/Uzey1OK65
	 svuW4WFVV4cB10wGalVL8R0wK03L6YWI/Qj+jDaubchg2FSEW8X2kuFAabDwVcJzjXhi/
	 nORoEa12XiS2ajhig4Kr30Nz87Ak+SKOA5N7MUlCtooDO87Gp2LwLSxcHC+ng9yUDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=S+yuLUeHZfyPACJf8FCCYFOLMqw8aDpWfTFpqETTyHg=;
	b=GGQsL5+xCA4EuNoCPgCw2kuFb9Bct0IRc9RtW7HZtuNloh5sOwAm4m4TS8KDfYpgonAH
	 GMOdzt5MPZIJtsUye46iBCWyCuu9eUAke04v1XFbW8YBrl5NvOL+Pjde2slrmF7fMoLJ+
	 9ZScaCz62CwCf53gY8GBpkp7qxmt6ZERwbSFUptaRI6DjqPlwOlPa9QjntCdcT8zh+sTK
	 xda1taGh85oqULG1ec1mPtqhxhdtWSWjmY97l3aqH3qDMwaO3W6+phVfnPgSU3u4uS3iK
	 SsQzQIpCUgXJMKxTA0THD4WteXYvYHYwyjjqu4lrPwKvSgmcvyAB2DGG/99RG16JZuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUccU8Hm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F27606A31D;
	Mon,  7 Dec 2026 07:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUccU8Hm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82AB1F00936;
	Mon,  7 Dec 2026 07:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629125;
	bh=S+yuLUeHZfyPACJf8FCCYFOLMqw8aDpWfTFpqETTyHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZUccU8HmHsl1KKK+muZj/iiUmAjEUjze2D7FyycOG5ty+YcH3Em67blEVLX5YfgR6
	 8jW8kwDRxlreG9mfVI9N0i0SptYyC8Jm1VHR3jXF17jXwEPfVeRY9FaIb9Q0du+cUe
	 mEtdtIZ+e+I8JcwcEl7oRptaX7MGcxDCvePjHcGdm3SWKC0vQ1IkKRlU3HBkBmSzBt
	 GgMFQ1AzRSS/srUItw5MCrT6TG5P/ErVn+PjCj7H5Vwd94j3kOZh/I17LkULTydio8
	 DDIb8eYXlDWMJrssB+5uTB0CyQQoFqMRSI4q1u1Ih0ktmHJCBq92tBmV0+GcH7DplU
	 5E1piugarCOdA==
Message-ID: <sashiko-outbox-253495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] gpio: zynq: Skip register accesses of unused banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vasantha Likitha T" <vasanthalikitha.tandra@amd.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-gpio-versal2-v1-2-6339011e1fc5@amd.com>
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
 <20261207-gpio-versal2-v1-2-6339011e1fc5@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:38:44 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: zynq: duplicate bank-skipping logic alongside
  GPIO_QUIRK_VERSAL
--

commit 6037bad498737d8fc6a217b8c0335b2f19e59f7a
Author: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>

gpio: zynq: Skip register accesses of unused banks

This commit adds GPIO_QUIRK_SPARSE_BANKS and zynq_gpio_bank_used() so
bank-iteration loops skip unused banks with empty pin ranges.

> diff --git a/drivers/gpio/gpio-zynq.c b/drivers/gpio/gpio-zynq.c
> index 365c4fcf6d025..78c99dc35c635 100644
> --- a/drivers/gpio/gpio-zynq.c
> +++ b/drivers/gpio/gpio-zynq.c
> @@ -101,6 +101,7 @@
>  #define ZYNQ_GPIO_QUIRK_IS_ZYNQ	BIT(0)
>  #define GPIO_QUIRK_DATA_RO_BUG	BIT(1)
>  #define GPIO_QUIRK_VERSAL	BIT(2)
> +#define GPIO_QUIRK_SPARSE_BANKS	BIT(3)

[Severity: Low]
Can GPIO_QUIRK_SPARSE_BANKS replace GPIO_QUIRK_VERSAL instead of keeping
both bank-skipping mechanisms in all five bank loops?

versal_gpio_def is the only user of GPIO_QUIRK_VERSAL, and its unused banks
1 and 2 are already zero-initialized while banks 0 and 3 have
bank_max > bank_min.

Switching versal_gpio_def to GPIO_QUIRK_SPARSE_BANKS visits the exact same
banks (0 and 3) without affecting pmc_gpio_def, allowing GPIO_QUIRK_VERSAL
and VERSAL_UNUSED_BANKS to be removed from all five loops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-gpio-versa=
l2-v1-0-6339011e1fc5@amd.com?part=3D2
