Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799301;
	b=e36zn8s2N00PR0dLe1KSFqhXlSdTTxbS7DdSnRfX+mIEQrheTwD0IDWZLGa88JhIoy5G
	 8+Xlq03PodA/jnKqbFukW+93Ee7qL+GV1pMDrJHWa/0sIPlzkIymcQdgZEXrSTNuZNa5/
	 CGarOC/9PviqXQb+pC8vpzVCkEQo+H3P9BB+TXpIM6mQhfMCV+7vvG5qNGtRnVAU3z+4b
	 yIXtFUUAJbQ02G42unpW86jCjR4GbuFFEeZM2dCDC+aDgcRr9REwQG2k3OTCJSFXC5njS
	 UQs6QJt0tSV6udjzY91rVDvie35YBlQuy8qaNfd3Aaf3eRpqnbEWE0CqvEflqCuJtpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
	b=YqN5N+H8JG7LTg1Yb/MMyJ5duSMH10ktawp4arJmL0mH5e4bjQV0U5AX8BAFaxolfxzy
	 ffFm0gTXgnF67+MCMwIfsLv0+t4uaDU/vpwFLhvgQghrfTOUzEbj1HJVKTeWHmC6+SdVq
	 D6jiYQuTAbK7oG0fbETMGb9z2CJFzXDKn9rRbt837Cpo+cpkltSjha/sSBZGj155cA9yJ
	 4q2YRxmsFRatZupKeZTmdCReroWKnQ7nlYKpuECKqV0hNP3r099WT3Eqg4MomSVZkX/JE
	 gf1ux7oZyNkCiVgWEaVg+pY+uOGNFwumHrO7jK4zG14DzUhsYrNFcdCydD4M2WWy8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvAeNxEl;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A01606A33C
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 06:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A01606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvAeNxEl
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so474987a91.1
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 22:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799301; x=1797404101; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
        b=NvAeNxElqV8z7+WkHfpGxvcC4QVSlFORtTS9ls6gL0HDBl0JmQDnq6A+EB9LT6WJ2x
         OJ/4R61XXpJ9ChwnP17pwu6BxksJG+MPnuDYTuK45VBafbXarSYp8VSaMRrpGc+siyvE
         hTgp+Hi83CRbetAnWCZm3jiE0xQSAhL7ECkf5lEC+WtAi8atSGolR5bZoUiZkK12kt6P
         u0k1z9XXjKeu0U/oo4iooD1qkVeJk7rUq0KfRDoa1EGmD75aLZz+9KnCqdQVd69hj9sk
         hefQkspB717yye0Frx4s6ob5R0/rO6rPc1NoZiccQ/i25a6kYXWsLCnlQ45qvRMMnjr/
         fQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799301; x=1797404101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
        b=D0288jhO2YDwilqlJtUWXIG6xqmHsmL02jK9otBa2+3uKX/4M1+jKNOdf6VgMOanfb
         LIFYUciLrD1WqFo636zkMu2c2O+ThXGRIgG8IQwVvrqCLtAY+f3mJHWNyuvCrHZGnmIg
         qzcDS+m7HaNfH5vyT0hN2x0dhGrZaivSWFaj9PZMBVmnCUbtghtbTNrayJeYQGQaKbfz
         Vl7GUudzegf131E5sQCcrwTNDLBj54xPUT/BozhFoNaPnWVtwi9iBbtu4VyIb+1z53yy
         2eibviUC4cPF/vAJeBHhZNZ3QfrztgThM7oEy55gSLOkWIhqvkLSoiQSjG0WpfVJBbUy
         YLKA==
X-Forwarded-Encrypted: i=1; AL+hErGpVpGEbdxqmvvUpqmBsSs5/48Ks5WMeTMORx48TBYkDLFNlWzpwfHcQZ3pZVKc0aoyO6f35vujdEZi@vger.kernel.org
X-Gm-Message-State: AB4q+uG8B1ps7a79oMh9YnMovj4kiShffN0T2VPrIfan85nE9W4gRNq+
	EKTwzxtSccC56yDvP1sK+k6oXbNW0yFLICjFGZWNuUs8QiKLi3Vsovhp
X-Gm-Gg: AZFdTZdKhSrmZF8CNaqFay4z00qJGN96ACuPtnUybqMxgPdI1zhCRqc9tmD29TfLLot
	cdljldEACVKGJIfXXqOLHJjVXL+GP5sCfCnc3lb5jif6cvOYi93pSIxoaU8mYTG67JBcMEulK7O
	5L+YmVthSSwU5Xzjvdrxk97KWFn5LqR2W3jVTqqGgChbiJYGwVfVswncdiW2bjaq4de4q9/U599
	C63bXNsTwR1PaZPo91KBrCewfNvVkz2g8dtSuBE0kLD/za1Wlcw+cQDBzy9GPYOinrVNs4KzBc0
	w0H7aoDpnyIUYGs4INfgTJSo38AwwQ0jHAb/kMt0hOQCTNEvIbNMBgZOa21ZUvBpF43BBrikzOj
	zq2jlxp6YY6orxTRgxA2swcBzEy6g/79TKUfIekpQ8d21hqzIBwlFX39cA+tkMvixWGIOHKUZ2/
	hyxYPyfp9BOIivVFF0KW8YUrYRv4hfsnZI+t+UNrN8+HQDFxnCBGVMILSk5vQRBAq2o1uWdqVg9
	oUmjggE9n385UjguJbXaMMIn6sA/vY9lzGqzHhr7DiQPIeqtrcXHMUyTCCk6/KkBRkiJCsRyB1q
	bj7EKJuz9p1ANio96Qj6oUz9JCGDyCntzQit/q71Zg==
X-Received: by 2002:a17:90a:c2c8:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b86f3613f5mr2269784a91.18.1796799300855;
        Tue, 08 Dec 2026 22:55:00 -0800 (PST)
Received: from rigel ([202.142.44.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873219314sm816726a91.4.2026.12.08.22.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 14:54:53 +0800
From: Kent Gibson <warthog618@gmail.com>
To: l1za0.sec@gmail.com
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Message-ID: <20261209065453.GA62898@rigel>
References: <20260922-gpio-cdev-stack-leak-fixes-v3-1-7a0c7a4299d5@oss.qualcomm.com>
 <20261126124751.3184158-1-l1za0.sec@gmail.com>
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
In-Reply-To: <20261126124751.3184158-1-l1za0.sec@gmail.com>

On Thu, Nov 26, 2026 at 08:47:51PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> user-space in error path") made gpio_desc_to_lineinfo() return an error
> when the GPIO chip guard cannot be acquired, introducing a new error
> path in lineinfo_changed_notify().
> 

Resend this patch as its own thread, rather than in-reply-to the patch
you are fixing.

Cheers,
Kent.
