Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960334;
	b=ZGNJCUS3t5yogY9tc4Sjxf630+5uxjyr2AeuySRwzoqjxzYJnhPgvbsdvDPWj8m1MvWn
	 3BTPzR6avSztaFh1VPM42pL/e1PprKdUOZ6JPhT5F7E2acIzVuB1ZyCYXKdW2Jdv5j+TG
	 gYnw1/9WwUOzptZEh3Y5X/wbBCYDEz1BlZRh2ztfhk0r0PDfIz3SnvxHwUh30rkEpOT39
	 P0tSad61ipoh4W4aneC53SuMaGLaJy74gjH/Mk80GoeTIWc8Jyxf49rgeenPNJrR8brme
	 D64Pp3dkPvOey4i3i4R6g1NAYikjgBPEQuvqfOXn6qnmNvUeQ2JUsaldKeRVJPukJqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UIp7tWv7wOYHcQlyrzv7TftyiLY3/j0taMMeVGcc6zo=;
	b=aOH6eJqHkaCZe/U075VZSjXWVTJNc72l0qRUKeoHqud3TKPN7icyA8PlhNfuFOnYYWxY
	 /YPm6YN1gBKD++Fk8v3j4E0pSkIzB/ASG3EA1xwrCnxvCYgJXVnzbLDnDgqSB4DFg0W3K
	 huEVlsLfyeut0Y6lqfu+tX8j+H9zYMgvPIhA2nMpR+0+3W2Doski/0IisFcqBgtgooHmh
	 XFKiJVGPXi2A7p1tbWOiCj0/dPgMCftot8e+4MXBnC31pDbLiyor7YSkIiG4OmOWimZda
	 msP4s6eHSARbQa28KICbjRauiQz5bGeAZoME5bAP20Y+KPiPDTGjpLv2IjJgB97NiPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCTRuAuE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793C6606A336;
	Tue, 22 Dec 2026 17:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCTRuAuE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1161F000DB;
	Tue, 22 Dec 2026 17:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960334;
	bh=UIp7tWv7wOYHcQlyrzv7TftyiLY3/j0taMMeVGcc6zo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nCTRuAuE1LQQJ4V7oBFyK8zPX1U7oDt0PqmQ6nrBVlElEUeI5TKVDWwOiUqZ+37mH
	 t/KLkiewR+yq+ld8EHASCJ65Uqa4ioeT1WGYhb4R4oFQNZ03fvit4luBMJyrx5GHoT
	 a8OAh+x54Ab29YSLn3KXgkRll23rm2VkUrWx/MiigKUwB1h7q1Vwab4FcT4ytlI5jE
	 FJsvq8fk7OhRCz85SUMVziqN4vzsZ/k7OMadYFU/UBsOwsqQvSD1z34o/ohhVqTWoc
	 F63+clD3S9ugmdZ+qXO/EV7/IXBW9XxLv0/nYhXqrYVn6SmOjFjuTl7JIN8QOkSF58
	 dUL9KbLLgcXnw==
Message-ID: <sashiko-outbox-284722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/4] ASoC: qcom: q6dsp: Re-probe clock consumers
 after registering the controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Szyprowski" <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <d7863a4f62096fe5dc3e0ed63f680f4590193213.1797612032.git.m.szyprowski@samsung.com>
References: <cover.1797612032.git.m.szyprowski@samsung.com>
 <CGME20261222170718eucas1p1b3b37823f858481ffb271f09c553e27c@eucas1p1.samsung.com>
 <d7863a4f62096fe5dc3e0ed63f680f4590193213.1797612032.git.m.szyprowski@samsung.com>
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
Date: Tue, 22 Dec 2026 17:25:33 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] ASoC: qcom: q6dsp_rescan_consumers() forcibly attaches
  unrelated devices
- [Medium] ASoC: qcom: q6dsp_cancel_rescan() runs before clock provider
  removal
- [Medium] ASoC: qcom: rescan_work bypasses suspend and shutdown probe
  blocking
- [Medium] ASoC: qcom: lockdep AB-BA inversion in q6dsp_cancel_rescan()
- [Medium] ASoC: qcom: full platform bus rescan in
  q6dsp_rescan_consumers()
- [Low] ASoC: qcom: q6dsp_cancel_rescan() duplicates
  devm_work_autocancel()
- [Low] ASoC: qcom: unlocked read of dev->driver in q6dsp_attach_dev()
- [Low] ASoC: qcom: long bus rescan scheduled on system_percpu_wq
--

commit 8ccf0f7743adb6ca7ffac91fd2b8f2d1d0de0cda
Author: Marek Szyprowski <m.szyprowski@samsung.com>

ASoC: qcom: q6dsp: Re-probe clock consumers after registering the controller

This patch schedules a work item after registering the Q6DSP LPASS clock
provider to attach drivers to all unbound platform devices, and cancels
that work item via a devm action on teardown.

> diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c b/sound/soc/qcom/q=
dsp6/q6dsp-lpass-clocks.c
> index c3628f90fdb21..de203a6557540 100644
> --- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> +++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c

[ ... ]

> @@ -126,6 +128,42 @@ static struct clk_hw *q6dsp_of_clk_hw_get(struct of_=
phandle_args *clkspec,
>  	return ERR_PTR(-ENOENT);
>  }
> =20
> +static int q6dsp_attach_dev(struct device *dev, void *data)
> +{
> +	int ret;
> +
> +	/*
> +	 * Unlike bus_rescan_devices() don't stop on the first device, which
> +	 * defers its probe: the other ones may be able to probe.
> +	 */
> +	if (!dev->driver) {
> +		ret =3D device_attach(dev);
> +		if (ret < 0 && ret !=3D -EPROBE_DEFER)
> +			dev_dbg(dev, "re-probe failed: %d\n", ret);
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Is this plain unlocked load of dev->driver a data race against
device_set_driver()?

device_set_driver() updates dev->driver with WRITE_ONCE() under
device_lock(dev), so reading it without READ_ONCE() or device_lock(dev)
triggers a KCSAN data race.  Checking dev->driver outside device_lock(dev)
also leaves a TOCTOU window where a consumer concurrently finishing unbind
in device_unbind_cleanup() is seen as still bound and skipped.

[Severity: Medium]
Can calling device_attach() on every unbound platform device forcibly
re-bind unrelated devices?

Unlike device_initial_probe(), which checks sp->drivers_autoprobe before
attaching, device_attach() calls __device_attach(dev, false) directly.
When q6dsp_clock_dev_probe() runs on late boot or ADSP restart, this
bypasses /sys/bus/platform/drivers_autoprobe =3D 0, silently re-attaches
unrelated platform devices manually unbound via sysfs, and repeatedly
re-probes unrelated devices whose probe previously failed permanently.

[ ... ]

> +static void q6dsp_rescan_consumers(struct work_struct *work)
> +{
> +	bus_for_each_dev(&platform_bus_type, NULL, NULL, q6dsp_attach_dev);
> +}

[Severity: Medium]
Does walking all of platform_bus_type on every boot and ADSP restart cause
unnecessary O(U * D) driver matching and synchronous probe demotion?

On Qualcomm SoCs with hundreds of platform devices and only a handful of
q6dsp clock consumers, calling device_attach() on every unbound platform
device wakes unrelated parent devices via pm_runtime_get_sync(dev->parent)
and runs platform_match() across all registered platform drivers.  Because
device_attach() passes allow_async =3D false, it also demotes
PROBE_PREFER_ASYNCHRONOUS drivers to serialized synchronous probing inside
this single worker.

> +
> +static void q6dsp_cancel_rescan(void *data)
> +{
> +	struct q6dsp_cc *cc =3D data;
> +
> +	cancel_work_sync(&cc->rescan_work);
> +}

[Severity: Medium]
Can cancel_work_sync(&cc->rescan_work) introduce an AB-BA lockdep
inversion during ADSP teardown?

q6dsp_rescan_consumers() runs under rescan_work's lockdep map while
probing arbitrary unbound platform devices, whereas ADSP PDR or remoteproc
teardown cancels rescan_work while holding pdr->list_lock or rproc->lock:

CPU0                              CPU1
----                              ----
lock(rescan_work)
                                  lock(&pdr->list_lock)
lock(&pdr->list_lock)
                                  lock(rescan_work)

 *** DEADLOCK ***

CPU0: q6dsp_rescan_consumers() -> device_attach() -> pmic_glink_probe()
      -> pdr_add_lookup()
CPU1: pdr_notifier_work() -> apr_pd_status() -> apr_remove_device()
      -> of_platform_depopulate() -> q6dsp_cancel_rescan()
      -> cancel_work_sync()

The same inversion occurs against rproc->lock between __rproc_shutdown()
and platform drivers such as ath11k_ahb_probe() calling rproc_boot().

[ ... ]

> @@ -180,6 +218,17 @@ int q6dsp_clock_dev_probe(struct platform_device *pd=
ev)
>  			return ret;
>  	}
> =20
> -	return devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
> +	ret =3D devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
> +	if (ret)
> +		return ret;
> +
> +	INIT_WORK(&cc->rescan_work, q6dsp_rescan_consumers);
> +	ret =3D devm_add_action_or_reset(dev, q6dsp_cancel_rescan, cc);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does registering q6dsp_cancel_rescan() after devm_of_clk_add_hw_provider()
allow consumers to bind to dying clocks during teardown?

Because devres unwinds in LIFO order, q6dsp_cancel_rescan() blocks in
cancel_work_sync() while the OF clock provider and clk_hw instances are
still registered, after device_links_unbind_consumers() has already
finished:

CPU0 (unbind)                     CPU1 (kworker)
__device_release_driver()
  device_links_unbind_consumers()
  device_unbind_cleanup()
    devres_release_all()
      q6dsp_cancel_rescan()
        cancel_work_sync()
                                  q6dsp_rescan_consumers()
                                    device_attach(consumer)
                                      clk_get() / clk_prepare()
      clk_hw_unregister()           <-- consumer left on clk_nodrv_ops

Once the worker finishes, clk_unregister() warns about prepared clocks and
replaces their ops with clk_nodrv_ops, leaving the newly attached consumer
bound to dead clocks with leaked Q6DSP hardware votes.  Registering the
work cancellation before devm_clk_hw_register() and
devm_of_clk_add_hw_provider() ensures the clock provider is removed before
waiting on the worker.

[Severity: Low]
Can this open-coded INIT_WORK() plus devm_add_action_or_reset() wrapper be
replaced with devm_work_autocancel() from include/linux/devm-helpers.h?

> +
> +	schedule_work(&cc->rescan_work);
> +
> +	return 0;
>  }

[Severity: Medium]
Can cc->rescan_work keep probing platform devices after suspend or
shutdown has blocked probing?

q6dsp_clock_dev_probe() queues cc->rescan_work on the non-freezable
system_percpu_wq and returns immediately, so wait_for_device_probe() in
dpm_prepare() and device_shutdown() cannot wait for it.  After
device_block_probing() sets defer_all_probes, a running
q6dsp_rescan_consumers() can still call device_attach() on unbound
platform devices, taking device_lock() and waking parent or supplier
devices via runtime PM during active suspend or shutdown, and adding
unrelated unbound devices to deferred_probe_pending_list via
driver_deferred_probe_add().

[Severity: Low]
Should this long-running synchronous bus rescan be queued on system_dfl_wq
or system_dfl_long_wq instead of system_percpu_wq?

schedule_work() targets system_percpu_wq, whose contract in
include/linux/workqueue.h forbids long-running work items because users
expect short flush times; __driver_deferred_probe_trigger() uses
system_dfl_wq for device re-probing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797612032.gi=
t.m.szyprowski@samsung.com?part=3D2
