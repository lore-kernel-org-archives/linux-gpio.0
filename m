Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316104;
	b=v0ZhBZ4WVjrx8Ux32wSa+WcjJM6LLIquDvZn5zTKd7tzSfzKVTx5cV6Ie3xcUckWHes7
	 Om7kH4E2bNpGR9qk9AATD2w0yYNNMUqg87dPNu1bdEYoBMBF4SJz1A9WA7ixWH4XLD6+u
	 WISTZys28cShKZA4JRK1HxAQ+gH2jvBv2m8M108sZTFfwzdjR6JvtknTyaaZzI375r/Su
	 2hJr8sQlchGJZoTPNIXyam8Dr9k3GFiMkQa/pMF82+B7Hp56GB24dIoGbCsnIKvpzczs2
	 cL65/vAlBDfzoNvDlZtlXTi9U836vmOQwobo+4MyN5w6a7MsATZ8fLCVMZ8JgQb250A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316104;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=ZxVOEbHhMONaP7Jnp7ddBp7qqPAMj03dSjF3pju3dGY=;
	b=LXuPnYJRHuoG9Oz8J161jej/AVOVBF3ur7Adial6t9Vd5awK5ujRNl3HgPXZiEBHCn4P
	 WQNWxZiISeEjI0PCr2pQNY4POPkNtyDQzowHeJ5j/0WidF0tQS719q4tAbL1vI6j0Z0+G
	 lB5PRFDYwwMvKuCAMu3PBSN9TRQgtzfp31q7jCnl3TKpWYLju1Sa8iMTAyUTCUYknujDW
	 1u4Qs+Bf36CsOLh3pYU/HaIbOZqN5wekrAXxSSbBJjTEfyrpS3vek/x6uUhPqWA85uy8S
	 9NsUqwBUFyh54mmFnTC/5J1HNpbQ9Fq8Jmu2AJiPpmMBse26VdySbW3bTuSj1wGIlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQGEOHdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B3C606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQGEOHdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36851F000C1
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316103;
	bh=ZxVOEbHhMONaP7Jnp7ddBp7qqPAMj03dSjF3pju3dGY=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=YQGEOHdZWxWm23rh5ljL2VSqwkCBym5ZWfyO3qnQ+fihNO7totSabk9VM7I9HRlw+
	 ipPsoAPkrUaDZLpwjUsCirPoUzEsLI0BbaQ25oRuPdq3AsDONwjtJuOlNSfBMsYltl
	 1HUhPx9p1kipVnchJnZ0VZxy2i7N6y16lFkxH5JOy7LkmfqZfYlBL0PplgnJ7AK8Nz
	 063Neh/HddCBn8tUhDgPHhbdjc8eX+vjsleXsVjK5WBhKj+quVplNb3tKUqGEPj5GS
	 JJiL0EOx5drIhi6ZhnF/Jbno6fOqGLjY3jC6ultL0sv3QzRDGOdQ6NxIsILGfUAVMf
	 BYeoL0X+kahFQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B8B863805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:43 +0000 (UTC)
From: Munique Feitoza via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:36 +0000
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
Content-Transfer-Encoding: 8bit
To: linux-gpio@vger.kernel.org
Message-ID: <20261203-b222242c3-a321f17c9453@bugzilla.kernel.org>
In-Reply-To: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
References: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Re: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500
 (floating GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Munique Feitoza added an attachment on Kernel.org Bugzilla:

Created attachment 311403
Boot log and GPIO debugfs output from a clean boot with dynamic debug enabled

Hi Mario,

I realized I had not yet sent you the boot log and GPIO debugfs output from the clean boot with dynamic debug enabled. I’m attaching both now in amd-gpio-debug-logs.tar.gz.

I booted with dyndbg="file pinctrl-amd.c +p" and confirmed that the relevant callsites in /sys/kernel/debug/dynamic_debug/control have =p. The storm still reproduces (irq 7: nobody cared, handler amd_gpio_irq_handler), but the boot log contains no GPIO ... is active or Disabling spurious GPIO IRQ ... messages. I captured /sys/kernel/debug/gpio after boot; no interrupt was shown pending there.

I kept mem=7400M on the kernel command line because I am seeing memory bit-flip symptoms on this machine and use that parameter as a workaround. An earlier boot log also recorded an Oops in __free_frozen_pages and marked the kernel with BAD_PAGE. I removed pnpacpi=off and irqfixup, but kept mem=7400M for this test.

Please let me know if you would like me to try another way to capture the per-pin register state while the interrupt is active.

Best,
Munique

File: amd-gpio-debug-logs.tar.gz (application/gzip)
Size: 28.98 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311403
---
Boot log and GPIO debugfs output from a clean boot with dynamic debug enabled

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

