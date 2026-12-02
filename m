Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195285;
	b=xggpYzaU6Dvg/KGud71EZEqRoGpzdz7oOtZwGNNWucROE49ub6uC/JYfYa13MhnY2nmE
	 55bnSJ7doUJI8gNUe3ekbhPSdsdAJ3mJ+S81nryv6GhvwxbCp/fRwPKq/b1JZ80ZONlgg
	 ZsDjyxcfNXz0zoV9bXyE6vYhyWNQnsbdxiqSnhJ1DS2L7YtUh5Ur5TJhtClHRkf3QKiQO
	 U1ls8fo5qNs22ZRqHizufafT9zQLyd6F/NLD9uG+3PDJx5YV0KqFUfu9QHM1tSoW6iLWw
	 IoFOo1qls8RYC3oqow/bOId8iH65+zmhQmVkf3ju/JX5e8Wg7XmuBPYnWbfp7SbyR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
	b=j7XE5e9YKrfBDdegT2vraJUgvQZbdABGtQHltDuPT/diNMGuaTNaNgN7Xc4sR1u4ld+p
	 UaMK1+gmVolYch2JJt0wLh1C1rjpu6bX3HMD3BeJYLi70xICJ+s+wp/MWcN1DHQsWJewb
	 eeBr88s8SUyP4qicXzQAufU368GSCf6Xl+Ez6u5ttXuRz4ZfJZ6IW6LPlQb7kQzLs6b4X
	 mi3Z3tEXGKhCo+Fph0KFm9yt6xt2gBtxPXFdKjiUWmqsK6OdovY9MpyAL5pywD3E07q2H
	 pfZL6eo+44wId0PaMS++FhUTCcAbCmK4hVNuHOdGtFoEYAzeUiEvfqc4muoSZs6nylw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mh0RlzU9;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F77606A322
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 07:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F77606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mh0RlzU9
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2688583c88.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 23:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796195284; x=1796800084; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
        b=Mh0RlzU9tlfIcSZG3mU+UwEbJOTE1vh/DG7pIYVY4ko87qz0TovUBGJClPyUk64Qvc
         ljy++ZEVX4Z/b+i74Aw77yUCeaPtw9sO6J/u1ehhQv3psG+tEQ1VzrXvWRw8XTroeY9B
         KTb07douVEQlj64gh4/NlCVt/CQEglkV2OiO4prg+vulrL0Y600VoL7XhXGRXy0psbPw
         MOtb1QrBsmp8VhaHAyifVZ5ULTa6YR7Mc+y+QykJMua5nl7fXGhQPb4BPeoB07BGnEVP
         n72JEH88OwPdeLfykTPZy8ZHvEK7nmkT7O6ORfsXRMTtgestHvGbmcYEep1o1A1FCPmp
         JBLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195284; x=1796800084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
        b=zAChgqy09E9A41Bla7f8ze69tHmCeZWfMKtHOE3KnSBWNlTWQqpZ3cPFW+vtdXXlbl
         QhlJiZAuPWucBTSOVqV7hfQqEUwNt3wevVg7p5NeAmX59KygawzkcPFyViwH+ifyTKax
         MRsY92eFNbniMMk1FbLF3kk4DdbVfDNZfr/9Y/Snl1DLf5om+eN/I7Q6uf3sMcwHf2VM
         onKBUWvKH5Zm9QklqrAZ1iB/pwuaG9ro6S6BqW7yEpITtgDTu42uw+T/PgV7xw33+cvk
         IM6gkIlKax23ecHyhT176uNQ8K3CDmtCM3a1cKiBhe7M6qUzSUZKWHgxDaVJg+Ih+5G6
         nyZg==
X-Forwarded-Encrypted: i=1; AL+hErFVh92SCUeNfZ8Q6G6AAsbq2dpbKrhdtXC02N5ShX4HwDA1dY6x6mhr92P2jr1pU/0GOdMBGr/JCo0K@vger.kernel.org
X-Gm-Message-State: APuU4Z/msmNZRMCi6C6CKj1PgMcWjYNi/+RX0YBbOs7+FNWhUms0DKxk
	yEVYQstWNVAbjv96IMO49ZpMBGCJHdVLxDMHx932CdJZsLL2Wies3BgeWVuqFn7eZZGLHA+vPXw
	NUzxG
X-Gm-Gg: AZFdTZcmwaF0EDjvySD4z5HTsiNvdU190ccdakB/SzKsG1nnY8aiMGvGKHhcEsF+jEs
	MSInW8bforWJnHD+VtKV5ptz/LpBh2fHbkvaEOtmxLHRU9wqP//aSmWoGZEqKZsIzgR6bhpWiXw
	DWVZiyeYP532NrffpeGFsMt42ydohPnY/L+WjllXQNa0E4cMxW8ofpFlJDhmbiu9R6kgafnONvO
	qnEnoBGYdi4nSsoWgg5BtH7FOb0TYHU8437lqIV0lRGL+FEcw4Ip7JZWyRnq0MQ8PDCBxP4bD8u
	HvgTLqzTm0oe29SrTIvz1IleizDO42lXAToFXWChfYRPCvPv26EmABlyBFqvnA+7xFagy1Gpxs2
	+PTVeRvPmd680iIJQAGL2NDNaiLWJgZuwQvXjqllxDFtC/JZC8p8btwgPKCRMZeRp9hRwtHhi9z
	YblX9mqzz68efKNjgfwFZIk/1L6veGhLSvh3mVbdgvOzlSbomyFBe2IQUqPeO8Jow8plA0pdhLa
	Xw/Tb4V7UokPPwoiC+qrxbmxmP+sRFd1OYv4Asx3JZ6XqZT0H5gEZz0CXOhv5EydptEXQVPhpws
	31eFRohagrri0Oe0bweGh59eWMymeND7bpRFhRRhsPiaTLSU9A==
X-Received: by 2002:a05:701b:240b:b0:1b5:c45e:5e70 with SMTP id a92af1059eb24-1b5c45e5e75mr1846294c88.22.1796195283313;
        Tue, 01 Dec 2026 23:08:03 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm100850161c88.13.2026.12.01.23.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:08:02 -0800 (PST)
Date: Wed, 2 Dec 2026 12:37:59 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe
 failure
Message-ID: <aw_Dzwm11Pd-7uwY@vireshk-B250M-D3H>
References: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>

On 01-12-26, 21:22, Tian Xuechen wrote:
> plgpio_probe() prepares the clock before allocating the parent IRQ
> array. If the allocation fails, probe returns -ENOMEM without undoing
> a successful clk_prepare().
> 
> Set ret to -ENOMEM and use the existing unprepare_clk path so that
> the clock preparation is balanced and the allocation error is
> returned.
> 
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
