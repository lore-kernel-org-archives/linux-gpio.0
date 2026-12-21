Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850585;
	b=b8NUb8eFzEqOtpC8ULMd7y85ubiHYzhpiNksypbUTgDF61fjXOz/Bg8fikeai44hAuld
	 scEZbf9m+O/ztvVbuWUlHhFMuVOh+cLZNR8gU3SBK8K6cPGYqiAFbyn0iv4yXifpvqhGt
	 H28HN06gv7psZA935422p3TXK2LLlIggtGIjzGKyODJvmQwfbxkNiHAGgBOOQjCEcxysJ
	 RgR+gfUwHZ12LGc9iRZukAHRi/XzrjeYBpIe7NETpRdz8x7/qOZ25sdlUu6jbdTPe02qg
	 XoLPa3Xy667bMKo8HJp3FwDnR0Lbj4L3HONv8tiuU3L3ME7lR6OswzWriJMjs8gjDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
	b=iM+Iv7KgG6JURbcOi8I37qDTrniYaymvUzhAE68L8njf55zIxObB7zwOfUODZpaE+ly2
	 6matINwcAIJTYPgTbjz34sj7JlU6PoM67y7xZSsEPwerrv/YbDIi95tM8O8Si9mwEPvHG
	 Y7VTvjy/DqETCO5qiyxUV3lHwqnaKqzQQ3Zg8ogIFaMOko5zPZCKmIWmsJNixULfd/nQI
	 PtJv1X2xloHZ6w7QNgNW+BpnUpRKQTSPF6DhtcFrcGaFWsdBybwY4kduWvqlJc75eVzzQ
	 OYTaWtqeLJPnRp/kNyNWat/ZY1vcDICURuOMVjf2Wjr0k/VIujb8yEJ4ID8FYVl6ReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlxu2Y+7;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7DB606A334
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 10:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7DB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlxu2Y+7
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso15646565ad.1
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 02:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850584; x=1798455384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
        b=vlxu2Y+7tVx/wlwosOL365G+jEPpLnTW82JoqukINwBUUzNK3VHExdogCkC7diPDZ2
         Lb7sMvcfIIz6Sq8yX4kdLrLAc1T6jHBCIHsSYp29XcXjBt5/ti4dIDSeO2D9XfOXc9aD
         MCEBq9eCrI/Qt/dTHI9ytMQv4fWIW48rXY41obQ7jKxns0NvvnlBhXty0Si8/zCp3PLw
         SlFiy0ObSty5qaE8zgM0TgnlQfNBjVRcnktLVWi5T4nRn6VxajS6tQxZElW6gaXMGN/m
         eWKIdNv1M3KPxnBZtq0s4v2PATL4kIdkTjlYd2llk9maBPSr/1OrvN43BWEkNPH8eXK7
         FE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850584; x=1798455384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
        b=P5U6cBXO0W2Qn5lLBl60w6C2iAG1rWZm+3+CqXPSmCvWHxgaLu5dQLIo3hbdwxxkQX
         VpVuzAvMRiC4Fdy6oWmIYx76FmnXiijrYjowWtWcOP0xWT1QAh+VpW1PzxYIY8P6RgBl
         D08mLR+2XNtPGuGPh6Pqn0Ml2j31ZRcaPq0p2PphNYfyBCMXkPDX3ScfWV1VoA2971bk
         k1GzRHym0EULb69/Lc183iImAvgcnH5IcY2HaauHsx4X/NM1Uv1Cck0J07yH9q0omZpt
         7JnnnjCbLSEnOY2IDwE8MHdoXSvOnR4ST2oV9we0zogJqfaxmuENwA0xGA5GpOqGSlgq
         Hwuw==
X-Forwarded-Encrypted: i=1; AL+hErEO9zC3Rv5OOqix2Aknyk5cjTybn+RgozdZgQG+X8TF1+O2S0rCQWQrttSW3VZfM8z68XIu/wYsPwmv@vger.kernel.org
X-Gm-Message-State: AB4q+uGRlm45wjszRW6YKfKq5oaG5//b44/EUBadw22YgruiCovH6V6k
	1dfy683nMiN/6deJAHaKnyFYJ5l9AFP4LwqJk/9hbPcomJViIdvLk78ZkMJIB4VSuO82ExQRPs0
	=
X-Gm-Gg: AZFdTZcifDQmzlUdMhBInFVjLGXp0CmGqTir8S9LayEoXeDqqD96d2qC2Bn8UbrrE0T
	mWOBgpqwE5lMsDDpDrywBGqsZWgrtS9H4IGbIaQg5oVXiR9dVj5aLzxybaALs0fgSHdTa6LTCVz
	NROvp/Pf57qBnbUaM51r/evRN4IbTUosE7w7XvYIvDJ+NZy0KNd6Wuokb+s/NY4LfK6hdRU7HFd
	EXAL3LqmjqWgityG6bhcdKq4ICjguxycSRnlgfp5OUyal4bhf8pOfpafXC3oNNxOBLMjedlhuoz
	efr28/4HS6ezS/sMWcBBIKw3q71RS8s0WaNI/bhdzgoUd6dFrgb6ehU4t6M4FVTPwvnxKYYXZz6
	H42Qya+6WjnmA5hvjKqg29r8gex8zIlyYRAI5XndyhRpaPvlprQfNcm/XTyV8FufIvdDAEunK0A
	u420ZATJ8avfd38E8hsm+YnsmLR/9YJuP5nMKlos0kK20OFjo1mGb5mLafXuDIQ0fxr0vKvmr4Y
	FmOv/0W9F1W0FZXby48dgcpPdLFjabuKyCYB3pdIz8kFYBawhRW1AW7BE2CkM5QcTGp7Oprkhj9
	a7662XzaObH1bJMTujhnWs1hA7p3VtpK6j27VX0C95v73fu0FB8WSTd7t/V5/Q==
X-Received: by 2002:a17:903:1b44:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f58ccd6f18mr50388245ad.46.1797850584062;
        Mon, 21 Dec 2026 02:56:24 -0800 (PST)
Received: from [198.18.0.1] ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afd35cfsm5394135ad.51.2026.12.21.02.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:56:23 -0800 (PST)
Message-ID: <eb0dd38d-b3b4-4131-bf40-7045c8b447c2@gmail.com>
Date: Mon, 21 Dec 2026 18:56:12 +0800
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
Subject: Re: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via
 gpiolib
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, Doug Berger
 <opendmb@gmail.com>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Vladimir Zapolskiy <vz@mleia.com>, Yixun Lan <dlan@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>, linux-gpio@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
 <92ad2e1432ed562377e51ea76abefda3@gmail.com>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <92ad2e1432ed562377e51ea76abefda3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 2:24 PM, Dmitry Torokhov wrote:
> Hi Pufan,
>
> On Sun, Dec 20, 2026 at 06:14:01PM +0800, Pufan Jin wrote:
>> This series moves fwnode GPIO reference parsing and translation for
>> reset-gpios into gpiolib and adds explicit bank ID support for
>> multi-bank controllers sharing a single firmware node:
> ...
>> Changes since v3:
>> - Rebased onto gpio/for-next (7744d7b5ca3e).
>> - Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
>>    gpio_device plus 3-cell software-node references as suggested by
>>    Dmitry Torokhov (Patches 1 to 4).
> Thanks for picking up the bank ID approach. I left some comments on the
> individual patches.
>
> FWIW, I also worked through the bank ID, software-node, and multi-bank
> gpiolib-shared pieces locally while checking the corner cases. If you
> and Bartosz would like to split that part out into a prep series so this
> series can stay focused on gpio_device_find_by_reference() and
> reset-gpio, or if you just want to see it for reference, I am happy to
> post it.
>
> Thanks.

Hi Dmitry,

Yes, please go ahead and post the prep series.

I'll rebase on top of it for v5 and drop the bank ID and multi-bank
changes from this series.

Thanks,
Pufan

