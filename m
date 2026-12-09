Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799116;
	b=sHsBr6F0xLlce07UM1sKfB2YUW+wikJNKOygg5xDIipqIPN7GCLRoVNxJHIK6UCx7W6h
	 RcXhWXgJThoTFdSaVaXmWcdU2cC/voeDbVG8uTa9oJCjlk0MpOSE/j0AbX+zJ60oRH5T2
	 /ZqMDxKvYapv+O4lfIN7rXKQR5otoai50wXTyuUOW9zs77tAgAv4y413KVWOjS73fJl14
	 9YxJkOGDZwQ8zYsZPnJX+zpgjeGzZMXDIqFpJxoykqAZCKRnBv4UDsqLNrLzZHDzkOKRF
	 21P4W3IOfrl2IuAGxIXJIwV0H7ebXVr6T6ALGQOVqhK/T/iYhV5sIQUI+lg8KOKkAaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cvxBJo5/E4pygV7psQHC35KmKu4UMMXdNaXqHIryn3s=;
	b=ujRJBDTLDIQx9ZnTXGaPG4QwisF0QR3/fYXw/YZEnS4YxuASEOr/Y6lxY70bTq0hfRpN
	 tNVirpKi9xZXeYrQB11Wq58f5+lq5wL6z6shLbKXuisU1Rie9HXssu9f88ceLRK1QiLNW
	 j8un67SJldgQ/e6q2ZR9bA4Ue1Hc2FFZyJpX6cniCHgL7lLhiyI+U7E0ja7tAM4q3ziKr
	 +u/bjw8UsGt/+bfkXRJj/DcFFdN1Iq20CikCHR0mkfqiWBggEk7XXqCzgX+hxK9jbB3kD
	 cZ9wnEDFai6N66m5zrfKkjLNb+GrL0flKIIh1ubsjabS/X/krXOtn47ARKbV20gzNpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kETl2wPe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53462606A32D;
	Wed,  9 Dec 2026 06:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kETl2wPe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C60AA1F00A04;
	Wed,  9 Dec 2026 06:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799116;
	bh=cvxBJo5/E4pygV7psQHC35KmKu4UMMXdNaXqHIryn3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kETl2wPeam5Tq9ymc0MVnFjzJ/BGx0L0AbuhBptAmYZzZCfpTqs7CGLOl3E/iIh9R
	 FyG38gCBC2YSAjGC7s78Gk/XEY/hxVYVzhcD5SDsnjheTfWhGZSuS73aA4Zn7yMkhE
	 jzisI2ApoFvSHvHWWr5IbWfqpTYTIIBUPEkGH0pmH8JWu1YZMtbQb7fZWWA4wP6K5H
	 or30Rp6UL5ryASoJH4tcgVU/RMjFXM5HNahY+TkI4cUTqDZ/XXBZmuVddU97Wgf6K/
	 2GQXx5rT16cxZ2e71hze64fcMhnErCsCNjxl4Jsv6mjdwMIKQQGxincTMTCUW97AkI
	 bdqPovMpHwwLg==
Message-ID: <sashiko-outbox-258171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: rt712-sdca: register mute and mic mute LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261209063049.4165404-1-chris.chiu@canonical.com>
References: <20261209063049.4165404-1-chris.chiu@canonical.com>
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
Date: Wed, 09 Dec 2026 06:51:55 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ASoC: rt712-sdca: runtime PM deadlock in rt712_sdca_io_init()
  via LED apply
- [High] ASoC: rt712-sdca: use of destroyed gc_lock on devm LED
  unregister
- [High] ASoC: rt712-sdca: wrong -ENOENT check for missing LED fwnode
  properties
- [High] ASoC: rt712-sdca: runtime PM deadlock in rt712_sdca_io_init()
  via LED apply
- [Medium] ASoC: rt712-sdca: unmet LEDS_TRIGGERS dependency in
  SND_SOC_RT712_SDCA_SDW
- [Medium] ASoC: rt712-sdca: race on led->brightness and hw_init in LED
  callbacks
- [Medium] ASoC: rt712-sdca: LEDs bypass gpiolib ownership and duplicate
  pin check
- [Low] ASoC: rt712-sdca: active-low LED glitch from
  direction-before-value write
--

commit f0596cc34663c1a3b3e9f5a13e6beaae9bc0d248
Author: Chris Chiu <chris.chiu@canonical.com>

ASoC: rt712-sdca: register mute and mic mute LEDs

This commit adds mute and mic mute LED class device registration to the
RT712 SDCA codec driver based on vendor properties in the SDCA function
expansion node, driving the LEDs via the codec's GPIO3 and GPIO4 pins.

> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index bc3f6a51cf7dd..118ea7696450d 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig
> @@ -2012,6 +2012,8 @@ config SND_SOC_RT711_SDCA_SDW
>  config SND_SOC_RT712_SDCA_SDW
>  	tristate "Realtek RT712 SDCA Codec - SDW"
>  	depends on SOUNDWIRE
> +	imply LEDS_CLASS
> +	select SND_CTL_LED
>  	select REGMAP_SOUNDWIRE
>  	select REGMAP_SOUNDWIRE_MBQ

[Severity: Medium]
Does selecting SND_CTL_LED unconditionally cause an unmet direct dependency
warning when CONFIG_LEDS_CLASS=3Dn?

SND_CTL_LED selects LEDS_TRIGGERS, which depends on LEDS_CLASS.  Because
LEDS_CLASS is only implied here, enabling SND_SOC_RT712_SDCA_SDW with
CONFIG_LEDS_CLASS=3Dn triggers a Kconfig unmet dependency warning (breaking
KCONFIG_WERROR=3Dy builds).  Using "select SND_CTL_LED if LEDS_CLASS" or
"imply SND_CTL_LED" avoids this.

> diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
> index d2ca67390b040..502449e987b33 100644
> --- a/sound/soc/codecs/rt712-sdca.c
> +++ b/sound/soc/codecs/rt712-sdca.c

[ ... ]

> @@ -244,8 +246,141 @@ static void rt712_sdca_gpio_init(struct rt712_sdca_=
priv *rt712)
>  	ret =3D devm_gpiochip_add_data(&rt712->slave->dev, &rt712->gpio_chip, r=
t712);
>  	if (ret !=3D 0)
>  		dev_err(&rt712->slave->dev, "Failed to add GPIOs: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +#if IS_REACHABLE(CONFIG_LEDS_CLASS)
> +static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_bright=
ness brightness)
> +{
> +	struct rt712_sdca_led *led =3D container_of(cdev, struct rt712_sdca_led=
, cdev);
> +	struct rt712_sdca_priv *rt712 =3D led->rt712;
> +	int ret;
> +
> +	/* Remember the request to replay it after codec (re-)initialization */
> +	led->brightness =3D brightness;
> +
> +	/* The brightness is applied once the codec is initialized */
> +	if (!rt712->hw_init)
> +		return 0;

[Severity: Medium]
Can concurrent LED updates race with rt712_sdca_io_init() on led->brightness
and rt712->hw_init and leave the LED in a stale state?

rt712_sdca_led_set() runs on leds_wq with no lock shared with
rt712_sdca_io_init() or rt712_sdca_update_status():

sdw status worker                 leds_wq
rt712_sdca_io_init()
  rt712->hw_init =3D true
  rt712_sdca_led_apply()
    b =3D led->brightness (0)
                                  rt712_sdca_led_set(..., 1)
                                    led->brightness =3D 1
                                    if (!rt712->hw_init) // false
                                    drive GPIO ON
    rt712_sdca_led_set(..., 0)
      led->brightness =3D 0         <-- overwrites newer state
      drive GPIO OFF

Without a shared lock, store-load reordering between led->brightness and
rt712->hw_init can also drop an update, and rt712_sdca_update_status()
clearing hw_init on detach can let GPIO writes race with codec
re-initialization.

> +
> +	ret =3D rt712_sdca_gpio_request(&rt712->gpio_chip, led->offset);
> +	if (ret)
> +		return ret;
> +
> +	return rt712_sdca_gpio_direction_out(&rt712->gpio_chip, led->offset,
> +					     (!!brightness) ^ led->active_low);
> +}

[Severity: High]
Can calling rt712_sdca_gpio_request() here ABBA deadlock on rt712->gc_lock
against rt712_sdca_io_init() during codec re-initialization?

rt712_sdca_gpio_request() holds rt712->gc_lock across
pm_runtime_resume_and_get(), which enters rt712_sdca_dev_resume() and waits
5 seconds in sdw_slave_wait_for_init() for slave->initialization_complete:

leds_wq                           sdw status worker
rt712_sdca_led_set()
  rt712_sdca_gpio_request()
    mutex_lock(&rt712->gc_lock)
    pm_runtime_resume_and_get()
      rt712_sdca_dev_resume()
        sdw_slave_wait_for_init()
                                  sdw_handle_slave_status()
                                    rt712_sdca_io_init()
                                      rt712_sdca_leds_apply()
                                        rt712_sdca_gpio_request()
                                          mutex_lock(&rt712->gc_lock)
                                            <-- deadlock until 5s timeout
                                    complete_all(&initialization_complete)

Because sdw_handle_slave_status() only signals initialization_complete after
rt712_sdca_io_init() returns, the resume fails with -ETIMEDOUT and stalls
the SoundWire status worker.  rt712_sdca_gpio_request() and
rt712_sdca_gpio_direction_out() should not hold gc_lock across
pm_runtime_resume_and_get() if gc_lock is also taken from
rt712_sdca_io_init().

[Severity: Low]
Does calling rt712_sdca_gpio_request() before
rt712_sdca_gpio_direction_out() briefly flash active-low LEDs on boot and
link reset?

After reset, RT712_HDA_GPIO_SET_CTL bits 3 and 4 default to 0.
rt712_sdca_gpio_request() enables the pin and sets
RT712_HDA_GPIO_DIRECTION_CTL to output before rt712_sdca_gpio_direction_out=
()
writes 1 to RT712_HDA_GPIO_SET_CTL, momentarily driving the pin low when
initializing an active-low LED in the off state.

> +
> +static int rt712_sdca_led_register(struct rt712_sdca_priv *rt712, struct=
 rt712_sdca_led *led,
> +				   struct fwnode_handle *fwnode, const char *prop,
> +				   const char *label, const char *trigger, bool active_low)
> +{
> +	struct device *dev =3D &rt712->slave->dev;
> +	struct led_init_data init_data =3D {
> +		.devicename =3D "platform",
> +		.default_label =3D label,
> +	};
> +	u32 pin;
> +	int ret;
> +
> +	ret =3D fwnode_property_read_u32(fwnode, prop, &pin);
> +	if (ret)
> +		return ret;
> +
> +	if (pin < RT712_GPIO_FIRST_PIN || pin - RT712_GPIO_FIRST_PIN >=3D rt712=
->gpio_chip.ngpio)
> +		return dev_err_probe(dev, -EINVAL, "%s: unsupported GPIO %u\n", prop, =
pin);

[Severity: Medium]
Should the LEDs claim their GPIO lines through gpiolib and reject duplicate
pin assignments?

Calling rt712_sdca_gpio_request() and rt712_sdca_gpio_direction_out()
directly leaves GPIO3 and GPIO4 free on /dev/gpiochipN, so userspace or
another consumer can request and toggle the same pins concurrently without
receiving -EBUSY.  In addition, nothing rejects firmware assigning the same
GPIO pin to both speaker-mute and mic-mute LEDs, which lets both register
and fight over one pin.

> +
> +	led->rt712 =3D rt712;
> +	led->offset =3D pin - RT712_GPIO_FIRST_PIN;
> +	led->active_low =3D active_low;
> +	led->cdev.max_brightness =3D 1;
> +	led->cdev.brightness_set_blocking =3D rt712_sdca_led_set;
> +	led->cdev.default_trigger =3D trigger;
> +
> +	ret =3D devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
> +	if (ret)
> +		led->rt712 =3D NULL;

[Severity: High]
Does devm_led_classdev_register_ext() use a destroyed rt712->gc_lock during
driver unbind?

__device_release_driver() runs rt712_sdca_sdw_remove() before
devres_release_all().  rt712_sdca_sdw_remove() calls
pm_runtime_disable(&slave->dev) and mutex_destroy(&rt712->gc_lock) while
rt712->hw_init is still true.  When devres teardown later invokes
led_classdev_unregister(), it sets LED_OFF and flushes set_brightness_work,
causing rt712_sdca_led_set() -> rt712_sdca_gpio_request() to lock the
destroyed mutex and call runtime PM on the disabled device.

> +
> +	return ret;
> +}
> +
> +/* Look for the LED GPIOs in the SDCA function expansion node */
> +static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
> +{
> +	struct device *dev =3D &rt712->slave->dev;
> +	bool mute_done =3D false, micmute_done =3D false;
> +	bool active_low;
> +	int ret;
> +
> +	device_for_each_child_node_scoped(dev, function) {
> +		struct fwnode_handle *ext __free(fwnode_handle) =3D
> +			fwnode_get_named_child_node(function,
> +						    "mipi-sdca-function-expansion-subproperties");
> +		if (!ext)
> +			continue;
> +
> +		active_low =3D fwnode_property_read_bool(ext, "realtek,led-active-low"=
);
> +
> +		if (!mute_done) {
> +			ret =3D rt712_sdca_led_register(rt712, &rt712->mute_led, ext,
> +						      "realtek,speaker-mute-led-pin",
> +						      ":" LED_FUNCTION_MUTE, "audio-mute",
> +						      active_low);
> +			if (ret !=3D -ENOENT) {
> +				if (ret)
> +					dev_err(dev, "Failed to register speaker mute LED: %d\n",
> +						ret);
> +				mute_done =3D true;
> +			}
> +		}
> +
> +		if (!micmute_done) {
> +			ret =3D rt712_sdca_led_register(rt712, &rt712->micmute_led, ext,
> +						      "realtek,mic-mute-led-pin",
> +						      ":" LED_FUNCTION_MICMUTE, "audio-micmute",
> +						      active_low);
> +			if (ret !=3D -ENOENT) {
> +				if (ret)
> +					dev_err(dev, "Failed to register mic mute LED: %d\n",
> +						ret);
> +				micmute_done =3D true;
> +			}
> +		}
> +
> +		if (mute_done && micmute_done)
> +			break;
> +	}
>  }

[Severity: High]
Can fwnode_property_read_u32() ever return -ENOENT when a property is
absent?

Across ACPI, DT, and software nodes, missing properties return -EINVAL, not
-ENOENT.  On the first expansion node without these vendor properties, both
checks treat -EINVAL as a failure, log spurious dev_err() messages (-22) on
unaffected platforms, set mute_done and micmute_done, and break out of the
loop without scanning remaining SDCA function nodes.  Checking
fwnode_property_present() before reading distinguishes an absent property
from an out-of-range pin number (-EINVAL).

[ ... ]

> @@ -2149,6 +2284,9 @@ int rt712_sdca_io_init(struct device *dev, struct s=
dw_slave *slave)
>  	/* Mark Slave initialization complete */
>  	rt712->hw_init =3D true;
> =20
> +	if (IS_ENABLED(CONFIG_GPIOLIB))
> +		rt712_sdca_leds_apply(rt712);
> +
>  	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);

[Severity: High]
Does calling rt712_sdca_leds_apply() inside rt712_sdca_io_init() deadlock
runtime PM resume on every SoundWire codec re-initialization?

On re-initialization (first_hw_init =3D=3D true), rt712_sdca_io_init() does=
 not
call pm_runtime_set_active(), so slave->dev is still RPM_RESUMING or
RPM_SUSPENDED when rt712_sdca_leds_apply() -> rt712_sdca_led_set() ->
rt712_sdca_gpio_request() calls pm_runtime_resume_and_get():

CPU0 (ALSA resume)                CPU1 (sdw status worker)
pm_runtime_resume_and_get()
  rpm_resume() [RPM_RESUMING]
    rt712_sdca_dev_resume()
      sdw_slave_wait_for_init()
                                  sdw_handle_slave_status()
                                    rt712_sdca_io_init()
                                      rt712_sdca_leds_apply()
                                        rt712_sdca_gpio_request()
                                          pm_runtime_resume_and_get()
                                            rpm_resume()
                                              <-- waits for RPM_RESUMING
                                    complete_all(&initialization_complete)

CPU0 times out after 5 seconds with -ETIMEDOUT and resets slave->dev to
RPM_SUSPENDED, waking CPU1, which then retries rpm_resume() and invokes
rt712_sdca_dev_resume() on itself for another 5-second self-deadlock per
registered LED.  On each -ETIMEDOUT, rt712_sdca_gpio_request() also jumps to
io_error: and calls pm_runtime_put_autosuspend(), underflowing the runtime
PM usage count.  rt712_sdca_leds_apply() should program the GPIO registers
directly without calling pm_runtime_resume_and_get().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209063049.4165=
404-1-chris.chiu@canonical.com?part=3D1
