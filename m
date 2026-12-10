Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896035;
	b=DCeIamWGROjGpeF6GDocR86UaGkMVZFwAzWxOaGScv5NMha+9Qm8yoyo0KrnTlR+SVf7
	 fvHonFyTc1MYnCe7H4G6BnlFXMUPzCQkfFhN/POw64VrX6YH9QaxtlgBgjDb+CuaHqHDb
	 /lLU1oDsTec0mdgToXJLzNn9VwwSrIYIKEvzCUTAwhFga+jNjTuHrjKWePKvXOduNy4R8
	 uPByvbrSL8wNG4CZLb2kmpwjmKd6/aFrlWdHDsvCefSMLAmP0d3BvBujvSgjr4N+fdt6f
	 SMcVJMUmjXf8KBhW+EobeUhB5a+VD98KeeuBkn/PuAoXh82qBui1/hARRy944C/a6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896035;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d252zlJeW28k/sFH/uqU8jyTKHrLke77vcAOIToFG4o=;
	b=33qOvyTTkcw4MNGnu8+yT9lIfZr6Idh9LUT23OHsduZ6LqANeo2V3GhpSTEVjcVWyrpJ
	 ZBtdPh9RZSVGy5Dzu7Dt2nTwOx80KAEFU6tE906Ayf5Cn6GMbiBCqkRAXdP1A4Zn1lblw
	 YN4DhVhOgP8HV+1SJT7+2kUFa3zYAaqocySnj7dJJNRcwC8mNpfXwBAOflz1EWfJODP4w
	 8uv41Cwo5pqE1ovry2aZZwEWxFo0esDKwHxWcUWT3XCLweLxgOVQCeYc3QgzATbeCEnnb
	 p/RwmyQuqtLw5vw92w8opLmqUgwXR6Ygh2p2ygX/mRnFmItIeVImUZR8ZQr7jpX1FXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYxIsQuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F20606A323
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYxIsQuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC381F00A1C
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896035;
	bh=d252zlJeW28k/sFH/uqU8jyTKHrLke77vcAOIToFG4o=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=CYxIsQuNUy+2lJau4SLOsHcHqDPr9m2I0j0UGsKJ1yd8sLnooDjub7fKljnCdCEmW
	 ghGvJTuesL4qJ5vYDhoC+NEGd0f0SQwsN7uZfb6TIXCSJl+N6Df95VbBkoIU9UByB2
	 9+DvJ9pp/TbzJF5kixoquTXzbBqVnKBihNxvoTsJihxGizXQXci7uNTTeo0Fjq0X9s
	 9I0xobg/sAhZMAggrtQEs3Y98kuKREyT1n8BqF8lzlz+QbwtBWPp7nfVJlH1f5QzMm
	 t/MPi13rUNmgAE+4/TDkLXnTYi7fZVNCj2boe6mpLCCVWLGhjF0Z3KB4BOFZC3Gxht
	 5cSseUYixw5Iw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so7317171fa.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:47:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmqw/RnnGyD3gMVEheHYqM1uuGqqaZ0Uc4xwcj3Rq9wcAzakR5c6tVjsFIsvJxyUcqMqPp/ydTH8Iq@vger.kernel.org
X-Gm-Message-State: AB4q+uHSY//EtiFUt5jIQ5IvwhiOvqjPl4wHTpKMC+eMWS6UTQDRsLHH
	7eQaq9IBdjeXEiFeMelqKjBKnX7jjkxP4Iv2Jq2Wb2M3s5QyeJSjAKh0dUkTA4dj0h5Y4XUHQa4
	Nw8meMlMnC1Da/iXFKEuVfYFM6UA2a0M=
X-Received: by 2002:a05:651c:199f:b0:3af:ef88:e442 with SMTP id
 38308e7fff4ca-3b079d68d0bmr4816861fa.1.1796896033659; Thu, 10 Dec 2026
 01:47:13 -0800 (PST)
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
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com>
 <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
 <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
In-Reply-To: <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 17:46:59 +0800
X-Gmail-Original-Message-ID: <CAGb2v64uc-ZSbqTZp_4mnv-y7D3qe+zQDGxCV+yoceDoO5Em9w@mail.gmail.com>
X-Gm-Features: Aa3M54pqURIi_OylA-KGXpAxJ7uVJWvVO52E6ad3-u2I9Mgcy51tiWNncHHlgIk
Message-ID: <CAGb2v64uc-ZSbqTZp_4mnv-y7D3qe+zQDGxCV+yoceDoO5Em9w@mail.gmail.com>
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>, 
	Arnd Bergmann <arnd@arndb.de>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Will Deacon <will@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Linus Walleij <linusw@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Kaehlcke <mka@chromium.org>, Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:44=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
>
> On Thu, Dec 10, 2026 at 05:35:54PM +0800, Chen-Yu Tsai wrote:
> > On Wed, Dec 9, 2026 at 11:18=E2=80=AFPM Catalin Marinas <catalin.marina=
s@arm.com> wrote:
> > >
> > > On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > > > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > > > I agree. Before this commit, HAVE_SHARED_GPIOS was already select=
ed by
> > > > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (an=
d
> > > > > likely in most distro kernels). So I'd expect the BeagleY-AI to h=
it the
> > > > > same problem with a 7.3 defconfig kernel.
> > > >
> > > > That is true of defconfig, but not of kernels built without ARCH_QC=
OM
> > > > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > > > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > > > regression in 7.4.
> > > >
> > > > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > > > with the basic approach; 2/2 does what Johan suggested, dropping
> > > > generic_subclass so that the driver's probe can defer before the
> > > > device is configured; Sashiko found no issues; I have been running =
it
> > > > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 =
has
> > > > not been reviewed by a USB developer, and USB is not my area of
> > > > expertise.
> > > >
> > > > Bartosz and Catalin would rather not revert, Arnd has not commented=
,
> > > > and Greg offered, as a fallback, to take the onboard_usb_dev fix fo=
r
> > > > -final. But nothing is queued yet, neither the revert nor the fix.
> > > > Thorsten, could you help get a decision?
> > >
> > > Before deciding on the revert, have you tried setting
> > > CONFIG_GPIO_SHARED_PROXY=3Dy (default m)? It should remove the wait f=
or
> > > udev to load it.
> >
> > I think that would equally work. That is what I did in my local config.
> >
> > The problem with CONFIG_GPIO_SHARED_PROXY=3Dm is that USB when builtin
> > scans and enumerates everything, and if say a USB hub has a shared rese=
t
> > GPIO, then the onboard device driver is going to request that and get
> > deferred probe. The USB core then fails the whole USB port / parent hub
> > probe, and retries again (almost instantly). This gives you an USB mess=
age
> > storm and probably never gets to mounting the rootfs to get the shared
> > proxy driver.
> >
> > I did send an email asking about this, but no one answered.
> >
>
> Would you mind pasting a lore link to that email?

This was in mid-October. Here you go:

https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ=
4-Ew@mail.gmail.com/

I got sucked into some other work and didn't follow up on it.


ChenYu
