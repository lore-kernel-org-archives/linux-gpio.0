Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903887;
	b=k8Iw8uGUsNDB6aVAP1/E3xjj/UseRxhZTv/dL8BxTLehSYHlzlJCoe9s3HtjUwN8m5iW
	 /qEBK1q861z09QzcnPcF4GXdfroMPYdkQNAntvZz9XLVAZbNF3BU329/X/t6KKGPPcjNW
	 SKrI3bNoX/KkZR5qUXYH31Yj09PJrKRmu82pqi2cbjVerPDqcx+HrDBnnHsizLTvJSAOp
	 7KO5tvpcFpmcOfTRkaxnYYTqti6bkblIyCziyoRgXjKFtVUUZoPEg5Vzx7DMhhn6FASlw
	 3pzzGtk8+RjoO0lgwDQK2idsAe2QqE2u9tENdpSbyW+CxBd5LD2hHwPXPqB1UpLuabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903887;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=zvB0ADQRdcbviWGH7JPwC7Ve2y/Q/YL0u3a4K7h7Dww=;
	b=NvAju4GrhpiVqWCGJrB0Tz2tyXApX3UhlFnRrgASw+MJ6idGae5WOip4AQzMTQlur5h8
	 fFJbE4uOuSQTgEhwBTPwxiLjBJbQ9isDd2QOnNPXrLoR0ej1s4tZCLbYkTJMTDrwLwZDL
	 U5lN2ct26f3AC9BtEZif4Bvj6d58KEBJ0QbLYHEz45aKwZ1kBlAzxqjUPjFnIzZJ7oiSI
	 jomaYAc3eN69WtCu/ZTas/x5PEaFfsypYsaFK9vIJ3JYSq+4uwa74crRk6ZZwyqM2I5Pg
	 sncs/SZhQ8tg3/FlL/0op2k+dQEusM02XrnUstXC1fqePe6WrVMUxh3CtcJIfHV3TZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LayCgJGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB74C606A31A
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 01:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LayCgJGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66151F000D9;
	Tue, 22 Dec 2026 01:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903887;
	bh=zvB0ADQRdcbviWGH7JPwC7Ve2y/Q/YL0u3a4K7h7Dww=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=LayCgJGy6qabb4OsE/8pf4GQu+CuJorQsChskXsJcObWEyL83+nZXn9mbW0R/NFKd
	 QQivaG9T8LHd11iBxxiDIgwU5Ldw2Rmnt8fVJKQLPKeAIw6JGKdoXaWFpqfgXRdITR
	 fTCM9w0f/AfXDnkiC9GGjuuafmGWG/Ob/fakZ1pCzpBsXDiSDR+Ha4ZTT1XuRnJvcn
	 l47dDL6zwJtwB3KGU3TO75dZcwUDJZkJS+lFXmXxg16t/T6xUpx3g2t9AQmtU1ByBM
	 k5PI33P7QWsLBUh24tBKsSqH5o2ZT6uEK4O1XrlFK1pBbnrTkmObmtyk/gKhZr9q1l
	 yDtFMKG34c1Eg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACE203808236;
	Tue, 22 Dec 2026 01:44:47 +0000 (UTC)
Subject: Re: [GIT PULL] pin control changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAD++jLkwAPCz7yewmUASLhRoh_SMSUz=nK=jUxLyJSDDrbzFcA@mail.gmail.com>
References: <CAD++jLkwAPCz7yewmUASLhRoh_SMSUz=nK=jUxLyJSDDrbzFcA@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-gpio.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAD++jLkwAPCz7yewmUASLhRoh_SMSUz=nK=jUxLyJSDDrbzFcA@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git tags/pinctrl-v7.5-1
X-PR-Tracked-Commit-Id: 1d64a876e8f2a7c03de384e0b2f9de5219b4f8ce
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: fe510299f4037ac46157f95d2637fc9022f00cbc
Message-Id: <179790388615.524093.6940770100061181432.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:44:46 +0000
To: Linus Walleij <linusw@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux pin control <linux-gpio@vger.kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 17:06:47 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git tags/pinctrl-v7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/fe510299f4037ac46157f95d2637fc9022f00cbc

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
