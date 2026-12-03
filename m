Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316027;
	b=Th/26uWowou/mTZkYK4j6XzwSKAvXQbcEp0cy/0LFQ5bLhiumnIF3Lcoe9cx52vf766G
	 tIQxAp/FGZCALBqPO9HuZSUSY0QiLIy7gjuq8VTjBk9UlU156HQVFC9t7x9PibsD7FBBd
	 /9d6CBrQPXcCbMi7UcADsNmrD8GJWTDla8LvC5/D/TZvViR4oTFjWxEr+vzSQG3CozxIr
	 x6w/pGnG43OO0BeYlKf/lvdYK8us9nKxpqtsniQ1oXh0aJZDKqtop8zXVIbLX9kvjHbau
	 HWhReUaZCiOoI3Y8a2su3qSuVbcNNtNtD2hYcWibr2ChFYZY3Afy6Z6Xna1VFopHuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316027;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=mcjBHxvUAkJs0LN9J8HOP4p37dzCRJMucjyGsgt41Ew=;
	b=HTrkrJSotok2vQoTGXkt7Jvy7R99eXcL63Ls/AboBRMBEkI6t0C7ly3fNj5TlTZs9nJi
	 iSA5kDtdf1Fhm7wDBa4JJjmbhcmKYR/PWTw3t5Xgkk0hiDzLCgLJJgBf72Q2s7eYPWZKx
	 42A+EdMGFrdcwlrIRaBw37yBNXqFPGVRNPxOaiDBCB5L+W7pc6hF71c+OrENvp0rvzyOn
	 PmMLbU6kKNzNdkixFf0ZufTitt64T96Nz09SO32V+IkjnkwEPsTYeGrIdC3cNKl+Eh9Es
	 LVvhd7TcrWhCrvh9LV7JhJMmepBtSLTKUOEX+6hgPqf/t1nX6NxDlyyGQTica5+WMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpBhKKbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5450606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpBhKKbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C231F000C1
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316027;
	bh=mcjBHxvUAkJs0LN9J8HOP4p37dzCRJMucjyGsgt41Ew=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=JpBhKKbOE2vh1+uktr+mGVkVjbQiG1sq2QSdumN/2sRn64TKCGQUXdBYxyGSg2Kh5
	 OEJK9JDS/aITjmwXu6ewoZJ/Tp5OcKZSJf0mfvCZHMdEsHzgYQPMI4myjmNQVAaQjU
	 R8rJrfaiqCgRsFw7vSfEydg5YLurNDkggqs2GsKzf/EXlXtO46PQG01jm814+JUPxq
	 rhJ8avIGm/Y9hmd3eNAePYS87MaJt1QSz+afJgDm5t9ijbG72iQ7aq51vqR/g7Jv7A
	 aRw0pv5gyQG55dhI0lkMiBRpxTACd19dDFOThlW3XSiUOqu0lTT4fIPnjnc4AB2A1p
	 WOxrVkq3qz1kg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9D83805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:40:27 +0000 (UTC)
From: Guido Trentalancia via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:49 +0000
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
Message-ID: <20261203-b220056c28-480ff6e50852@bugzilla.kernel.org>
In-Reply-To: <20250425-b220056c0-ca0f4862134d@bugzilla.kernel.org>
References: <20250425-b220056c0-ca0f4862134d@bugzilla.kernel.org>
Subject: Re: PixArt touchpad not detected due to wrong pinctrl
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Guido Trentalancia writes via Kernel.org Bugzilla:

Fixed here: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=fc32c5725fbe1164d353400389d3e29d19960a3a

View: https://bugzilla.kernel.org/show_bug.cgi?id=220056#c28
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

