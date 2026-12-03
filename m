Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316093;
	b=iuhExCu3/SabwqN7UHr+nEKHDstU0IPVuxLrwkXueYwFS1xwrST6p7dq417iBVdJic9E
	 HGw9y4INGO8k8nC8MQDiu5wPAB25VgoR6CKc2lEaqeJBDwir+/acEJkbKtThEhrBNqmzm
	 tgviRucVtQhnpRKFRMwa7fFPAVaLHfN/Q6u2nh2fFfnWoKGAwsuZ0p9C3osrb7C0lSErP
	 C5KyDL9Zb15BgITc7vuNFg7RLdrVf8WSTWPh+/oMRIATkj0zeKS1RHik9A4mkZTTi4aAp
	 p5MRDr8kX0SfX1+UJVl82mkGpQ9XA7dt5M6WiRuwP+EdEIXaARazYR6+XW4zg5aK1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316093;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=JExfQXnjKT6UDB0R2MbcA7/R6lab5MfW/tSnVy+110M=;
	b=m1cF53cgrzs/ugJyGcQFuBMNos3u1Tr3Q1uTUmx8uduoukp4nWlKUXfoeoT+fUgmPmSu
	 1kAZZkYTZrYawVPe4BidxOLcbD0EhjE1ZQ0C2ItLH+TaPOOVk5p+Zfi30e1oBWUKevvcc
	 XsYPZP0vonl7mjI6uQmxJDyMuFsuld17SdDpodnQV+dtMx1uiivlNzMguLPbsxFjtZVS0
	 2nhkIFxvzPEENwzyOyw9mwIMse4nwPU4uUMbcRwXCT5tan+hjAQN6cb8wzfu4LpUolggt
	 rlNlLCCQWTagpwVKyrdpLGuaIFKMnWHU1y+kkv4vIhFc19m8TTh3vibjqwHExVRNAsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIMHhy0a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48936606A32F
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIMHhy0a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266C41F00893
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316093;
	bh=JExfQXnjKT6UDB0R2MbcA7/R6lab5MfW/tSnVy+110M=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=EIMHhy0aZooRY+0vwALwiOplCiF7V/VtrNINQ3kRP7idKaeS3RgxM2wXtx/llO59I
	 0+3H+tSbrh3S7pW86Kn1DOKT1hRwHgl29brbDW3rtd67/XOo0tAd4YL0yU6K6lbZLe
	 G3Plveuo+fKWZRMNp1AmeqrxGOPy5GkK1QAX37hro5q24QgecgmNdDZh62X0AF/jEF
	 cHKVdTVQSP0mDKVM0jXE2nskRxV44j8gep2tJkVKmwR+u2+cyh+YiRkvIjdxRC4u5J
	 Q/5K5ZUU9mI3GkhXFDQnfXVyzrmmWtSGc/IaXdkDQRST7z7EzsueFuYuLg5qMsFRxw
	 mDIMNZ72V//YQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9FC3805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:33 +0000 (UTC)
From: "Mario Limonciello (AMD) via Bugspray Bot" <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:27 +0000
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
Message-ID: <20261203-b222137c1-fc59f23a5687@bugzilla.kernel.org>
In-Reply-To: <20261203-b222137c0-728a9d2b1a7e@bugzilla.kernel.org>
References: <20261203-b222137c0-728a9d2b1a7e@bugzilla.kernel.org>
Subject: Re: ThinkPad L13 Gen 2a: Caps Lock LED does not illuminate
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Mario Limonciello (AMD) writes via Kernel.org Bugzilla:

Thanks!

View: https://bugzilla.kernel.org/show_bug.cgi?id=222137#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

