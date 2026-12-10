Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895370;
	b=j4Qkz19GrQXjOrsV0UaSST6EN2HRyw4bTFypxCRIvbKl6nJW3LtLwuJmyfHP2iNdcyvt
	 YZUeSeIbYGp2gmPM1qwoqaQj//BczCxepg+eK9/zx4i4k7ALhPmwq1N+rguyqVncAJxDV
	 vol52KQzn/0uHDp7Enqx5+NmLu86D9kizIMWr1p7HP6u5Vn9osj2j4g2QXDKwhVG1RGHj
	 jlQ8ZULJfEtoFI0wQZXyjXdomFOC8ZjPPq1UmrkxPzMjiD9/0RwflSWObsDTHTCJdBAyo
	 Mjh9irKka1B/xCJcEk5ivtBUvRtd233aQlQKGTwl73EzyQZL1MHB+IY/GtW1EqMai3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895370;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YSYg6PdgycBPvh1IDZ/kN3lfmMumLP+Ty0dE5GGDx7E=;
	b=wsS9nxc2CbAsAxJVUg8rKVKIS+1kub6/5GlAiAQYyRHo3naL2bjju1EuvM4e5/Mnek/3
	 CQykqSgSpoHqyVtV2uKMwQMYHOPWcEab8C8Ftl4Yrp465yHUHJm3/JzToc/eB+ZJ75KV4
	 SbsvuWkNHa2lWf3fCSnNJEqneCs8XCS1sjNXDc+FfoMyP2ew6ZxSGiLx2y+vKrJjBlWJW
	 RiVRnFkrtgxJctr0cpeoDxbc96IZc1wekib8nE7D5waJVIZtKQE4f2kdMppLA86eh7Urb
	 Xuqyk7cBG17ktFpVMx4V3s0CV8o1ATnx/y/8XViW8Vyy0M/kXfc83UXC5F4E3NY1rFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfw9hYhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD87606A327
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfw9hYhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DA61F00A10
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895370;
	bh=YSYg6PdgycBPvh1IDZ/kN3lfmMumLP+Ty0dE5GGDx7E=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gfw9hYhVqoUnUtfu6fT9zvXOQ2uNT+anMxZCfOL9gHWpW1AWfUh29kQNVDbt69uNH
	 1cMhPfGVK7RXyR+z/a97tCSOPm7Ujf3xB2HjI9zUoZeK8NUgAzAfQp5A0uDaNNtSIh
	 cJPQkXGeXAl4rVycIHfQptSv3GvaAQkMXfEaf/ITHNCFRGsTxPFmIhfkVun0u4KHTR
	 /ZevAs4TeqJy+OvNHRzxqVEGs6faQwgigIMQn4PjKWIyDyn/W3g2SuN0d5JVp+FHkX
	 Lntv0dcVb7kSnT9rWz11DZOfhXwcQKYRqkN4si2/jawsUTFkgHQhmjcGCLTt9V4SDB
	 q5i7VMGiePviw==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so478398e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:36:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVszKgQsYscjE7rOdJOAUW42OM8K+wOy5hvig7qeq7CTL8nO2aHWJlLZ/5BOxPdGPm+zZbcCpMREeG@vger.kernel.org
X-Gm-Message-State: AB4q+uFhRCDHHby+6H2oKva03qrt3f0FfGgH2uYnb+Td7qDH7E9ch/7E
	5FjA/OKU4Ix5P4b9aWm9V3WYUTSzNJYgFzf0+zDDSZcmz5NTtXQkwZiStJbOPHXTTL0IHUgIPcB
	7OwSOg3UMRSQ/l3qG0FRwG4KHV2+fFGc=
X-Received: by 2002:a05:6512:3184:b0:5c0:160:6dae with SMTP id
 2adb3069b0e04-5c3b4bb20f5mr1475567e87.24.1796895368407; Thu, 10 Dec 2026
 01:36:08 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com>
In-Reply-To: <axlxU3dL_SMTyOGo@arm.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 17:35:54 +0800
X-Gmail-Original-Message-ID: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Gm-Features: Aa3M54rOyL0fCynz308kR2SYKP-TbxHNsbcRaKrq_GNvUfZNRuRZbgEGDmRBAvU
Message-ID: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: James Clark <jjc@jclark.com>, Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>, 
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:18=E2=80=AFPM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > I agree. Before this commit, HAVE_SHARED_GPIOS was already selected b=
y
> > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> > > likely in most distro kernels). So I'd expect the BeagleY-AI to hit t=
he
> > > same problem with a 7.3 defconfig kernel.
> >
> > That is true of defconfig, but not of kernels built without ARCH_QCOM
> > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > regression in 7.4.
> >
> > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > with the basic approach; 2/2 does what Johan suggested, dropping
> > generic_subclass so that the driver's probe can defer before the
> > device is configured; Sashiko found no issues; I have been running it
> > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> > not been reviewed by a USB developer, and USB is not my area of
> > expertise.
> >
> > Bartosz and Catalin would rather not revert, Arnd has not commented,
> > and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> > -final. But nothing is queued yet, neither the revert nor the fix.
> > Thorsten, could you help get a decision?
>
> Before deciding on the revert, have you tried setting
> CONFIG_GPIO_SHARED_PROXY=3Dy (default m)? It should remove the wait for
> udev to load it.

I think that would equally work. That is what I did in my local config.

The problem with CONFIG_GPIO_SHARED_PROXY=3Dm is that USB when builtin
scans and enumerates everything, and if say a USB hub has a shared reset
GPIO, then the onboard device driver is going to request that and get
deferred probe. The USB core then fails the whole USB port / parent hub
probe, and retries again (almost instantly). This gives you an USB message
storm and probably never gets to mounting the rootfs to get the shared
proxy driver.

I did send an email asking about this, but no one answered.


ChenYu
