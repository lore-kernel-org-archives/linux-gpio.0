Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196415;
	b=xg+cCBJ9eUmFK9CXI4KQRBf2lJ7wXvfla36W3bQyiAsOLSIjNea9r9GfME1ryp5cD4wG
	 FQErGTKcKyVI3qItwgZ8nMXebGaJvu49RZ+fWIVXyu4W8MXPP/Abu2j1N5QuVajkU3tgI
	 Al5We2WlnBLxMBUB58VikGmGpohDOhB6eQbd9cVVY7hSpFD0dS8iXhIxKyaRKTPiTTl71
	 EgSrE8K0fFvCiTh907BeSKDmn+bJcBHanrGlcbuXcDj/9AfXqgYpcELEPO4UcqmOGbrNL
	 924Ai+p7zikFT4edBfsaLy8qV3fYgX2QifLrnr31Ch/YLnG0SgiZ7vILwK02jp0eN0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196415;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xQ4gw5S0xc596dh94Hn4Asz05tJgTdIsF8hutUe0bXU=;
	b=J/3zSthWYAibsKCePjZnIApPP70ipCDVYYWlJ2ApiF6GhHsqpc6Zt0lsVSBuWMJouujh
	 CJBiu2OdZS+CvA+5cyXGdBP+pHgFvp94grG1KtKV3NVeJqJkVoM9yqvcBCxWHFKTd85FE
	 Ao5xlBgTtbDNNbkxAcquCNNO+AicV4Es5HZc6yWWMUA3fxzavo6Zzh5XAWdmzm3euXeBh
	 4X5lESNyL4+nCXIHfOEJU5AEmsJJNmk9P7jXEfX+Z0JoOmAQPA1qnNAoG8+gy3DBwaHXQ
	 ESBiYyv7O4Y6TOIUQ+4bzGwIVnpkPu8lrlrJ+yvwPJkfsmsYEiv3w/xINw1+Ug+VjRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F0A606A325
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 07:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F0A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1404:c8fc:997d:7823:eba1:4f5c]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYejo-00B94z-0r;
	Wed, 02 Dec 2026 08:26:48 +0100
Message-ID: <660a180e-2aed-4b32-ab99-7b17b2e2de35@phrozen.org>
Date: Wed, 2 Dec 2026 08:26:47 +0100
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
Subject: Re: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration
 order
To: Linus Walleij <linusw@kernel.org>,
 Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, angelogioacchino.delregno@collabora.com,
 benjamin.larsson@genexis.eu, linux-mediatek@lists.infradead.org,
 linux-gpio@vger.kernel.org
References: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
 <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 01.12.26 23:26, Linus Walleij wrote:
>> Register the gpiochip first and request the parent IRQ afterwards, so
>> the IRQ is freed before the domain is removed.
>>
>> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
>> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> 
> Looping in John on this one too.
> 
The new order is right. One nit on the description: after
gpiochip_remove() the domain pointer is not NULL but stale, as
irq_domain_remove() frees it and gpiolib does not clear the pointer.
The NULL case is the probe side, where the handler could run before
the gpiochip was added. This patch fixes both.

Reviewed-by: John Crispin <john@phrozen.org>
