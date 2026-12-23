Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043844;
	b=cKMFzkfl6m/e2nASOWPYR+AdLFOs67I1kT24eaQjAkHcp67BvyvPUDg50rHRZNd5VHnQ
	 lfOh8skyq5nKjC62Z5z0a0wCDJz+rO43+Xb62qNuClflRiPkirT/mT/zSt+7aTNhh3Byh
	 2hiYh3nbPAtdcxvqymO7ABAa0qHuJC2mJoc3SXxScNH5YuNrTZVxbjPJI9fjdFRaSEaUU
	 sphel39FOsuMadn9f8HXw16fvW3tVemkdirQPmFTJENz9j0XOaNeA8taD9IpQCcGRTzdc
	 4alVBI+HITMrwrGDh5vGSUY581CnXQlcPCywaKUedfHlDrULIyLMeEifQoG2T7RxX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2P1gJI3PtOsRdOKPj7lShVRdhjfzGfGl0QCSRn00AaA=;
	b=NIvpk4F19AgLuPOhL7j3J5Sruty0URdiP9GACeB1PMk7473lggIXwwfJyLPHG4/8BAA4
	 hakDdWqRYXeROdgdEjy+qWVF0iMo23R+KoOpEF3kWe3d4gC2pX+TuK8uSsqfDMLJgTC5X
	 8+uowEN/OWgM/XK3WBdBZo0cx/rgxzyMS4+5Y18Ilfuf59dKUuNRi616xxsqsmftiEMpt
	 mnyx9vvQjVa1T9Xz66qc/thMMrUCgRMfpsNOjhYFzi4/E5bcJg3+wBmr0tIoeKInFv8MH
	 gLTop8efUXKctOlcg8MQu854FiSzmMphagTrdBxuXmxAYwwIx+d27/ZxOTcJA8vAvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFYfamOl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C425606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 16:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFYfamOl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5C11F008B4;
	Wed, 23 Dec 2026 16:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043844;
	bh=2P1gJI3PtOsRdOKPj7lShVRdhjfzGfGl0QCSRn00AaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KFYfamOluKO4awmKtAYzw4d6hB52zPvXE9j0heHIAkURB5ThXsA+itc/omgTeDwHq
	 PAvRN1GSFzfAOhi3ewYW5S/lLhemHdElqLSvh2zstnBxkXvGgxVGP0E/NKqQvaUcMR
	 7T9WS1g60ypXYREMFI8n1r7sui9JXZc54sv2tWC8VOKzKPj6b8Gm5wV1s/RwiOh/r9
	 V2VUgYw0b42bn42mvutCuIPEUGekFnu8svLk5P/f5COi3WaXcDHJFknptTQDqcz0iH
	 a7Z2xnouEGOr8S5SKhUvo8X4O1QYB47goUkhLaSoxcejozJv9RyaruwYsFOgQZBXpf
	 BCX38uaFuiJcw==
Message-ID: <sashiko-outbox-286416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] pinctrl: intel: Quirk for the pins used as GpioInt()
 in Direct IRQ mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heikki Krogerus" <heikki.krogerus@linux.intel.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261223162349.3521134-1-heikki.krogerus@linux.intel.com>
References: <20261223162349.3521134-1-heikki.krogerus@linux.intel.com>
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
Date: Wed, 23 Dec 2026 16:37:22 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] pinctrl: intel: clearing Direct IRQ on all GpioInt() breaks
  dual-IRQ devices
- [Medium] pinctrl: intel: _CRS walk runs before GPIO OpRegion and
  ignores ACPI _DEP
- [Medium] pinctrl: intel: intel_pinctrl_gpioint_collect() fails on
  relative ACPI paths
- [Medium] pinctrl: intel: unreferenced acpi_device in
  intel_pinctrl_gpioint_lookup()
- [Low] pinctrl: intel: missing kernel-doc for direct_irq_cleared in
  intel_pinctrl
--

commit 8276d3d0c8d10f873313af6fc21c4fcbebf7b012
Author: Heikki Krogerus <heikki.krogerus@linux.intel.com>

pinctrl: intel: Quirk for the pins used as GpioInt() in Direct IRQ mode

This commit walks the ACPI namespace during probe to clear Direct IRQ
routing (PADCFG0_GPIROUTIOXAPIC) on pins referenced by ACPI GpioInt()
resources, and records those pins so suspend/resume preserves the cleared
state.

> diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/inte=
l/pinctrl-intel.c
> index dcf61fd8a17a2..b591ddbc5354f 100644
> --- a/drivers/pinctrl/intel/pinctrl-intel.c
> +++ b/drivers/pinctrl/intel/pinctrl-intel.c

[ ... ]

> +static int intel_pinctrl_gpioint_collect(struct acpi_resource *ares, voi=
d *data)
> +{
> +	struct intel_pinctrl *pctrl =3D data;
> +	struct acpi_resource_gpio *agpio;
> +	acpi_handle handle;
> +	unsigned int i;
> +	int pin;
> +
> +	if (!acpi_gpio_get_irq_resource(ares, &agpio))
> +		return 1;
> +
> +	if (!agpio->resource_source.string_length)
> +		return 1;
> +
> +	if (ACPI_FAILURE(acpi_get_handle(NULL, agpio->resource_source.string_pt=
r, &handle)))
> +		return 1;

[Severity: Medium]
Can acpi_get_handle() fail here when a GpioInt() descriptor uses a relative
ResourceSource path?

With a NULL parent handle, acpi_get_handle() returns AE_BAD_PARAMETER for
any pathname that does not start with a leading backslash.  Such a GpioInt()
pin would be silently skipped, leaving it in Direct IRQ mode.  Passing
adev->handle as the parent (like acpi_get_gpiod() does) would handle both
relative and absolute paths.

> +
> +	if (handle !=3D ACPI_HANDLE(pctrl->dev))
> +		return 1;
> +
> +	for (i =3D 0; i < agpio->pin_table_length; i++) {
> +		pin =3D intel_gpio_to_pin(pctrl, agpio->pin_table[i], NULL, NULL);
> +		if (pin < 0 || pin >=3D pctrl->soc->npins)
> +			continue;
> +
> +		if (intel_pinctrl_clear_direct_irq_mode(pctrl, pin)) {
> +			__set_bit(pin, pctrl->direct_irq_cleared);
> +			dev_info(pctrl->dev, FW_BUG "pin %u: GpioInt() in Direct IRQ mode, di=
sabling\n",
> +				 pin);
> +		}
> +	}

[Severity: High]
Can clearing PADCFG0_GPIROUTIOXAPIC here break ACPI devices whose _CRS
exposes both an IOxAPIC Interrupt() and a GpioInt() on the same pad?

I2C, SPI, and platform ACPI consumers (such as i2c_acpi_get_irq() and
platform_get_irq_optional()) prefer Interrupt()/IRQ() over GpioInt() and
never request the GpioInt() when both are present.

Disconnecting PADCFG0_GPIROUTIOXAPIC up front breaks interrupt delivery on
the IOxAPIC line the consumer binds to, and setting direct_irq_cleared
persists that disconnected state across suspend/resume.  Checking whether
adev also declares an Interrupt() or IRQ() in _CRS would avoid this.

> +
> +	/* Don't add to the resource list */
> +	return 1;
> +}
> +
> +static acpi_status intel_pinctrl_gpioint_lookup(acpi_handle handle, u32 =
level,
> +						void *data, void **retval)
> +{
> +	struct acpi_device *adev =3D acpi_fetch_acpi_dev(handle);
> +	LIST_HEAD(res_list);
> +
> +	if (!adev || !adev->status.present)
> +		return AE_OK;
> +
> +	if (acpi_dev_get_resources(adev, &res_list, intel_pinctrl_gpioint_colle=
ct, data) >=3D 0)
> +		acpi_dev_free_resource_list(&res_list);
> +
> +	return AE_OK;
> +}

[Severity: Medium]
Can adev be freed while intel_pinctrl_gpioint_lookup() is using it?

acpi_fetch_acpi_dev() returns adev without taking a reference, and
intel_pinctrl_probe() does not hold acpi_scan_lock.  Because
acpi_walk_namespace() unlocks ACPI_MTX_NAMESPACE before calling the
callback, a concurrent acpi_bus_scan() can free adev on an error path:

CPU0                              CPU1
acpi_add_single_object()
  acpi_tie_acpi_dev(adev)
                                  intel_pinctrl_gpioint_lookup()
                                    adev =3D acpi_fetch_acpi_dev(handle)
  acpi_device_add(adev) fails
    acpi_detach_data(...)
  acpi_dev_put(adev) (frees adev)
                                    adev->status.present  <-- use-after-free

Using acpi_get_acpi_dev() paired with acpi_dev_put() keeps adev alive across
the lookup and _CRS evaluation.

[ ... ]

> @@ -1684,6 +1793,10 @@ int intel_pinctrl_probe(struct platform_device *pd=
ev,
>  	if (IS_ERR(pctrl->pctldev))
>  		return PTR_ERR(pctrl->pctldev);
> =20
> +	ret =3D intel_pinctrl_acpi_init(pctrl);
> +	if (ret)
> +		return ret;
> +
>  	ret =3D intel_gpio_probe(pctrl, irq);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Does calling intel_pinctrl_acpi_init() before intel_gpio_probe() evaluate
_CRS too early for devices with _DEP dependencies?

This controller's GPIO OperationRegion is only registered later inside
intel_gpio_probe() -> devm_gpiochip_add_data() -> acpi_gpiochip_add(), which
also clears _DEP dependencies.  Walking _CRS beforehand without checking
acpi_dev_ready_for_enumeration(adev) runs _CRS before OpRegions are ready.

Those evaluations fail in ACPICA with AE_NOT_EXIST, logging boot errors and
skipping their GpioInt() pins.  Devices whose _STA depended on this GPIO
OpRegion also still have a stale adev->status.present =3D=3D 0 and are skip=
ped.

[ ... ]

> diff --git a/drivers/pinctrl/intel/pinctrl-intel.h b/drivers/pinctrl/inte=
l/pinctrl-intel.h
> index b7ee7fd0c5f26..558af4df9e4e7 100644
> --- a/drivers/pinctrl/intel/pinctrl-intel.h
> +++ b/drivers/pinctrl/intel/pinctrl-intel.h
> @@ -263,6 +263,7 @@ struct intel_pinctrl {
>  	struct intel_community *communities;
>  	size_t ncommunities;
>  	struct intel_pinctrl_context context;
> +	unsigned long *direct_irq_cleared;
>  	int irq;
>  };

[Severity: Low]
struct intel_pinctrl has a kernel-doc comment above it, so adding
direct_irq_cleared without a matching @direct_irq_cleared entry will trigger
a W=3D1 kernel-doc warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223162349.3521=
134-1-heikki.krogerus@linux.intel.com?part=3D1
