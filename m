Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329811;
	b=YdO1EartAYzHyR6dZVf6iptg2n3J5xdHcipTF+Q9wSBXOkHvkv0jqYolK+3Bp/JW1yDk
	 QqRlVxuvbTAD27dRUyE8WDpJcq4xD+sewFK/DLrVaTNeRtsJlv745dDMBfLOf+pP49/qz
	 zc21jI/cUk9nGy03wfJRYWS8xpuX6GYvUxUwnpCxZ2BVZdYsax/twd/9i/xv/qTHa6Vnn
	 LudJWqdVIyWvIHpbJMk+aeBgCtUtKOyAEC6jijMLNO7PBOkPGiCbzsbHnjwE/JGq4tCqc
	 RwZQFl4VcK2JKssOnquaGngWaSaqBasUrQG8RzeMLK8R3S0uYVwzpBilMSnu6Ff8tFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329811;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1mVfGAST1t0CT3Qnka9mSVW+jpVVByRRMryrUgUcr0A=;
	b=lMXwZ+wls1udGacVJk7R36Sg8+ZbHAH4OXAeQad7mQ83WQRZc7//O+34ypwW2VygOZeD
	 J2L+GJJewQNvCYmaO/Z7K8u9/eROLYtGSHt6QxqjRNxG4gMc16msHjuQ2gJnbgGpdk9vK
	 ZKAHHXLZpE779uHoh+mL9XWc0s7sTJuiFii0PjuMI6JdQ25gmaBpF/Z7itAGt/4KUIX9/
	 YA/uTykGt3uqj5ADnLGDJXtp3hPUeZgXRQDTX6m2jhkv2n57JVt5gIYnVm1ye63zOom2E
	 7HKJehFsxKF2I5FwnLKcBKfTOoVDp9GndxOqy14AHtVjvjIz4WbgH2zgXWooXuGemMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAsbuzD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8E837606A31F;
	Tue, 15 Dec 2026 10:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAsbuzD1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7A6031F01564;
	Tue, 15 Dec 2026 10:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329811;
	bh=1mVfGAST1t0CT3Qnka9mSVW+jpVVByRRMryrUgUcr0A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RAsbuzD1Mz8Hbo3uj1s3yTFqKb+QJ/ipnm0MRyCVy1gmzyIMJR3XfVtdIYs5lyiOA
	 Lgu/Z8OoLpdhtTdvki1USKRnLzF+8A0sJp6NEUoYQcb5PbGOUW8b14qYuWBhnljKGA
	 O7mcSertcNcCn5mu5OxW1CxgbIJ1QWNNFQzvYMM0R3SDM4OMX/+SHVk3pFoaEEBzYP
	 B9vS11eieLIG3AHIKIYkpFXZe+tpiHhP/loUo4dSJlVjQzJCCImKH6f9l6GJ5JevOd
	 sAF4AJpvBovcxh/FQATnmmTUkeIyKC1dAvN83PAhtf+mO+IFygkLumDmvDGpY+w6A8
	 h/pclw3dfYZiw==
Date: Tue, 15 Dec 2026 11:16:47 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: bound the gpiochip ID allocation
Message-ID: <l5tmz5fbpvfkp5n3vywy2x5lqs6glsobczdsankx4wrwcs46b5@7rlrgoygmglr>
References: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
 <20261215061311.393157-1-chunyuzhiqiang@yinhe.ht>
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
In-Reply-To: <20261215061311.393157-1-chunyuzhiqiang@yinhe.ht>

On Tue, Dec 15, 2026 at 02:13:10PM +0800, ChunYuZhiQiang wrote:
> Hi Bartosz, Linus,
> 
> A gentle ping on this patch.  The original message was sent to older
> addresses, so I wanted to resend the pointer in case it was missed:
> 
> https://patchwork.ozlabs.org/project/linux-gpio/patch/20261207150115.83858-1-chunyuzhiqiang@yinhe.ht/
> 
> The patch bounds the gpiochip ID allocation to the 256 reserved chardev
> minors with ida_alloc_max().
>

Why would you send it to older addresses? You should use
`b4 prep --auto-to-cc` or at least ./scripts/get_maintainer.pl.

Bart
