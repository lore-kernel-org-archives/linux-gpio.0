Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797196427;
	b=rEW7/OTqO//FNNE3WATtEznKzA70p6zkTum+ZSaQvnvmSldvV4m+os5wMNPK+5A6+liW
	 O/W0vx3a98C6sPV7ihyEAmtj3jvvosyfoHJ+cfb/UtSAfy6uqcy//cuMPSf29U0AbDLBt
	 8Li9I26WLgdKzAXhUsuAKHYxWpvRojB6w+KaUeMglYuRtNRc3z13HS5joSmS5IDSLvTUd
	 Xu4mStkPmIQhANV39AcC4O6eiBFiL++NyL+JEh6LmvVyK/OmpwfdOW+u7iz5Oed3EJ35M
	 /w7fn8t+P2mMrLlXQpbIelioFfpcOczJKpSPIUbOYJ4bX+ZDV8xRyo0sD8Pp7mR8YUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196427;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q8pLVtMtZN7UI/b+QxXL00/A4V+KdZWyd4JrO0s+cys=;
	b=1dUE2GGtnP0ED7R6HNqwYkDORzl9FBtvHcB/bXyQk6avygBjSE8Ls79Ik0ORgnkAh94W
	 apwNmrFJLYm9Ynq1yxSXbd19H1lDqCQlw6lBOqdwY9EPoN6UUbQ4TQ10srVph7wcL10hY
	 qdfs0+elmixPm8IuulRvR6QmhVVYe92JX50Sd898B/uGDABWTZTc9H5y9gnhwWtW7PiX9
	 5kb2xrOkLrIQzodpoPyXyGAMC8W2IxT2F14ySjYGfc38Qpv6l7CBl3TOHaeOpdzdlDwx2
	 DVtMxQUtICEgSZcecGjJTQiXZmvLbUX86d/Qt3EEe2iE/W9CNeFQWvXXdIWjEjfhZTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redaril.me;
	spf=pass smtp.mailfrom=redaril.me;
	dkim=pass header.d=redaril.me header.i=@redaril.me header.a=rsa-sha256 header.s=zmail header.b=Un1pCxl9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.19
Received: from sender-op-o19.zoho.eu (sender-op-o19.zoho.eu [136.143.169.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D85606A31D;
	Sun, 13 Dec 2026 21:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redaril.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redaril.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redaril.me header.i=@redaril.me header.a=rsa-sha256 header.s=zmail header.b=Un1pCxl9
ARC-Seal: i=1; a=rsa-sha256; t=1797196397; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=FRQbiMioTZZm/LmX96fm1UZ0lIvo7Ta15rTI+9qLDi0hFuRXFZn98c0DaMntujhK2BQ55AnVzSoXHcIvgfiZwonkqxQcuI1tKhBVfd1YaEOZ1kHkXgZk/+YEq0PXUzoYFRJBzj7dMAvLkEyCKnX94NPfMvrgNYspN1SWe5mwEYQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797196397; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Q8pLVtMtZN7UI/b+QxXL00/A4V+KdZWyd4JrO0s+cys=; 
	b=Z011tVb/v8V+ogArv1I64Od3Ko0wTheeR8Qq+Eqm2WQg+BUGvwfYRw3JKovZwf99DdMt2lJBzBwsz8NqoOmaHjno8BoNWZRVshHCgFuQK4UxpME/w5E69YKdLzM128diQYff3ewaPxakqA0CHH0gP3g8gY75WKARdl5c5d2UWb0=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=redaril.me;
	spf=pass  smtp.mailfrom=fabio@redaril.me;
	dmarc=pass header.from=<fabio@redaril.me>
DKIM-Signature: a=rsa-sha256; b=Un1pCxl9IitP7TEClgcGTBJk34oaL/fivtVDNGcBjdfs7E3JLfOTXuqGxfnM5OlvyYtlELBbgd8+P9m3pqbDXmep6aNFSpkph+On7yizAWNlGJKnZU5Mh5ENkKiO31+vYKv/jc/C0aMcxuq6ZRfmx4Sp5ieBvFNrbQzYrruM++s=; c=relaxed/relaxed; s=zmail; d=redaril.me; v=1; bh=Q8pLVtMtZN7UI/b+QxXL00/A4V+KdZWyd4JrO0s+cys=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797196395764596.739131831169;
	Sun, 13 Dec 2026 22:13:15 +0100 (CET)
Message-ID: <d157dd38-a3de-449d-9ee7-44f5f3aef597@redaril.me>
Date: Sun, 13 Dec 2026 22:13:14 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] Migrate the multiplexer subsystem to fwnode
To: =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>,
 Fabio Forni <development@redaril.me>
Cc: Peter Rosin <peda@lysator.liu.se>, Linus Walleij <linusw@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Cameron <jic23@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, xu.yang_2@nxp.com
References: <20261128-mux_fwnode-v5-0-6689b52f3800@redaril.me>
 <ax7mnet6cQsOLw0v@analog.com>
Content-Language: en-US
From: Fabio <fabio@redaril.me>
In-Reply-To: <ax7mnet6cQsOLw0v@analog.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alvin!

> Hi Fabio,
> 
> Sorry for ignoring your patches but I thought I had already reviewed
> it. Checking again now I see that I didn't reply. But I think this is
> good. You might need to resubmit if it doesn't apply though.
> 
> I sent another patch which could be better based on top of your changes,
> as Linus points out:
> 
> https://lore.kernel.org/all/20261212-stub-devm_mux_state_get_from_np-v1-1-3e85df1e4b49@analog.com/

No worries, and thanks for mentioning my patch series.

> On Sat, Nov 28, 2026 at 11:43:09AM +0100, Fabio Forni wrote:
>> This patch migrates the multiplexer subsystem from using the of_*
>> family of functions and structs, to the more generic fwnode framework.
>>                                                                             
>> It is a rebase of a single commit[1] contained in a old patch series[2]
>> submitted by Xu Yang. The original commit plus follow-up comments were
>> tested on kernel v6.12 on an arm64-based board, but this current rebase
>> isn't tested yet.
>>
>> While at it, a use-after-free bug was fixed in mux_get(), as suggested by
>> Alvin Šipraga.
>>
>> v5 is a rebase against most recent master branch, plus a resend, as v4 was
>> neither acked not nacked.
>>                                                                             
>> Link: https://lore.kernel.org/all/20220823195429.1243516-3-xu.yang_2@nxp.com [1]
>> Link: https://lore.kernel.org/all/20220823195429.1243516-1-xu.yang_2@nxp.com [2]
>>
>> Signed-off-by: Fabio Forni <development@redaril.me>
> 
> For the series:
> 
> Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

Thank you for your review! I applied this patch series onto
e1a93c191830 ("Merge tag 'bootconfig-fixes-v7.4-rc7' of git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace")
successfully, so I won't submit another revision for now.

Fabio.
