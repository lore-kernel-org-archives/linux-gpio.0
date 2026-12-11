Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008277;
	b=BGt00Io8O7bu2OzMljL4fePO4hBki4i6ev6yTaZPhebEYauY1m3dbFoDkMFrehNPV3x8
	 aqrd8djAn2Xk0t2S7TpiXnd8BAu/YC6vs/JLGiracNgSXuaM5g5tdeva8WTK4GG7OdDjy
	 Ox7n+x9caEgx/J0VzzRCRvE6xHMU/aURsZj5orYCjAwnTS1TSpuNMGFInj05IrUpuGjoN
	 B5E7jRJ36h9ll7aqxMeC/0NODRflj9KseUHioi4o+aIoa+VuqmpCdgmBdJuiJfyOBfdBX
	 6FHrZzQJNuPRTLpVG5Ptf4+OXtSk3ktiXI2xgjCu4BwUMZWPNf6Jt77xsPL/4cYC1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008277;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=TRD2ZMKSpB7SO9FqDX6YIPTR3j3K+5dsvoKG0O8CvDU=;
	b=HFSAi7L7yID9yQ4oHpJyj0AvkJKsTQ7tl72rMpNmbrE+313jwG3S/Y32EYFBrS7AyJLQ
	 1RHWC+BLpJR8Xhsk2yqsIU6psyfTOhLNwMeWVk3Xzy0NOQF8tZ4PXCnsQSza8ueToGzmA
	 J4DhcUf6Lg30WV/D2rAmw/qxvHl4tmFiB0QxezP4BEyH3HKBf0il7oCuJhfxC13h/kExq
	 B5uqoqJEjPHQ/u+z8VA5XLz3T9NEgFTixDZClZNuGvtBDq7I5i4R92L4v/lJZ2gwflgCZ
	 B2pQJJa98tys7vq3B3oE7Q14OerrK21A6SZ0w74fX4ao/6BE41B8mxW9PlL9UtXTcmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjiDza7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB11606A31A;
	Fri, 11 Dec 2026 16:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjiDza7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67A801F01566;
	Fri, 11 Dec 2026 16:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008277;
	bh=TRD2ZMKSpB7SO9FqDX6YIPTR3j3K+5dsvoKG0O8CvDU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=NjiDza7ZVLvOtW0FSif07YspTrq6ObfNmIztS0Y2x694EyvuAwaxjbDktn767c/E6
	 22goxK/bYKyuAroqWiiHov7XXRoO30fgEgRvJ2xEIUNaDwDjXmL1YC+isKYvL6c8V/
	 o8xb0RRjtlvQvCUY92Hm6RCUmI7xWU2UM3t47x+kQLslKUdm31pzujkUa2Qq2lkvQx
	 mAmQzXeGWmnvJRkb5BpTQCm8dDWQkykNNBgiFHg4NiFZe1ZWlMWRGmiE78BFkdy1JT
	 Z00eqnRfE1UMeBUB2jjgbxsQhk4pgA6SiFpo1mDlC7MisccrM9E2CoGKcgsppWiRTw
	 sSlKLgMp1ZXKg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59ACC391B056;
	Fri, 11 Dec 2026 16:57:57 +0000 (UTC)
Subject: Re: [GIT PULL] gpio fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261211103446.40016-1-bartosz.golaszewski@oss.qualcomm.com>
References: <20261211103446.40016-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-gpio.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261211103446.40016-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-fixes-for-v7.4-rc7
X-PR-Tracked-Commit-Id: e78236a3cada1e34587aa9bc6e31130b91827ef5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 413d9c0d768deda43cefd1ba0d46bf2452a607d1
Message-Id: <179700827585.812748.11338375129698900958.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 16:57:55 +0000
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

The pull request you sent on Fri, 11 Dec 2026 11:34:46 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-fixes-for-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/413d9c0d768deda43cefd1ba0d46bf2452a607d1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
