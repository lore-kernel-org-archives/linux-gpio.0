Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664037;
	b=dftE201SpHjSREb90YtQl3CNpy79ahzu5qQFoDA4DdgaDI5Jat+2wG0J6ZEFYUS+NIBJ
	 uOvRz04iqIuf6pH73gEmj0A2qoiT4IOVRcCl7axGZBSJrgcXZS33F8EqOD1uavKz1HYRQ
	 2YgPp+W9+svDBWSAalxcdQguKwXlNw6wqq4R9+ej56rUEN4kXE8DzBT1Og5xbfoJ3jcl9
	 1pGNmCGd5hntCj/lZA/lUjT3865skAY+YL5ktj3F++S04RVN8NmeoLuf1+d64n2QpZXJx
	 lyA97lzEqIdQMKzsRlUB5F5eGHJSHQpKpj3lEur39bOEVckflv0s+fRO7u8awBL/9Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664037;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
	b=REn8yFb4IHsXcwDZvMoZqIdFMzzw6azFbsNx4Oe7qyaHbrT4mLc4gXNjCkBGXLVquuLw
	 09wjDpjRay7o9UnZcg68aBfOHIxXrvpNI/iEAv72NiPMDO619Xnf7fJqFDB4heI8c9n9Z
	 PqGial18aId4/UTnC/f6THzwtSpI6eNmOTvpY4Dr839uVvVJ/AcBAEAeFSrrC5hKmevxj
	 jQebcVZlkwqxYmj8ARCjtjrvki4ZMD/pf0o30U1QNjDzCOdGPFNfg0xlLji7a76rnN8Is
	 NnNB2jhNSan7h/xk47rcD2e/ESKpTZcDafK6NdKmknNmarJ+kwgnMv1Kmkq3JX1J6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=T1OnvXuB;
	arc=none smtp.remote-ip=209.85.221.227
Received: from mail-vk1-f227.google.com (mail-vk1-f227.google.com [209.85.221.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60177606A686
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 17:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60177606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=T1OnvXuB
Received: by mail-vk1-f227.google.com with SMTP id 71dfb90a1353d-5f028e58d8cso633748e0c.2
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 09:20:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664035; x=1797268835;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=UU0Qaln5v/xFD+6pQtI7TRPifE3q5chzet4+tCD3+UUR/5Ojusi3Gjq+6mhgyiFhrt
         VopP7ULhrVcGHl0g7QO1gQ8vBfzYymJU0bQz3DdWFHIHkvW2PnZ8gkzl6ljSDo/SO2lR
         1592R+Q7x1lPmzSKShwvxLQi3GRN7OUUgkdY1RNHsINGhnYcAaBTqA9dvHzuG1u4DHSB
         zeFXSSoanN8kWCUhc3WI7QVBOZVvEtipfU/twXSVJ2aVgIVDHLje/YdfvKbGfgQpfcn0
         aGsuv7ftXPdns9rUx19UU5ajs67EXkccLUiIIo1GJ3uxO7LapQhPTtbrAuAkJTqUOuJC
         eg+A==
X-Forwarded-Encrypted: i=1; AL+hErFYARvqPxuO5YuykO2HUg0EF2dp0PeyHGuhpYWEci41rxe50cu4IiIvErPcEHeaMUSIaGQ79Sc+Vfk9@vger.kernel.org
X-Gm-Message-State: AB4q+uFCavCyrxn6w7zjHz9h4SKfqgksxdSmJpF5JfPXel5RK+FQPo+j
	NY1cIk2UtQZO8gCiN8tGvhrh/dOL4LRP72pxdSTgF2RDOmeuOIrBp0m5VK6SnxY5lPAgHjO4P7M
	KRmw87nNFRpEOfCx4wdO4UHRcA5AmpOEhOpURzyu8so+l1QZ8Nys1vj3Nc1oi4MLvaMb1xRnZgQ
	KseuOkuoubTKtUvMuON/SLgbk6edJofnVHQiwE4169bN1AcX07J7F3+iPCPvP6tA/2P7Kp4m/Gd
	cCja1jRA8TZ3B6JbXfOYQ==
X-Gm-Gg: AZFdTZcjbRNILvJXXNiSprxN862JXxZSNKVe+eks4tLmsnjvvVf4qD6OsSvsZ5AeWp4
	Dxl2NZGWCWvbVbbU6nLsa5QwDueJ7M6xnr96LESXLxzHBspZklG0mMnIxBoEHWYIfLqdlWiih5l
	8on5rkAl5X3pq8z+73NfsosAVdKmC2nJzO1hTvJ6EW/6kbmabY8HMSAC09XJ60IGIFvArddOaSy
	N7TGqZRKBAkE9Vxl41iDEE8IQm6sbGzVI/+tGjYvzI9SL2uhd/jELxVbUA+QEG/BscJDo+wJwk2
	VPHDpfte+Qy45pEbXKiAGEaHYgdn5P4tCW6dJ8/GwG0iDAZtY3A4WvQyQshGCxds64Wng3EJp6S
	Gu51kbkaR9/j4nBbMHCr/mKAUaiq65jqjlF+wkuASQC+aTjYmqabGZXR3wkXoqtx1eRUmn3ARfz
	Os+t/XWnP5gXSCwjGhzXKM6y4FAd3Iw2dGANthKkVZ
X-Received: by 2002:a05:6122:1d03:b0:5e9:6d96:a910 with SMTP id 71dfb90a1353d-5f01cdfb41emr8751580e0c.3.1796664035282;
        Mon, 07 Dec 2026 09:20:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f01d6660b1sm84446e0c.9.2026.12.07.09.20.34
        for <linux-gpio@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso3498473a91.1
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 09:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796664033; x=1797268833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=T1OnvXuBn/1xO4aV4Po1JDhSCGiGNdutmbsM7pUSqAiB/9tfljnr4WcJLAaQVosX/h
         sj3uWsbbdYZ9ujS0bpdVhx/GEn2vKt97CvAF+7i7lhMpWeIXzFXO120nzWY3wBZz9nYm
         L4kG1gsc+P86b4Fr0uwwCWvKpHufdHeg3g2no=
X-Forwarded-Encrypted: i=1; AL+hErEeWOG8scIeUT+GlgOjxUqKOcloA/19ifbnOz0ck+hqaYbcIK62urzbPWxSzxcpQCUU2JZvXyx/RprX@vger.kernel.org
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889485a91.46.1796664033398;
        Mon, 07 Dec 2026 09:20:33 -0800 (PST)
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889453a91.46.1796664032867;
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm144630a91.12.2026.12.07.09.20.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Message-ID: <47584289-f102-4a5e-a5fa-10da40434da2@broadcom.com>
Date: Mon, 7 Dec 2026 09:20:28 -0800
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
Subject: Re: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in
 bcm4908_pinctrl_desc
To: Ian Rogers <irogers@google.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261206172052.3906812-1-irogers@google.com>
 <20261206172052.3906812-4-irogers@google.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261206172052.3906812-4-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/6/26 09:20, 'Ian Rogers' via BCM-KERNEL-FEEDBACK-LIST,PDL wrote:
> pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
> and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
> try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
> pin controller module pinned while consumers hold pinmux reservations.
> 
> Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
> copies it verbatim before calling devm_pinctrl_register()),
> pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
> without taking a module reference. When built as a module
> (CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
> are actively using its pins.
> 
> Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.
> 
> Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
