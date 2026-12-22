Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960139;
	b=1SNKl89a0TdBRQWB1ylJorqRQMFvyRRC4nDpA4wGuohbZ8R6cisrTalh0yygZ3UE0qoG
	 RyWXYN+rK7RKl6stSC8xoAilWW+c3rOYWwOrOkNGvGTkbouEBMCXXnQo1dA64YEqFm+te
	 vpwT5jncdYBB3nivombvJ4GP8O+0y/0blv3BjUTqXJCGN18bn5xg42SZwdzw3CxS+QLHu
	 rmgEloK/GGtn01yYEFJ4iK0nJh1LWQZum01No5QRGAcQtKroFR8qpU1rZ8/EzoXlgrCx9
	 Woi517oKV4GYjA2uDohJ7VPGQ/cPxZRD/1/rba3Us9dond8O5akJTY70fpyZvwqJBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qk2ErXtZXjmPrqPMxge9j/BWiimW79zL8Q9qzuKINPg=;
	b=XBO5JJglY4nZnK0kS/uVQ1RgHo7Y0GvDoy3Pt0L+MPEuMwBp+hCk7L7Q2eS8qtSr0C3Q
	 653UF1XpJRJ1D2b/0B0BkjNFYOtI4qkDdwLCBf4KM1Bm75yHYKVFNn10kWIMItuL5dG2j
	 uLDtODtDLitAibgU0DmJqJjyOiwmpN+xvxsm1GVjk5T78DPNjAObqAFgCddUmiseVuOUC
	 0TB+ox3WOTIEg0SJalLPZcoQOoiereDo/BiA15/K+GOf1oDZTjuW4QtsDAZMAqEreebif
	 Y/iQ4JB86UHydunue76Rf1chPd9a+Y0tr21IJJaQ4Zghx5aYEtWEbI4GpN+5Rqu/EDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RSe/I8hy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5990F606A336;
	Tue, 22 Dec 2026 17:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSe/I8hy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105F11F000DA;
	Tue, 22 Dec 2026 17:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960139;
	bh=qk2ErXtZXjmPrqPMxge9j/BWiimW79zL8Q9qzuKINPg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RSe/I8hy6+zlahDUp886/GOVupqfiFLfkxsz8EkAk86U99OxpMmZVh89UCNDK4QO0
	 0SzQhUpPNVf+WPORbW2BkuvAoC4BLusYjn47kLRWSe9jWR1KiNarGhuuzG7kq6beMj
	 PKpNQdlIX6bd/V2zeP90wVO0BMqpFZgnFezMHFyeRNJlepNZschPS6NJ7yxt3r8o0q
	 g8khtuSfJIQS9RMYtW1cURsKUWkx0wRpqIvLyzPGjl0CJoednJ0uC/NqhYGjnwmU/k
	 ycUvRV/Te4Ogpu/BzDTe2eC3pUhI4KVfZMCkgQrbZAgvodl/ORe8fwFQ43uLwI68Dh
	 9rq/NQt/HaJRg==
Message-ID: <sashiko-outbox-284711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/4] pinctrl: qcom: lpass-lpi: Link to the clock
 providers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Szyprowski" <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <298211908e3eeecce9ac7bd594630ba337ff735f.1797612032.git.m.szyprowski@samsung.com>
References: <cover.1797612032.git.m.szyprowski@samsung.com>
 <CGME20261222170719eucas1p14dddd22235ad73830a1e00407f67a22e@eucas1p1.samsung.com>
 <298211908e3eeecce9ac7bd594630ba337ff735f.1797612032.git.m.szyprowski@samsung.com>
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
Date: Tue, 22 Dec 2026 17:22:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pinctrl: qcom: race and unchecked link in
  lpi_pinctrl_link_clk_providers()
- [Medium] pinctrl: qcom: persistent link before fallible steps in
  lpi_pinctrl_probe()
- [Low] pinctrl: qcom: inaccurate comment on DL_FLAG_AUTOPROBE_CONSUMER
  reprobing
--

commit b7efee9685cc15a6546de82da22af8ed77526996
Author: Marek Szyprowski <m.szyprowski@samsung.com>

pinctrl: qcom: lpass-lpi: Link to the clock providers

This commit adds device links from the LPASS LPI pin controller to any
platform devices providing its clocks so the driver core unbinds the pin
controller when a clock provider is removed.

> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/q=
com/pinctrl-lpass-lpi.c
> index d855fa3bb3a6a..566642238f52e 100644
> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c

[ ... ]

> @@ -563,6 +564,37 @@ static int lpi_build_pin_desc_groups(struct lpi_pinc=
trl *pctrl)
>  	return ret;
>  }
> =20
> +/*
> + * The clocks of the LPI pinctrl can be provided by a controller, which =
is
> + * destroyed together with its parent (i.e. the q6afe clock controller b=
elow
> + * the APR service, when the ADSP is stopped). fw_devlink cannot track s=
uch
> + * a relation as the DT nodes in between are not devices, so make the cl=
ock
> + * providers explicit suppliers. This way the driver core unbinds the pin
> + * controller (and its users) before the clocks are gone and probes it a=
gain
> + * when the provider comes back.
> + */

[Severity: Low]
Are the commit message and this comment accurate about the device link
re-probing the pin controller when the clock provider comes back?

When the clock controller platform device is removed on ADSP stop,
device_del() calls device_links_purge() and deletes all links to it, so
DL_FLAG_AUTOPROBE_CONSUMER cannot trigger a re-probe once a new instance
is registered.  Re-probing relies on q6dsp_rescan_consumers() from commit
"ASoC: qcom: q6dsp: Re-probe clock consumers after registering the
controller", and using DL_FLAG_AUTOPROBE_CONSUMER precludes
DL_FLAG_AUTOREMOVE_CONSUMER in device_link_add().

> +static void lpi_pinctrl_link_clk_providers(struct device *dev)
> +{
> +	struct of_phandle_args args;
> +	struct platform_device *provider;
> +	int i;
> +
> +	for (i =3D 0; !of_parse_phandle_with_args(dev->of_node, "clocks",
> +						"#clock-cells", i, &args); i++) {
> +		provider =3D of_find_device_by_node(args.np);
> +		of_node_put(args.np);
> +		if (!provider)
> +			continue;
> +
> +		if (&provider->dev !=3D dev &&
> +		    !device_link_add(dev, &provider->dev, DL_FLAG_AUTOPROBE_CONSUMER))
> +			dev_dbg(dev, "failed to link to clock provider %s\n",
> +				dev_name(&provider->dev));
> +
> +		put_device(&provider->dev);
> +	}
> +}

[Severity: Medium]
Can lpi_pinctrl_link_clk_providers() race with clock provider removal and
leave the pin controller bound without a supplier link?

Because lpi_pinctrl_probe() calls of_pm_clk_add_clks() before adding the
links, a concurrent removal of the q6dsp clock controller can remove the
device from platform_bus_type while its OF clock provider is still
registered (widened by q6dsp_cancel_rescan() waiting on rescan_work before
devm_of_clk_del_provider() runs):

CPU0 (provider removal)          CPU1 (kworker)
device_del()
  bus_remove_device()
    klist_del(&dev->p->knode_bus)
  device_release_driver()
    q6dsp_cancel_rescan()
      cancel_work_sync()
                                 q6dsp_rescan_consumers()
                                   lpi_pinctrl_probe()
                                     of_pm_clk_add_clks()
                                     lpi_pinctrl_link_clk_providers()
                                       of_find_device_by_node() =3D=3D NULL
                                     return 0  <-- bound without link
    devm_of_clk_del_provider()

In addition, if of_find_device_by_node() finds a provider that is already
unbinding or unbound, device_link_add() still returns a non-NULL link in
DL_STATE_SUPPLIER_UNBIND or DL_STATE_DORMANT; without checking that
link->status is DL_STATE_CONSUMER_PROBE, returning 0 hits WARN_ON in
device_links_driver_bound() and forces the link to DL_STATE_ACTIVE.
Ignoring a NULL return from device_link_add() also lets probe succeed with
no supplier link.  Linking before of_pm_clk_add_clks() and propagating
errors or deferring probe when a link is not in DL_STATE_CONSUMER_PROBE
would avoid these cases.

[ ... ]

> @@ -619,6 +651,8 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
>  	if (ret < 0 && ret !=3D -ENODEV)
>  		return ret;
> =20
> +	lpi_pinctrl_link_clk_providers(dev);
> +
>  	pm_runtime_set_autosuspend_delay(dev, 100);
>  	pm_runtime_use_autosuspend(dev);
>  	ret =3D devm_pm_runtime_enable(dev);

[Severity: Medium]
What happens if devm_pm_runtime_enable(), devm_pinctrl_register(),
lpi_build_pin_desc_groups(), or devm_gpiochip_add_data() fails after
lpi_pinctrl_link_clk_providers() runs?

Because DL_FLAG_AUTOPROBE_CONSUMER cannot be combined with
DL_FLAG_AUTOREMOVE_CONSUMER, a probe failure leaves a persistent managed
link attached to the unbound pin controller.  Worse, q6dsp_clock_dev_probe()
schedules rescan_work before returning (while the provider is still in
DL_DEV_PROBING), so if lpi_pinctrl_probe() fails in that window,
__device_links_no_driver() hits WARN_ON on the retained link.  Using
DL_FLAG_AUTOREMOVE_CONSUMER would clean the link up automatically on probe
failure or unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797612032.gi=
t.m.szyprowski@samsung.com?part=3D3
