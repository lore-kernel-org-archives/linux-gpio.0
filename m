Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437228;
	b=3vCneJqui+HfmQuJ/6y/7NOby3yMONIshpUBmSkbyJu2fBxq/rVfERFvVHVnzuTSiDi0
	 2i828PALTOzjIPdaWJtdclASnRxcHbsYXxhTTZxBysirm23dnxN0eV6ZY2fd+jIxlIX4V
	 CrZNFxgWknAvusaAMGhj97ntt397xXPfSENuMPITmUABfKtFKVyfnuYflNqE7FMUA/cBk
	 tYAuuNUeGBnhqNehAcepDbhit88jdg28HJw3V1eCq4UR9zW6QtfsPo0wStCh06pvviAv+
	 fw9qahedOKJiXw8Hmsh8xnQxD7gp+2MbL4egH43ZmK5EiyUwCXifKpISXS7W7CzKeVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437228;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=HwM/MwrhNrDBAD6O9ZJZwoGTUi+IpTyeoFfs2AmQ6+A=;
	b=j+aVlhXTDf1aOT4WMBaZGeY1MGrNXr6hH+3PWEv/LTcAcTvaDtbkHnKeKmytqiraefZ0
	 OoUuUZagBDe+lpuA7iww9nCcPBkOpZjfFTJcbs7gL7L5J7nScTyZh7QLoy+P5cgn7Fmw4
	 +X0hVCCbWCeR3btoXSwtI0+kMV5rp0e5B+LwJQzTPemBtLKY6i5eAw0FsgWYIG42QajQ8
	 gycIbQeX9JXp7cWX3SkoTS7Z4CANEPtG9rqT4QO5JSJAIdz7Sw2evCVM84ifB41gFqzzy
	 GEozas0iQvMLzEMk9i7HRqXIt5Ra+iIcOIXzURpllejEYxLzMZ0jnQQFk3GrTW4TJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv67M799;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9179606A322;
	Sat,  5 Dec 2026 02:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv67M799
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FB01F00936;
	Sat,  5 Dec 2026 02:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796437228;
	bh=HwM/MwrhNrDBAD6O9ZJZwoGTUi+IpTyeoFfs2AmQ6+A=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=dv67M799QeC6OyRuF3bQW0Rz/aDRfDsKN+k3rrw9A6N+d7jLh2HZAu9lMPJq2tSKd
	 3GzWtGb/HpdmJL9dd1SVfl5ryAtzxclsx6mgehmU6JMZ7tPEBJdh8sVqjccHkbJYBv
	 co7hwXidKxIpgsxrPmg1tYU8U19zwPNzVwOBm4TJj3GT3cGVvSNEIildYFlY+Iyfft
	 i5wQ2vyJxdG/c5heOr+0zVkS7VBCUzIexmkbCEerv8au2DoCHzWqPpzJnf9cDFEmtS
	 +c3MW37imXdGxQGKdfOjZ2Kwqttb3SImY7TEnaKw34o2mEjY6B9WN/Y5h24jrTguuP
	 ZzxDI4fq7ONEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BDE3809A0C;
	Sat,  5 Dec 2026 02:20:28 +0000 (UTC)
Subject: Re: [GIT PULL] pin control fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAD++jL=_iYGebfReDuw18a0dV+yHy+-mQukKnT7n1iyaWdN1eQ@mail.gmail.com>
References: <CAD++jL=_iYGebfReDuw18a0dV+yHy+-mQukKnT7n1iyaWdN1eQ@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-gpio.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAD++jL=_iYGebfReDuw18a0dV+yHy+-mQukKnT7n1iyaWdN1eQ@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git tags/pinctrl-v7.4-3
X-PR-Tracked-Commit-Id: 2a670cba36ef501faef8357b4648192cc37d417b
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3bd415afc7dfad9805961743430bbaf51c4cbcec
Message-Id: <179643722695.2010239.3371176283558656636.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 02:20:26 +0000
To: Linus Walleij <linusw@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux pin control <linux-gpio@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 4 Dec 2026 23:35:10 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git tags/pinctrl-v7.4-3

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3bd415afc7dfad9805961743430bbaf51c4cbcec

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
