Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924639;
	b=IKnVTtwJD3YXni5muZ48SUq5f0tr7oDyC5GJWBJ5M2HKB7BD4fTpJDEpHI19et1UBkIC
	 Re2geQjTyr7hu+QuIQdqMsEDMfVMMCWnlKbK3vz2lnLtUu/vHP9IK1wvszvo3H4FXKgvZ
	 QN7Sy59bDJVLMBHzcDQzBmAnI8VjDPdlf9bvL0WAZ56fMCwo7N1TXkV14/YprwlNUArM2
	 rbtZN+VwWgKSNDfAKOSUZ3GONXsWegux9KtPRuS1nba487mL/1fjy4JUyPiKCwjvmUrj3
	 EWAaabHOp+DeE7umSOfRLk3Xwhr3HB+MJcnvSVhAsvhZHv6WeDX+O7QoUY0fIR7v/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2A4WV+qvnE7Jw8jp86f7y8bXxr29gV9twjZHr7BrJzU=;
	b=wrulXJwi4Hw0fipz7r3mcJweHmCXzpxPNrmXc2hqG4PusjK8o5CXv4srJW0dXM6Y7Kro
	 4jcWaCt8ykgQxmy150GT8Gg1LzzlCLJ1vUtt3zNI8N7FsnqEf+7dWkcwZIkUj8qxrNfXL
	 gYgLoNkVpEriJPXS9OpFylzl5HjDyC//0AcWMXpSAmfBSnukydbrlYCSX9L9BWzv6sUMX
	 lnucl/SKCbJPtE3/CTSyi5B0H7pKMntSpj1zJJQ6rdKKAIeSXimpY+eKucedQG+11I+81
	 KO7/3jom/I6hI5mFecuECMlV3BxgSMBQlxxIJVd7GO3u00U592aWm7L9auzKSW2dLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbFpKZTe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C378606A329
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 17:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbFpKZTe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B0D1F0092B;
	Thu, 10 Dec 2026 17:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924639;
	bh=2A4WV+qvnE7Jw8jp86f7y8bXxr29gV9twjZHr7BrJzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JbFpKZTeJIZPtIlEHG6cisOM6TnM//FboyOqx7DpGRhXGSgoNa5GFIJ8DHj5mTFaA
	 pqWFS3HIdgD8fNCFtFfg/I1kK9UGXrVFXR098S6A49MMpLh+OyAsKho9dIEE/FyHnH
	 ZW0XG0x+te/rXy78wpDRyODr5uDtSMkIc3wvmueXBYrvC84LutX8to//cDlXQqTYTG
	 rHYefX4kvW2w0wb7XfOGxKHdKLnQ0pFUrXwa0airRPjgCWaBPv4tKHKEIl2VAoaZbD
	 XGYXBU1+CMScaPjfy17C8gd19Kqpmc0AnSPfRmaXgp4fmXS6C2fai05a6H8oKi4xNC
	 Bw4h0J78fveig==
Message-ID: <sashiko-outbox-261767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] pinctrl: berlin: add Synaptics SL2610 pin
 controller support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210170630.7887-6-jszhang@kernel.org>
References: <20261210170630.7887-1-jszhang@kernel.org>
 <20261210170630.7887-6-jszhang@kernel.org>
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
Date: Thu, 10 Dec 2026 17:43:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pinctrl: berlin: sl2610 module/unbind UAF via unlinked pinctrl
  handles
- [Medium] pinctrl: berlin: PINCTRL_SL2610 misses MFD_SYSCON selection
- [Medium] pinctrl: berlin: berlin_pinconf_group_get() omits
  PINCFG_SPU_10BIT bias bit
--

commit d5df7b13e6e0f06c4991cac54491ca6009c010cf
Author: Jisheng Zhang <jszhang@kernel.org>

pinctrl: berlin: add Synaptics SL2610 pin controller support

This commit adds the Synaptics SL2610 SoC and MCU pin controller driver,
defining their pin groups, mux functions, and 10-bit pad configuration
tables.

> diff --git a/drivers/pinctrl/berlin/Kconfig b/drivers/pinctrl/berlin/Kcon=
fig
> index 70458def2f000..4a81a5b7a7ec4 100644
> --- a/drivers/pinctrl/berlin/Kconfig
> +++ b/drivers/pinctrl/berlin/Kconfig
> @@ -32,4 +32,18 @@ config PINCTRL_BERLIN_BG4CT
>  	depends on OF
>  	select PINCTRL_BERLIN
> =20
> +config PINCTRL_SL2610
> +	tristate "Synaptics SL2610 pin controller driver"
> +	depends on OF && HAS_IOMEM
> +	select GENERIC_PINCONF
> +	select PINCONF
> +	select PINCTRL_BERLIN

[Severity: Medium]
Should PINCTRL_SL2610 select MFD_SYSCON?

sl2610_pinctrl_probe() calls syscon_node_to_regmap(), which compiles to
a stub returning ERR_PTR(-ENOTSUPP) when CONFIG_MFD_SYSCON is disabled.
On arm64, neither ARCH_BERLIN nor PINCTRL_BERLIN selects MFD_SYSCON, so
building with CONFIG_MFD_SYSCON=3Dn causes both controllers to fail probe.

[ ... ]

> diff --git a/drivers/pinctrl/berlin/pinctrl-sl2610.c b/drivers/pinctrl/be=
rlin/pinctrl-sl2610.c
> new file mode 100644
> index 0000000000000..afbb9b0190938
> --- /dev/null
> +++ b/drivers/pinctrl/berlin/pinctrl-sl2610.c

[ ... ]

> +static const struct berlin_desc_group sl2610_soc_pinctrl_groups[] =3D {
> +	BERLIN_PINCTRLCONF_GROUP("GPIO23", 0x8000, 0x3, 0x00,
> +			0x8800, 10,

[Severity: Medium]
Does berlin_pinconf_group_get() miss PINCFG_SPU_10BIT for these 10-bit
pad groups?

SL2610 activates the 10-bit pinconf path from commit "pinctrl: berlin:
add optional pinconf support".  berlin_pinconf_group_set() clears
PINCFG_SPU_10BIT along with PE and PS, but berlin_pinconf_group_get()
only checks PINCFG_PE_10BIT and PINCFG_PS_10BIT.

If firmware or reset defaults leave PINCFG_SPU_10BIT set on a pad,
pinconf readback will misreport the bias state (for example, reporting
bias disabled when SPU is set and PE is clear).

[ ... ]

> +static int sl2610_pinctrl_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	const struct berlin_pinctrl_desc *desc =3D
> +		(void *)platform_get_device_id(pdev)->driver_data;
> +	struct regmap *regmap;
> +
> +	regmap =3D syscon_node_to_regmap(dev->parent->of_node);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to get syscon regma=
p\n");
> +
> +	platform_device_set_of_node_from_dev(pdev, dev->parent);
> +
> +	return berlin_pinctrl_probe_regmap(pdev, desc, regmap);
> +}

[Severity: High]
Can unbinding or unloading pinctrl-sl2610 trigger a use-after-free in
consumers that hold a struct pinctrl handle?

Because sl2610_pinctrl_probe() reuses dev->parent->of_node, fw_devlink
resolves consumer pinctrl phandles to the parent syscon instead of pdev.
berlin_pctrl_desc also sets .owner =3D THIS_MODULE (berlin.ko) and
registers no pins, so module refcounting does not pin pinctrl-sl2610.ko.

Commit "pinctrl: berlin: link consumers to their controller" sets
link_consumers =3D true, but pinctrl_link_add() only runs in
pinctrl_commit_state(), not when create_pinctrl() stores raw pctldev
pointers in dt_map->pctldev and setting->pctldev.

A consumer that calls devm_pinctrl_get() at probe without selecting a
state yet (such as i2c_dw_init_recovery_info()) therefore has no device
link to pdev.

Unbinding pdev or unloading pinctrl-sl2610 frees pctldev and module
rodata while that handle is live, causing a use-after-free when the
consumer later unbinds (pinctrl_put() -> dt_free_map()) or selects a
state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170630.7887=
-1-jszhang@kernel.org?part=3D5
