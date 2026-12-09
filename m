Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808500;
	b=ZgZf4FpyIIXUNNCh/FAbaQ9t03Tb8inl5cKYcMdIcJDKAl2sn/tF2SYwvb3N/nSChi+d
	 dHQmt98gpXqG6FBrAG4QbA4kTrAAU+ZIPyGQOsx41XNgtt9zlQzbeabe1EhxR+V1erJFz
	 gDa2OX7MT0XueqTVmXfCptfzovXkxsoTTnaXHwTgumd+SvKZZNvpR+NaGOkZ/3OFLMprI
	 Lgvjl6C4QCfxNP/rfWMv5gBADrjy5CCGsc8muEogQmd9C1Q5nGGwdIrGBTjKM3WFuPR4Y
	 miNYjMTrpmWJOngyG3UiZyIq6Vd6+SZWqo8BnQZPE5KxpSWWLO22r/KwYE5mSPMcDaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KxtUjitOKhIHqZfYgP6lPUHb3uHZEaOH4kzS2TKw5U8=;
	b=Gv/HhCSdHnGO/Ra4X/m6o2DRvwu81nhSi6ooMMnoQoIR3QVYXRBWnsCJQcyo1cKSzf6T
	 XfUH2IEAggGlNu4xbJMQUOYl5ZA6uVFHQhvyeyB0ymLv/B7Ky9fwHKYmxhDlTHc0mbCuO
	 NkKgakJ5PLe+1Sdf1QtXuDhLZPrLJ9lXVMQ36X9KokMNx+8ip5D54jSIUGsZPp9rCxRcL
	 HSPvM2CoUbCuZNFEBSf4LXoTSOl9v5hXB8EfMiqgFbBrMJB46FBoPXtW2MOeFbneNA5Fk
	 qvBheAozGinO0B9ngN/2ElQoNHZ5J9B/RlSLpCtz2itCZOx05ENrxiwQvqq7NXLVvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fS90Foil;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B4A606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 09:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B4A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fS90Foil
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb61185057so4126535e9.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 01:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796808498; x=1797413298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxtUjitOKhIHqZfYgP6lPUHb3uHZEaOH4kzS2TKw5U8=;
        b=fS90FoilWhK1IkomO/exl+RnNMGJ8thYKUVjoHmg9pGsdfkSX1EPEDhV9sQXg/04D5
         Ov5PE25sPtgXw8uMxth/IbhXLCEeGflq/siYUb0Wi0Mox0foeZ578ui9VHEw/jvLw5P7
         wJRnZqq79czRv/6IPrbipZtTzEx1LK6to4AAEUgf9QjAq+qC3i+nLQ21V7Mi9BtcTyGO
         5UEMkQsuvsc1SyCGtXEU5C9B8ecH4cLX4J5GmPXBwXmnEBI2rCFAcklFDhWaAnu1b1M3
         3zFg8GDpgRbEs/pGnH104uQjALE9O37UK0li7JmVW5CmfC1N60bWjYWuULETELdQYqrW
         UJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808498; x=1797413298;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KxtUjitOKhIHqZfYgP6lPUHb3uHZEaOH4kzS2TKw5U8=;
        b=C9m+rUo64fSgN0hPNbkt2KljzJmQ7zWNNc3OqGRc1oclWrgAm4gpVKetinCi1LPFdx
         2ueVUYi1f0mFuJYCly1XDg1te/H4+fkjwi2EQpb4yx8jERktC6MnhX2FunrwI+2qiLrl
         wXsKbZW+vuHS0VPxpaLIJt/jt9wcxFExs+j67O0snmOyWM1EviuLbdB2jw77zw8t3OHv
         NIoRueRTHBkZNItHFYEroV5guNxYxppu7YbSaqY03qJXEjEOBHeN1FxKpTI9J4qzOTEw
         vis0RzUun3H2OOQYGTVEKeq4IKTW9rQcbqzYkS7Z5kNMl03R1/U6MYN+Eesl+2Dd46U6
         tlhQ==
X-Forwarded-Encrypted: i=1; AL+hErEp/iq4kOewXRmNkW28V7bDwagp3jeekp8CL3fGOy2jjE1n4zeCi8rXm338SJOGklLRJAkeKiLamIZP@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hi0xjOpAjEuhhtzXN+UanVggmA3gjnIeUhT/eGHXVLZFtQV75
	u4IP0MwokBQkUnVQI/y1EXez0drldVyLlufaCTOo05k54R7+EpEsZI5KMWkWT271M4c=
X-Gm-Gg: AZFdTZfS+7fdjqjiCcT03uSe5culUixCtObdWfPpXkhGHhTXJD3BhaM3kaQJfRo7T5i
	SfX5Ezxw1sq0JoQUFp0nuWKxySRsKXxORbJ1pL/818OTn0+FtDl5sdgI/+PmIy+/jRgYT3pl8th
	vEgxUQVJfD2cmtUZVCXrBuDE9fuQsdrP3RyUn0zDITCEh3qFqMqZmjF0nzcBl9MtVSbn2pgrGNq
	51fWYPf0R2rMeFwCR2ssjyhYdyKduRcEGYArwhlI9AnnsKPDhbAY1wsByFpopJbpTgCoETuxUET
	NUPjFpvFH39GvEkXFw+gktivchcGno/qR5xn+80ocL+3aTAO9XSq4tsqpeRRkDCmsid7ESKpbCe
	FCqRBtAq8MrLuJMMPVV2izc/NTHFNinORrN/3HzjvyQz5axsSViccksRbzvmKfdKa9NdofKO6G7
	M5GCos0rPPlqenpnTYddH0Wcy+dHPTcK+vgQhv4SegACoGFxENTNoJcd8MdKD0dMAWtY9Rj9w+k
	nu+t87BjePaj1aAm2AdKynGcNVWFSd6IzDF6Z7mg7c+dfnjpqoo0UE8NHcGdFuFgxYofz0VYu2j
	M+SgMHqHb8OHrgVU8KhjfwaTesqE4mxBvs3RSCpnx0ZX3bE9oE73LZVXMhWUA8+iqwwYXtxqGxJ
	GrChBjjOW
X-Received: by 2002:a05:600c:e549:20b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bc0ed27e40mr26624905e9.5.1796808497858;
        Wed, 09 Dec 2026 01:28:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab? ([2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4774759f8f.56.2026.12.09.01.28.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:28:17 -0800 (PST)
Message-ID: <8c2c2fee-18c9-4ad0-b0f6-1277cafb1dd6@linaro.org>
Date: Wed, 9 Dec 2026 10:28:16 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: lpass-lpi: attach all the power
 domains
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij
 <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
 <20261208-topic-sm8650-el2-pinctrl-v3-2-e48a2a7ac84a@linaro.org>
 <42bg4ahyukisjrtjxoi2qifuy3ux5hvzcg64v6cb5twzizfswf@pfgkbfoiko6t>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <42bg4ahyukisjrtjxoi2qifuy3ux5hvzcg64v6cb5twzizfswf@pfgkbfoiko6t>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 10:08, Bartosz Golaszewski wrote:
> On Tue, Dec 08, 2026 at 03:24:05PM +0100, Neil Armstrong wrote:
>> When the LPASS is not handled by the ADSP firmware, the LPASS TLMM
>> block lies in the LPASS core and audio power domains, but the
>> driver core won't attach a device to multiple power domains.
>>
>> Attach all the power domains with devm_pm_domain_attach_list() so
>> they get powered on when the TLMM registers are accessed.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 9 +++++++++
>>   1 file changed, 9 insertions(+)
>>
>> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
>> index 02f678fa75b1..1b1d0f4bddb5 100644
>> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
>> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
>> @@ -17,6 +17,7 @@
>>   #include <linux/pinctrl/pinconf.h>
>>   #include <linux/pinctrl/pinmux.h>
>>   #include <linux/pm_clock.h>
>> +#include <linux/pm_domain.h>
>>   #include <linux/pm_runtime.h>
>>   
>>   #include "../pinctrl-utils.h"
>> @@ -37,6 +38,7 @@ struct lpi_pinctrl {
>>   	struct mutex lock;
>>   	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
>>   	const struct lpi_pinctrl_variant_data *data;
>> +	struct dev_pm_domain_list *pd_list;
> 
> This is never read, do we really need it in this struct?

I guess it can be removed.

Neil

> 
> Bart
> 
>>   };
>>   
>>   static void __iomem *lpi_gpio_reg(struct lpi_pinctrl *state,
>> @@ -543,6 +545,13 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
>>   					     "Slew resource not provided\n");
>>   	}
>>   
>> +	/* Attach all the power domains when the LPASS is not handled by the ADSP */
>> +	if (!dev->pm_domain) {
>> +		ret = devm_pm_domain_attach_list(dev, NULL, &pctrl->pd_list);
>> +		if (ret < 0)
>> +			return dev_err_probe(dev, ret, "failed to attach power domains\n");
>> +	}
>> +
>>   	ret = devm_pm_clk_create(dev);
>>   	if (ret)
>>   		return ret;
>>
>> -- 
>> 2.34.1
>>

