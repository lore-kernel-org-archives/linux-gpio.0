Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590591;
	b=OIIdfuzWcT1NQlBnia3uR3yCpzGhCp3BNOvh+fyMM51Vag12xGxUZhAr7xo4dyjhvu06
	 WuBJhY9EEKXI8Ek12VLqzgbgxqyKEedc5Hpzv2QDA/uR5Y39RXGzqbMGmdJxknoo7kiPd
	 DbTDx50J/m2GBAbuavlz45igCuD+BsfYMYKkBI2VgXDbSntklETY148F5DD8bX7Kdsrnm
	 SNVt4ZigBBwdslwpLD4tQNa5PSicA+LDaJO9rlrAzehkXQTtZSrirp3OTIWKQH/qR5nc5
	 hOw1rOxaDwpgtVoQw2NCDOHwjyAEZPXFLZT4nmwTN4KJUqFy6RqbSIAHkNswhJDVHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590591;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rOaZ3ST+56QUpwNSyauLknu3HvBlJb2LrY0dZ5NIAec=;
	b=JccgrqjvbQ9lSOEr5vEF5A4Ug9HRfR2Sispj92NNSNQHaRVQe/BP/NC2AoZRbzOfxDlS
	 i4/Zel3V4JMtGkqOqp06anpYuzyKUA0SYS1GKUpOcipMgwamzvSgwLtSO6vyRjP7Y3j2Y
	 Cv/dfaLa2Y7o2ZQCO8wEF0RYiNwBXn5wqK7ELN1jzKPN7QPB566XGdwfBdcoTykqwhC7E
	 VxlD6WR6d441N6hzexlr/rbtV7oUGZFIt96LedtY5Zyg1J/ROdX0/2OFk1Ufv52Kf/le6
	 qGg5DkOxeGSUx+l2t4avEEaCE5qUvyifsHumFQBO5HqOlnvISHGwtyBBzmaU/m5y3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Iz0/duw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9BFEE606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iz0/duw/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 66FA31F000D9;
	Fri, 18 Dec 2026 10:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590591;
	bh=rOaZ3ST+56QUpwNSyauLknu3HvBlJb2LrY0dZ5NIAec=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Iz0/duw/tCjq+sjpdu6EOc2IHU5MKFsyAAjq98V5o0Pit+ex3dhZO58UVQUoLKRf1
	 SvrhaLafBITcCFSdkHyeffm2hvZH6l91bgxX/etBojOXGvL9rucaK4gND2+X1k5J4n
	 cmrCz7AZK6ELF4AsCwu7x2m00c0d8m0GJ3WJuQ+FH1/hCC5ZBVqsqIMdXPJSDnsjqI
	 Xj5YkPCxmhzPTHD0//SFXjSfypuebC94FysE+XDqfFbYhbTa/C2p+QOfJF8HKSXYwM
	 w9reTyCDX+Rlj7JsTxo8j3nAAZTMzY2wpo1Tv3YtxV5ErWi3iO6hx6EIuhJrowFEjL
	 TZnE7rADNifvw==
Date: Fri, 18 Dec 2026 11:43:07 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Bamvor Jian Zhang <bamv2005@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org
Subject: Re: [PATCH] gpio: mockup: mark the chip as sleeping
Message-ID: <yzzyqitelajlqgwtztjvdawwmp4f3comicbmfxzn2emrwrurml@vogqscfbh6mi>
References: <20261217130413.2741290-1-sashal@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217130413.2741290-1-sashal@kernel.org>

On Thu, Dec 17, 2026 at 08:04:12AM -0500, Sasha Levin wrote:
> gpio-mockup takes a mutex in its value, direction and request
> callbacks but does not set can_sleep, so its users may call it in
> atomic context. The GPIO aggregator does: when all lines of a forwarder
> are on non-sleeping chips, it takes a spinlock with interrupts disabled
> around gpiod_get_array_value() and gpiod_set_array_value(). Reading or
> setting lines through the character device of an aggregator built over
> gpio-mockup lines then takes the mockup mutex in atomic context:
> 

Please resend all these sleeping GPIO fixes with shorter commit
messages. The bug is much simpler that this version makes it out to be.

Bart
