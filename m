Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316112;
	b=4cCmklho+Gwy8YbAoL7XGQAhq0FaG1TfQRSnFYeWd5s5ICyizK5BpoD0NnJEah6bsOpe
	 YzT74VHUnFoHouo4Lgkyx6Hc7q6etIhio0c5h1ck3Tl9oYUoLiGd/AdCVTH0oOtvF121b
	 q68A5QldFIvoc+vXBChdhYlYxGzdm76w6jwlFMcuxXt4hm9lzFTYl5SStiVsKrwXFeh5F
	 Qn5WA2rLKncDuzao3FjmoUpiZdKQrnAlbuEGhrTnJATJG1U/tvPANK4cxn+XU2mKl3QQm
	 +qRoiiyf+qL0d8NlAftaZFQwv6jIFUYHCowa2n2afHfgqZH2+bJ/DqwagWu/D3pWnTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316112;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=lajQ0E5T64R/WqrN8k/hFiOSVr4cnaEPS6r6ncHDvpU=;
	b=DcKOTJZwfo/d42zRfVHxwDzOoIUv8qqNmCOoOzVpEaF0qFmd0COlK+ahmuMi0LmmnjXj
	 pGjeUCKRL0nLbQS5wkO/c3wv+g/efa0XaYPmnTQk9l/vN8zl/7bRTKOn007a/u7ja42Gi
	 TAfJhWUr7gx7VxBT38d3bpFJsdQGi7GDzLuPbC30rnv+ijQ2AJcSNDtS+L4RuTskf6G73
	 Ep457Pojy1pvdd1zmt+SvzoB0IIWcxd4ThFe5Mtv9tgf1vO/Lzbm0+r4kITi0j/jLQYRG
	 QeEGn2197N3VZ12W4fm7AyVnnfWnV4TNlfDtRVACiGaALMobqv3Ag1Iom+TmkfSfBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbqpv5KU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111D3606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbqpv5KU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7621F00896
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316111;
	bh=lajQ0E5T64R/WqrN8k/hFiOSVr4cnaEPS6r6ncHDvpU=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=Tbqpv5KUGcEqfwLtVj6olstdwS355BiDnkjfvdqUuqGSH5eE0n8PbH+n6dKnfaaHS
	 +86cUAZ2KGsIGpFtTyoIe5BQnJi0+cKxEvZ7RZl7+c0zj+0HANXbPPk6MexwoGZCPe
	 ubSj3R1w9VtPWvweoq53EHfa6ENN9UrTUgeYQD7eEkPW+EbxJ3xl5owxlD4fPp8WDa
	 ni1N/W9A3oDB62/XB1CMOSqfXMaCrOoFDdcQTGlZ2RJ93g9P6aH6tlZi6clYgFO8zV
	 6mx62aMqZ5G2B257ADGTbh08bnMIUiBGVoVj734HsTp7el7PH0pJnbmIkt6q+uSaK8
	 fv6OFYJ4owoOw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3F3C3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:51 +0000 (UTC)
From: Munique Feitoza via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:41 +0000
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
Message-ID: <20261203-b222242c8-e31334cba2e7@bugzilla.kernel.org>
In-Reply-To: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
References: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Re: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500
 (floating GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Munique Feitoza writes via Kernel.org Bugzilla:

Hi Mario and Shyam,

Thanks for the guidance and for including Shyam in the discussion.

I’m following up on Kernel.org Bugzilla #222242:
https://bugzilla.kernel.org/show_bug.cgi?id=222242

I reviewed the diagnostic output from my HA0QING A520 system. During
the unhandled IRQ storm, WAKE_INT_STATUS_REG1 consistently reads
0x1f000000, while the diagnostic scan reports no GPIO pins with
interrupt-related bits set.

Could you clarify how bits 56–60 of the combined
WAKE_INT_STATUS_REG1/0 status value should be interpreted on this
controller? Do they correspond to additional GPIO groups, or could
they indicate another source? I’d also appreciate guidance on the
correct way to acknowledge or clear them.

The driver currently describes the main GPIO banks through GPIO 223,
so I want to confirm the hardware mapping and acknowledgement
mechanism before preparing a functional patch.

Once I have that information, I can prepare a patch for review.

Thanks,
Munique

On Fri, Nov 13, 2026 at 11:37 AM <bugzilla-daemon@kernel.org> wrote:
>
> https://bugzilla.kernel.org/show_bug.cgi?id=222242
>
> Mario Limonciello (AMD) (mario.limonciello@amd.com) changed:
>
>            What    |Removed                     |Added
> ----------------------------------------------------------------------------
>                  CC|                            |shyam-sundar.s-k@amd.com
>
> --
> You may reply to this email to add a comment.
>
> You are receiving this mail because:
> You reported the bug.

View: https://bugzilla.kernel.org/show_bug.cgi?id=222242#c8
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

