Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149162;
	b=k8oGbBTkUEjsILh5qFwbuTtTWpTTLc6aOlMWVkFqURWNDvdWMPbjMttzD1bsbod71HUK
	 D0dlZq5sQ9+f95eB0eBs4708xnAI5FQpVEwxw0/evWai/2LsDrIs0sA/LamOjvnSkYNhu
	 G2Q+gIHTWvCw2z0WVWoYPgb32Xu91v0JlJcaPxNAlPtmZ3yOPVxtRenJG1YTAmaPjlBjJ
	 WrQBkwOfmrQAyQvpbhXgQrC6GFuh1XSdC2Hjze3Vza4rfFV4qIbrE4w6dCgzpikcnPsRX
	 xquU6lY4wFgQBg42yzJPQAK3j8BipSWiL+nhIUwn92oddBUAxFKg1cXknBt0BLtgm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149162;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q0dw0U4nkKkLC2tWra5NtymChEoxq/zBtCNMCGp/n0E=;
	b=KWC7oE7ObZeKNFuFKKR4pgcKRVBn8Lg8bJX+gYjkzWApARf2qAqOCNkMo6cN1ZKCmHFQ
	 oPrY1lvqcDLdPS18OAwDAHh/G4JXGFdKcrTYtq59rfQzN+TkkTRnszeTCti2uk0Vbkqu5
	 OurgWnTX96sGMcAjFYSXKwTVzME3GzVy2ULw5Tl7fDgZS2UiwIV30OXyqo9YlJMYoGhfb
	 efFtWBzQcmvDybrkN/2mS1HJ87pnGCO3/B31ux12lZV5ilJwqhvDS0+teRoGXvsfIiFAS
	 qOqVm898Iz/RLTGuOmGm1w+LFkgvY9YdnXzYduxp7CP/JCXa8IqiNs7s6rEljHBQXJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A292606A31A;
	Tue,  1 Dec 2026 18:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A292606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1405:15fc:cc3f:79f4:87df:529]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYSRS-00Aqcz-2S;
	Tue, 01 Dec 2026 19:19:02 +0100
Message-ID: <4f821594-520e-48d6-b881-48f7cb4b8555@phrozen.org>
Date: Tue, 1 Dec 2026 19:19:02 +0100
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
Subject: Re: [PATCH] pinctrl: airoha: fix bias readback in
 airoha_pinconf_get()
To: Linus Walleij <linusw@kernel.org>,
 Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, linux-mediatek@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
 <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 30.11.26 22:25, Linus Walleij wrote:
> Hi Vikrankt,
> 
> On Fri, Oct 23, 2026 at 7:57 PM Vikrant Yadav
> <vikrantyadav4802@gmail.com> wrote:
> 
>> In airoha_pinconf_get(), the last branch of bias check
>> "else if (pull_up || pull_down)", has no check on the requested
>> parameter. It was meant to reject PIN_CONFIG_BIAS_DISABLE when a pull
>> is enabled, but it also runs for PIN_CONFIG_BIAS_PULL_UP and
>> PIN_CONFIG_BIAS_PULL_DOWN. When the pin really has that pull set, the
>> earlier PULL_UP/PULL_DOWN checks do not reject it, so the execution
>> reaches this branch, which returns -EINVAL. Reading back a pull-up or
>> pull-down therefore always fails.
>>
>> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> 
> Patch applied, also looped in John if he has time to take a glance
> at it if something would be off.
> 
> Yours,
> Linus Walleij


Reviewed-by: John Crispin <john@phrozen.org>
