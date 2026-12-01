Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119756;
	b=A0M58Mo5bWmEUBbVN+4RG8D5SmVQ3Sn6ZX9irtAI7KFqYyM0K86xMZ/am2tqWzXpPIpB
	 MGXEV6yEySIMSRHRBxztSBSeUgkvamOeQ73DZlK5Ho5A/na/+jvQ0jrxGP9X3yREn+TQo
	 fH9+uLvk2qDQ5jPlYffj7QwWDtC1ZF6tV6TmDZLyakECfk7xGQVndiztQvEwgJYBUFX6r
	 pgdunD8Jb/7izVynOiqHslMI2rxYUSDdRZZ0rzUDyNTstbtufE5NkALcjryROdky7obRC
	 pS/ymYBAmIAL2L7I8uNFBv2a9CpQWcSMHAvrAi33GIoQix7GQs4f7vglPm6DTE07WFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ugbrao26jtWl7edINeM79pvpDuCPfV9cWoiy+GyylB4=;
	b=G3cAdmk+wHTU+4/9zzAkvopMQl0FEQSNxwccjVUzubKenSkkAGte0X4i9xWuZ+hlWSu+
	 8fttUMw1ZxFkk0iT9vYYRu8M26ekRBJ5RrAW2mKfndxv+Cd3BMeSipFpJb3LkVSmpCxLG
	 NuRSixKjCQEAMsVs9+0+183CFoxK1dC2lXPeFmsYMvXsNeP0m1pn1yiBa0JMSfi7Q4hDd
	 HJaj1J4iZBebjwNFjV5Y28iGHA8qmEw9j9e1cuYt1u/YbW4AjEg9jOyUXEn7UWjgoP+NM
	 +cJWaLWPSGwvp1QxR+1iGbaoJNqx2RNS0LywZ7RfP+JMrxQsGtJHq6+4J8orLHjc2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=punP17tx;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A1A606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 10:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=punP17tx
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-14394530ec6so7007909c88.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796119754; x=1796724554; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ugbrao26jtWl7edINeM79pvpDuCPfV9cWoiy+GyylB4=;
        b=punP17txnRYlpZ51D8kvbRDEWJSgENAq1Dyq5ZpxaQX21yFqUNhaG3HWHuJJxmBgGS
         qNIz43hqMlWD4HHq+F5p9ccUGUlo/OQku7Yx96OT7iPsDMJL9ud/4G+5rKKsLqnFu6AH
         gbv+efK96e1Q23+JhFDnq0fqzAlJxH/MGdkRweF/qHv9Em1ETLS/iBvCtBNJewMFhsdg
         femkdMWgd1u5pfWh6MfmjQSfnib/hAXyPrgafJr+M0s4IOSFdv4RX88q8kLSYY0tx+0I
         M8h/Da5p4u2cAV+Vt4W6LUdOgSoFkMmIoSdZG/CIEQ7A188kYSS+2uG5RLoupDp+y06Q
         EfEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119754; x=1796724554;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ugbrao26jtWl7edINeM79pvpDuCPfV9cWoiy+GyylB4=;
        b=EH/hASoDlvk6J+gA9iDhCncQfilU49G3YXqUUfFCtCVb2Txq0gh3kQJ/GQjd7ceIvj
         XfFavbQEfoM416rFQJSv5lC4bEBRR6O3vrJTtfBG9fiMBzUShTIJXjSlaERvq5OFu2OZ
         GyMH95/oMqx6FGUfw6jgH3zI7pHL4g1h187tk/Dsq8JUZ94Vqt2w2SIz8fVaqnMXX2gk
         TzjXvuUZpU0ARTeDm4kJG/zXS0m9ELZYXO1MqESY/F3xpoPAi1XSRiyWqEzWm4Y5+AhX
         MEJlBWtI2Pdsp7RsBDtS6etNLeiyxwJZQRHHqJsY09It34PNv6HCvtqN/u/vt4CkuZVG
         LuIQ==
X-Forwarded-Encrypted: i=1; AL+hErFXqyIJ825zzmHJsA2N4kuVBoxisKLCPl/H/FJ5GlFQf47v8wjRI2TgDd4/KKrK4VeDV/+IxnsKQe5V@vger.kernel.org
X-Gm-Message-State: APuU4Z9y+AwJfF0z5O02yVK4rIqhARo7/wve4TLOubkE63h0Ox4VpImT
	49b0HFjHLvltQrBVhIyiKYxqnVpq7lkaI4/HWjUd7apSQyYycTlFwde/zq9yjEP48zA=
X-Gm-Gg: AZFdTZde3CsN5m/6aDGSQWp1bZ6zsvSGEq8QreaW26PAV+mpt7TbUh+qR2khsVAaAC8
	z8kQbdBSLNM7KM/1s08/pKQCP9RKc+D4onrtRdFVvIdsYwRIaEJdNfkTDQq8hk/xoJO/usB1cLR
	51luLH4LwGQqmfURVXNNGWDVe5QSJkefPTJ1p+GLGQGADrjeC1SkjVyAO3W0r5Oj22mvmn7lmBp
	KXnYr5EAcQw2EgG/RshUSmYgwhriFfhAaeOB7YYUaZ45mnjZnXjvLXEPMrWWxq/2dXHov+/gQpy
	qkjq7/s7/I+M1IOiPApla7Eim4N/7Pp/UvFfR2gtsIc1FQmVSJk4jn7z1nEPiojU+hybex6sKJg
	680JR3EpjZhIVy4VGlh6/FTCdCuKLZYWwOn1CVN5EgC565hV5KNicADDEZ4lTA/ARwkqEZe8d77
	k3bhDP6+jgXb6qZsSqqreSVoroQMK8WCwsH5egE6fXMu6A07D9K1yXT2BIaVk01EKT5T7B8voJT
	6Q+s9WeP+dQSOsGfepjs4aT8UjQ8nlnQyEKcFDzyXwhOkHudQKRe6R95J3YTLt2lO7mPonUXwYV
	/CYnC9/+SbxAd5L+xZPgbX4/MA/g3VQr4EjtFjTsjqnVPKJ96Q==
X-Received: by 2002:a05:7022:171c:b0:1b3:af3a:e793 with SMTP id a92af1059eb24-1b556590ba4mr31622283c88.0.1796119753749;
        Tue, 01 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm81673289c88.15.2026.12.01.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:09:12 -0800 (PST)
Date: Tue, 1 Dec 2026 15:39:10 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Peng Fan <peng.fan@linux.dev>, Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <aw6cxn2LWk3VG-7Q@vireshk-B250M-D3H>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
 <aw59ALssPmsvA4Wq@vireshk-B250M-D3H>
 <riyteksicitaadtm2a7y6t6vttb3bn4hntybc5pnvv4p7lw2fi@6duz2m7xhjgp>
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
In-Reply-To: <riyteksicitaadtm2a7y6t6vttb3bn4hntybc5pnvv4p7lw2fi@6duz2m7xhjgp>

On 01-12-26, 10:50, Bartosz Golaszewski wrote:
> On Tue, Dec 01, 2026 at 01:23:36PM +0530, Viresh Kumar wrote:
> > On 01-12-26, 13:21, Peng Fan wrote:
> > > From: Peng Fan <peng.fan@nxp.com>
> > > 
> > > Use the scope-based cleanup API to replace the manual lock/unlock pairs
> > > and the goto-based error paths:
> > > 
> > >  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
> > >    whole function and scoped_guard(mutex) covers the virtqueue add/kick
> > >    section, so the error paths can return directly instead of jumping
> > >    to an unlock label.
> > >  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
> > >    around the disabled/masked/queue_pending updates.
> > >  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
> > >    guard(raw_spinlock) with direct returns, dropping the 'ignore'
> > >    variable and the unlock label.
> > >  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
> > >    raw_spinlock_irqsave class.
> > > 
> > > No functional changes.
> > > 
> > > Signed-off-by: Peng Fan <peng.fan@nxp.com>
> > > ---
> > 
> > Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> >
> 
> Hi Viresh, please try to drop unneeded context from your replies,
> there's really no need to quite the entire patch.

Sure Bartosz.

I normally drop the extra stuff for longer patches and reply below SOB, but
for shorter patches I reply at the end :)

This one could have been dropped though.

-- 
viresh
