Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002542;
	b=S27DMfLKqI7OYZPZnET2M6Vjc4tty5egg9TSIiREfREKNOAm4rGsb8FgL2F9YnJLBvRA
	 zW5fe05gR6Xi+x5i7IEUccS8vSl2l/IVhfRjJPqmAJSNvNt1+w/I3T+fJMaAopkkg0mxq
	 CCnpEHid78r24ark0g05pVoE0+/w2tbPfVNRo4T2Lv3HlH4uTZ4fh5Ja40krozsT1lCk0
	 7W71YJov3QVpSKcx5qzzAsveAO/vuflb7PZRSodlfq0XmHDcodnlJjgutRNcO24YZ49db
	 5DKDCl8y5uAm37D8YMHliUbgLR2kzIwt8Dsmx5NSTF8+Ua0X6wmq+dmXXlv9aw8Y36A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
	b=LBoephadAM0B0Xh2hDQV+GD3nk5gFjyPud1UIo7s3VMBI1AlX3a6PW4BziqNliceYpIq
	 KW2lkZL+HsFYqgyQNPLmNNWk7pTjBnXvCG39u5AHIfoNBCHVzgHs0y51hGTUnPe8VZzBF
	 h/xnetc6Oohpb34LpGyMCHxNTqBSEByQgo78YpaxpvkgyAMLrtiBNShVRZqEalVhi+x6p
	 UFvFUy0meYytEsq7UGwtWI/IETtkDt7gEaP3ySE2pBukOLTU7FIHuXrLEH3I04jW9QPei
	 hoNL0vCovHcYDGLMVJdlrd1v1h4Ln1fU5/22D2WSpaodrrU81xh3+PFAUlgiO01uZZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6wYEweZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BC0606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 15:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6wYEweZ
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso7184627b3.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 07:22:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002541; cv=none;
        d=google.com; s=arc-20260327;
        b=o9eOogjOY6xku98az//mFBQptVpVNKGOPT+pW+3WDTKEHv/2IoGmKQb2ORbLWz0Rrj
         F8KYZQJ0w7p3x1vVU1xnBxc5osEoe+OMy69/MU+KTg/Qf3G5+T6lhIyCv4lZnyw5sVok
         ccXxquyiuX0ITuUiTVUBJMZ58XxJAt2h35EHSyKl9BkAKrbgXtNXvVfMKg8Okn+UXtov
         7Uq2H2YYlrsjhmO6naim6BgokmGufIc1N1emL5dFgRgYTNnDvJhhYcuYXnK2JYvayDeF
         VzuZA7yxf3O5RI2Wc+x+xDyIx52GXfuycWtbbbKoqEzXmrXa6kRngQYJSyL6hQpYF07l
         0bsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
        fh=eQAU3v6aInaZePh7GW8hPvAtPLC8eExd+fuAhcdlJR4=;
        b=EyKh6rjchCpQelhOW36bOBksGISopfXR52IqYQurJVZXcOQXrpYg+WkDTiKH3YAXt+
         8DqgpcvDuRKwbnG77YuqhqTNpdFSvmQGh08A0DUWNBTo1L8fpnCIhBkpjy5DlfW/sc3w
         k46I8dQ8XeyeiZlr6CTBVxUz+JZoJ5phTuYBVgKJnBXS6ryXf+AegvvAs4M8ULzdhudQ
         vLBOhKz4/+s9rswlvXWRB4k2azc2oyuqV1LECO7Zd4yIC/b6NMNTbI8Cso56RqXl/NM+
         WKKv+CmYOEPNzh5ZZH1tND3uuBt6x2CzDdviLeQ/rBXn/nrsKPu7gn+m/OkB+p+EoYbs
         7FYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002541; x=1797607341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
        b=C6wYEweZ6DXZM07EnGp08nH4oohzkZGlXIidhwEwHrRxwINsBu5ePSLYipV3+RZdX1
         ioSbIsXXkzlu/sjDBw/RXKpfeQ8hHhrcF2fEQD2sfkghIqtCi79npzpI8LmvKUuP9x3+
         Pzxa/tEdubZ3YiL6KgaXZsdl+cfyMDDJKSbPntbGDiCHNxWSvavbzxapiq1te7MWiRWF
         dFC+vtoL+kHRW38TqfoHwvIlNn6iqSLRTklG7k4sgbsun8vRFDdSY5wUkbAZrmeTj2v5
         Pguk6BJLHuDCYrsu1mwjBPvSRS0JViFI6x6pZdAA+P2Z7ehfhf+t7O4vJFWVHApPKe7X
         h1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002541; x=1797607341;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
        b=t4G8NSsY3iSYd4t69e8csg0FnoSKXkOe7fBY2aAaVcKTeA/eHV87tUhzJHjm3yd3NH
         W5CzF+GPLym2VToTcLP0bpq+M0zVEiXZEoM6JWZRviD5UUBk7hbS+9xIo+ArzumFlsq2
         e+w6Cd+whgiEacKmVxPsxKpwNRNQ0Cnjk52fHHqdIWmCVTuR6cgZBGh/vUrNMUwouPs2
         FH+QyQLgOHJaAv15KtBfNi/8D+duBtB+xBypPV2Gmun9qzWxzafHvnL8irHTl0uDT3Nb
         4ElUgrhMRcdw1+goH57FW7cjkWI/HvkVtRiCv1fYOc+lYGhdXa0UjYoMnNPfMoiVRZ7z
         /oUA==
X-Forwarded-Encrypted: i=1; AL+hErGUrAkgSG2Sise7RjP5rgzD8xA+TSSdnwa5NZhnaU7zrnNA+Ah1YYyCg0BBGlghjT9+n4yHRpbD8vf9@vger.kernel.org
X-Gm-Message-State: AB4q+uGuOBVnZYnXzryKxOpo3uBUFRcknYqqAjRkQApwI+5x0WPmgxhD
	jCSyT/rO+Q0njUkLuo1luVTwLyc6ssCM+WUOxBoojpf1jbCT+pAxG1mGp99aeRtZ0QGIXeKqkq0
	/HvQJFHxs5vOKpyqV5CxMrFdCJRqy1rA=
X-Gm-Gg: AZFdTZeMg5qj1BqfziGJDMlQrG75sjCbAe1Sw6h83wgVVyK5S+r9GNzJuXT5QTI1HhC
	l2Wi25XDs4yopSUpjNmgZk4plIUeYpWORD9U0wSWeMcwNiwHNKpuOQUcCiPu9E5w+t/R0TvJ/Gb
	Vkei6eyaZjmKYL+XP2o3w0QHlwbSX0lARKeEfcBpow+r1efhGUtigX9xc44YhXtzH0M1e0KqV7T
	dEBzntVFLk+HULl5Dk0En0DDzJMUVbfEfGQmtM3vWTq+q0Q/tziONpaLnaBttCsKOFDmQiY3Ejz
	Ta5HVN8BJrthyxP3SOjG5hc2G4xOD0tPT1UGvb8iPId9Y0+2iDkhJ3iFFPtuBVemmNTSwrxlWVx
	sSdHXbqBNZFmqHZU9Iy2RBlTY4fo8gJQ6K+x3UQY=
X-Received: by 2002:a05:690c:85:b0:8b4:c1ef:9666 with SMTP id
 00721157ae682-8b75eb0d742mr20501007b3.56.1797002541258; Fri, 11 Dec 2026
 07:22:21 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
 <axvppZgAWk_MKeil@ashevche-desk.local> <CANRTNrM2gzqBQnA4wA8Cmm-X9v+zfGyMJVtSWs4A_DonLUQCkg@mail.gmail.com>
 <axwNr4B9ciab97UQ@ashevche-desk.local>
In-Reply-To: <axwNr4B9ciab97UQ@ashevche-desk.local>
From: Timur Mirzoev <timurholcim@gmail.com>
Date: Fri, 11 Dec 2026 19:22:10 +0400
X-Gm-Features: Aa3M54r9pVXseWVxScqrg5EH295P1zuRzEvQ9w6vOGb3icOAA_So6KEk_1-OLAw
Message-ID: <CANRTNrOFiz+DRtuN5cijz53SMhUV7yBZEqfegLY4rFyGFNwV9Q@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, stable@vger.kernel.org, 
	mika.westerberg@linux.intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 04:50:23PM +0200, Andy Shevchenko wrote:
> Can you review and possibly test this one
> https://lore.kernel.org/linux-gpio/20261126104936.GO191152@black.igk.inte=
l.com/
> ? It sounds like the mitigation to the issue you described.

I had a look at it.

As far as I can tell it addresses a different problem: it lets
wake-capable _AEI events run their handler during s2idle and only
wakes up if the handler reports a wakeup. It does not change when the
_AEI interrupts are requested or freed relative to the parent handler,
so it does not close the probe window I described. It also does not
change the probe order in pinctrl-intel, so a stale pad left enabled
by firmware is still dispatched to a NULL domain before the GPIO chip
is registered.

The new path is not exercised on this machine (no _AEI events are
requested), so a test here would only show that nothing regresses. I
can still run it if that is useful.

One note on the patch itself (I may be missing something):
pinctrl-intel enables wake on the parent IRQ in ->irq_set_wake() and
requests it without IRQF_NO_SUSPEND. When a pad fires during s2idle,
the armed parent IRQ is then recorded by pm_system_irq_wakeup() and
intel_gpio_irq() does not run, so pm_wakeup_irq() returns the parent
IRQ rather than event->irq and acpi_gpio_irq_wake() would not match on
Intel without a change like the pinctrl-amd hunk. Mika, is that
intended?

Separately, Sashiko found two windows in my v2 [1]: _AEI pads can be
unmasked before intel_gpio_irq() is installed at probe, and on unbind
our handler is freed before gpiochip_remove() masks the pads. Both
could in theory get a shared parent IRQ disabled as spurious. The v1
approach (mask and clear before requesting the IRQ, original order)
has neither window. Would you prefer v1 (optionally without
->init_hw(), which then becomes redundant)?

[1] https://lore.kernel.org/linux-gpio/sashiko-outbox-263724@kernel.org/

Thanks,
Timur


=D0=BF=D1=82, 11 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 18:50, And=
y Shevchenko <andriy.shevchenko@intel.com>:
>
> On Fri, Dec 11, 2026 at 06:31:07PM +0400, Timur Mirzoev wrote:
> > On Fri, Dec 11, 2026 at 02:16:37 PM +0200, Andy Shevchenko wrote:
> > > Can't we simply register an interrupt after the GPIO controller regis=
tration?
> >
> > Yes, that works and it is simpler. Once devm_gpiochip_add_data() return=
s,
> > the IRQ domain exists and ->init_hw() has already masked and cleared
> > all pads, so the stale interrupt from firmware is gone before the
> > handler can run. I tested it on this machine (warm reboots with and
> > without prior dGPU load, plus s2idle suspend/resume): no NULL-domain
> > dispatches and no hangs.
> >
> > One difference I see: pad interrupts enabled during the registration
> > itself are enabled before our handler is installed. When the driver is
> > a module, gpiochip_add_data() requests the ACPI _AEI events right away
> > (they are only deferred before late_initcall). If the parent line is
> > not shared, that is harmless, it stays masked until we request it. If
> > it is shared with another controller that is already up, an asserted
> > level-triggered pad would be unhandled until we request ours. The
> > window is short, so I don't think it matters in practice, but please
> > tell me if you see it differently.
>
> Can you review and possibly test this one
> https://lore.kernel.org/linux-gpio/20261126104936.GO191152@black.igk.inte=
l.com/
> ? It sounds like the mitigation to the issue you described.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
