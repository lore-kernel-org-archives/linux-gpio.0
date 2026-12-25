Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163776;
	b=sCkv0P/zYUG/H6wZLKmbHDyO41hqtxw0SsaZuhYbOeR+FhZCZcD5rYX+skg3swrtbcP+
	 2btuaEOGk5NUy/7OnQK0VaaSWS2fGXwG37wi7ferWdNZl/i6hnnMAgTXmcsp7LO9YZvBs
	 Id2eGhpBDpKevR3AfeI4EWXL8+P5tetnNDLn9HKaxhdRJz69bHmWlP0gzwXLbODDVcTHN
	 sjaJ8H86ErtGUDlQ77IKdTX6gpogM2zU3vwA9jurdGqYQ0EDy0a3Bms4RJWuFPhoC1Its
	 2qK4iCclfJw3wlWCqRSswOrel2CfO0hpxro9dtR+fsPNlV/rm+YSTw1CJy8dgwiXBrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O0XlFPSTYBf1RIMMjw+2QbxBH1NHqE+u9eksD9CriQs=;
	b=rVBRludAlbUZ3BBy2C2BSxbXWHaVosq1/rFwYQcuahE1yTxECrEgeh0JS6vlFG3KKgRP
	 4vZAfJQkR5t9gZh6dLidMdnu7tCt0uM/dY+nTV7OdcbABRR/mIyK2l1r7M/kMDk1L6NWk
	 RkNVbPe5x+iatW2A//dIJmrIKaKjxz8JoX2YpFJUbRy1J/9BcJeSkJkX5TTWJXgktiFev
	 xFzBqmAT8O5K2eITGObqh2q3wMBzhGx296ttu4PcPskFyE/hc6DqEyh6M6XyYSNQDHE1w
	 BsWchqtExjkOsGze2zE0VwtOo9sr7mCCBYKv4bbLBQGkmpypZGipZioewM9SOVQnHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5zk1OwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAF2606A31A;
	Fri, 25 Dec 2026 01:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5zk1OwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841BA1F000DB;
	Fri, 25 Dec 2026 01:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163775;
	bh=O0XlFPSTYBf1RIMMjw+2QbxBH1NHqE+u9eksD9CriQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V5zk1OwFPnStXir0XU+UCiuyqYS0iIgAVMAoT89vt0K2AZV/H/kBvVypNjdLU6EP4
	 U0d3KJk7X7bAje/XoZqVRVGnLhc4uUO5r1FlzswzNmW2Ii25x93BDug2wcFclrMoZR
	 eE5kOAYYZVPidtz3pMCu9uiqU9E6YV/AEuBX7+8l8oZShOJjP7mdi3F0w2lnJd8J7u
	 D0yeIVFXn/xGUYuKgQDYVNDlUZNdZVAspdgBEJNcTPki0l81yBugDT8GeEcOZyk3L2
	 oESKVMDkhr1usxIMjEfr/gF/fSo84mAQ7VrPD2dCszRQE/NgdwypMXyEMrQkfBguZF
	 gdU5TNFnlhWgg==
Message-ID: <sashiko-outbox-287840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] gpio: waveshare-dsi: Power off the Freenove
 panel on shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhentao Lin" <173039613@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_8BC3A3DCD512E379B17DDA035AFFE60D0B05@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
 <tencent_8BC3A3DCD512E379B17DDA035AFFE60D0B05@qq.com>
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
Date: Fri, 25 Dec 2026 01:56:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: waveshare-dsi: race between waveshare_gpio_shutdown()
  and active callers
--

commit 34ef11616ea03b14497f38ae092cd21a6a705ef9
Author: Zhentao Lin <173039613@qq.com>

gpio: waveshare-dsi: Power off the Freenove panel on shutdown

This commit adds an I2C shutdown handler to power off the PWM, touch, and
LCD outputs on the Freenove panel variant before reboot or shutdown.

> diff --git a/drivers/gpio/gpio-waveshare-dsi.c b/drivers/gpio/gpio-wavesh=
are-dsi.c
> index 781f4b38c79c4..f33c87a127bdd 100644
> --- a/drivers/gpio/gpio-waveshare-dsi.c
> +++ b/drivers/gpio/gpio-waveshare-dsi.c

[ ... ]

> @@ -250,9 +251,25 @@ static int waveshare_gpio_probe(struct i2c_client *i=
2c)
>  	return PTR_ERR_OR_ZERO(bl);
>  }
> =20
> +static void waveshare_gpio_shutdown(struct i2c_client *i2c)
> +{
> +	struct waveshare_gpio *state =3D i2c_get_clientdata(i2c);
> +
> +	if (!state->info->power_off_on_shutdown)
> +		return;
> +
> +	guard(mutex)(&state->pwr_lock);
> +	state->poweron_state =3D 0;
> +
> +	waveshare_gpio_write(state, REG_PWM, 0);
> +	waveshare_gpio_write(state, REG_TP, 0);
> +	waveshare_gpio_write(state, REG_LCD, 0);
> +}

[Severity: Medium]
Can concurrent backlight or GPIO updates turn REG_PWM, REG_TP, or REG_LCD
back on during or after waveshare_gpio_shutdown()?

waveshare_gpio_update_status() calls waveshare_gpio_set() and then writes
REG_PWM without holding state->pwr_lock:

CPU0                                CPU1
waveshare_gpio_update_status()
  waveshare_gpio_set(...)
    lock(&state->pwr_lock)
    ...
    unlock(&state->pwr_lock)
                                    waveshare_gpio_shutdown()
                                      lock(&state->pwr_lock)
                                      waveshare_gpio_write(..., REG_PWM, 0)
                                      waveshare_gpio_write(..., REG_TP, 0)
                                      waveshare_gpio_write(..., REG_LCD, 0)
                                      unlock(&state->pwr_lock)
  waveshare_gpio_write(...,
      REG_PWM, brightness)          <-- overwrites REG_PWM

In addition, device_shutdown() does not freeze userspace or kernel threads,
and waveshare_gpio_shutdown() releases state->pwr_lock without latching a
shutdown state.  A caller waiting on state->pwr_lock or arriving afterward
can still write non-zero values back to REG_TP, REG_LCD, and REG_PWM.

Either race leaves the panel and shared touch supply powered across reboot,
allowing the touch controller to hold SDA low on the next boot.

Latching a shutdown flag under state->pwr_lock in waveshare_gpio_shutdown()
and checking it under state->pwr_lock across both waveshare_gpio_set() and
the REG_PWM write in waveshare_gpio_update_status() would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DE2C9B9ED1D=
A7F3C68F4DDDFD630CCCAD909@qq.com?part=3D4
