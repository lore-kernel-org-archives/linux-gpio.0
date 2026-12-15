Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315205;
	b=ZtqVH+YbJtq4esfMfJolZvYSfIPIUP2oHXzP3GyJjLKRgKOnxUXBIXgvgyR/RvjACk1H
	 VgqyfKibHHf80/HSSZVh2qSJyl+fZR7B3x7fyRwk4OrTYq/Cq2cMwzQ9TAAmnS/4msg18
	 UV33ycv37PEAnYy4Qv5bSGaalO0YcHUkB5TwYxip5pkguw9sDzTLUQ2obEeRhAjB1XE33
	 Pu9DNADYbx7y+B2aqM/UMX+9vlmqta4KGijL8Wm0z9rhQ5IxsS57+HEoD0yYtjsN/tIPu
	 tcHteWJkUJXksIzWJXedt3+3RJXm8rWDrbSWbuCRhXlccjaCvwrLKfPnuoTnLUb8QXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315205;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxwjA3xHB5/FHa7OUKznrYCo7xwOlcqtcTJJQsNOjvA=;
	b=zPsPFZDmBph/hJtCHm9XXUjeEXmgJ3Cr+rrCuCUjVHV+LXCu11T5d6owOWBdc3Q8w8Qj
	 tc/G/cJvTNycp2WvJjXqB/0qDDa6u86g0KWpU+GY64jHeBenMk5jvFx90zUCZLYCzRKLS
	 vd/JAQ7XL2Qao5BXnqkGgzVAxK7k7IBag7qREkyrqEBfYYdVmBTpd7gRBWesWKDXMYSZ2
	 /UClOM1mkJytYCoEfd+LnoDG9+MgTYZGJ1SkEd8jrte8n0mAaKgXV+SN2kgQrOQ+SotB5
	 wwIiIuDuMUWNdePVZIrFJPMBkERe+dAfVFjR4XVK3Qj4BeLhhNOx34WypW+xL3LBCtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=pass smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=Ofm7Juoo;
	arc=none smtp.remote-ip=115.124.28.169
Received: from out28-169.mail.aliyun.com (out28-169.mail.aliyun.com [115.124.28.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A358D606A31D;
	Tue, 15 Dec 2026 06:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A358D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=Ofm7Juoo
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1797315193; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=zxwjA3xHB5/FHa7OUKznrYCo7xwOlcqtcTJJQsNOjvA=;
	b=Ofm7JuooPQo100bZnwGGXhDS1Q2etPNqWIcOzXtTzOIVtSKmdFHjZCIMWoi5J7+tct2IYGQpBp5YA1Ili6O/Iz6DL/rmP9NFWED1tLusBHw4Z9popldnjNgn/DOIuNyRSqg91JrJhjFk3BUGG106JIqndEfIhNg162hD29mcpn0SrG2FP3qON/BzIQpG11Ut/7L8ZlzfLZyNULw1LFj1riSbPb5ynIuoZ68uJ+DIVpwErAGPb0snXKY7hHIK5osc7mYET9E1Wt9S1Na1FRjtLe8YyC/zk0/b5I7M2Ur4XbrpEdgXu4cl00haKrnCr2COJ2o1M+UkL+30i8GKWbZPVQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2581185|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0506375-0.000738219-0.948624;FP=8041139300861788407|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kO89aoR_1797315191;
Received: from galx..(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kO89aoR_1797315191 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 14:13:11 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: bound the gpiochip ID allocation
Date: Tue, 15 Dec 2026 14:13:10 +0800
Message-ID: <20261215061311.393157-1-chunyuzhiqiang@yinhe.ht>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
References: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Bartosz, Linus,

A gentle ping on this patch.  The original message was sent to older
addresses, so I wanted to resend the pointer in case it was missed:

https://patchwork.ozlabs.org/project/linux-gpio/patch/20261207150115.83858-1-chunyuzhiqiang@yinhe.ht/

The patch bounds the gpiochip ID allocation to the 256 reserved chardev
minors with ida_alloc_max().

Thanks,
ChunYuZhiQiang
