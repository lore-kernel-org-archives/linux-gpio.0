Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316026;
	b=uhL2/l69kgIgM3QnfBLKTlRC07f9PwLJFRzm034ih/hvjSg1Pf80d1+fjjK7zI5Z2YkX
	 ovZnHxApMkKahcKTmNiHA1WRSk8Kr09BtVXdZuO14PhPzxMIa8vkBR/gXWsbETJ8q/Z3Y
	 0LCRb4BHrX3wty/WWMhnvKuKefSIh6dLQioChAV+shMWBYiF33Ybh5BOwtQY8dRjIqwHi
	 aQj0Tll4u6cmaHJeWQPCRf3sKzDgiby+kO6nLf+n9d0Z1AqjxCUWeJtLGYggUtNRR2LPw
	 F49Zpewh42jR1Eu4ioWvhYxV59WFlmZAC7sOxlJABN5MfGLp3VlNdkVLwMM7uI1Z46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316026;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=/tPGwB8wNid6vFMOEcFM7ezoaXwWjc6/2LQobKrfBxs=;
	b=zp/v8ukkYCPoyMd+cjp5Hl2ZAWAx+CjSur7DyyYcPxrZ8pI/eZ5VccFpW0J08hxStj2w
	 NY784zzzNaKeO4LZKMB4p/Y7ia73DcijTcwX3PLpzSWt7Cy8RmusT0GioV2fR9/49F6aV
	 wgWMwoq568yHB0PAIwrXhih8UCLt7W2jCRRwybEFPu9bufo7nRCX5nF6YXTgH7hMZiIGc
	 Bk9JC2XhCxVqYcWZHqp8ukfbH4HfPwM9K8dAjKQc55lsFVNl7hAn+fbmfC6xa5eH8L4Bi
	 KK4UBVEeMKBUtzzDdoeUs7JITJm8FWg+9Z0SnFsZKSV9yDVTrzcCogbeXxkEKhGdnTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLq4EVsj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06744606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLq4EVsj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFEE1F000C1
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316025;
	bh=/tPGwB8wNid6vFMOEcFM7ezoaXwWjc6/2LQobKrfBxs=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=LLq4EVsjcFK2+gypurMAlPDxmOAwFhps91BZheBkrsaf7KvYMjWEJsjMGfI2zwbtB
	 jAXlj16E5g/lLZiAykoHTZK0ydV2nClwycbxPYr0u6LKP4+m/RMfyh7T/QmZ1CcNiw
	 CJolT724/pEdCUlms0eAky7PNgBbvEunj/eJ7SujUOiUQUTblody1UhkA+hzfj0Dzs
	 BS07kjxul82RhZnFVNNaaKIcwQvZzhkT86yuzuEzEwNX65cqEaNdm6CLrYgV0QcceQ
	 Mkz0M7fqYblGmoLtAuEacO91yBMXH4ghjLSlE6E8rvQA5CvgheEYxdneVfOFZAyZBW
	 iDsDqF+1CnLFA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BF83805D97
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 16:40:25 +0000 (UTC)
From: Guido Trentalancia via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:48 +0000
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
Message-ID: <20261203-b220056c27-5f70f450be35@bugzilla.kernel.org>
In-Reply-To: <20250425-b220056c0-ca0f4862134d@bugzilla.kernel.org>
References: <20250425-b220056c0-ca0f4862134d@bugzilla.kernel.org>
Subject: Re: PixArt touchpad not detected due to wrong pinctrl
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: GPIO/Pin Control
X-Mailer: bugspray 0.1-dev

Guido Trentalancia writes via Kernel.org Bugzilla:

A valid resolution is proposed here:

https://lore.kernel.org/linux-gpio/20260120110042.1021199-1-raag.jadav@intel.com/

View: https://bugzilla.kernel.org/show_bug.cgi?id=220056#c27
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

