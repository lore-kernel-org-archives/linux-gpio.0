Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741102;
	b=jvW0TaQ89hVKcVoQ0eA4AwXYAXpHR+uFPe7+QOfIRkqMw4w3tox1qZJ4NpxDPqblwXaG
	 TCMc+lJ1RNJNJyvFQ8pmFBDvT+bUqkhKdUxtWif4EU2gdD00Cs9JYTt1OrUfxDnfjmJFc
	 yuZ6dWlYuXgZ1tp2oLBH/cXflOvANGmSNM4RfUIoXFMaaed4JwAGEdAGoGnV1VJOCK0X5
	 JfxKPa7Ll1fHkYC6qu3Cz3TZCDOl6nmLw55JFmJ+mPH1mYn8y7EdJzQgOmdUwuZgNaLeU
	 WuD1qzI2hgxJ7uajgDh9D7B6c2V2ggmVSCazO1H+o+1iN4mFd53ndyyL4SssBb75mDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741102;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BCJQ3dlNlsil8V+FWdgPRUZSl8AfUDngb16XSsSAhDw=;
	b=4aa0xEe+261i6VMmKSkC457eGwipkw2AasDktfJPIX8voBDbtPDR4IQCa95EouyMSeh+
	 Zy7fwhVeYhpNDnQJh+hfH/mdZ8z61ILBHh8TYZWZX6RVTvAfQmyAVizohtwUIoB7Ult61
	 ipsAAsIgPQ7dxQ2+WxgvzJrRKJF1neKYjrRLAQ/LxQ2bWgE0MzHttwePM/g28uBE1DrF8
	 nPur43KTAPEHSZ4GlefN6dgFHb19/DdPbMaiNFDZLMoDKT2cn3T+JONrSX//lB6kAv7DL
	 Jn870wzuyjBbfRoSbLcGf0nXwrfhSYPpF0wBRK65HwTYMKkSczb4US+uZY/HWrKhnmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZg4Q5Qt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0C3DD606A334;
	Tue,  8 Dec 2026 14:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZg4Q5Qt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1146E1F0092B;
	Tue,  8 Dec 2026 14:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741101;
	bh=BCJQ3dlNlsil8V+FWdgPRUZSl8AfUDngb16XSsSAhDw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aZg4Q5QtBLBrO4mboj5zISBCFBUYygCf+v5TAz8Pj7GzyrQWC31ITjGr5sfd/YuDi
	 CVIvmm55EGYYSqqhW8ZwZgMNV7AFkJ5O0uBUbHdtTnrp6Zf2LKaWLPBzCk9aDt7bqA
	 Pmum+T5tUg4f+/cJVSrB6uyFY+LnQypAMmHUDQPfe39A7kdnC+CwPaoJr+9s0lLy9f
	 jgDx03cGZLDgxanMOh9Y4fpFhNdLKPzHd4UI3xEGia3ePL04iDaAtia6uYgkbrsM8k
	 3oyL+w1Nw0kZhqssToXCEjrmwFW5eoCtC6s0FJgHT+vdktoOt44XGrlg5kad9Aw7Bc
	 qq+xLyKVCZygg==
Date: Tue, 8 Dec 2026 15:44:57 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2] gpio: mpsse: return -ENODEV when the USB interface is
 gone
Message-ID: <6flgpiebybh4vajff6jzxit6vvt26x3pnxdmrenqvtsoizdqva@23h3fzx3eyg2>
References: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
 <sashiko-outbox-252555@kernel.org>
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
In-Reply-To: <sashiko-outbox-252555@kernel.org>

On Sun, Dec 06, 2026 at 04:45:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] gpio: mpsse: disconnect() works around devm_gpiochip_add_data()
>   lifetime
> --
> 
> commit 850ff0bfb453a13705a9398ef5b30d88496e9460
> Author: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> 
> gpio: mpsse: return -ENODEV when the USB interface is gone
> 
> This commit adds NULL checks for the USB interface and its drvdata in
> mpsse_bulk_xfer() and mpsse_read(), and takes priv->io_mutex in
> gpio_mpsse_disconnect() while clearing priv->intf and the interface
> drvdata.
> 
> > diff --git a/drivers/gpio/gpio-mpsse.c b/drivers/gpio/gpio-mpsse.c
> > index 61c5ca96314b7..8a74dc5de7eb8 100644
> > --- a/drivers/gpio/gpio-mpsse.c
> > +++ b/drivers/gpio/gpio-mpsse.c
> 
> [ ... ]
> 
> > @@ -731,8 +747,15 @@ static void gpio_mpsse_disconnect(struct usb_interface *intf)
> >  	scoped_guard(mutex, &priv->irq_race)
> >  		gpio_mpsse_stop_all_except(priv, NULL);
> >  
> > -	priv->intf = NULL;
> > -	usb_set_intfdata(intf, NULL);
> > +	/*
> > +	 * The GPIO callbacks hold io_mutex around all bulk I/O, so taking
> > +	 * it here waits for a transfer that already passed the NULL check
> > +	 * and keeps new ones from submitting once the device is going away.
> > +	 */
> > +	scoped_guard(mutex, &priv->io_mutex) {
> > +		priv->intf = NULL;
> > +		usb_set_intfdata(intf, NULL);
> > +	}
> >  }
> 
> [Severity: Low]
> Would tearing down the gpio_chip synchronously in gpio_mpsse_disconnect()
> address the root cause more cleanly than guarding priv->intf with io_mutex?
> 
> Because gpio_mpsse_probe() uses devm_gpiochip_add_data(),
> __device_release_driver() runs gpio_mpsse_disconnect() before
> device_unbind_cleanup() calls gpiochip_remove().  Until then, callbacks can
> still mutate cached gpio_dir/gpio_outputs before failing with -ENODEV.
> 
> Using gpiochip_add_data() in gpio_mpsse_probe() (with priv->gpio.parent set
> to dev) and calling gpiochip_remove(&priv->gpio) in gpio_mpsse_disconnect()
> would drain in-flight callbacks via SRCU and drop the workaround locking and
> duplicated NULL checks in mpsse_bulk_xfer() and mpsse_read().
>

I don't mind either way. YuanZhe: do you want to address it or do you
prfer your version?

Bart
