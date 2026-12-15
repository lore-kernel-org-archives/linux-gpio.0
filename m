Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351309;
	b=fvA4zwOUYK7XzszzXyZpk2O9QTJxqu5g0bfUWFsRp3mBqj3HE/VWtaIr7pPmBVrWX+4W
	 KgoElae/lcizAE1yv2J2jOP/t2p2D0VYbNqnIme4NrkaVIAPeel+fHyYIdhxoTb2S50aJ
	 nQ0b5nIdTePQePX/vJTLMwymRqb9ziU2uH6p1g/Mc+sYKz1Z+rrUWGTlhbGr7yEYk1oTy
	 PFYDVJwsLqUskclBIHuY1VuwjqRDekTWFbgml4IxQV31LSrRIa1ZqwRotusomuBXLnx7n
	 c8sAcn6AZC9+7BSztk1FyDAZ5Bh+n4a28QlLh27IKFzGWLbN6kh/THj4jJx6SlK9lqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/LPNVfqNxR07/DqxH6orEVmRsiMAgQ6hjQu++wgwfZE=;
	b=peMq+07PlcgaJJGg+Lxauu0zWGOD2YCxoV7sTTXpTzZk0MuoA21IzZvOO5Fzh2KSUReD
	 1n1h0jZ/itoEVSeDO1J4XqgNB5z/xjwx3ZYW62WWxXemBOWrOw6mVu0WyxbFvpAT9F8Io
	 U77o/502AF6GKQBI+MUl6ohFWEkYhnj1/UAEiuMqi3+2WQxQhNcLa34IeekGbdCQKdyZC
	 lYdDz8U+zXnAiARGS8i4HzzbQHhrRvrghwbWg9Y5TyUY4GjcwkcwisWQHmv7a5GhCac3o
	 LBDo5UEpS2v1Jfm5FBlPoG2fpQRyQTUAEvx2DSr/eDeW6oOxPN6eukSI4aedzMCzwLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkXuhvSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCF1606A322
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 16:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkXuhvSA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D8A11F00936;
	Tue, 15 Dec 2026 16:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351309;
	bh=/LPNVfqNxR07/DqxH6orEVmRsiMAgQ6hjQu++wgwfZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jkXuhvSAGdVTIty80XQyXCY9ai8z6eOHaQ/G5bmev1s6sMsiZLSuZNaMLeoxW7X+y
	 lfMLkaKLj+6rWEGk5tDaHeEzpHMpIjdKAC2RBgu/Ja2YXv6IEmh2HokNw4WGV8UsJP
	 RWel0FCtvJKGMrfv4E9c7WzeZCdfkaOrX5fjfPK+4ddCCAr2yMy3+KQLRvZFvR5ocN
	 EoiOdNRZvjtvZdeyR+ss1FFrvxoQP76vmzeglljZn7M4d1PGtQkHLQR0srHVD9tm0V
	 4oJ2XsohKopg6BrEPHDnLTpgq13qQLcLzh5MJfu1Mxn7PciAgEq1pKWptz6fsO+h55
	 0TKrdPuijj+XQ==
Message-ID: <sashiko-outbox-271063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] pinctrl: mpfs-mssio: move config lockdown check
 to the correct function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Conor Dooley" <conor@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261215160505.2816313-7-conor@kernel.org>
References: <20261215160505.2816313-5-conor@kernel.org>
 <20261215160505.2816313-7-conor@kernel.org>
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
Date: Tue, 15 Dec 2026 16:15:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: mpfs_pinctrl_pinconf_group_set() ignores pin config
  lockdown error
--

commit ff8d8f8cd16a4f4dd795f596b070a18b67fbc421
Author: Conor Dooley <conor.dooley@microchip.com>

pinctrl: mpfs-mssio: move config lockdown check to the correct function

This commit moves the bank lockdown check from mpfs_pinctrl_pinconf_set()
into mpfs_pinctrl_pin_set_config() so that group pin configurations also
check lockdown.

> diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pin=
ctrl/microchip/pinctrl-mpfs-mssio.c
> index f27f80bebce1a..a2a91e4d5858f 100644
> --- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
> +++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
> @@ -558,6 +558,11 @@ static int mpfs_pinctrl_pin_set_config(struct mpfs_p=
inctrl *pctrl, unsigned int
>  	int reg =3D mpfs_pinctrl_pin_to_iocfg_reg(pin);
>  	int offset =3D mpfs_pinctrl_pin_to_iocfg_offset(pin);
>  	u32 val, mask;
> +	int ret;
> +
> +	ret =3D mpfs_pinctrl_check_lockdown(pctrl, pin);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should mpfs_pinctrl_pinconf_group_set() check the return value of
mpfs_pinctrl_pin_set_config()?

Right now the loop in mpfs_pinctrl_pinconf_group_set() ignores it, so on
a locked-down bank it logs an error for every pin in the group, still
calls mpfs_pinctrl_set_bank_voltage(), and returns 0 to
pinconf_apply_setting() instead of -EPERM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215160505.2816=
313-5-conor@kernel.org?part=3D2
