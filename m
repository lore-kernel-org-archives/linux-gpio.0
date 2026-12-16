Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419246;
	b=Od0dp8HTjsHrQN+uFILfCJbFCJBia4DMSzfMdJe5RzdYnlZOwIUh4IGY/zIHl5y5VaOL
	 aFkarz+bXfhrcEYVJKWhsOMs9+lz/fYAGKXCf1NWwT3GG7nWiO/9r/FEDbu3sd0mkneuq
	 1sKlrjb9bziw8fXMR5OjG5oNLyuyxDiQmZ7tN7ZAG+buaOV8BGI0d2i45bcb77Ndq2Pis
	 42AbPC5FZjERuQdsT/9yvRgHaU4iXKHaH973Sc9aDnuEIVfg7N0gdFW3phfZpbLbZdZVk
	 J36cBalyVn7342t6at47enPzoplHyx5JLvvXJf25hflOH1jesZFwvGyzHsxHz7oCoKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419246;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DJcu+SD1OZfZ0IY0zqrRCkI0TZhZJj/TWd3wZK2dK4U=;
	b=iFSgeKwhYf6A0rKfSGkfx9c0HHVV39G1N2OQ9yJaU3tuPc+jfae8WQ0WB/wSTglBGWeH
	 D7Hm95UDJzjj9OxfSyl5RcKJFRJXHOK6yDKzbAo3tNwPUcot4eB0yqNxA7sCNQCs/e0tR
	 Z6YNgAuqUulgVO6HneBio4d+iKIAULPwER5zTBAy0hQzw+pWmzOojznCcQOqqeAy32wlP
	 JrcpPrdq9wy+l4O+zOWg7iI+cvjZ2X1DBS50wH2xoelbsVS0sGwL/phDV4SjNgb81IB12
	 WISXcEfHVP9OM1DG3XEg1XMiT7968uNkSfmwXmW/OecByXDELVPIwal4xT4Zobn2zFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMXkGscN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E3CB4606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMXkGscN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id ED5D71F00936;
	Wed, 16 Dec 2026 11:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419245;
	bh=DJcu+SD1OZfZ0IY0zqrRCkI0TZhZJj/TWd3wZK2dK4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XMXkGscNrNz3PuegB/0CTJqm0fsjMbXj8h36DQREn8iETiSwyl9mzdjAUzhfSoJVC
	 yxAJtLvT41Rg9lUbzBUaUqNVWmGSHNw0AT1QpH435gx+ECHCugun2JxV13MGt210pE
	 7lWupF+qxRwv3Nni+IRmAq1Ocuwf3P5uHN62bzoQr6/aVXC0JJn0ws78EE+Pggb3L1
	 ANWgia5PFZPR2dpnLtCsJol+ziwvZvCI92vv7aTzq6LXG0cENbrbliygzTyjONAoer
	 F0wa+Q1IyoLvGv4IjGSP2ExFkAlI1LqLnatjDN4HEc0tyOlAudKaWWIY7R7emAnux2
	 gnFdyUbvZDXiw==
Date: Wed, 16 Dec 2026 12:07:23 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linux GPIO <linux-gpio@vger.kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [GIT PULL] intel-gpio for 7.5-1
Message-ID: <2kary4yt3y3ln6gda5vo2gemehqz5443lvwsgod5twf2splsjs@rmy3ngnng72m>
References: <ayJVZIsCISbEwbY5@black.igk.intel.com>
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
In-Reply-To: <ayJVZIsCISbEwbY5@black.igk.intel.com>

On Wed, Dec 16, 2026 at 10:09:56AM +0100, Andy Shevchenko wrote:
> Hi Linux GPIO  maintainers,
> 
> It was very quiet cycle (most of the patches came directly to GPIO tree) for
> Intel GPIO, hence this very small PR with the content that was in Linux Next
> for weeks without reported issues. Please, pull for v7.5-rc1.
> 

Pulled, thanks.

Bartosz
