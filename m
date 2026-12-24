Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108603;
	b=foY66jHbfStKP+m1YnchUlDML0H0KX7BEKfRbCsRljk1ERksB0+u5tpNthuMoJLbg63z
	 XB/kp53CLUCgUVzMqMU+SH+IBU+P2r+VEEL0yYw0MLaWBYorq/2je4FdpMBzEF04c2euI
	 qDm9COtabjkT2WxWDy2NTKiJSHTx6dKZW61Yz+03Skef1NUjoNioNm2yVZFjzfNQ+vHMR
	 UeNUjMTpQ1NNo8bZfvWbtVa44RmksKhz7/EpzQT4sJMUtLsP1CVrXBXUuCDE/CF7ERB0a
	 rz5t2QQvkhZe04oimYIFa7xGwF3otUEKNmABKP5zpa//zJxIe983NwHglnYduh3SXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108603;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8tTBPGdvhpHDWJTsSTy+xDQBzYnkW1j/byAQ6gVcgrs=;
	b=VT7ECZx8NszJWMWeQI2ZCaGVkmzmPS/9fp9kZEk0JqLN70w2xzycYmCvDVpIXtJKkJdc
	 vl8Dmi1S3nlhP3nWaskyYZH3KrcnPiCUEyUyNquSGtiNHwvgZn2Sfpr4so8n3GCS0xSPi
	 aKzbqh8J5/HGNPZK6XIHGKyR+esGnaCsNJ70HuGXUW8jE5PSm47I+JFbRaJAP8/EDYV9o
	 uquOM83kOJc0vfA0VHaBtmpEB9B4VZkqy5EEzt2hS7fq7chE4bOrgtS/F0dbK/UseufGW
	 rHABf2kToIF72entp3RYFph5enKATPFiUEO2M7GurIaBPx9C5K3AHRuYKD4ZTfGIc6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hhr2eqYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA5606A31A;
	Thu, 24 Dec 2026 10:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hhr2eqYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9461F000D9;
	Thu, 24 Dec 2026 10:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108602;
	bh=8tTBPGdvhpHDWJTsSTy+xDQBzYnkW1j/byAQ6gVcgrs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hhr2eqYssBRiz5F7TfqaQju9Jwqx6V2DNTf4m+2gbDKrVmEXIrvn08pHCkPhgJXJA
	 hL1nNOREIuIJkPCIYJ3QA3WfP5ZkBdI+h/FoIbB8DMb7d3WUy6VyUiTeDc8VRL74zO
	 aEWm5H11HDS/w1qy3VuDOUem48VZNQJR39wV6Yw9QFDF2lxKrZLLB5MJplcUZoJeuw
	 MUBTP6Bo7EdmSa5u/1yZhMXcIhRhXHZ50eo7Zy8qyRqaPnLFph8cRYRDotT0P5LFaK
	 WQjllvujd5RqGmbWZXCKuC+IVh1UOfcE3N8/S/V6H0JuIuqej2jmjdLxj9zi8cQimx
	 CZh6Mt2JADKgQ==
Date: Thu, 24 Dec 2026 11:36:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org, 
	brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com, 
	dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: Add freenove vendor prefix
Message-ID: <20261224-lush-reasonable-zebu-bf0add@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_E4488F0C7DAA37600CCF721D4B97E7B37607@qq.com>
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
In-Reply-To: <tencent_E4488F0C7DAA37600CCF721D4B97E7B37607@qq.com>

On Wed, Dec 23, 2026 at 10:31:00AM +0800, Zhentao Lin wrote:
> From: SuhaylZhao <895761900@qq.com>
> 
> Add the Freenove vendor prefix used by the FNK0118C DSI panel bindings.

Google finds Freenove, but no such product, so maybe different
companies?

Best regards,
Krzysztof

