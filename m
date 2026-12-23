Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023524;
	b=sYv1NLhi2l32fCZk9QQmeBTilF/Gx39w4uMTS5vYfd1yf4wkpUabnkkgu08Lh67Deain
	 vtmdFYWIRgtCB/5HBQSB796A+dmdNOlKAw8uNm5JjXa1Heelz3SsPzAC41zRbqbg825/E
	 GZfdWVwhM778V/Ww1CIVJO9LZht1RGp+cPNLOkgdJfU/whMIVVgjqQRN66b2CpapIu93x
	 HO6beMWBGdvn5gzYy1MwWibavmHvwJHw+VhdswZNbjVvUYj3eBqpvMwqcscyDDE9pL0T9
	 6viDaQRa25GbioC1QZDH/V5RxWy00o3cRV6MMRZwdJfXjylf3rnMjts00qvXnJsEY9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023524;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lWIlOsqleCXnUVsjXrdbs+Aidh59jbYAOBchM9qQufA=;
	b=XmcZSFwRmQnJ0M48zg7ne3OYX8Liy1vhDmmVC2Bg69FRaeTQkujpPMFaVLoGr+aAeQlF
	 d1H1MnJAOfsO5cfnOA9kh65TZNGSStEt9upV+17tlG1iOwfiXPmql29EbQaJapoBbsPNs
	 Dngno7Jv5rsMwnN8kYxPYrkkSZkHZLslSIi9/7JoenbJwje2JPuvRD4j/4outUa/CXf7f
	 8nvu/vNzAjf7vpmRO11OlU92p1eBWNCdcemcvdinFuZChLxXP2gwk/VeSZ4zlNzHKybuP
	 5Adzod+On/X5ngTPqH46uOt8Yzq78ODR6nrI52/1o6t6cx2nNtCwlpGolE13KBRK95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=NcBSuEFa;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6056E606A333;
	Wed, 23 Dec 2026 10:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6056E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=NcBSuEFa
Received: from francesco-nb (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id BC8EB1FEFB;
	Wed, 23 Dec 2026 11:58:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798023517;
	bh=lWIlOsqleCXnUVsjXrdbs+Aidh59jbYAOBchM9qQufA=; h=From:To:Subject;
	b=NcBSuEFaonRqg//+PED8RmjFhVOgOeenq89YyFd1mBLkrK+hU9vlZPTNp04vZHpGA
	 797XMi6Punc8pmTW7A0/npyYr3y+Vcsp4iwLs5sG4zY5BeqJKpnpgWPkgN/u0AWLrI
	 8sIfmwT2SZ4MFtGPOfkCVCImLAFxm07X5rvXNjETRK579+8LZJV6LqYCdKIlwgOjvd
	 9uJ/6+2xTp81y6p1RDKM4s1Nv/X8X5cjmCya69XStw95fsWUBNWLlD1EIysfR96JUj
	 kjQNTuzsjd2pjsg1IEwpNf0GHKZyfzX4a/A5x6s8oB8DyHnUYf1Zh8oUxebEy1E8LP
	 KMEcWkE6/pwkA==
Date: Wed, 23 Dec 2026 11:58:32 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: sashiko-reviews@lists.linux.dev
Cc: Francesco Dolcini <francesco@dolcini.it>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-gpio@vger.kernel.org, robh@kernel.org,
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v1 2/3] arm64: dts: imx8x-colibri: configure ENET0 pad
 compensation
Message-ID: <20261223105832.GA134517@francesco-nb>
References: <20261223104142.130916-1-francesco@dolcini.it>
 <20261223104142.130916-3-francesco@dolcini.it>
 <sashiko-outbox-285931@kernel.org>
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
In-Reply-To: <sashiko-outbox-285931@kernel.org>

On Wed, Dec 23, 2026 at 10:47:53AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: imx8x-colibri: missing Fixes: trailer on ENET0 pad
>   fix

For a similar commit Frank explicitly asked [1] to not have a Fixes tag.

The same applies to the other sashiko review comments in this series.

Francesco

[1] https://lore.kernel.org/all/awmd3BRC6KZIV-E6@SMW015318/
