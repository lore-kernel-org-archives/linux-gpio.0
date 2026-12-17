Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490789;
	b=QdoAcI/1rH/6t+/CV3HE9U25H+I1jxugPu+KdWSyQ/kdQkn2Mu12wCJGyDDljw6CrJoi
	 nm0ekpKmnwledATpntTyJASnMCKdvcUDgD1WJl4z8Q4mwlVjRc3sZR76OwslZdFQw8JeD
	 VtlP8aO1TM6V6snz74Kx8GSc61Kb7M1YvOBi1uK9joTB0XkWUUAYjWw95TLo2aKHUo5SV
	 jlqPp3VDa0XOupEw6ZcyC3PDVWXVaoJpujA/YME9TzrGt5GITctwwswDlTF9aAID1o6In
	 VVZ+HgEQ/6ZoZUPrdpm2Nf74yH5QYxEkj+5eNsL8PIXM1pG0Et5cT/iuzroBwBsFj0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
	b=zSP4uJw7HKaHzpyW4WOG0z8xDgccBGt88LypxacWJiFLv6R5b/58VQPAGtYIhJEXddo1
	 p7wNM+Svxf0ce6ijxHzt4rrRqhz5V+hoCD44qLrgBP9HA1e3tpJPUzOl+Qj8MtKgxifjF
	 zQX0c5sl+gkFZc0tPD8LV6GPIUoH4cDmF9xB7eNXkRTBl+WRkuwgCD2+893+8s+RVRlLS
	 o8KJcV2hI2CdKnpycb0ezovR/xEwC57p3GMyF59d2+eCINO/gQqXMPwnC35qBTUVrXeDX
	 r93qSIheYCaLKofFTICus6yn5fEyKfnul/7f08ZRvN6120hh5166EORkG1DtpbdWe6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG4mw+dL;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71F7606A32C
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 06:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG4mw+dL
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b067cc4bdso66847785a.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 22:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490788; x=1798095588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=kG4mw+dLdSfjfM31c299OonJ1KFgzZuZwHR0nG33AfDQ5HDAEvMkQqqDjOcBRav6Du
         WnsPvM7aWiTVQfFyLRE8mYVV7ZtsLz++Db64IKati8fa4jnTntAlHdAYIrMEu9h+R0ay
         B4UzC9sf4c6fSdFPCADk83CfnKPK6uYOXVWUH9bQ2aSAtH0oDS4u3rG+kwNuwvh7/+gp
         7CRWBYjw9MnkL+jGYq+zXC8m1QX7uGrblqT97YWB7Ujs9sTm49G2vRgOCaSEQMC/SmMk
         gBYhrbojl7QGXRGD5f0G7jlcAOfiYW1YpqODmSOrZFt7ipZ1mdyeV0oUe7pU4ZXiB2xW
         P4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490788; x=1798095588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=t/txOEgVAHEEE9aiW06wEArZAb00rxjEVnbSvCzvoHgV1+YDkQ/Aoe8QihWLZxICA3
         McRgMuuJJtd4ZtRnps+SCACUeNBfeTOOZz4jxT9bOwye4KbXy3KYb4ryD9keZ+KgfTkp
         8AX5X/p6sQUfSf+LEsYOuw0tF5/Hu9mhCyMWpsx/Z5wFIhSgP87nTU94n2XsaAY6W6TR
         vgQuLlwaX+IRyndZizIP5RCtMZyz6yVD2scoa7lix9z0MsyXUOqvtez/5z9ykHI+Ygmh
         oPeXBRmOodw9QWt4VVP09XwxnGSQxfZ5XYFvUJYxkQIGYovwyUzhP33PNwmrQeADbgBX
         2byg==
X-Gm-Message-State: AB4q+uE5oIUQX7AXM4iHWfFvnEBMm9XAs3I7Nbzcb52oBGmZODL6GUhb
	z0FUPZiv63gjmN89fyMWfcBk3Kxq1W2VHiUCpmjAuEph1X89NjfjVxn6Mm0A0vUgP9g=
X-Gm-Gg: AZFdTZcKFXu76sS9PQSgVVC1YvikHats2W13RlTqVDN1MSzChxlMItiLWItdge/3M8t
	+3om1qLqKDyAaUmsgC751m3T7K6qkutL+bsVwtl5tBoh1YZoKf9If8dO5bYLuqIbsVkQf5AWW4j
	3zboK6U47QCoPwSJ283/6ye5Ct56xeJYz1AlU+C3sgbcj84Oqj06iOcZoUkOTv9lpS57gP8aoIU
	q0bM7AxdH1gay3TMBprFxG+/ox9npDVY0015srfIXis10Ale/r8RExRfzPPt3hpZKqmaWxzQKi8
	YwD758l2GY/lvzUcO8KG4nH1fqK8rQantkoRY6xcH2JE6wMgY9g+lL5bw2hTi8EIoYM9olTNHkY
	KmTGwmsfaQQ23TlIwSntlrzzGcq2KjptN2P3pL+TH6RkzALpWCE82UKoJj4e5niCfqlWfj1rB+p
	UXoZr1OTNpVwkXYmdcOY3H10mitHubaTmvm8JRVOLcijEzU/WLvNwkx1zabUNQD8lOvr9xQf5DW
	etClvsrRd382kkg7Fja6sU5Be/omOd1Va0UUMPjarTuj/xIW/PEW8gZF1A7qHBTRDhr4iIBj/b/
	vpSLKc1pG5NbttGzLE3USvYnE/OrifJT41M7CRtNvJSe55D2SCP5fJ15xnJltN1IvOTfOZE1v+J
	BU55j+PozrZk7g21ic0ohczuzACnXaE8ER3ErUec81kMzpL7sQ+Wag/F1FGExBnT24izANMvEtA
	==
X-Received: by 2002:a05:620a:40c5:b0:94d:7587:2d63 with SMTP id af79cd13be357-94f120f337dmr144168685a.37.1797490787720;
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm308135185a.39.2026.12.16.22.59.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Message-ID: <c1f5b0af-5bb6-4727-a868-8d01fbd03201@gmail.com>
Date: Thu, 17 Dec 2026 01:59:46 -0500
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
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:20 AM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> +  '#gpio-cells':
> +    description:
> +      Number of cells in GPIO specifier. Since the generic GPIO binding is used,
> +      the amount of cells must be specified as 2. See the below mentioned gpio
> +      binding representation for description of particular cells.
> +    const: 2

[...]

Sashiko alerted me to this stale reference. My apologies I missed it
during cleanup, will remove this description: entirely in v2 as it
is redundant.

Haipeng
