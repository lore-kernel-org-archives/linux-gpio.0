Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898299;
	b=tkHjPjG2p6IPiFnfvWoFf7hsBLsLsPhSo8wzbojUWrDJL4fA5YpoL/KQ2+/pUj16i16a
	 tTmLWa5YFawubtDappdCpQIquHhuB5YHCsZMf61NFRjIzI6HVxA0Y3IWO2ZaQA2jpKooN
	 QosR3j9z7AlAIZ6teZjPrNA3J1tBEbrAQWxPrFJwWlXsUQnFcHWGKVC5+Jen/mLfn6TyC
	 VigoTa5F6Ow/xvHuFuoXtOmIZvyEf/FUoyWKR1SriAJ3JNAeLwig5aVBH+1MVGXx/BRtA
	 MQfw8jGqfRGqXErb4vnRcf8zqodVpJEMX2YI8V4eXJfZodXF8o0/6q7V/faavTSO9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898299;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=7CDgeqZOIWsV+PU3Jxn20ZydXhrUrGFZZgjAPzD3Foc=;
	b=BKuW4d+rSypOCdbUJxyffyT7DlLLdjEbFpJ4q+xpZ26VmpljmxK6szJ/h1cvgDvoiHXC
	 f5EPXRlYY1dItx/xecwsgWTnmqFSfWMP5lRtqjNsY2jVlPhElU2Uq8YEGRDksMcj+aAIQ
	 D9hT9F9FGod71Gjw3Lt0n34jJYcbUc6PXjc75WLHRcJxUBnZo+D2h4DEzsHP6cOuUtHMi
	 LQR87sbmKftPyTiBdlC84ul6rpQ2bqKfOhIFJVfsCk3qryyjr/RIvnm17LtJ2IMpbGGJP
	 2r5o82ss5pSeTDnZgef7NUWigKY43nhoTpfx0BPuULxij11toruqNcGG3+GxPzHOhQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTxf8RBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26247606A31A;
	Tue, 22 Dec 2026 00:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTxf8RBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01DF01F000D9;
	Tue, 22 Dec 2026 00:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898299;
	bh=7CDgeqZOIWsV+PU3Jxn20ZydXhrUrGFZZgjAPzD3Foc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=BTxf8RBM/MJ7kRCR6TsgmDt3yw2nfpbGAlI1kvtB8Sgms76QvK6l710G1T62X7+e9
	 ILCHcy6Way2nZC5jlXxVZrp+8vFmeFPt6HHtOlgXjD4fQ1hVPgAN3Kr9XBPFCEtvqD
	 vxT8iMsJ7ZoEYM5XNjtB642nMbelBozahi+vkafKf4KeeYTbZRaEHoIVQ4vNdbvLnu
	 C+yKynJZPmg0oVcEDhh37M6WaMaz5aACExz5E1imGJovASo6COSEEEt0KKTL6dvwCj
	 W6BKrJfI70jNVxIfAQm2j6PKajAJr+7E80o91pyXMV3+BjD48vifZK9ylgN1a7CWxL
	 63eaEZjtDckXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C9B3808236;
	Tue, 22 Dec 2026 00:11:38 +0000 (UTC)
Subject: Re: [GIT PULL] gpio updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218091612.55043-1-bartosz.golaszewski@oss.qualcomm.com>
References: <20261218091612.55043-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-gpio.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218091612.55043-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-updates-for-v7.5-rc1
X-PR-Tracked-Commit-Id: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ce2a5e4ba8a6190fa5fe45cf506f4a32c0dffeec
Message-Id: <179789829759.487355.8887938423564095991.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 00:11:37 +0000
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 10:16:11 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-updates-for-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ce2a5e4ba8a6190fa5fe45cf506f4a32c0dffeec

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
