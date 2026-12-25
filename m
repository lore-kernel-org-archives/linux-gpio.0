Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221257;
	b=oNsgRlOfCL6z+cg9hw3BylOgvnOGvZarF47DEX6RUt8ULYHDUFR8LPIrtX0hbf3ET/6y
	 CbxhXYtv/J3XUuL7MTwSGeGokxPtgmDVSOSsZ93hhAseYx3ntlRpwl0FJwewiM2jWBNZy
	 0u450T3woQMsiwxBALycxea3NSJXv6lo5EA7fDk3YMqGZsFDZlFC6zcGAvnV+NN2HYM/p
	 qNcbTWUnSjjLCV79Aa5bBi//IWgrZri+prUNuNZJ4JJ8msTlx9QZgjnytXeiqPRCRMx8W
	 8Y0YehgMKK30xJYa6kuigKSxzDEx+j/58mvbFmiCQEY0v0YjrdMmT0kUrFV54kPA1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221257;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tP+46wA+3zg3RBiE/+uaOYf+wS1niw7cv//CI8Uk2bQ=;
	b=S3Ix4sKx2jtBAniFlDbtlggM56I0GpYLG9DxZTpYhrhvoWYjB04xCYdUY5+Zv4+2C4qF
	 ayuQUiMlKZDrEihoYlHKWf0y/jKftKAtn9gDxpk5RVMvyTZ4kNNpiWuwB6odM78JkRjuR
	 JPsxdSAVzvpp5OIEe2UAueCZjuBTeO2HA/nlntci69auJw/Ro0ludpcC5pD84YMN6xMoU
	 8PI3rgCakE9MQ5fQfiH5ualmxzeHyLWhxHh/olt5DtSbYKh8fIXze4eMKdfHaH2VLS1Gn
	 HCCmOSi9PX8tg6GOJbLzRvr44g37wylCiQtVuSeKnRYejPvQL0agsOD7dGJjeLgs/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXJkniEO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AFF606A31A;
	Fri, 25 Dec 2026 17:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXJkniEO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E461F000D9;
	Fri, 25 Dec 2026 17:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221257;
	bh=tP+46wA+3zg3RBiE/+uaOYf+wS1niw7cv//CI8Uk2bQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VXJkniEOzs/ToJJKnBfjJZfiJqUBJhh8kv4FpFge6NxVBGlMsc7+5eqZkvvb/+yZ0
	 051wGCVdas6U4lPSCgAawkNKLqaGstDyiP5YoymVKJ45VD32f/QlTNSqq/AUnckKRF
	 Mx+toD/vlnaii7pGbNfxP/X1MpjKQE7QcOhGVU5/wRD68j3PxbE86SFQiXSpJWABxE
	 tHg3cnDRCr6Xr7uxwSW6nwQsk4IbOqfE6JVo7kEWWzfSR6GtCxQyOgyX+N4Qvri7Av
	 n8I8zqWITjgJ5miGpqCnq9ydSAh3OqW//8Y619mpuVp0g9qvFm5uRzbCg/jPcbQVJL
	 cdA7mEnnE9img==
Date: Fri, 25 Dec 2026 18:54:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: linux-gpio@vger.kernel.org, dave.stevenson@raspberrypi.com, 
	895761900@qq.com, airlied@gmail.com, dri-devel@lists.freedesktop.org, 
	robh@kernel.org, linusw@kernel.org, linux-kernel@vger.kernel.org, 
	krzk+dt@kernel.org, simona@ffwll.ch, tzimmermann@suse.de, conor+dt@kernel.org, 
	dmitry.baryshkov@oss.qualcomm.com, neil.armstrong@linaro.org, devicetree@vger.kernel.org, 
	mripard@kernel.org, jesszhan0024@gmail.com, maarten.lankhorst@linux.intel.com, 
	brgl@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: Add freenove vendor prefix
Message-ID: <20261225-greedy-silkworm-of-warranty-0dc74a@quoll>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
 <tencent_CB302ACA992C1D9E27DB133CB6F417DE6E09@qq.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_CB302ACA992C1D9E27DB133CB6F417DE6E09@qq.com>


On Fri, 25 Dec 2026 09:46:23 +0800, Zhentao Lin wrote:
> From: SuhaylZhao <895761900@qq.com>
> 
> Add the vendor prefix for Freenove (https://www.freenove.com). The
> prefix matches the company name and domain. The FNK0118C DSI panel
> bindings use this prefix.
> 
> Signed-off-by: SuhaylZhao <895761900@qq.com>
> Signed-off-by: Zhentao Lin <173039613@qq.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




