Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623010;
	b=w4XVYuqQLAS6j+rrNOQUqN7QPZzix4aO8HUi/0PauBv4eOqgMEd4BjGhvxH0QPXcbsow
	 uUOQrpfMJ9xAt/48ox7t+ot15w/XWh4V0GH7M82n1f8CEQvuT4mhSPw2KY6iERtaTn2Dy
	 51bPhpkqQtVhj2zvWLZ8k5PZVeiyC9TsaLvWsMvjKN/gjauX+nWoCXNf417+oAxAcwVHg
	 /cIyp4vey9cx8JuePzwDHDW0pddQIoxLV84gODW1TdNzVJgnZ7dOJQFV6d8ppydMnPI+m
	 eWhm4+RF8xOP5tT893lIVGJrV5vcIa4jmV5Z8bUxYfgg2kvUGPjCzQQyUc81arKfjSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
	b=X95liRv62IvRkrfBqfpi45NGR3TFZjD2infhwbGHRr3lp71KEAtFVkCi9aBvKerWQVLc
	 /dhqtF0tZp56p4I7TUWFUOXp+7FCHovAbYKzLY4AXBSgWspQGLVc/3i195T3UzB64Brgc
	 xhfHFyeNlBEp2qp/UULMMwUsYLUsmNOMl+HsMn9CqyFnQuHNKTTO++PmQTPrAhRhtYv2V
	 U8gCozs4jt2XKsmXO+V2tGoy/OSMkRQByrvvHQqhu4eKSv0kVO96xKcjXi4cpnZD7eeOk
	 tLWpxWrExCko8AX0iQe8G6m3pHjq/+48qBkd8Blv138sc7ECUmoErSILM/W8pLme5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SVWzRexm;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB83606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 05:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SVWzRexm
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so2957576c88.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 21:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796623009; x=1797227809; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
        b=SVWzRexmn8lNXFS9AHcaS+i8zIPnibCFZLfjAu2pJkJTYiz8w+752ygA3mftrAh33S
         qxT98m7rBQpKOgCcsNCcPlunHzg5VpyYKiOjBdYAuJH/+f5W+oR50/BJYo7Bbt5wBxzz
         T4NBi9ooqRnProdWnE7yJFqSpDG8GThw8gvhoeWdvet7H0Jjd5bZS/ICMlutVZuvCnFL
         2TBgyfz0rbk9ooQ0lBTLAzX2ysacZhAn4O5D6P8eUN3zKVkiHYy9asRtZLnvujKTjLCF
         1xqdWSMJ7m//mf28MpD32jbBvgO3xgvd+JlNG4Kz/+HenDXaUWeanaXxCNbWcnmka1/U
         wJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623009; x=1797227809;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
        b=si9pXzn8Y4kpRsYrLlRXbjmNX5a++oCz9cD///0x4OfdX7ozVLULQ9YW3vLgE6Td18
         0sy46e5GhRXITs568ygUyRfjhyo9snKC9s9S9S5PMIxRB+UAVIwIpjpRV95zXcer9j5h
         JBDjvxazH/KZzo536DL8ptbQtdeWpxZ2l3DI7Spn/Q0oz/yu4AV7A6aN9MUlZJqMxzBr
         37K/tlDGiUEMucqToYv6Nai7O8p75659i0VlgPhEWMMrh0wfM09CYtfuIwTMuXRUM+Ir
         ypPS4J3Ntg43i9gUR4RfQAAIBJ1bgst4yq2G9UAzyQJXFnOEUcma+sh93geSAuS0/pIR
         VtJQ==
X-Forwarded-Encrypted: i=1; AL+hErE9Q9oXhkyutyTgTg4SXTUONOXdqfpwjsZnBXUFxxbsD36X654jUG49c/wXxxRHR/LfD+m6C30kfJFY@vger.kernel.org
X-Gm-Message-State: APuU4Z8cktIChilfbmG8UaB1p5faydDHSOoQtGJXXVgjn/uYT+4zqLLe
	cU9lZTuDGPsSnUocN+RY8IpZyt7aAFHtFLyNxDCDbARHCQx9Ccz9AOQnnfZfK3k+Ik4=
X-Gm-Gg: AZFdTZednoWonC35znwyDu2LG3bCmTNn4C762uLRMWA8A1IVriepsa6Vo0slO8azImy
	6hHZ2FdDu5xelIeZT45Lc91tK8su2nt04bGC848iOY9DDIlIcgWPXtxFybLAZlWxSNEq51mwpEg
	O6Mgv2UaoAJCsM0IzIH6yPx9sZqY+4nqTx3wo99fuqEUOW5IOSwZQP+MMXVhlNYPUmfHVRKDwfl
	du4GU8ZZ13J7TKWWe0pqGwWnmP5h2fUkt/VGqMso1IXMVvyJtCU4B8/qxXtEiP1Ky/Dt/1FmnhR
	hZC5iWHv/ZiyEHb54hkeUVubc/cjttROE6bgEnWJf4f5mpOwQVeGfTm0LR5oRmocKQgVRAvErxX
	KmdUnFuCjXk08a4X1TUpXWWK4aPH0fPj42watl56rkm/520taW6eQIuz9XummD58DOFH6NP93Yz
	E9zNrEgQF59t9lVjqcq1Tc1E8BOOt8pja3exCfrE26qxZZVyY7eOxAkwEAsXrsKewwJH6nLxc79
	nCrBR8N8d2SSNTgRWsCgR0iymEc4UMj6+M6p9hSONJlRyjtAuPM6pJ+6oX4qn0FMEPGPKlNTJz6
	b8BBxhdBf9OWSJommvyKjfkUaGNN
X-Received: by 2002:a05:701b:2704:b0:185:b157:f271 with SMTP id a92af1059eb24-1b5d70f698dmr8850843c88.23.1796623008366;
        Sun, 06 Dec 2026 21:56:48 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm31701272c88.13.2026.12.06.21.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:56:47 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:45 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org, Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] pinctrl: spear: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <axZKnccvZVpDKFZ_@vireshk-B250M-D3H>
References: <20261206214649.216303-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261206214649.216303-1-enelsonmoore@gmail.com>

On 06-12-26, 13:46, Ethan Nelson-Moore wrote:
> Many files in drivers/pinctrl/spear contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c    | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear.c     | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear.h     | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear1310.c | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear1340.c | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear300.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear310.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear320.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear3xx.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear3xx.h  | 5 +----
>  10 files changed, 10 insertions(+), 40 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
