Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321790;
	b=SRzxU3fYCNto2govPyEjESK5CAgiLEsGD4KYupanEbJgu+TyxtlTY5Xm6elc/r6BRa9q
	 lHJQ73fqacWoB+J9++53z7ig9wEohJlcZU4b5Ec2JwcrxYGxObiB+//VNBG477/GK2gwF
	 uI2vixeEQeX6xxjJZBRi7agyJyGraOydfgt6j0r47tEzUt8r4zUdnATU+z9TOv2svXGae
	 hmNn1b6KLfCS38wNrZzo+Ga7Pgn9y368kBrc/PLUSOJ9H7RNfFvsaRnCd7RWSe24z/2cG
	 I3sPvkaPFYfHoevDyEUuwYBLo7+RKXDBe0nzVdmU0WhrIO1lEiPAHF/uTrPf5v+Fh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321790;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=uSGnpZ2Hgn3mArhkavu5Qge8IRrH0YyBYfeL5jK1IyU=;
	b=gJWlFyCfdlI2J+P7qjP2ETowmgGBfQXiXJDIQpX6IxSJBgOOvdiMFsS8AKT91WPpNL19
	 eUBB9r8M4AIQp5p5dxvhILHSN4tUBbbxV7pUVXfspAOqLdzGdDZXC4DAF8EIrTCE7336j
	 sDw1c+aZHZ9EF2/S43OeGLltECq2QRqovrsIrnlE/gLLLKo3wRg541o8t0ORhXpkMT1s/
	 8uJ04n9DDp7TnF04Wx+xyvxQiCPGHtW4PVLM7Zrk+Tjv1C9D2uIOH5IRmA5G3ItckCSm0
	 zg5I6Ico7+v/XXyiq0n319rTHW/wODm41jV7/YyoxDbW2rAsjjUucPuayzbu9DA3DLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFROBzQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE04606A333;
	Thu,  3 Dec 2026 18:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFROBzQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F901F0089A;
	Thu,  3 Dec 2026 18:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321789;
	bh=uSGnpZ2Hgn3mArhkavu5Qge8IRrH0YyBYfeL5jK1IyU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=oFROBzQTRloYEO6hS1x69v3O40EC3XCA4IsUH7fKSa5ZYtZcgeZdAXX0MtBaGuD/h
	 cunB7aqLa2OnUkImwDqPDpbN1KGcvUvbgf59lyfvOBSNz2Ow8Oq48qYLioDy9c8VG0
	 p7ktYtPa7dlAeccGBmZOdzaxxhUKrar3ZgxX8vkrS7oGFqB8rdkmYvwuti64ALOWHJ
	 4Wuv2bOmjDmlquBoISYnoFosybzhGc8oQvMwUALYiyO6x96PKcXC3XCofOlDFZxNqN
	 gNCKO5va+dM+YcL+JEJSNQQoDbgrUq7ZWb3YjsuVU3ZmJzc3i09GtyhvDlAfKq9fQP
	 +je1ZMpZ9CVsg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id C8F85380DBFD;
	Thu,  3 Dec 2026 18:16:29 +0000 (UTC)
Subject: Re: [GIT PULL] gpio fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203141429.30840-1-bartosz.golaszewski@oss.qualcomm.com>
References: <20261203141429.30840-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-gpio.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203141429.30840-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git tags/gpio-fixes-for-v7.4-rc6
X-PR-Tracked-Commit-Id: f4379936003e4a233ed8d7b8ab299630bae85fec
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ac59c6b3d27768be22c54422502bae5d156b56a1
Message-Id: <179632178848.109876.14077295636345457150.pr-tracker-bot@kernel.org>
Date: Thu, 03 Dec 2026 18:16:28 +0000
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

The pull request you sent on Thu,  3 Dec 2026 15:14:29 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git tags/gpio-fixes-for-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ac59c6b3d27768be22c54422502bae5d156b56a1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
