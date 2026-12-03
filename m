Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316086;
	b=ydwwyhI5Rvr1uvgmDz59IIXsX+dtsrwBcULrgttyOeRkI4gvxqjM9VAi9y1BCHpt0glG
	 BTUyqzO6pUAan1vhV/USIlEZnCG0Fl7F/zujWIpTZ7BHeHn6iQqyGFIFTboyt3w6h4gkv
	 3I1cXz/YzS+3x0Pz80KByixSl/zg7/1YvcXHFjbW4ZFahSy32ZUwsign7e9SdqlxXLHdT
	 Mh44Xddsl8sq7xpOPfyU9PsuP6JrVvdxGyKUjMJfQbb9Rhn16UNuZvc98HLbvkr49tMqt
	 KBRBQI2C8s7fnANQ9qA2gNpihzqkSso1auFMDdNzXEZzqIWbyz6vigykK1iWxR/AJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316086;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=n6tcdxKnXb8FGnbrqSUcaKxWeyny/GP9ROfnCN2ETUs=;
	b=g777NaGPYe7sxfymu3WPQD2Hou1JBG0PocpKGGdcraxIm1cH+s1+PGao3YIqS1XfoyKy
	 vuJbiCSi9lyk2SnzB1BVHL1osc0s2fKDOv7zBKRvVDIV+4PuehuEbEOMGJCdgbXdgR4Xu
	 DgBrn5FKPCDDvsd6xF8r5inZWYf+Kq6tXfEyKUXd1AyMCoyBQKuzA5M4NfM4e9J9EsYx8
	 PbLqLhf0bFozWd6+17maGc0IXc1w7N91YlgLb5F7qCYg/C+MGY9z98IK8phIKSoIjiCL6
	 r9tUiJZeHcYhq6N47uedwmTaJ4e5PxvtdIdGXAcmsAe9XSrUf34rYkGnjXBwWK0HCCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2YJY4P7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E93606A332
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2YJY4P7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26E041F00893
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316086;
	bh=n6tcdxKnXb8FGnbrqSUcaKxWeyny/GP9ROfnCN2ETUs=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=Z2YJY4P74tngohJYB8pBcI08mXcA9PUo4lPbLmsVE6jtR54ym5FNyy+l8lCHEsR1m
	 bLO02pemDpAlmwX0K3jEBLzQBxfgwP9RscLB9fVq2CRvjQHm14JEyRc48yYpw9LZmD
	 +rZHXF7BfBeubyKuBMbu+Vn6gqQC6hFdNjFuQWUs/eqh0HGxWKkr2nXu83u/UCSEDa
	 0PXFUXVAmmoGt0V2gsRzLDGXC4VN8NCATs885sO6s4pTLLuWzETA5Bts450aqALwl/
	 qrgz1HEXQmLtBpu8oGgeHGuThYu86uLQsKue9n6HBrdiTJJMlkgTy4OA3OxtYuNiG3
	 2n0Oq1vZA0fIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CADF3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:26 +0000 (UTC)
From: "Artem S. Tashkinov via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:19 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: linux-gpio@vger.kernel.org
Message-ID: <20261203-b222122c4-4be1511adc6f@bugzilla.kernel.org>
In-Reply-To: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
References: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
Subject: Re: Compile failure on drivers/pinctrl/core.c since 6.6.148
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Artem S. Tashkinov writes via Kernel.org Bugzilla:

On 10/13/26 10:12 AM, Bartosz Golaszewski wrote:
> A quick fix would be enabling CONFIG_GPIOLIB in Kconfig. A better fix would
> be
> to figure out which commits from around:
> 
> commit 315c4418ac659bca89120fb4270ede71257d5070
> Author: Bartosz Golaszewski<brgl@kernel.org>
> Date:   Tue Oct 10 15:32:52 2023 +0200
> 
>      pinctrl: change the signature of pinctrl_gpio_direction()
> 
>      Modify pinctrl_gpio_direction() to be in line with public GPIO helpers
>      and take a pair of GPIO chip & offset as arguments.
> 
>      Signed-off-by: Bartosz Golaszewski<bartosz.golaszewski@linaro.org>
>      Reviewed-by: Andy Shevchenko<andriy.shevchenko@linux.intel.com>
>      Acked-by: Linus Walleij<linus.walleij@linaro.org>
> 
> would be required to fix the problem. Seems like it's gone in mainline.
> 
> Bart

View: https://bugzilla.kernel.org/show_bug.cgi?id=222122#c4
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

