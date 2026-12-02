Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208681;
	b=avsOGXOeugQ8Bv5elyvmbEUZ8+4rHxFpmY0zbQiv1/bzxRK4cUY5Il2kSuRLWW+AzwsB
	 hh0zGQv+pClg5zh40IdYAgUCZVBqm0kVJRITb8M96TSUHARFsZmuOunOcHTbY5V4T7OU2
	 fhk30jGmebPZymJh0BJgawSmOgaA++LyNfrkrw/+yYFjiH4t8Lo5mSCW1W600fzsFqdKa
	 ls6vBoOd1GewJdEBaWKMteBd91iEUe2shByVH8XDFIZCYL/C3wqsAxuCwl2yC/HwE24vu
	 DQXmQeeqswt0eP9jx9EmvRSdXEbzeUcYGMjGwUg1ZsmkdpUz7LwrPXXpCCj75SoxOYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QBuntxzip8oGYapqZtEnSUXbk+7oh5IBWLCQrNCJPYo=;
	b=fSFqedMyrwFcoe1CZdvYBQYrNXqU3V9sH1bvNZuolEEclO+aesZ/lsTrYwtZd5wAd4+P
	 fWY0c2GPJ7t9IO7UtpT5vvTjQtTbCJtN6rEI4n8GJRFOgpYzBv7fmk7WjUGslzWnRlxaA
	 +xYjaAtb5ScpJQ/mmnTkPuQk1bfnFif8PMsiLljpC+fswPhLy4OmNen6SJsWW76EohcFT
	 Gw7khXi4KLbWxt+1CNadnzdgZasBOpAKbAt/KWRO2voCjyYTsxvyLHsz4lRLCFLOMi2jI
	 O7YeAwBRj3QreOm8qsESsa/LDOXw7mQmi28zvXQUj30ZjgtKAD9WRkIY6LBXa4iBW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njLtzeBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C64606A334
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 10:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njLtzeBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291F61F000C1;
	Wed,  2 Dec 2026 10:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208680;
	bh=QBuntxzip8oGYapqZtEnSUXbk+7oh5IBWLCQrNCJPYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=njLtzeBiJSESbDpBCzNXnoKO59bDbvfjEl/w1vMJt7xP140idfGMqMG70tPEUbuGL
	 0DwUK3WGXO3kMGUywo11g+NVifrC61bB2Su9xJNKgnJEOoYAsarIN9MyI7HRDDGF18
	 DTYEFQrO8ClS3uI67KlQbLS6T6RG2dSm+djGC4GbDnnk28a2BmNlrP0qmYxSqKCGDH
	 zQTu6ioAFxlbF0B5pFYhmwmcZlpGKm+iTyXqGHyjlQmT+HS8V13X8Mown1RFbA+hXC
	 EA3epMAchJ5NmXL+BirO3ouz0cjkxxGIqkfYAj6l4Gnv6IApOVLsD7QnQRQsjVxszI
	 fkD6HdshOCTSw==
Message-ID: <sashiko-outbox-245527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <jjc@jclark.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261202103853.3885406-1-jjc@jclark.com>
References: <20261202103853.3885406-1-jjc@jclark.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:51:19 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: missing Fixes: trailer for commit f918e3804498
--

commit 73643d7cab1d42f23071c9234f7063ce0f86caaa
Author: James Clark <jjc@jclark.com>

> Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
>
> This reverts commit f918e380449880824c415a39214b553aa7f64d5d.
>
> Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
> on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
> This exposes a bug in onboard_usb_dev, which loops in deferred probing
> for about 90 seconds during boot, and systemd goes into emergency mode.
>
> A fix for onboard_usb_dev has been posted [1] but has not yet been
> reviewed. Revert this commit until the bug is fixed.
>
> Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.c=
om/
> Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
> Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@le=
emhuis.info/
> Signed-off-by: James Clark <jjc@jclark.com>

[Severity: Low]
Since this revert fixes a boot regression on the BeagleY-AI, should it
include a Fixes: tag for the reverted commit?

  Fixes: f918e3804498 ("arm64: enable HAVE_SHARED_GPIOS for all ARM64 platf=
orms")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202103853.3885=
406-1-jjc@jclark.com?part=3D1
