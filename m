Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612018;
	b=lrttebdandULJDzLoWiMPh+4MWHnKJDrQ/GMt0fkXFV6NJGFCrv+PF7j43mRQY5P8fnA
	 tqnXEB5geL9BeWwpK9FDpoA8COrkRhxExXHrANrRJ4rj36ELdu7+ocnksVc50vwLZMDJ0
	 J/w4QZ3y/Uj+7jCtwstaOXh6Gs51dRYvLYpG5Wj/+1/VUYfDBnsd9/nBEf8ICKD3YSWWu
	 vELHWpF+zLpJI696aGrN8DclfmJJZ9X1fQcE/MEvV0rEcbMaYMqSqwnuChy+fRle523Ry
	 ICcSj14qptGHP1GKQm5+nwVEuw/WVHmA/+tQbbQYh7SqKnXI9XE58jC5FgQTX7+abgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612018;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=XglvyKGSS3QIynygaBV0MUSwTyAgdb+f1pdnHEiOFAM=;
	b=yhV0Z6kAHedBQat1jgekmOsjilav9eBCbz6XhtbzSX+JGszjHZEYU7V8fZE2SEDp/gi3
	 zJfJs47MYiQpLphqU0NV/M7qosz9Y8Ja298S6MoW0PV9ROpyAcGOb47VMGMWe4CW77d+7
	 zHJd5mOcF/AiB2JtmWUpMWBMwCTkcel2logMR4TEkpuQBXd5ChEGra0YxoaQXpPvc/QI0
	 sll24ApEBj0qkYFJAiViUzxPFeNBqJb6VuusS1dGhpoPZEIyxt8GC/vGJcO2niSCYPsWL
	 hReec+TIj+gNBe7Jdala3B6oHTAt/t30aFJ9AiiTS+eNwbpOS+fGHBtPnhs3CEjV3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLRNO3fA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3893A606A33A;
	Fri, 18 Dec 2026 16:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLRNO3fA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058DD1F000E4;
	Fri, 18 Dec 2026 16:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612018;
	bh=XglvyKGSS3QIynygaBV0MUSwTyAgdb+f1pdnHEiOFAM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=PLRNO3fAUntYTNroYfXzEc/mgbzNjKR6UbxzUk4F/NSk4LbybzigMc+lXQ+AwT2vr
	 22jsMKbfufP0vckrXWFN/bh7QbbcrCir/TkBJSoMGIBQ3krNpx/h1yBicePIPbkFAX
	 bkg7lAp6n+Hk2TPph5vWqeeen4uyMEBRoutyfG2hpkU4WHCStuwzMAsRae2DGWpuss
	 8087Yuqq8qVVfOs7MUECpk46f7FwDCpfeY1KtdcsJAAfEOAy2QF2F23jXUc5sIyCoe
	 TtUD0eOzojqCySa7EI9N1x2g6SWnQ84WzYgdVFoEJe4pF1j/sJDSxUimQoe10gP+ca
	 Fn0wwYhhyy4Uw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DFE392ECDF;
	Fri, 18 Dec 2026 16:40:17 +0000 (UTC)
Subject: Re: [GIT PULL] gpio fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218083440.51792-1-bartosz.golaszewski@oss.qualcomm.com>
References: <20261218083440.51792-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-gpio.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218083440.51792-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-fixes-for-v7.4
X-PR-Tracked-Commit-Id: 27791b886049fc664dc2cb1cd517807f0895450b
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 6320ee84a35854bb5d2af67975857ffad33b4b23
Message-Id: <179761201657.1326612.704310317090240456.pr-tracker-bot@kernel.org>
Date: Fri, 18 Dec 2026 16:40:16 +0000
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

The pull request you sent on Fri, 18 Dec 2026 09:34:40 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-fixes-for-v7.4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/6320ee84a35854bb5d2af67975857ffad33b4b23

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
