Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316106;
	b=qUtR6y65XdYazRI9sJgVr3bfny5qdhJt0MkSBi0xsYKZ0PsABVC6xxKkcWdm2GHzql46
	 ewo8wQKdRNoHwP4MRZ6viMmYm06kzVN5b7+MK/2iirqmndCKuT+TcNr9lhEY/+37LUbfV
	 AtYvog8z6rImgNereIoCBmRJT3wcOadxh9fOJGa2/oOJc3yzuvCSloHhqn2qs2yac0q7o
	 PBv6nWbzPfyXOx9Rd0PFj1oo9nnhsN6D0ySOGayoeHxr4Vdn2KJunLzVLPfk1OT1RzJej
	 g+0bh6bG23PwcK9hIh6OPeCMIfE+Zkl/xl7q8wpaihaDCzllniU+U22DsgPkQhyuQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316106;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=x3UFQ6xcPIyUV3oDmgfk2FqdPS/PUqow7oTbRxtFtw4=;
	b=rAsIcxpb5GziL+V8Vj6G8mX7LToSgfjOwlkxvYZAJWg8Nw3mWjKMjAJJAtJFUkJ4aozG
	 RgjRvWHcq3RWk1iyJQXP4HM3fLQW5Vq+M+F+SJAq/hNZ1fWkDwlSzuLK/L7ufQvbdOVbl
	 q1OFuvAk9maQiRK7QpCehJzPLRn83jmlA5JMc6dVcQzgu1FiEqa9tAzNR/OdwOvEgNYnm
	 5TiOPxR4H91Obwox3iEunC7wje0xrZVRsRQ7UjbyknZn7eCFSfZqNh2482hKl0A8qBets
	 gGeNpkNQK+hTKNwkP3+xJv1rQ4/dJCjw/1ChUTCRQghyL5IMDdXHB+qILBFyjVRw3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJRyZu5T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11589606A32D
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJRyZu5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5BD1F00893
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316105;
	bh=x3UFQ6xcPIyUV3oDmgfk2FqdPS/PUqow7oTbRxtFtw4=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=IJRyZu5T4rAceYo1rsYN3zIm0sCU5hwK2nY7EPViJjXwHDlzpdyrxMvhaxiyJDrj7
	 axzvlq0ulfL8+5KzsKFyJuD2kXM7xI60aREnGcB11L+N2vdCIMv8JjJma2L2Nbmh3Z
	 FBSI0h8aV6k1MqnlxT8yVfGa/3h/Kka0cYxOt2hqyRngAv5r/UZU6bGdmB/NbV77r0
	 MesmGRZeU8eSJ/Sw7wPoummXkToK//ZQ2fQ51AczQ8p/A2IGzO8E7v1W2bL8y6Pg/p
	 Z5j8fiH4SMemfI6GpQ4PIjGIOegRdHX1vEJPeQcdNTQlzzgnc+DLVGFDgfTWsMXYMF
	 Ls2VivQREHVbA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D555F3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:45 +0000 (UTC)
From: "Mario Limonciello (AMD) via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:37 +0000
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
Message-ID: <20261203-b222242c4-21173b2db025@bugzilla.kernel.org>
In-Reply-To: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
References: <20261203-b222242c0-7291acd67c07@bugzilla.kernel.org>
Subject: Re: Spurious GPIO interrupt storm on AMD A520 / Ryzen 5 5500
 (floating GPIO)
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Mario Limonciello (AMD) added an attachment on Kernel.org Bugzilla:

Created attachment 311405
diagnostics patch

I believe we need to get more register state around the failure.  Please apply this patch and collect the new logs.

File: 0001-DEBUG-pinctrl-amd-Dump-controller-state-on-unhandled.patch (text/plain)
Size: 5.24 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311405
---
diagnostics patch

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

