Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923315;
	b=bEVH3IsQKeFvbpUB01RRi4bNXr9U1gCHE4R5/y7CbewgPe9WcUIWYnMFZhaBoM6C5J3G
	 FvYEOdvPit2dcXXRpZZKOI9rcEhF3ikhtrsbNzKK9mPtvL4F3oEXqU/M0Zk22C2Ft/v9+
	 4WHJ2fYMnTE0LeODWFZGEKgjSogr9GQLhIiIWvrtI2HjshjPCr/2jhRNIBI34h2KBjUFt
	 CKrSN3Dx3GpebOIn1liGzpa+SkwQ23/i/6LZsfFdDT8I+lKX1YfHoRSaY1zc/GoZwYeP5
	 sxokPuw5wnVLjGKfYcZ6J9cAkHYeNglZ6cT3TXSCqP1X2bApWZDKFAAYM5VHq9ZyIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
	b=YIUQrtWfGoDAIRjI+kXlwrL6WFycE0uMPJPKmsX9F6XxdTJBQaVvEt/rY/8ZYLHqxuVQ
	 ABvnkv2hoAQJXlu6O3fJOJXvRi0V/JD2LGefkVbIbFdGqS/zL8CWhpAnPuk8QAYiKNlkF
	 QiaE8ICau1uAroFQWxuSbK0QFqeEIY3qNdQ0TeW8NqyoydYYguuZdO6bRliPj4Epgd6te
	 NKe8FvzZGT9parvbTsYCwfKvQs3TSZDZEkwYjhEOQ+KTWjHLDfisPTz9J6z2IadlcqR4e
	 RM3yBwF0pYaoQoMxwIJYldTrDL7hFuur13YEKahiTScJAAiW67LvCRBfOIRaSo37jaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHgmCAYL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571E5606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 17:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHgmCAYL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so4010392eec.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923314; x=1797528114; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
        b=JHgmCAYLQZJV7/kxND3pdjeDNfK4+tcm95jcz0xjEn3MJaxOAEEpa1QNvAnp0ckN1Y
         XwGId1ry61VnBn0Esa/vTzRfMxGoyOIJvcCRkRsz3O+D3tfT6FdqK7FMe+4SHmOStMn7
         bgjcm4Pd/kR7hmGeMgruE4IVKAQ835RDgwt5ZP4FkKcreshcwUx4wIZhboS2h+HZ3YKK
         FtXzUapy0Wk7tNpX3ujLpEluBiGR4qur7a4zYolVDqn+81tdFKRB6FvGiHE2XlAKSEoU
         l0EfL5U4djqoJXXD533vgMRyTrjV6+th8daeTpLLzi9WSG/tfUZ/wt/zhvR00ykQJWpc
         H0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923314; x=1797528114;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbELuXxFjtSGxeBMf7OpvbEv3YjiXRPxXELXD9t7k7U=;
        b=0/23o8RRcjD/RJDAWxxGefKU5plw2GHWrpYUoK0eCSC9jaPnsCWWxgk3NR2rodxUJA
         EUyNCOQyXA13Y4tm521wulet7n+wBM0d4b1xJR2ulRP9xUnF/Sg3cxD+AFyXInziSKLw
         BS9yrqXgXp4c/a3xn+3RrBjap16WQmoPe61Vh2G4y4mVu7/6/gCI+kjgIDIoyVFfPLRM
         XZygzM/LpjUtLKh8/SxLsQgRA1uYVAIYZF0GfAeUSzqVf6aOBC0wFJzBnlOfICooc/Mt
         tQJY1SLdt8BvwzXFNzmo50VJjx4uUnmRs3KARdwEAmpzNebvPSzG+mUU60jPrCygCvM+
         GArw==
X-Forwarded-Encrypted: i=1; AL+hErHGk3gweggFeAa25A2gQy64y8jGPtXdOxfOmdC/h5Os/SrZGT03+7nlaBbkcHECmtSg0uP5/RYk6mzB@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ofsgn8Du/9uu4IkW+Og8IV8MOlhO2kPLCXlmTtYqDElaR30RL
	rWGbIjC93NqIlCq9Yc04UG6Dj0tfrnvkdr20PZ9T93VkjS2th8izdWdy
X-Gm-Gg: AZFdTZcZ3G5kRUMKLEZf7/K8QdBJE7koCptsumWdFZyPvcYMe9+4n52c0Zpb7q+Haxy
	3Cbpk78yTqGb+8Vyka81rfh0JNssVw8IceXRmtaIZ1YXRhjV/UKl1JMZZraeOjnvIWZEh1rJmhc
	J/hsoOTZd0GEAVl7NmXH3B1GUEGT/uXtxtgjGfncrXA83l2W7nUYsvdOAfbO0Em1DLIUO6c/UUn
	8MhOPa/QYQGEdMNKxRm7J05dIeE3+u/F94998bLU8qOr+MOV4wDyAVfQ6M9Zm8svSl8XmHi8Ts3
	F+56boiYL79x3loviy9N7kh+xylBnyNIeA32CKqjY0IoriELvaHbd0VqJ+8B0tnxFA0h5FralA1
	rVNc+lqxONqswoaRekAqjv+zmmPoQqfZYkWS2regXREpHSsdQSTc06cCOWLklvXG6gQDiiuflqr
	AJTxZ4gpwgql7YYhLdIxvg9zR0AO35ijJKns+uED8BR6VrO23O/Cu/csBKBEUGE51/DV3GSDY3n
	z/NKmMhNrwD06KXhqM034snyQYIPFhG0rOe1hccXF+g9eMmV2mJJA5QTliGvzNz0+e+ZvBV4QuI
	KTqCFGHQGDeBJon2LHz/Dr6lbz68p44oIeOPi8x6feVcUpb1jxBg2qngHHhXiY7ZWr7G0XJL
X-Received: by 2002:a05:7300:e58b:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389bc32fbaamr9411548eec.7.1796923314331;
        Thu, 10 Dec 2026 09:21:54 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:305c:93fb:9fea:a2cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm20989003eec.1.2026.12.10.09.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:21:51 -0800 (PST)
Date: Thu, 10 Dec 2026 09:21:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Laxman Dewangan <ldewangan@nvidia.com>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Lee Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>, 
	Heiko Stuebner <heiko@sntech.de>, Herve Codina <herve.codina@bootlin.com>, 
	Christophe Leroy <chleroy@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Nikita Shubin <nikita.shubin@maquefel.me>, 
	Bartosz Golaszewski <brgl@kernel.org>, Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
	linux-sound@vger.kernel.org, patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/12] pinctrl: Fix firmware node reference count
 underflows
Message-ID: <axrfZ_L2D4grDnEI@google.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>

Hi Linus,

On Thu, Dec 10, 2026 at 03:23:42PM +0100, Linus Walleij wrote:
> Hi Dmitry,
> 
> thanks for your patches, much appreciated!
> 
> On Sat, Dec 5, 2026 at 7:39 AM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> 
> > Dmitry Torokhov (12):
> >       pinctrl: devicetree: Factor out dt_find_controller() helper
> >       pinctrl: devicetree: Do not re-claim hogs for sibling devices
> >       pinctrl: Add optional fwnode to struct pinctrl_desc
> 
> Applied these.
> 
> After this point the patches do not apply to my "devel" branch,
> and needs a non-trivial rebase (maybe other patches fixed
> similar issues?)

Is your "devel" not published to linux-next? I just rebased the stack on
top of the latest and it applied cleanly...

Thanks.

-- 
Dmitry
