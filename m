Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441555;
	b=FbmaBJ0SLo4H9zhRxsV6GnYp2RzYbs2Ry8dAMRVQKGddt0yS9KmkY0TKt5R9AJw3yd67
	 wnX9RYpRqD/3nmO85m4Z/Xa2dz4lA/FsMq6YwQzwjuDdnrXQmD8TyF74FeEvy5B4LvsPO
	 yKN1EnTb9JqJb+hUWU+bf4zCTpefKqG+rfEDk+Uo8w35hKPIqcDZzXJkrWYRg0JupBRWq
	 NBONAO1YQzkIHVpxqIUvqNvFWZSRW5LpE1Grejl/n6TBRb825mI5ub1dNgF2j+5Pylrqm
	 DqlNxlA766o7AcWsKYn7RhI4/i/EWxe2hFGNeGGUkIjulmGWI8fjhnYpSa/ZYO/HKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FegrRukFzFWskfGHxUm0TKTp6FTll4NwdRkxkw/174U=;
	b=LmmR9yLkRRXeFE9yYygmCituyiguHqOgCNJr8XF1tOeXtse7GkEgsNjvxrsnA53tlNRX
	 4S1xn6zza1a4NmWeF96/5zNfrAz1maS61Cnel6pkqjB8SNSib7HptVbFgyV4GbqMzvcey
	 XoUH4VA8a00SlmHwu8qptAIPrwCY4hGC7HTJiarM9C2KYVAQdkrVGLIVNyD/fAsc5ISi5
	 ECcX/KdswLtj9vMGJ5k0IdcqJRpvz8cPqzqbj2A1IOeolfNKtL6GRgxUV2pqw9CIenem3
	 WQ9cWPQaLoBIccHjaVFHi6ZcsHru/Rc4FdtXb5VnZhsWwX5n0sARGuUgM2Xz4Oe1vJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GPTDodTs;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4B7606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GPTDodTs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so21261915e9.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797441553; x=1798046353; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FegrRukFzFWskfGHxUm0TKTp6FTll4NwdRkxkw/174U=;
        b=GPTDodTsg4FNaG8Zb/Aoo97Sq/l/BfO6nHfTNSWsBt5M2R+yKcCZP9tAA5xT6IfK1R
         3t5s4c2nyJZ3p4uOoEgFh5PV/8M+8rryBfDhFP2tBoN8+Fcb1C4MWxbPfiTOePCjtJ1Y
         VZXQm15aXQmu9QQ24kKZmQanrQ8DNrX7js/xJr9bMwiVmWX+m3Y2sRky+FjBkXGLLYJq
         SEKhfYTv8HJf8dWlXSmL1SphCarAShulvMgsZjsqsDSC0yBALA8z0DDwvN3ZJVibNYvN
         Paq1v+00Y7zbSBHfWNZmXzHj4IfYbk0u/9IjtO9J9sgEDkEvId6cGMY6kwRxaZfDMg8a
         uPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441553; x=1798046353;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FegrRukFzFWskfGHxUm0TKTp6FTll4NwdRkxkw/174U=;
        b=VVpsOcSeWKtDSxhBqn4lv4pLViNhhG4d6H9e1OaSU42cBwWMtEXIDykeBKW3wkE2vd
         AD/aN3pauC1L2Ojpm1kUJKMyS+Oy3N1DSAolJrzDtJBCxA4g4COSs+A9z8WLYwSfwNzx
         +LuZc0vaOQp3I2yqpuNAa2ByTlPvqsKU9zqECEBfi83HfLolGri5OklfAGXRyPdmRS2Q
         ausfXlOQ2i5uIAi0HSaedK2ZV/+fa7RGGmF8NKK75zYIrMFpyZnqQucMMzWlnj49cmOy
         K2Dl78tDLwGEMPGIwTxVEKP9KxEEU8DUUjFx1zTN1KtfX/W5erGP+8Jv11oqY5Kbol3n
         CpxA==
X-Forwarded-Encrypted: i=1; AL+hErEeD5T47i0/KTzEUP+vrACqEwxaZUuc5cZYIGGlIEmsYSsfIYQ+uV5QDWGuTJrBttjWASnDpKOwGobp@vger.kernel.org
X-Gm-Message-State: AB4q+uGoLJ4rLSnQLIKOaoC//rVy+tIB3+0J040moh6ktNwLmMugn69Z
	NlncUIyE6gWidQ7b3OUeYja9f9oEZO2SuUS9Lrrr0Yr7ASz3Ax/Qt3jbJQAZy+4UCRk=
X-Gm-Gg: AZFdTZdLT8obFYDgvOsPuUqsF2mmZ+Eg79din51D6QgcCXIL+tr1uMnUbq0wmxvUbOW
	OeMFex7l3cL9Yi0t4XTxmKf1DIM9iHOaIu4/8W/zSQx+QgkpXaMJzsd8sZf1xV+AiidZDYdMRDY
	l1rk2ec4pm4AvkxalCdfjJHgvmXEQC34QWzWmDhRc9QAUB3SkacwJcTZHpIFnELBZHUlXkHzN3F
	1EhwM1gy9ZWH5VKXOaPsvvFNXpKqD5I94l6ySBWatWthXfuQfGeRS1E3x5RQ/EAQ1AoaF6TXpJy
	vdy1sxl4/gide9VqjJs3zd/jkn9V8Mrv/Va3vql/wWw244MokHMdtNWDLsfl9POI0wnHxGHsL0s
	rP+RpaU1KiDFEa/D2nCq6i5dyrVEpOVJYZIofMz/ZSL8Sw2R9zPozEexsH1+3JS3FK4bfBcv6rb
	nWiD2FRYubK8vyGnhaAlbRqinJkOFKgS/g7pYMolUnuLzvw9KKC2DjIhkI1ig8XVA49lFHQSvXM
	rFtjY1rq1KtsInjEC99wAoquzI3Pad9OVZjxz4c2HoRucyBCiDu1fw+vSf1m7UCTuQZnKmZ/WC0
	tO7vg2fCu+N6rrM8B3IYZWw0Tvge2iCAX790VzFabyEAm/VjNg==
X-Received: by 2002:a05:600d:6512:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bd972fd753mr24223485e9.7.1797441553523;
        Wed, 16 Dec 2026 09:19:13 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm142603475e9.12.2026.12.16.09.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:19:13 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 18:23:18 +0100
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Linus Walleij <linusw@kernel.org>,
	Andrea della Porta <andrea.porta@suse.com>,
	linux-gpio@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH 0/2] pinctrl: rp1: Fix pin group name typos
Message-ID: <ayLJBnpHX0em-C9q@apocalypse>
References: <20261216152808.18902-1-cheng-yang.chou@linux.dev>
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
In-Reply-To: <20261216152808.18902-1-cheng-yang.chou@linux.dev>

Hi,

On 23:28 Wed 16 Dec     , Cheng-Yang Chou wrote:
> This series fix two pin group naming bugs.
> 
> - Patch 1 splits the accidentally merged "dpi_18bit" and
>   "dpi_18bit_cpadhi" strings in rp1_func_names[].
> - Patch 2 fixes the "gpio32" typo for "gpio23" in RP1_ALL_LEGACY_PINS.

Thanks for your submission!

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Regards,
Andrea

> 
> This series is based on linux-pinctrl, commit 36727e33dc6a.
> 
> Cheers,
> Cheng-Yang
> 
> ---
> Cheng-Yang Chou (2):
>   pinctrl: rp1: Split the dpi_18bit group names
>   pinctrl: rp1: Fix gpio23 typo in RP1_ALL_LEGACY_PINS
> 
>  drivers/pinctrl/pinctrl-rp1.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> 
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> -- 
> 2.56.0
> 
