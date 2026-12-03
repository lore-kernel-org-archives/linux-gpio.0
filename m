Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316102;
	b=ABZJRx+9oO3WfdfNXX0xQRZ4EGQPBDtUN4hpMVyHhyzBrDh5JMHe7MSq6gyd1WiBKulf
	 5fvovz9NmGbYNkYS1PaDOWpPFOz+ZgnAJboGjcdszRjbw9EsEgKI4lX2SQBD/Vrzq3oqX
	 E08DNBCHzuNvfeNFDRzlu7eh4D5QqJB2DvNTRQOWsTu2Ivm3g7I0sccv6ctZbGQ8oz/DM
	 wRc6T5/ftoLGn0B+aU6k4UJqps7LpsW7LpSkql9bcNsHQyI9DSSt8O2731W9NGbUKO1Y5
	 BsjoGHtx+UmPPbDAJPI6jOT4fnazDG3n7rFcyra0NB0tYfUcpQ8ZGNAv77wnAErl7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316102;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=h3nLtdKyOhuYvXzUxhVcDfjyI/eT9QKrddBWqFh+3y8=;
	b=v8QdhMaEM9WRgMz5lUR5N4np6qOi7r4RxgdIXOYm1XcJYarWke+OrcGIl+7DTgvQCg4o
	 AxYe0/MjyZ+ueqOJB3VX1gIJy4qcbHvuJCZ/D+EbvQDTMqHSP0g+b4MClncccLcPZ5g4t
	 +69vduLA8VZKesP12/pETt1F7Iyf1mQpFqShCwbww1bvOlDDk2hYRzAaBA3hVCaX2DBFt
	 GL2ehgdUI6tbnY6S8sRp4+ZyBy9Us5NiERB4tcsVVmdngoXTFZSJcdlBgv9xC+dp2RSu3
	 K5ws1HXno5IvWyxjM15fBYWDaptyXqMy+N0gjJr7IIlRNdwZh19R5N/C7F1WHU4f5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqbRTCfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192DC606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqbRTCfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C681F00896
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316101;
	bh=h3nLtdKyOhuYvXzUxhVcDfjyI/eT9QKrddBWqFh+3y8=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=kqbRTCfEJ4etxU/dGCUaESX2Z2fEzRdEpVngLffy5hzYa2xtYt1jPPcehLCe1ZRVP
	 PizuqsQL99t7YrM5pSysxCjjoYjetcsJe3UwgMlFcM/INNyfduQww8sQpN82yLbQ+s
	 Dj56gmU/KXMmG8owTLsMlOWZIb2MeEsOUsFc6VBWJJ23hGNAJGU58bBA8pnQagOosP
	 leGkJW46UIgh4AUbr4PFv2+HuMe7WmkjwUmDvv7Na6ko7IOyHWG39OXGESVi0rE4IW
	 glLqYLFWWGtYdq47r8L8pnFr7RHPjMv6GjSItshteVsTQzX4kBD2+S49xNWH5G76bu
	 yW15FYYBeP3Og==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C633805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:41 +0000 (UTC)
From: Munique Feitoza via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:35 +0000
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
Message-ID: <20261203-b222242c2-b510040a8329@bugzilla.kernel.org>
In-Reply-To: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
References: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Re: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500
 (floating GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Munique Feitoza added an attachment on Kernel.org Bugzilla:

Created attachment 311398
Clean vanilla boot dmesg and gpio debugfs

Hi Mario,

Yes, booting with a clean/vanilla command line (without pnpacpi=off and without irqfixup), the issue still reproduces 100% on boot.

The kernel still triggers "irq 7: nobody cared" with "handlers: [<...>] amd_gpio_irq_handler" and disables the IRQ line.

Attached is the new kernel log (dmesg_vanilla.txt) and /sys/kernel/debug/gpio (gpio_vanilla.txt) from this clean boot.

File: vanilla_boot_logs.tar.gz (application/gzip)
Size: 22.59 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311398
---
Clean vanilla boot dmesg and gpio debugfs

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

