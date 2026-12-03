Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316084;
	b=ujXe97TtaM4XfKkRI8p7lVKDfPpj00FZRjZoqmMfzmK7vMM//KBykMvJC20GZe7eW+Cf
	 Krgl1wJI7/s0MnRxW6Q7HdF292MIg4+LNlsHQccAjeWR2ULdH2yBSesnsecZsnE2C6axR
	 pQV7HKxP8TLuwL9PCEEplydSq2cbEbjJZkZoIWFhMnEsWB0fEBZXA+ulqzfrerOIeeD0H
	 ikclB4G1Nqg1EJA9k76mgnIsP3lEnWMbKwwSa8gGoS3qMwn/Fb2m1qaRRFWpCiFNRlJFe
	 KzTyn/fUJfVTwDQbhHFNK7IZuwSPhxj0D8FF0I/Yz9oXY+uEwtosl02AHiSM2L2v28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316084;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=ZTDd0ZU48yZvEMrLjh8FBHEppMM7ZoyHQN5Q0rWuQEg=;
	b=IPAio3bZuiYEFCgFz2D88lhNz3PvKjZSNJ7FchTzmmiUWpvRNYmTUnPn19par/LxcUHR
	 STnx7w6Yb/lMJhFKRbIZpIiiP27P8g9ZZ1haOqSokoaGMOsFRZVtK70TjB+3aGxN07uQZ
	 EO0uBxoGdBuLXWpVqzDXQxoc1hqZNqq1O3i5zb6OFGB/oXPxh6YI75kXfOi0xDCYWmFpl
	 IvF2m5Y/NlPZt6JD33ct7P6x5PBmCItzbi4Vc+aYGPdupiNNmI57ItMOe6BZn55nArKMg
	 9zOADnzA8NNqalgz2PUssST8JHy2ygTrxIqhVOKqB34QbPP8tROfEwPB0rShV1uNVmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfTx0sid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3D9606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfTx0sid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0291F00896
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316084;
	bh=ZTDd0ZU48yZvEMrLjh8FBHEppMM7ZoyHQN5Q0rWuQEg=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=GfTx0sidcdizcV2LreA1/Fm+glxwd4cIifa5QkHPTWfQISSbhNJsA93FtSouOVNc9
	 qWUQc059OGIPFbS/actr6XewLdRGRHGf1G92+9kqIwknfZzPDLekvKe5e+/66TTgBj
	 9knkKo8LfY9zurIq+7/jqOy7YElg1DntKSTzBfdKaXItUCgdAFrhVE7lViSAaPg55T
	 AVyrVBGtjGp7n9Vxo46tywOceBH3jopL5hyO3v1gMqanlODm4gw2b1UVVyDN5xRH8e
	 6ykII3c7T+wCitjtEh+bMs0mT3m4/oPw1LW4h5EzJ0U1kqgZIGO3QH37AtsLGNGiZ/
	 5jygqPg8a1qAQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 91F953805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:24 +0000 (UTC)
From: "Artem S. Tashkinov via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:18 +0000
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
Message-ID: <20261203-b222122c3-533145b358b0@bugzilla.kernel.org>
In-Reply-To: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
References: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
Subject: Re: Compile failure on drivers/pinctrl/core.c since 6.6.148
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Artem S. Tashkinov writes via Kernel.org Bugzilla:

Bartosz,

Please take a look.

View: https://bugzilla.kernel.org/show_bug.cgi?id=222122#c3
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

