Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998919;
	b=Mjmha+FFx69Mv0qHgLhj1jL0nBMXmVtvsZo0Ru/QsgeOOTdMe6mAukqQ6VYDC4rRTOsz
	 9ORSWaCbamc14KgsTePmIuTrLLybwMkZB2EwBOvr5jZNFooUO/QChE6L+lmzaxJAVAuVC
	 +gpob+7ceTII237MhUT3vnrRPEEJV5N4jnkEuR+ya/hbn3vU0S/N+wuCIKoL9vJIottL5
	 u2VGhwLXrnsIfp/BOn00Z/+/3+T7ncZ5e1Bk3kLmwpHPJ3zxMEzGTS+R59Epz9u/M1nOD
	 fpL1/UnAA4iWqUQzWSkA7avLzBcZe2Wp5ZW08hhjFFD3yB0O2nDSXc1kakSvjVMgi0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CsS7nIfVf2qcVq4yx1VjoA4dIhJdNk8OsCFGRD2qyls=;
	b=Hf70V2QaI+V5gZPmce599LP81CO41JsAgiqILCbY9FpDbmnrgtJyHrI5u3MzMllT3Vq6
	 uISlmAD4eG3jF87OCvO6x9vtI1eg1nwYgCyvbm1EqBo8rpPXY18V9VgdavV1S0HkbILII
	 dvAS2wHH+cKP2VxC/Q1egKJ8+oQhW62JR7PHCwh7yi/s7qb9WmbAwZ49uTV/NT0xLJxIi
	 6yMfj4uGELDmocIO4iDaYJlH1TshnDXDhG+FNI9Y44Nv28Lc3Aaxp9QjlneQhuFtPKnjJ
	 jIxsSgcVIJdMiQY4S5CoqLB6UxZvkP+UOvZvC4YOOQrImjM/uF2D1AiRB/5o4xCWPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="EIVWgG/Y";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC017606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EIVWgG/Y
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso6519065e9.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 06:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998917; x=1797603717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CsS7nIfVf2qcVq4yx1VjoA4dIhJdNk8OsCFGRD2qyls=;
        b=EIVWgG/YszuBLU1UbGo2tFadti5tP1eaHZFCxUS095Acidiu0hK8D/gevHRSJan/we
         S97sCRGBw+dQu2nOoWBtS6tt75z8g6s4ao2GGf/twkg0qN3lsx3OCIW+eRF957HycJjT
         XZ3GBMM1mTNhOEozBCq8ZJqw8TBGLp9xjZEdnEBGTKLI9h2SRfV8ftPADwAfK2Wkefh3
         abhxBL3+7XAZl0ozglUth3I4yetLgLzEvZUXfgHc9Ucyz+DWU8B3Dtt8lHWe5dtYtkWX
         5C/7SpcqOYFcg4LjvsbjRIBP31fL4g6NhzVzqOB9Z1Hq6Y8drtpFDiwypTlkTAcjn+zB
         VZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998917; x=1797603717;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CsS7nIfVf2qcVq4yx1VjoA4dIhJdNk8OsCFGRD2qyls=;
        b=rL2cefTVkUFg2neGWP3h4XKTz2ktPTpCLVeDZgKuDGmm599obDbkMuk5DtTNnpbkGA
         aH0ea/r37F3j3i54wsPQVZkImYuExlfb76oxCWdh+xhKXLTCAWv0sEFtMzInivRIbeDU
         iFxROiWex1fgHX47V5w56ZJnw/z/lDFh6qk+nvDsPmScVIhorW/bkMqap9HZHkOGrpVa
         BLIOkJ4dfggEYDvgBMyWaMPW6i/8NGTwxjc/IIGEelLS+j4aOEo+/AgoA20QR+iR0hnv
         4ratsy0rEVYNzXtAWIF3C6xCmSPuiTh+VHKy/1y02ybi1wOHSrKA6wSeBrkr5EH7qRMA
         pIKg==
X-Forwarded-Encrypted: i=1; AL+hErGladBjsRh43h8LNH7WE4sDJ0qKxCUuhu5b8i3Xf6xJJU8nXuouUBB6dzcBRXB0ShAAvlrvUkfow0W9@vger.kernel.org
X-Gm-Message-State: APuU4Z86l2nx841+bXpxIlvffLAvIfyivtDdrTcrYHYuoz2ufc6x7POr
	B7ultPUJNgtAZEXH1zfkH0yRk1YSzBoY8OOn4wgWBON+UaGnLwHgDFtDiEH28BJP8QE=
X-Gm-Gg: AZFdTZeIqQlh6EwSdQxWoHVxqNZBwK4sU9Q+u8YXNXrBLOVTuAQGyv4VdsODF38kfdb
	L2mwYZntDH5aSNKqHDNMN88S4whfs2fWoI3JfOzm8dpS3ySGQKcr8M4JCdQb/i6nz4vyBCBVwwk
	iOVXWOpqtBPEVcivSOX4uHd2a1Y6EAcPO+zh9UgmIYkLhK+5fQwdv+MtIUayj4cRwNHTXmX46l4
	ZzH2Ed0YCAn6JSHQAH/5YHeBKkc2B6qsOO2F9WqJPSlW+wq7e01GEl9S8O0YM+D64hhSs1fC+UD
	d4NDognQYv4HM7ysXlIAZlwlOU8kLouZXVPruMilPjJB6l4E/+swBBLJ1lY3lnFEWcwupaiha8G
	dk+GxjRHShu7iIj43vPACMYeVM/o5R+cikaGvHNMhSpaMArkOBIbrkQm26wxwDrab3RCSMNHxjG
	Ok+i+dOnqd2nwJoFIynPoARBaEH1ktNNxbhwY6lrw4e0ERHwzCY+vtehIm1OXsqwuokDC9uzd1M
	PbyNPKP6/AMOenq13V6SOpMmsNUbJvYOJrRFCplZbgUEvti8y/Q+krl1T90AxFwCY0uahmJType
	9tDgTax96lpj1IplJXTtRYQRbIC28V7fBRwnFQUjFU6eS8XW52FRPhXfrMH4ZT75Ui7WZ3ANh3M
	nrrNLHZkimPb+k7+hELwJ2Pz8rfMrqOuF0WxjvM4pOQnQ3nttTQ==
X-Received: by 2002:a05:600c:c178:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bc27a450c2mr54511015e9.9.1796998916748;
        Fri, 11 Dec 2026 06:21:56 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm49830035e9.15.2026.12.11.06.21.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:21:56 -0800 (PST)
Message-ID: <9c5acdc9-c721-48f9-a713-2cfd7b8d0d1f@linaro.org>
Date: Fri, 11 Dec 2026 15:21:53 +0100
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
Subject: Re: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO
 polarity
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 simon.holesch@bshg.com, Bartosz Golaszewski <brgl@kernel.org>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Linus Walleij <linusw@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
 <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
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
In-Reply-To: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 14:56, Dario Binacchi wrote:
> The reset line of the panel is active low, but the driver sets the
> GPIO to 0 to hold the panel in reset and to 1 to release it, so it
> only works with a device tree that declares the line as active high.
> 
> Invert the values, so that 1 asserts the reset, and add a polarity
> quirk to gpiolib-of for the existing device trees.
> 
> Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
> Reported-by: Maxime Ripard <mripard@kernel.org>
> Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> ---
> 
> Changes in v2:
> - Add the polarity quirk for the existing device trees
> 
>   drivers/gpio/gpiolib-of.c                      | 8 ++++++++
>   drivers/gpu/drm/panel/panel-synaptics-r63353.c | 8 ++++----
>   2 files changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
> index f36e4b171fa7..77d0bb08ddea 100644
> --- a/drivers/gpio/gpiolib-of.c
> +++ b/drivers/gpio/gpiolib-of.c
> @@ -248,6 +248,14 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
>   		 * compatible.
>   		 */
>   		{ "sdw10217201000",	"powerdown-gpios", false },
> +#endif
> +#if IS_ENABLED(CONFIG_DRM_PANEL_SYNAPTICS_R63353)
> +		/*
> +		 * The reset line of the Sharp LS068B3SX02 panel is active
> +		 * low, but the DTS of the BSH SMM S2 boards incorrectly
> +		 * specified it as active high.
> +		 */
> +		{ "sharp,ls068b3sx02",	"reset-gpios",	false },
>   #endif
>   	};
>   	unsigned int i;
> diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
> index d7f2499c961e..4992bffb923c 100644
> --- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
> +++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
> @@ -88,7 +88,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
>   	}
>   
>   	usleep_range(300000, 350000);
> -	gpiod_set_value(rpanel->reset_gpio, 1);
> +	gpiod_set_value(rpanel->reset_gpio, 0);
>   	usleep_range(15000, 25000);
>   
>   	return 0;
> @@ -96,7 +96,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
>   
>   static int r63353_panel_power_off(struct r63353_panel *rpanel)
>   {
> -	gpiod_set_value(rpanel->reset_gpio, 0);
> +	gpiod_set_value(rpanel->reset_gpio, 1);
>   
>   	/*
>   	 * Sharp requires 300 ms after the reset and 300 ms more
> @@ -138,7 +138,7 @@ static int r63353_panel_activate(struct r63353_panel *rpanel)
>   	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
>   
>   	if (dsi_ctx.accum_err)
> -		gpiod_set_value(rpanel->reset_gpio, 0);
> +		gpiod_set_value(rpanel->reset_gpio, 1);
>   
>   	return dsi_ctx.accum_err;
>   }
> @@ -261,7 +261,7 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
>   	if (IS_ERR(panel->avdd))
>   		return PTR_ERR(panel->avdd);
>   
> -	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(panel->reset_gpio)) {
>   		dev_err(dev, "failed to get RESET GPIO\n");
>   		return PTR_ERR(panel->reset_gpio);

Acked-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
