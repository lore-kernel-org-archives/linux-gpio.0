Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316082;
	b=V/Skc1VAgIZ280hhgaf95ma1Gn3fmgrbdQwhKlR83U/nukEpo4UXX12J9daKd+eBah1C
	 sHtxMWq27cYYIXLuQM5IaFWtNSz+MXfnBuWtzmq0+Dpo0ZDj7ZOnFy2ZtKhzZVgZD8VBv
	 JBMg7OnUZzD900aM9ZN7jluCmhbwSRBG/pSQfQXpOy/sa3ZzlbU7SVbrMrkecPg6trZQ/
	 qCZ+QOetfL1qaNvxyi5boAb6rjhWFuavJZgEb4TagbXbjrP36I7JYj4t6Hk+/XpjVWFkj
	 yKs2OvKhCf9C3FYqcklp59SNajr3rPet+x7fW+DcglZfozEkGwieyjPXEcdrz4VyiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316082;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=eljiBN+BiBf3GZzdrfx3mzljDykJ2j/7VqnGV+jHZYM=;
	b=TKgnHV8X6lwLW4oe43aJcpnt2fvIoh/iuykSvqHoCRQW9s106Qn58t+7p4TxBRZzVODW
	 pDCXfmjrRedi71P4qayEGsOBS9MKf+MNZkJQl85WA3hOgfCYWqpGqkV/MqFKKqAwnqhU0
	 34TzmyyX4brL8lescMdPzDrAMYA/fhYqjC/ZaVmWJ/zOybL1yFv0j1c27T/0pNL16pHPD
	 XLq0lnKwGEzs+v17NHnnDrcRhFVwB62rDCo2DxpOL59B4PNzccVKBrUmKvqTFJGSqD85O
	 +j+9HCXWy687tojILtf2Tml51Gin2qD27o89oCm1v+M16gy2eFPquU6whdZt73gkLmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exNXctEa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F2C606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exNXctEa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639721F0089F
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316082;
	bh=eljiBN+BiBf3GZzdrfx3mzljDykJ2j/7VqnGV+jHZYM=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=exNXctEawniXjGUpa0u9ZUOJiTvpLRybApXIZxSjvHoeGSrFIovtCNVcInxBeZBFX
	 K9WYOdIuhfTW4REIW8gSv6z7vm2FB0toJ8kiY6Qja2365uf5lRf0ndCmr7N4J68zEZ
	 0qhq+Rg31cmKX2hCDjYDmCoBUyluBHI5wKnPj8UnX0gD0BKqnNf4tHOjDxYzqlaAkQ
	 +E4w8+TjFT2Xoy1TpkYWUGNhB2Bp1NhFNjuCIxirrg98B/a6EnJy8+dL4C/Fn6rxuF
	 gTBU6Vb8AbSv8EXBQrjyXth4PITh6M8TRGvsYcE2Wb/bEOFz66m56re/gdzSSmiDaj
	 cpvNQKn1U6Q1Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A833805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:22 +0000 (UTC)
From: preed via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:17 +0000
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
Message-ID: <20261203-b222122c2-f735b83addbd@bugzilla.kernel.org>
In-Reply-To: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
References: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
Subject: Re: Compile failure on drivers/pinctrl/core.c since 6.6.148
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

preed writes via Kernel.org Bugzilla:

I should also note: the _config_ does come from a Gentoo-project modified kernel, however I did the bisect investigation with a standard, stock Linux kernel tree.

I suppose it's possible that the Gentoo-based config is inducing this error?

View: https://bugzilla.kernel.org/show_bug.cgi?id=222122#c2
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

