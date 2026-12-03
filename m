Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316081;
	b=D5ZxNm02z822aqJKv8v1eBrJYMb3fE24rZs2VgyJAemMFAOrHhNthBLROVsIE+I+OYox
	 DBV/NWo2pbzF8sH627zQnK0ntTVIkxZGSGqRN83cnUPDYSe39ltjSVes0PmoBxiN5OZ+d
	 5rUxSrDWJUhzNRIEuQ7aoSxksEkNG7IepRTxSVxaKbytK+3VLwUtE2ojgzEQ5BYzT6LBD
	 CO7tbcTnpc5mwWt8CxUhFlb4MHkE3Bm4zrpah0o4jezBDh9oqho9R/lI7ZHUIXYAB86KY
	 OwAW5hgCUzqlzVunKxMpwm3A2Misag/y+uwWa+c/qYa1Ui8NGyDUl4NJL2R0uOyoXzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316081;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=iYHJmhJfrPF5obewXcbDNbsdBh1FhkUNuHayFJjX7CI=;
	b=LIV8u5v9c/BPH7AghjPqryDPPtnlNsXYBaTzGjBuqk6FydvotuQrbUhtUAKoSFSqgOL6
	 LNBceFWIixs2JJo4182ZQAc6dBMZaEgMoGLyyQs9LRZwKAM8ORbepp2m5wzFCqt1M2eza
	 erR10nO2EQUVhpBYD32zgaCSONkExEXtRBCa07NYVyfwgqVz9XAKAIbdJCvLNKNmpDatr
	 cTv+Vv2/9ySaMfurSx4i/1Qoc+Elp6vDwlSA87TN2ucx3VF+klH8b+1ctex6d/PkhMY9q
	 B/yhDpPkVwl3bUnRB1xsEOTXcU9nfKBDfdQX+BOUnJjHeg0c7Pny1KbKfKDEP/iKJ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFMAHFx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B99F606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFMAHFx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6601F0089B
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316080;
	bh=iYHJmhJfrPF5obewXcbDNbsdBh1FhkUNuHayFJjX7CI=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=cFMAHFx9rZ8E+MaUwucIq9ePfa/V83Ob1LAi43c0dO5TSTA/Vka/PnSYB3/0kG+3y
	 umR+KwtYeiMRDC+9xkzzcCf5AhNLFP870lR7uuSIidG5p499dcJXojXCNjUa6t+GrU
	 LlHlvCYk/a0Zvc0SR1nTwlcycpe+iP9641vqIo/n+mpO9oIeKEcbCAd9xWeGKnTumy
	 wMAl/tG1amniBVEdCETwfFxpanx7+ACf77U3lcLH/RuGZQQLeBW/ppy8nqKzQGcQFt
	 Z9TkAW9YJwmFFDkIF6gwni/VIGMairqwqLLh7MKg0q7C94Nm626MRz+EpOgWLdaET2
	 5/QJqVmrM7cvg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B1F3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:20 +0000 (UTC)
From: preed via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:16 +0000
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
Message-ID: <20261203-b222122c1-d48a8cd4323a@bugzilla.kernel.org>
In-Reply-To: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
References: <20261203-b222122c0-c13a4a4055b4@bugzilla.kernel.org>
Subject: Re: Compile failure on drivers/pinctrl/core.c since 6.6.148
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

preed writes via Kernel.org Bugzilla:

Oops... it looks like the kernel config is too big to attach to the bug directly; you can grab a copy of the config I'm using at:

https://jpaulreed.com/tmp/config-6.6.txt

View: https://bugzilla.kernel.org/show_bug.cgi?id=222122#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

