Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228442;
	b=Gi7b0KtoBIKpRhbS+Bs5UAkOVad0rxZ4Mz++UedrI37hy+ewcSjaiTdzDyQEyBiZ9Byb
	 AQJUtjcr+8cvscFmIleSICThxwR1GvP5tyL3oYdnj3+ZXstRH48TbkIebb69vdRlApZyj
	 XGwrE127FFEE4sDWz2DK4b11tK08SCZ1bbHYTu4f29v2c/eFvQXXy1T/8ioKBPeaNOamj
	 bH2gvpUbzKvlcRF4RtIBDgYr0hGyFnN9BmKjcxDcpYxpttt1yfX9cJjM1LK8p29O3NcpZ
	 XKXD0LkneHKZY19Fu3V7LXDmFmKjfloxMvwwLlSn2e9q1RrdHEmT0NVNxls6eIgSTIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228442;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+EDz6EPCfQ3HveqMPlONbK9J6aVyiqC1riYSHI9xJeA=;
	b=UO6rqlc5+yCfIlsWbnNvBSd6UPFbBPcE6EsfUOlux4FWZp/HO65lUBCk0+UDpmQOCYqd
	 HobbNR//ckZkEbohKddkJ3N4pmi75rQ1+MO2aCHUT7KxL5z2aRZDAsfLmx1rmXwKBakP1
	 cZc26LsZiKjxf/rI93L4u9Kj/2A9ox/+YpVmoYhk1gmPpGRBbwrAZ10PVdbphiuL+6E9H
	 tRK5saslHJQdTnnHbLyuAZ7nfrSlfGWdKw6m5vw1rsStUQKKMt4Le2LBTyb1p5t06uMUW
	 69MVoUQlChSqhWPAbJp946zrGiIB/SGa/vFszts5h3Za0hVASjm4NJ8H//5rW7CI0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuuPrHQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B10C8606A31A;
	Wed,  2 Dec 2026 16:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuuPrHQ7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 94D591F000C1;
	Wed,  2 Dec 2026 16:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228442;
	bh=+EDz6EPCfQ3HveqMPlONbK9J6aVyiqC1riYSHI9xJeA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YuuPrHQ702ZV+qQTGFYR0UywI+Ryw26Ce2tZwAR0Zb86mI8c5Zhk/ravtp/dSOGZX
	 HRvI82RHra5Zk2Hzp30xO4NWEpWFfMaHG04p3sKy1RsO9BKCw8zc2AeLXwPLgpKT90
	 PbzGGIalL5BwfVGkrLIKn7GBQTqNYMl5EGzIdpxCwrn9IV0PYqpv6lF7ANSkI1BSvb
	 ARwLI4+o6fKw4Ks02m2dypYHieh8LbO9khxVUi0oLQvkFHbOFEcGhmYDqjSOt0/sjA
	 9QhwELpqEy3WM9lccd2StuFnnZpf7X29zGcufdc1n4rtanofWnWa94715Hm+lWIuEN
	 6izuheVB/PJRA==
Date: Wed, 2 Dec 2026 17:20:38 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: birk.skyum@pm.me, linux-kernel@vger.kernel.org, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] reset: gpio: Keep reset-gpio device under the GPIO
 controller device
Message-ID: <eifiq3wdwijohfyyjhqpixgx5tr45euddqqqmu7ykbc7zemntz@vls7url3vcvj>
References: <20261201-reset-gpio-parent-devlink-v1-1-5195e8b377c4@pm.me>
 <618fb869a169e5783a0e079f33db512b17b094ce.camel@pengutronix.de>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <618fb869a169e5783a0e079f33db512b17b094ce.camel@pengutronix.de>

On Tue, Dec 01, 2026 at 05:57:36PM +0100, Philipp Zabel wrote:
> On Di, 2026-12-01 at 17:28 +0100, Birk Skyum via B4 Relay wrote:
> > From: Birk Skyum <birk.skyum@pm.me>
> > 
> > reset-gpio auxiliary devices are persistent subsystem devices that are
> > never removed, but they are created as children of the GPIO device
> > (gpiochipN). That GPIO device is unregistered whenever the GPIO
> > controller's driver unbinds and recreated when it binds again.
> > 
> > On a Lenovo Yoga Slim 7x (X1E80100), the WSA884x speaker amplifiers
> > share reset GPIOs on the LPASS LPI pin controller. Because that
> > controller depends on clocks supplied by the audio DSP, it unbinds and
> > rebinds whenever the ADSP restarts (such as after crash recovery,
> > driver reload, or resuming from hibernation). The reset-gpio auxiliary
> > devices are then left attached to the deleted GPIO device, subsequent
> > probes fail with "really_probe: driver_sysfs_add failed", the speakers
> > never acquire their reset line, and the sound card cannot return.
> > 
> > Parent the reset-gpio auxiliary device under the GPIO device's parent
> > (the GPIO controller device, which persists across driver unbind/rebind)
> > when available, and add a DL_FLAG_AUTOPROBE_CONSUMER device link to it
> > so the reset-gpio driver unbinds with the controller and probes again
> > once it returns. Tested on a Lenovo Yoga Slim 7x across ADSP reloads
> > and five consecutive hibernation cycles.
> > 
> > Fixes: 46dae84a90f9 ("reset: make the provider of reset-gpios the parent of the reset device")
> > Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> > ---
> >  drivers/reset/core.c | 28 +++++++++++++++++++++++++---
> >  1 file changed, 25 insertions(+), 3 deletions(-)
> > 
> > diff --git a/drivers/reset/core.c b/drivers/reset/core.c
> > index 38e189d04..09bb7784c 100644
> > --- a/drivers/reset/core.c
> > +++ b/drivers/reset/core.c
> > @@ -1015,7 +1015,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
> >  	struct property_entry properties[3] = { };
> >  	unsigned int offset, flags, lflags;
> >  	struct reset_gpio_lookup *rgpio_dev;
> > -	struct device *parent;
> > +	struct device *gdev_dev, *parent;
> >  	int ret, prop = 0;
> >  
> >  	/*
> > @@ -1070,9 +1070,20 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
> >  	}
> >  
> >  	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
> > -	parent = gpio_device_to_device(gdev);
> > +	gdev_dev = gpio_device_to_device(gdev);
> >  	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
> > -	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
> > +	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", gdev_dev->fwnode, offset, lflags);
> > +
> > +	/*
> > +	 * The reset-gpio device is never removed, but the GPIO device goes
> > +	 * away whenever the GPIO controller's driver unbinds, for example the
> > +	 * LPASS pin controller when the audio DSP restarts. A reset-gpio
> > +	 * device left under the old GPIO device can never bind again
> > +	 * ("driver_sysfs_add failed"). Put it under the device that provides
> > +	 * the GPIO controller instead, which stays, and link it to that
> > +	 * device below so it follows the controller's driver.
> > +	 */
> > +	parent = gdev_dev->parent ?: gdev_dev;
> >  
> >  	/* Not freed on success, because it is persisent subsystem data. */
> >  	rgpio_dev = kzalloc_obj(*rgpio_dev);
> 
> This part is already covered by [1].
> 
> [1] https://lore.kernel.org/all/20261026-b4-reset-gpio-parent-to-gpio-controller-v1-1-11549e6ea930@oss.qualcomm.com/
>
> Could you test if that fixes your issue?
>

Cc'ing Abel.

Abel: do you plan to follow up on your patch (squash it with Tyler's?)
and address my comments wrt the commit message wording?

Thanks,
Bartosz
