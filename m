Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441233;
	b=NA7vHmuShieEafm2pvZsuNc0tqVFHE22eF9EfsqqLTEsk19n5MgD684UL8KKHj7L3ApU
	 Fz6u+hXmIsO3SbtSGLGopwWWNdu/el0lMgYLmjpvenHTDH0gwd0Qbm+58Z5MQ2d6sQz3f
	 pPKnFl4ymCbcfEGKmlY/tCAwfh1HCxK2EsdFPG0MwNC2Xd+DlbctojRec3hELvYILZXZg
	 xZRx2h1EyRM15cF3fwHndlTVDBDXZ8azdOYU+29l3i1hHuox5QVkqCNaLSR7v6bb1bVpt
	 RVt6VWX1Ck9Li6JeZGlQBGJYNO0EpILqE5/20VxCRo5cwZq4vAdNnza0yaJPN+wAe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IoTqT6PpEbFg0s3gN9smpgB1hYKTJCIpk6gvQXvoNUM=;
	b=YkdmMBxWnalRC2tUaUdAdZt7kpYCbS9KJx7JadVSuHkl+C2pdu8PAYIhvxmNqoqoDFK6
	 cfatR5OjKhOYbzvZuqFjRdZowJ5vr9m2RGywKX28RrD3H2nRMBi+byYLT4tnkxuqOqOsr
	 ul8q7Q256jlJ5sSxQNONMBr+gUz2xGtXyH465RbluZZBgUfwNXSQfqHMq04xlHnFz3z10
	 eska4qoFDF5HNjFh434cJoRziqZKBmjqNX1OqEs1EzcX1/2lEHrRqmX8SgI/NL4DLH4HE
	 nf+bVYkaaMkNVjdsyAmG6W/FjMnS3praKeMGqdecSc0JeWZX9hfJrPifp00awWtgPmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjVbjSMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75291606A32F;
	Wed, 16 Dec 2026 17:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjVbjSMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3D81F01562;
	Wed, 16 Dec 2026 17:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441233;
	bh=IoTqT6PpEbFg0s3gN9smpgB1hYKTJCIpk6gvQXvoNUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IjVbjSMPFFolDvvzC9c/iywh4kv2GFsAMdZVXTi+HGZFtJ6SK5HxdaqXsgox2AIzf
	 IWJNc3QLDprDX0/McSXB05WSt4Nkn2nBvxW4vlhyYUm9WjNecqjix+yHWXRXzIo06R
	 WJBGxsV/iF3+M9464GOCuUcaV+YUyhBwn39abcGj5V4NMQFE3lybgFksFKFtjAz2qJ
	 IjRMsEM0jYT7PX+j1dydFtFf1d6Z7AMtib4Qa/1e8Cd3PzynEDfS3DFkpKknp06Hju
	 ItHZzFPpRTX9EwvEgZoUtHfMg7QU1hisvEpZ+c2W2o2pTrVvExIDDNpK1slqw8zYpZ
	 Xp4d71cb3YQNg==
Message-ID: <sashiko-outbox-273581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] pinctrl: k230: Select GPIO mode when a line is
 requested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-2-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-2-e12d4ad43fe9@linux.dev>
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
Date: Wed, 16 Dec 2026 17:13:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pinctrl: k230: k230_pinconf_set_param() returns -EINVAL in
  default case
- [Medium] pinctrl: k230: non-atomic RMW in k230_pinconf_set_param()
  races GPIO req
- [Low] pinctrl: k230: unsynchronized k230_pins[].drv_data writes across
  paths
--

commit 6e0692d8a05e2db8a3704b0fc70777a0a79f7da7
Author: Ze Huang <huang.ze@linux.dev>

pinctrl: k230: Select GPIO mode when a line is requested

This commit adds gpio_request_enable and function_is_gpio callbacks to the
K230 pinctrl driver so gpiolib requests select mux 0 with input and output
buffers enabled, and returns -ENOTSUPP for PIN_CONFIG_PERSIST_STATE.

> diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k23=
0.c
> index 668bb3c4dfbdb..48e9fab6a8d7f 100644
> --- a/drivers/pinctrl/pinctrl-k230.c
> +++ b/drivers/pinctrl/pinctrl-k230.c

[ ... ]

> @@ -356,6 +357,8 @@ static int k230_pinconf_set_param(struct pinctrl_dev =
*pctldev, unsigned int pin,
>  		else
>  			val &=3D ~K230_PC_SL;
>  		break;
> +	case PIN_CONFIG_PERSIST_STATE:
> +		return -ENOTSUPP;
>  	default:
>  		return -EINVAL;
>  	}

[Severity: Medium]
Should the default branch return -ENOTSUPP instead of special-casing only
PIN_CONFIG_PERSIST_STATE?

gpio-dwapb forwards configs through gpiochip_generic_config() into
k230_pinconf_set_param().  gpiolib helpers like
gpio_set_config_with_argument_optional() check for -ENOTSUPP to fall back or
ignore unsupported configs, so returning -EINVAL breaks those paths.

[ ... ]

> +static int k230_gpio_request_enable(struct pinctrl_dev *pctldev,
> +				    struct pinctrl_gpio_range *range,
> +				    unsigned int pin)
> +{
> +	struct k230_pinctrl *info =3D pinctrl_dev_get_drvdata(pctldev);
> +	int ret;
> +
> +	/* Select GPIO and let the GPIO controller drive direction. */
> +	ret =3D regmap_update_bits(info->regmap_base, pin * 4,
> +				 K230_PC_SEL | K230_PC_IE | K230_PC_OE,
> +				 (K230_MUX_GPIO << K230_SHIFT_SEL) |
> +				 K230_PC_IE | K230_PC_OE);

[Severity: Medium]
Can a concurrent k230_pinconf_set_param() overwrite the K230_PC_SEL,
K230_PC_IE, and K230_PC_OE bits set here?

With k230_function_is_gpio(), a GPIO-muxed pin can be requested via gpiolib
while pinctrl_select_state() configures it.  pinconf_apply_setting() runs
without pctldev->mutex, and k230_pinconf_set_param() does a separate
regmap_read() and regmap_write():

CPU0                                  CPU1
pinctrl_select_state()
  ...
  k230_pinconf_set_param()
    regmap_read(..., &val)
                                      pinctrl_gpio_request()
                                        k230_gpio_request_enable()
                                          regmap_update_bits(...)
    regmap_write(..., val)            <-- clobbers SEL/IE/OE

That leaves the GPIO pin misconfigured.  Converting
k230_pinconf_set_param() to regmap_update_bits() closes the window.

> +	if (!ret)
> +		k230_pins[pin].drv_data =3D NULL;

[Severity: Low]
Is this write to k230_pins[pin].drv_data racing with k230_set_mux()?

k230_gpio_request_enable() holds pctldev->mutex, whereas
pinctrl_commit_state() -> pinmux_enable_setting() calls k230_set_mux()
without it.  With k230_function_is_gpio(), both paths can run concurrently
on the same GPIO-muxed pin.

The unsynchronized writes to k230_pins[pin].drv_data race with each other
and with the plain read in k230_pinctrl_pin_dbg_show(), causing a KCSAN
data race and potentially leaving a stale group pointer in debugfs output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zehuang-k2=
30-b4-gpio-v2-0-e12d4ad43fe9@linux.dev?part=3D2
