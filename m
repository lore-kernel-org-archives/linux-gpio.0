Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987182;
	b=2o2Re9WU3RCUc75MDg30eLaqgD+j5kpEXyM0HwrSnEwYBXPGX1gLhW6VQ/ZHxzPvX+Vx
	 uCHUrSk9AmaD9yhtcRsm2qRGR3+7231Hyy4/oQ+YyuvqbO7a507F97+n1PFrQEzRBR3CH
	 ffwhtJlgwkhbpdlqCdGT36ac7J7KKb2oR1I49Lb252X/foVZNhCPTj298/14N9kQqCggI
	 yKeFGvjA7hIM5f1JC8cFLlD08BPkwlpRxWRSLvVcqm7MkADMxhJfKKAfAZEDaqpldEWLi
	 +bregwEVVjLjC3yRv30i2k7B0JqSsiZVEMNXzCTvCJhJ9J0Xc7F0ZWbeM9nGMBLzwlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=el5aQafdkrReufnQNmeX4yCPSFuBumq54ayYy1lKD1Y=;
	b=HkNl2LEmGfwYd+9S4n3+5Zfq1jt9l4J1RllhU9KJ/8UG8RwJoFe2oqbNhThcE6U0AcsI
	 xSzTwIsZ3D0NqsyTQcxHfvr8vP209zuBdOqE8ykOklPIrzrPUM0FNEAJpI8WrC+JyagWb
	 OvHLhAnDCLlGoaB5kkqTDt7W3wIaD/549x7sJE/gopBwSDWw0FRh6BHs0vV9M9kslDtvP
	 AkXQFSOmTeJUecmkU7jocmh2TdAturnATK2xSCH+tknEcVn8zcxiXvPsRxvHep+v6Q9Oj
	 RrJaQ9l+Teox4bAT04jbF2u66/9oPwld6e9coZb8IzzaF7MBKAENDgJfnBUQQKn1DrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faza1HKn;
	arc=none smtp.remote-ip=74.125.230.194
Received: from mail-qk2-f2.google.com (mail-qk2-f2.google.com [74.125.230.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B748F606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 11:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B748F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faza1HKn
Received: by mail-qk2-f2.google.com with SMTP id af79cd13be357-949589d273aso30204285a.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 03:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987181; x=1797591981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=el5aQafdkrReufnQNmeX4yCPSFuBumq54ayYy1lKD1Y=;
        b=faza1HKnmfSNh/Av9xmPKh++zw5Q8B77Z6lY4xzL3XR5SztATc7omNVbqFrB0zd/id
         vU7vpwJ3SgLN2VKRvEEBfwjVdaEdz4PTvsQBPJl+Dy4v6p1mj42mn8q5o8IVcpN8f52x
         eD5jr6HHmTBg69JxrXT3mJJ/S4sCLidi5jt+j9GSAwV7PsB1TuTtqmXIAl9BB0lV8V7P
         oLqn8tdu9v3Yv7iDtMD6Cnd5A9e11I+jkAVp8gHj1/Gv4cQ9mwq1A6O4qA+dV7VRMMSm
         ec9P88p5IRNAP/g7L54zK0aL1Ymp/FLKdkEZWiPkfBK8RtnHoBygTdTcawkXdWoIdczJ
         6zdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987181; x=1797591981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=el5aQafdkrReufnQNmeX4yCPSFuBumq54ayYy1lKD1Y=;
        b=nZhuXou65QqSF4Z3cLRH7s2XSy75AtQiYySicelt6ieOdUhgrh2nsf2aGNBcgG9N/v
         G5LoRVdD6gfoM7uPV1bXoJcXJEVztPhROP6karSUxJWrI16hkXFnAIYL/tltS9TaCIUz
         ThrdXUWWR2PH/CZ2JDD1V4mGq+qU6O4Gnt3/iz0uvI/w5ATJq4ysaFF6cKTuXcOgRe3I
         6m96i+LhH49vPkuC15yed/sW+cG+cUIM+K6ktiGawfnQmrULXKCEd5aD4LQoC2naMY0/
         817Q/JpWPELpRwTbvLFjdJctluIuNoUQPSu31fTKQ5MEl+fnLiH1chJkM2SroqkeC4sn
         5CVw==
X-Forwarded-Encrypted: i=1; AL+hErGso9QYM9fbDn4Ru4DsK+Aagi/19kRM7CQg1RrS4otjjjylkLDse9iscRz4uF2vEywthXJfhyDuLrJv@vger.kernel.org
X-Gm-Message-State: APuU4Z+c1ef3g6ogi/b6SDPRuHz4EF1k8Lou948bn7s2TB6Q7JVGMThy
	8KlZ2SCweRZSBBr3N8FMbZQJhiAcluqY55TrbHmRNHFZ6/Wa4LrVbwnL
X-Gm-Gg: AZFdTZd8Q9zbSD3G8rIyIv++6HTvOd+xp9m0RbhPI+eDMKSgXU3mXyen5ySOzAeLX6/
	XLld7fPJCiaNgBzxzzxzrMddBllrglT/pp1PJleOoSpXXWxFtqS+9GRz0dvtFgyvU7tRWDc3bey
	kXuxgiFDw0CZq695fEKggzqaGEe/nwuLWG/0YL24mjc4SaTeDXGmG74RYUpX2sOMWI7J957i/nu
	+1e+mcL3os1C0U8+ihqFkK/rSRS+nM2wXnWTitliPIv4O6abMs48J0ESlkzdFanese3LQjHgFXb
	3YiNaiB1ZLW0yhezF5AsUuZgDnCmvCGHo7a1WnhGppL7dC6Bmo4C2Be7/Y+l9mmxSSY5juZD9U+
	pZXTCs074xnCJuGy3dHgB1zXmewtiL9mrdBQle+a/tR0W6TtxPQpicAxG/EYii8kjPDVBrn1xkb
	1AjV39uzFHSAQseDy7EfWB/azFUsbyzmn9JCDPb0rTRkuVyrTOYWbm+1uEGwjxIFBwSUaKmf+cP
	/NGVIQv7jqdzmkhQJ/8TZB5+SDJJatFduEFdpl1OO0q0LM9eP8HjjGRDZlMzwjTDdfLUPF2AXDN
	gEbO/VfuVmxRvKwzRwrH6EsLIxmz9+WSDAXDXzHgcEgyi5NF0k1+6g==
X-Received: by 2002:a05:620a:2585:b0:949:73f3:83d with SMTP id af79cd13be357-94ae6cb4d9bmr297535185a.20.1796987180499;
        Fri, 11 Dec 2026 03:06:20 -0800 (PST)
Received: from [198.18.0.1] ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f21455sm18375886d6.44.2026.12.11.03.06.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:06:20 -0800 (PST)
Message-ID: <79060c14-cb0e-458f-ae51-e84b8b2e6478@gmail.com>
Date: Fri, 11 Dec 2026 19:06:11 +0800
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
Subject: Re: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via
 gpiolib
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
 <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
 <fbffb4c3-4980-4c7d-b57b-f9690a6d69fc@gmail.com>
 <mxzhddf4yanh5cmpfrjlcxnegkznozg733zc3b6dkwnyclwlii@gozam4ynbyip>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <mxzhddf4yanh5cmpfrjlcxnegkznozg733zc3b6dkwnyclwlii@gozam4ynbyip>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/26 6:22 PM, Bartosz Golaszewski wrote:
> On Fri, Dec 11, 2026 at 04:15:40PM +0800, Pufan Jin wrote:
>> Sounds good. Moving reference parsing into gpiolib via
>> gpio_device_find_by_reference() also fixes the Sashiko comment about
>> dispatching on the consumer fwnode rather than args->fwnode.
>>
>> For v3, I will rebase onto gpio/for-next, implement
>> gpio_device_find_by_reference(), address the Sashiko findings, and add
>> KUnit tests in drivers/gpio/gpiolib-kunit.c.
>>
>> One quick question before I send v3: should the API also take an
>> unsigned int index parameter, or stay index 0 only? I will also wait a
>> bit in case Dmitry has input on the signature.
>>
> Index for what? For multiple references? I think that while we have no
> users, we can stick with index = 0 and - if needed in the future - add a
> new function called gpio_device_find_by_reference_index() that would add
> this parameter and become wrapped by the existing simpler variant.
>
> Bart
Got it, I will keep it at index = 0 for now.
I will wait a few days for any feedback from Dmitry or others before
sending v3.

Thanks,
Pufan Jin
