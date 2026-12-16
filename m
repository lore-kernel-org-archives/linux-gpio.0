Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435242;
	b=aIFGXIiztTjdlhCnQsSDmBAl17683nrkBOj7MHQnTVkhNSddwReBX2sd4Hb9QwOZdIld
	 uJ0IQhPyHW0dBeJ/e8R9X5n80HeehpuVK3v+0/Yfp0HiyvMKbLoq1xh5AtNbD9b1xpYJX
	 7T58Kf2rIeENj9yPodHWyKsod85v5QxZW4Fo0A3yDWDT0dA1KdCezTGUQQugEJYhnrLcM
	 2aLmr+KPmvKX596wKE5OGaUu3cbdL3KtfCoqSf9NgvnWeyrLoRYNDZKSy+i74ucIyn+pO
	 jseB2TVzAUOc+zttcEUD7axLsF4e56N1MaE48TdgEbsZ5+asSOXfOv/Ok+GEu2gIavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435242;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=MNTk3MKFrc3KAoMT6/vWGMIPsRp/yVeNz/pvgyrB4PE=;
	b=Sgp7nc2HHjvs80Ib8R+mp2NP5RN5ZE6Yfeup6QtlnuSobj/EkngxklY/g/KjZBgUboEN
	 ETyctWAc2InPrxn2c/zR4UYyq+AKxzosyHk/2kaeCcF54OrhI39RD/XBlw6kq8mojdHbW
	 RuXJ8fJZZwSt95L2TvSXxSEfUccQmOzfLPVUmqXfSUS7sIQdEzeDVN18sKlFHheD5xfXQ
	 PMvVCiS7S0JxBEPrPjgSddtwmwEclu30rq0H5ncvQUokrTWL75mmEoTyxWBntzR2+vVf0
	 EOvHrT7UmwOMi7fhSYr7Two+IHa0T7M9WcZCLunmGpuU5z9mTY4j8FkT0cPc4KsjCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knnbCtqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29E3606A31D;
	Wed, 16 Dec 2026 15:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knnbCtqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DBC01F00936;
	Wed, 16 Dec 2026 15:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435242;
	bh=MNTk3MKFrc3KAoMT6/vWGMIPsRp/yVeNz/pvgyrB4PE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=knnbCtqI9WdKWi0xcLM9etPbiZem/7dRRTu7vEOzeS/2e4WOcgyhw9pI6rCxDu0RC
	 MI7Q7VQ8jSIr8pM4TGjv4kpOG9/7X8R3ap61U6RXO8kqK2tAIoHGmF4lzJ0A/6h62M
	 c4awmOHVDvK7twQaavQqxU+o37bhpTheq2KT/ikaNj27W6pIylURnF8ksdI8LsTDdK
	 9lMXGSAk4ff/5wLt0OnZyTWkcndRv9hVXZwk1O5ohtTQZZSpTKfFqhJ3JK2V6REOfu
	 Jbj1WSx8infMbfjJMiQJjX2rGlx7fbbOp7x2pa65euSR3CN3zsXPRlbo7YhkaZH3hN
	 HakAkPIZikRxg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59F313808236;
	Wed, 16 Dec 2026 15:34:02 +0000 (UTC)
Subject: Re: [GIT PULL] pin control fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAD++jLmD6jHiU0r52FwuTDn6e4kg5HT65EYbq2mLPRkqPEP90g@mail.gmail.com>
References: <CAD++jLmD6jHiU0r52FwuTDn6e4kg5HT65EYbq2mLPRkqPEP90g@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-gpio.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAD++jLmD6jHiU0r52FwuTDn6e4kg5HT65EYbq2mLPRkqPEP90g@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git tags/pinctrl-v7.4-4
X-PR-Tracked-Commit-Id: e2e6bdaa6ae6e78b30c8bbce186cffeb6a6e4d3f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ddcd92afaf4439d6cf6f4b5c29f0881cda4188db
Message-Id: <179743524105.1240636.12351309578127540528.pr-tracker-bot@kernel.org>
Date: Wed, 16 Dec 2026 15:34:01 +0000
To: Linus Walleij <linusw@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Bartosz Golaszewski <brgl@kernel.org>, Linux pin control <linux-gpio@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 11:58:25 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git tags/pinctrl-v7.4-4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ddcd92afaf4439d6cf6f4b5c29f0881cda4188db

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
