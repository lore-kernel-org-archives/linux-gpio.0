Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742081;
	b=1/Wh8xM1CO5BKiEDPjbjQV9KvYP45CE18TlbfOJw5BAvc5UrigyECyo7fg0R72a0OsGN
	 qo2H4AipfH+buLNr9wxEfTe9uDrxT/kZ0+Gq5Q66i9Q/6/ERk9MrBZNa1foUDuKNX9RZd
	 YgUdcZblKwTYfN4n9y8C2nCSLrNjEZJbK+Kp85AV+dOyWYb70wvcp7RN0So+zlY2cX/4P
	 UxesouCWX0qbsM1dzG1uUGf+nHuSU5vPwJ/vHTmLFDivVXt0dZ3sPDxV5gc56vGdbfySV
	 SVuRfmXmnQysUK7EVH7LrZX9Gg7kM2WhO5vz/bIlhQYLjaawrTGvLt5UfDYeFtqcjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742081;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EVlX6Hizu3W1YD/ETDcc1HM6qK5Xk3RMHNyjuOWIcak=;
	b=ezNct0kdaDluAN8WdLrYqpBcsbAAMdL/bnMEjKq0/ulty640LorC3dTlgMrd0sNDKvAt
	 1TRxzEWR58LHXV56H9JzDU/O6S3rSkMGlEMGj0jcOs2AfBPCCVlgoTRtZhAtDPLnJ3dKO
	 GsA11IVEKcd3oKSdQM5vgu/GZ6HeHyyNmMHC9/Igsj8/UMeRAgBgX7IslQa7M1ZBLAHRq
	 MDkvORhsC6zCldmq02bDnS/pd2CDxW8eojo/FawqiIg/VbUbXScBcfuE+NZ+k5U/Hw2za
	 LW0lrJ6rKJvxu81K9aHX8X+IfeShW24x+AXIKGMYIeYJ421ex6MmWGSATBYtJSikQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="goX/bHOO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7A8606A31D;
	Tue,  8 Dec 2026 15:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goX/bHOO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF2A1F0092B;
	Tue,  8 Dec 2026 15:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742081;
	bh=EVlX6Hizu3W1YD/ETDcc1HM6qK5Xk3RMHNyjuOWIcak=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=goX/bHOO05dzO8TLeNd7a8zfFmc6mJQC8yLQQVyEy56nudJOgBXuZmcRf/fErMWP1
	 vxrkYxHi2GcgsV9/xv21CKJnpqGHO/pNQRMiliQnbHygQhOXnI3/durZC2XscNGqiK
	 T4eYX3Nzp4rpOdbQ5ZcxJCZJAveApRsi7VGTsYlX4G/V4cRyFeApvTf8kQHLY1JU89
	 drOHAeFGkfQjYNqMVs7jBJDZ3g/jATAMKeLqRz1rUVfVz3e6CTtpFA6+v3HScVdcUn
	 R9Q2iG03honHYTahSc2IM5beGTdeyp0+YwZEbU+6/wyad/yRXuFNtx8CmhgASHc596
	 bgkSlpKYkACJQ==
Message-ID: <ff9ab1b4-395b-4bc4-823d-5e0d98076fd5@kernel.org>
Date: Tue, 8 Dec 2026 17:01:16 +0200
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
Subject: Re: [PATCH v2 03/10] drm/panel: novatek-nt36672e: Fix the reset GPIO
 polarity
From: Vladimir Zapolskiy <vz@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Ritesh Kumar <quic_riteshk@quicinc.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
 Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-4-vz@kernel.org>
In-Reply-To: <20261126134508.320700-4-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Linus, Bartosz,

On 11/26/26 15:45, Vladimir Zapolskiy wrote:
> The RESET_N pin of NT36672E panels is an active low signal, however
> the driver drives the reset GPIO with inverted logical values, thus
> the reset GPIO has to be described as active high in device trees,
> which contradicts the panel hardware as well as the panel-common.yaml
> convention.
> 
> Fix the driver to assert the reset GPIO to put the panel into reset,
> and to deassert it to release the panel from reset along with adding
> a gpiolib-of quirk, which enforces the active low polarity of the
> NT36672E panel reset GPIO. With the quirk the reset signal levels
> remain unchanged for dtbs, which describe the reset GPIO as active
> high, and device trees, which describe it as active low, start to work.
> 
> To: Linus Walleij <linusw@kernel.org>
> To: Bartosz Golaszewski <brgl@kernel.org>
> Cc: linux-gpio@vger.kernel.org
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   drivers/gpio/gpiolib-of.c                      | 9 +++++++++
>   drivers/gpu/drm/panel/panel-novatek-nt36672e.c | 8 ++++----
>   2 files changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
> index 8bc4562608e1..2e14173196e9 100644
> --- a/drivers/gpio/gpiolib-of.c
> +++ b/drivers/gpio/gpiolib-of.c
> @@ -248,6 +248,15 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
>   		 * compatible.
>   		 */
>   		{ "sdw10217201000",	"powerdown-gpios", false },
> +#endif
> +#if IS_ENABLED(CONFIG_DRM_PANEL_NOVATEK_NT36672E)
> +		/*
> +		 * The RESET_N pin of Novatek NT36672E panels is an active low
> +		 * signal, however the panel driver and the device trees used
> +		 * the inverted polarity and described the reset GPIO as
> +		 * active high.
> +		 */
> +		{ "novatek,nt36672e",	"reset-gpios",	false },
>   #endif
>   	};
>   	unsigned int i;
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 85902338f10d..364e0855280f 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -372,12 +372,12 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
>   	 */
> -	gpiod_set_value(ctx->reset_gpio, 1);
> -	usleep_range(10000, 20000);
>   	gpiod_set_value(ctx->reset_gpio, 0);
>   	usleep_range(10000, 20000);
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   	usleep_range(10000, 20000);
> +	gpiod_set_value(ctx->reset_gpio, 0);
> +	usleep_range(10000, 20000);
>   
>   	return 0;
>   }
> @@ -387,7 +387,7 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   	struct mipi_dsi_device *dsi = ctx->dsi;
>   	int ret = 0;
>   
> -	gpiod_set_value(ctx->reset_gpio, 0);
> +	gpiod_set_value(ctx->reset_gpio, 1);
>   
>   	ret = regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
>   	if (ret)
> @@ -544,7 +544,7 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	if (ret < 0)
>   		return ret;
>   
> -	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(ctx->reset_gpio))
>   		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio), "Failed to get reset-gpios\n");
>   

I kindly ask you to review/ack this change, which corrects the polarity
of panel's reset GPIO.

-- 
Best wishes,
Vladimir
