Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316098;
	b=Jon0jzKR54APMDMC76XxDQks+g+0Y8xLHS5/SQX942hf4M/BkpNh6jGgh69TJJdEDRme
	 uHFppNGMlGjRjuQfR1IYkuauozEWJRpKlFs9SlpQNRyPik0j76Ft4Q//W5DQuE2SetDCU
	 s5Nokl8MfzuOI7nEU5vAm0qPQE8qozjzNYgjNcmWiw5lwL6DKLCsZXIIzzWhfiN8Hisah
	 OTHVsjQf+p10cjh7oJZ7mgbmDn8iA8ciKBNXVIYVtC+u40sUWxS3NlTtXzQQ5sY2/Swll
	 oW21+jvb+2n/Azsgi9p38ch5SYkyyV5yRRdIB8wlcnDvKY7GTYAQlIlLPwl80s1y6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316098;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:Subject:X-Bugzilla-Product:
	 X-Bugzilla-Component:X-Mailer;
	bh=LhYsN2vZFKiYQJMgVKSnPqI5Hgmf5qLGnB2bwtlf0yI=;
	b=CABZam91R1+pITrSCLvzMT/E0Ex1kxbMu+GhbrThX07Rn5/rAhjEAI6SbNrhxu+vuaLD
	 1yRLITheUxTdTBUcg8vf2ZEkC5VgiFxyzA+oqfD1SLi0AUMkPNVCVBtSwQc9f0byN9ioL
	 u4qDd3Nq4Lg6lFQgIz4BnJ283NyTJhgr7z9AlrVwmaQxVwX7JYOndiBo65ppZCHh5bnr1
	 zLnOxAyeD0Q3dMw/W5eQZiXOAg5m2STV46TCslMxwsgXJUbi/mPyxeC1YFnChtzoFawTf
	 JnTwPKiBPPXNoIdAhAiegCRiFx6A1cukvu3UxJGuyX6X3cw1/EC4quzhsuWxT+80Low==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpAbtFkl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B44606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpAbtFkl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00551F000C1
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316097;
	bh=LhYsN2vZFKiYQJMgVKSnPqI5Hgmf5qLGnB2bwtlf0yI=;
	h=From:Date:To:Subject;
	b=MpAbtFklwQHmOfhDYwQ6oZEjJmBxw2sl4BNB3gSju9Y9uVWng3PynQlVOTJQ+Gjo9
	 PV4a767xNVAl+ezcRcgRPaoiZx84PYEq67vpxCcD1j/0bgpip6TD073sPMBu8V6WSg
	 9aNTKvuOHTusHsiGuTXo02e9MxvbVbWjN7J6OXUL0fqkDQKXrPgDDFtYg1mVhFz7P5
	 Stw49bn6A5/2lfEwH5DXINU2f/k56t46EcFH7gn29rOTAPfH2v8CJ9BVQxJXl3SvZk
	 JajLCBUfleh6yrOybhtfkQ5GjqTlky97X6Xp+mK4OmGOe6uTspUiIGok3xAz4tRPFj
	 H+WhyPihsr/0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C1A3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:37 +0000 (UTC)
From: Munique Feitoza via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:33 +0000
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
Message-ID: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500 (floating
 GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Munique Feitoza added an attachment on Kernel.org Bugzilla:

Created attachment 311393
Kernel log, acpidump and /sys/kernel/debug/gpio

During boot on an AMD Ryzen 5 5500 with HA0QING A520 motherboard, an interrupt storm occurs on the AMD GPIO controller (IRQ 7). The kernel eventually disables the IRQ line with "irq 7: nobody cared" (handlers: amd_gpio_irq_handler).

Mario Limonciello noted on the linux-gpio mailing list thread that this behavior looks like a floating GPIO and requested a Bugzilla ticket with:
1) Full kernel log
2) acpidump
3) /sys/kernel/debug/gpio

Attaching all requested files.

File: amd_gpio_logs.tar.gz (application/gzip)
Size: 132.11 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311393
---
Kernel log, acpidump and /sys/kernel/debug/gpio

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

