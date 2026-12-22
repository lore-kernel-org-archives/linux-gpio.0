Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960501;
	b=IdwkRFeIMS9vQLiRZbyNsIyDM5AVkDeVInZtZAjooWMkBps+q9+9MuTEM0SY/4VZ8zmA
	 CkdQ5GNO2N+9TbpM8PKvfdxpIC/MCMmXWN52E6k59uKN2qP/MehLqXweChL2+Vd5E3kSW
	 7kUDYhyJbkryKMNamwiB7wh3Z5bQrBKAP13QXA94l/tgIXeTnr5M5C/y/Ksd/AMExdKpp
	 PAWiR/coMZ4C+BQ/4kTeHqTbNutVq95kslrbctAFOAmqa+QeC5C+TFipRSw/gqt8o6KOc
	 NwjQtBo39oPuIAeKojyqiZg8taSjxSXLnUZRGFozf3gbo+zGqDNb6Lgp1557U1kHlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fxSB+ZankWt7IHmfO998cwW5xkE1E47GqeYvjjqH5q0=;
	b=gBabSqb0r1IU3SdzKpnMvUnM0Y16I3RyEQZ2rYTBUSExfo9HOwoh0HvAoT6rApc6W52w
	 KxSXw4G+MWhprThZafA5If4CVc18Zml2xaQ95JsUL6SvQDAZ0nMKaOSXAwsvHfTtYgO4l
	 V9l3WgkOqGZUJTepnH4TDVFJj1t9y9i5nVsNkuHsLk76U42sf/uiMfv3vVjAIXK3M+3se
	 e3yZAhGvkV6lsqvelB7uG8RhE8gUcm5QTLJ7nohDFe+CdSpg5OVLFfpm1Ev7ezqeYfQI4
	 SESH/PUiBYghH/1GaychbLf2mXAwNLVaMidM8elHfRcppUDvaiPcXzixwstVIbqz+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grC6svad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3E6606A31A;
	Tue, 22 Dec 2026 17:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grC6svad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6DBB1F000DA;
	Tue, 22 Dec 2026 17:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960501;
	bh=fxSB+ZankWt7IHmfO998cwW5xkE1E47GqeYvjjqH5q0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=grC6svadAlJ+ZwtpEBlYokKiiFY14Ryp9Ex9enR5eWgJ0iBDc82HhpHY8/4Ne17HR
	 vJZOA/MkA4r6ZY70aFbomc4XDMgY6jFDc8bFxVj3hz4lYOVvxIK7inbpJszz4qd65d
	 6pzrmdoDTbMcvk/WP3OEahUggJw+a6rR0zFLDld1Sbt8gzXq3aQ0eEedfNwt3zBh5W
	 4WUBUuiI6F+WA2u+CdX9bjnpjlfgO3uvKkMw/HBzOlie1va8TeWcSpOSZdcYMZY4Ob
	 tCPWgPXj8gl+NC2EynLZmAg4kuM2bS02Ykr7T3fq3vFOhrp0wZPrPDsIh1AH519az1
	 VEbxj5wkCQ0Bw==
Message-ID: <sashiko-outbox-284729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/4] ASoC: codecs: lpass-macro: Link to the clock
 providers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Szyprowski" <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <fced5ac0d8bb68e894e4849865d684c2ed6fb84d.1797612032.git.m.szyprowski@samsung.com>
References: <cover.1797612032.git.m.szyprowski@samsung.com>
 <CGME20261222170720eucas1p183a6d80ed1ce4035e2cc8781125d3f05@eucas1p1.samsung.com>
 <fced5ac0d8bb68e894e4849865d684c2ed6fb84d.1797612032.git.m.szyprowski@samsung.com>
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
Date: Tue, 22 Dec 2026 17:28:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: lpass-macro: TOCTOU race in
  lpass_macro_link_clk_providers()
- [Medium] ASoC: lpass-macro: mid-probe link triggers
  __device_links_no_driver() WARN
- [Medium] ASoC: lpass-macro: unbind can skip runtime suspend and leak
  enabled clocks
- [Low] ASoC: lpass-macro: verbatim duplicate of
  lpi_pinctrl_link_clk_providers()
--

commit 0cec3cab09e5f7199a4b8206979978e3c587f270
Author: Marek Szyprowski <m.szyprowski@samsung.com>

ASoC: codecs: lpass-macro: Link to the clock providers

This commit adds lpass_macro_link_clk_providers() to create device links fr=
om
the LPASS rx, tx, and va macro devices to the platform devices providing th=
eir
clocks so that the macros unbind when the q6afe clock controller is removed.

> diff --git a/sound/soc/codecs/lpass-macro-common.c b/sound/soc/codecs/lpa=
ss-macro-common.c
> index 7f3c43763c97f..476595ed30d31 100644
> --- a/sound/soc/codecs/lpass-macro-common.c
> +++ b/sound/soc/codecs/lpass-macro-common.c

[ ... ]

> @@ -85,5 +87,43 @@ enum lpass_codec_version lpass_macro_get_codec_version=
(void)
>  }
>  EXPORT_SYMBOL_GPL(lpass_macro_get_codec_version);
> =20
> +/**
> + * lpass_macro_link_clk_providers() - make clock providers real suppliers

[ ... ]

> +void lpass_macro_link_clk_providers(struct device *dev)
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

[Severity: Medium]
Can lpass_macro_link_clk_providers() race with a concurrent clock provider
removal and leave the macro bound to unregistered clocks?

When the ADSP stops and removes the q6afe/q6prm clock platform_device,
bus_remove_device() detaches it from platform_bus_type via klist_del() befo=
re
calling device_release_driver().  In q6dsp_clock_dev_probe(),
q6dsp_cancel_rescan() is registered after devm_of_clk_add_hw_provider(), so
devres teardown blocks in cancel_work_sync() while the clocks remain
registered:

CPU0 (ADSP stop)                     CPU1 (q6dsp_rescan_consumers)
bus_remove_device()
  klist_del(&dev->p->knode_bus)
  device_release_driver()
    device_links_busy() /* no link */
    devres_release_all()
      q6dsp_cancel_rescan()
        cancel_work_sync()
                                     *_macro_probe()
                                       devm_clk_get() /* succeeds */
                                       lpass_macro_link_clk_providers()
                                         of_find_device_by_node() -> NULL
                                       /* binds with prepared clocks */
      devm_clk_hw_unregister()  <-- unregistering prepared clock

Because lpass_macro_link_clk_providers() returns void and skips NULL from
of_find_device_by_node() and device_link_add(), the macro finishes probing
without a device link and q6dsp then unregisters the still-prepared clocks.
If of_find_device_by_node() instead succeeds before klist_del() but
device_link_add() runs after device_links_busy() sets DL_DEV_UNBINDING,
device_link_init_status() sets DL_STATE_SUPPLIER_UNBIND, which triggers
WARN_ON() in device_links_driver_bound() and device_links_driver_cleanup()
without unbinding the macro.

> +}
> +EXPORT_SYMBOL_GPL(lpass_macro_link_clk_providers);

[Severity: Low]
Can this helper be shared instead of duplicating
lpi_pinctrl_link_clk_providers() from commit "pinctrl: qcom: lpass-lpi: Link
to the clock providers"?

Both functions are line-for-line identical and use no driver-specific state.
Repeating this workaround per consumer also leaves other in-tree q6afecc
consumers such as qcom,sdm670-wcd-digital-codec unlinked and requires
replicating any future fixes across subsystems.

> diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-r=
x-macro.c
> index ded0cb1c2dfba..cf89affe41e97 100644
> --- a/sound/soc/codecs/lpass-rx-macro.c
> +++ b/sound/soc/codecs/lpass-rx-macro.c
> @@ -3873,6 +3873,8 @@ static int rx_macro_probe(struct platform_device *p=
dev)
>  	if (IS_ERR(rx->fsgen))
>  		return dev_err_probe(dev, PTR_ERR(rx->fsgen), "unable to get fsgen clo=
ck\n");
> =20
> +	lpass_macro_link_clk_providers(dev);
> +
>  	rx->pds =3D lpass_macro_pds_init(dev);
>  	if (IS_ERR(rx->pds))
>  		return PTR_ERR(rx->pds);

[Severity: Medium]
Can unbinding the macros on ADSP restart skip *_macro_runtime_suspend() and
leave clocks prepared and enabled?

With this link in place, ADSP stop now unbinds rx, tx, and va macros via
__device_release_driver(), which calls pm_runtime_get_sync() and
pm_runtime_put_sync() before devres_release_all() runs
pm_runtime_disable_action().  Because all three drivers enable 100 ms
autosuspend and have no fallback suspend after pm_runtime_disable(), if
userspace sets power/control to on (or if the autosuspend timer fires during
teardown and queues RPM_REQ_AUTOSUSPEND before
pm_runtime_dont_use_autosuspend()), pm_runtime_disable() disables runtime PM
while runtime_status is still RPM_ACTIVE.  The clocks remain prepared and
enabled across unbind, reproducing the clk_unregister warnings and leaking
refcounts on clocks whose providers stay registered.

In addition, tx_macro_remove() and va_macro_remove() call
lpass_macro_pds_exit() before devres_release_all() unregisters the ASoC
component and tears down runtime PM, unlike rx_macro_probe() which uses
devm_add_action_or_reset().  Adding a devm action before
devm_pm_runtime_enable() to suspend the macro if
!pm_runtime_status_suspended(dev), and converting tx and va power-domain
cleanup to devm_add_action_or_reset(), would avoid both issues.

> diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-v=
a-macro.c
> index ee279a21afe17..ee89c54c14cdb 100644
> --- a/sound/soc/codecs/lpass-va-macro.c
> +++ b/sound/soc/codecs/lpass-va-macro.c
> @@ -2064,6 +2064,8 @@ static int va_macro_probe(struct platform_device *p=
dev)
>  	if (IS_ERR(va->mclk))
>  		return dev_err_probe(dev, PTR_ERR(va->mclk), "unable to get mclk clock=
\n");
> =20
> +	lpass_macro_link_clk_providers(dev);
> +
>  	va->pds =3D lpass_macro_pds_init(dev);
>  	if (IS_ERR(va->pds))
>  		return PTR_ERR(va->pds);

[Severity: Medium]
Can calling lpass_macro_link_clk_providers() mid-probe trigger a WARN_ON() =
in
__device_links_no_driver() if a later probe step fails or defers?

q6dsp_clock_dev_probe() schedules rescan_work before returning, while the
clock controller is still in DL_DEV_PROBING.  If q6dsp_rescan_consumers()
probes the macro during that window, device_link_add() creates a
DL_STATE_CONSUMER_PROBE link, and if any later step (such as
lpass_macro_pds_init() or va->npl =3D devm_clk_get(dev, "npl"), or the
corresponding post-link steps in rx_macro_probe() and tx_macro_probe()) fai=
ls
or defers before the supplier reaches DL_DEV_DRIVER_BOUND,
__device_links_no_driver() hits WARN_ON(link->supplier->links.status !=3D
DL_DEV_UNBINDING && !device_link_test(link, DL_FLAG_SYNC_STATE_ONLY)).

Calling it early also leaves persistent DL_FLAG_AUTOPROBE_CONSUMER links
behind on permanent probe failures; moving the call to the end of probe
avoids these unwind issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797612032.gi=
t.m.szyprowski@samsung.com?part=3D4
