Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254978;
	b=AXigcytXcDjNf2rshHzNGs1gpKcCE0A2fN6EfNUWilypI/OvEOttlzgBHko45QotFr1N
	 287W9qo7WaOmIUyfjCvKDK+vZPpCGwnWhaelwSqLtKLprangF1zhZk4MD2CxFQP6s2pSj
	 21KSUGcKgTnyRW7do9JTPNOCOsQEDdvITEcIZ+cyK4Yp2sg4kOdibKEbl1R5iCyQZTZJg
	 yH80cvZMDQ3PiMzwMAT3NbJgiqxwTgbo3hB1+z2sBiLPkLACkX83JIsO1KxNjwjj+hfZJ
	 BKnoXcD63LlrJpe78vc0ePbXaeXvdeDYzIp1Z4bPO4Zg2LD4rheYQuSvGqAgdA1HWUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254978;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A7hsVBSp627rJaqb4017B9D2QNdksf9J5BpU7PWDbg4=;
	b=ttV4yPvv6rR1fP+MuqpQDB8uyQB6LEasH4xL/hF6TUw2uA7LCqma06/9GH2hVkyR7cko
	 YC6Jk0kj1Qw4hGmJTjwwatEkt2TJhsVu90vkxcl4/do72h/hOQAs7sR6GCgt9MoQQY8JB
	 K1P8/5OmlDH9ugGJ82QZoNuQ6MgODNLNSUyG4tIRDp5ilA6GliEngvjHS+P+ZyBb+kHIK
	 T3TAzHKoWJhnGNczR5Mj017Gj60MVRXH4pCfUNEt/x8L5DX946eY38IJdzLSNuikT8R3G
	 mRM2vG2KAYA7EcZADA/PcfyVOjmy/f10WhBuT32du+EJ4sRAGwOSO2dVUXQ/B05f+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQVJ2KLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 50669606A339
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQVJ2KLv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3CA561F01563;
	Mon, 14 Dec 2026 13:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254978;
	bh=A7hsVBSp627rJaqb4017B9D2QNdksf9J5BpU7PWDbg4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AQVJ2KLviFTVYJ5yhnX8qYWocAIGLHn5rSf1x9+oDRogWnuSgms6An77DWUKaf4Kp
	 71Zqg1AKMyfHfWhueVDIQbDVivlYlkPhENZxk4OSxb55EabUrYvAAqtRu4nXHH4TG0
	 LzqRr1NELhLTIDxE7Zz33EHTHHp9LrpqC2oiphJarqVfVW/TwFItwUy0YkuTXZcO3d
	 mikK7+Gno2wKtGn0XALdOmytcxfrREQIwyLHsBcG3Y935giM81xAFxo9P3RXw3qD49
	 yw0jmJHQMdMdvK6rzI5ipR5Ksugzv6WYh/Qnk+YaZD2ioAj5zp8P7OAx5sDrkE/26J
	 nUnuMxU+B2QNQ==
Date: Mon, 14 Dec 2026 14:29:34 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Message-ID: <tmqd6onhi2yxu2ksr7y2vjf52zkaji2dghm3cvijjpntlkdbtn@7mpif3yuuojn>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
 <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>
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
In-Reply-To: <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>

On Mon, Dec 14, 2026 at 12:12:25PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 06:37:25PM +0100, Andy Shevchenko wrote:
> > There are handful of drivers perform the same check in different variations
> > over and over with a potential to make subtle mistakes. Unify the check by
> > providing a new helper and convert a few users as an example.
> 
> Sashiko is clean now. Can we proceed with this version?
>

Yes we can but you sent it three days ago, haven't we talked about
giving me a week to respond before pinging?

Bart
