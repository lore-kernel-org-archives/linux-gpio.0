Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192572;
	b=M1FJffi2bGDEntynvTJFkJRFRUQdMHEQneHDEb688eRIA0MBxm1wIiQ4cyO7TIRn1ihX
	 akRX8l2Vegz88IUeYSO8Dn4X3yf6RU0wLlmiO+4UJvtPwdCStWoghEHTPrmpzoQ+S94fE
	 D15uppyZzvVryoueI4LU2WCvZXaM2pNw96BvJ9AXVSpSWtwQnUDbzoBeLj7dHeAlb6E7B
	 Of9FaTG6B8a2QhxB+jd6N6Rz3h66dIKQt729j+SVH2x24HcqyuiA46s+f2zlJ+IBpVzzZ
	 z0+BL9Hg5zBD+pup8XCNuex4cnWUZA5JzAtIU622EzDno1YMsRfV10LHuAwaT6VN4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192572;
	h=DMARC-Filter:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:User-Agent:X-Originating-IP:X-ClientProxiedBy:
	 X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=EDymGy86+H6Z7ghMQAAoCwmo2ERVf/L5Gdnc9oB1oB8=;
	b=I8/egOBSOMj8PNlP/QtTMciAEf70L8PeW4OO4+Bs+rzSFzGwVNy9uvG2e/NfpIaOyRXG
	 hdhKe1zRqIaaKX14vUmn7SFSnyJbPdh+Vy6gu9S2UZLRgIrhxk1wdMx5xBjVY12VxN4Fs
	 52Unsz9bMjyy5WmYqq1/cYeLUpEwxRvCUG4aYCrPX1ISeR+FBtEbtQZt3Zag8gFdYpSUx
	 tzdgue/fV6qDhqTvzG9NnqQkyz8NtT/fMe/4Yxavr8S+Gh04QKFmo4p99Z0OQ0M+Dbw4A
	 HPvr/tt74BbWlPfcuXTz6imRv2FYc9XVKpIOrAfv5DLXzfrAByAXFFikkZivHx0r2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AB5606A323;
	Wed,  2 Dec 2026 06:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AB5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6B26MZZT080770
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 14:22:35 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Wed, 2 Dec
 2026 14:22:35 +0800
Received: from swlinux02 (10.0.15.183) by ATCPCS34.andestech.com (10.0.1.134)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Wed, 2 Dec
 2026 14:22:34 +0800
Date: Wed, 2 Dec 2026 14:22:33 +0800
From: CL Wang <cl634@andestech.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
CC: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, <linux-gpio@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <tim609@andestech.com>, <cl63409@andestech.com>
Subject: Re: [PATCH 2/3] gpio: atcgpio100: Add ATCGPIO100 GPIO driver
Message-ID: <aw-5KdN-Z2021isM@swlinux02>
References: <20261116040914.368298-1-cl634@andestech.com>
 <20261116040914.368298-3-cl634@andestech.com>
 <avxgGQL91z0ezLFH@monoceros>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <avxgGQL91z0ezLFH@monoceros>
User-Agent: Mutt/2.2.12 (2023-09-09)
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6B26MZZT080770

Hi Uwe,

Thanks for the review.

> <linux/platform_device.h> already provides of_device_id and
> <linux/mod_devicetable.h> adds a lot of unneeded build dependencies. So
> please drop <linux/mod_devicetable.h>.

Dropped in v2.

Best regards,
CL
