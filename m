Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316110;
	b=hL7x4G9FAzoq/Il+a4Eg0usLJbyyntuI/Rd/Ra0ZIlNJxdbzx/6BSDE7at2iu5XSTKvl
	 ovZ027Gfdg4YDlCVt2NXbmjYzuFLmDFJfR9TfCewomQ3Cz/dIpjKguqr13O6HibP7nx5B
	 sCo56ucCCydpJMUaYFKDC+re68su8+T9GoPuD8MXWzdOLnrKKA5rO9DMRs0E65QCFW4+M
	 URHDmn8iRiB8BbEON1vXMjkKvfCDOiZSw8FKptJe9OAPBPVUOxAgCeg2dtIPrVvJXfPvv
	 9nchLgAikQwR9q/SiQSlNq+E0Pydnc5YdhSPFO8qWpstHHdSQWgA4sgBfCJnbDu3I0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316110;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=DmlqaSosM8QemXqHxge+yR1CPiraavjaw1gMaMrHWsg=;
	b=bp8zC5HQjhznrlKtgQj43Zx3VXJBwrBMC+tD+xLiuHbZ8Ueb6dpZS+TPviYYDMqoFeSv
	 LUMv/09oicTWe9Jh0Qn6eouYi/k5tblD0Qm1VtuKPY6/tAvFvACv9qnWWgM+xMnA5Nnzv
	 r4EkQHBu1B9BwxQQL5hnu+z7iYqbc89/YDgk2wJi2Bo+U8vTdrKhCjIxizcVh2ULANnja
	 saEtTXFbs6KiDA4Xvy8jWcBGDa2iNKcefjSpolamTzOYCCGnRGh2HalXEVb68u0rWMi1t
	 m9w+DEkevVpC4x53w/kUJMGYskMY0BcOGDrIotc85v64nBYB+QYXbh87F+8jzQdbl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABO2wEeD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F39606A332
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABO2wEeD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 638DD1F00899
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316110;
	bh=DmlqaSosM8QemXqHxge+yR1CPiraavjaw1gMaMrHWsg=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=ABO2wEeDTFy7EfXRObyFjINB4n0caAFx+FD/ryxyBm/HZLy20g/o7AsGieVSnQzXu
	 n+PxbuxXYmQXlsibZZnaxiZmUkrYpn3o6q6vK7kcORPt65iutHU1L3KKUAZcnYj4zO
	 cWWPm/NSiO7nay3TGBNhqbISaUkN+VdBQ6cmaLmLnTokEDenxsBaxOOVNezYXbIpP+
	 L5n0cVtPOMtcMLuC1P9fRm7KafALWp+7zqKtfz0VJOpc0eKQ7yO8nI/VYo9nkx6k4y
	 qyqsqpoUYLrJlyuyf2tisVuYJYbGeZVGiAPtkVD6M5/6uEhodUlAbXGBlN2/6Tar66
	 kdBveofP3795Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A7E3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:50 +0000 (UTC)
From: "Mario Limonciello (AMD) via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:40 +0000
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
Message-ID: <20261203-b222242c7-629f3e28ea58@bugzilla.kernel.org>
In-Reply-To: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
References: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Re: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500
 (floating GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Mario Limonciello (AMD) writes via Kernel.org Bugzilla:

> Would expanding the status loop mask beyond bit 45 to cover Bank 3 and
> ensuring unhandled/orphan status bits in WAKE_INT_STATUS_REG1 are properly
> acknowledged/cleared be the right direction for a fix?

That sounds like a reasonable direction to me.

> Do you foresee any potential regressions or side effects on older AMD
> hardware generations with this change (e.g., platforms that do not implement
> Bank 3)?

Nothing jumps out to me right now, but I'll loop Shyam into this thread in case he has any ideas.

> I would love to actively participate in writing, iterating, and testing this
> patch series and contribute further to the AMD pinctrl driver. Please let me
> know how you'd like to proceed!

That's awesome!  Please march forward and send something out.  When you send a patch Shyam is one of the maintainers for this driver and if he thinks of anything he'll say it when he reviews it.

View: https://bugzilla.kernel.org/show_bug.cgi?id=222242#c7
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

