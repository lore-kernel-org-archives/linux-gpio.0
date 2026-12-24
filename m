Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108980;
	b=1GntaJ3GIcMh5bFHHodVU95RCIG40Pb/KMPcteAVW0y3wXAsGfz662Z6ORW4VqzEtD+8
	 L/UecXrOhMkjHxAjZ4khkkpOPsv730i17VKxX3/LhcJVludaPV4QUT0ayV3xSstBs0eJB
	 2Q/OID34rU8Mzw+tViVurzbYhKj8ut/gK/cXoGPHW0C4dFj1MySLjgUgBMZHXnEH7rG7V
	 /K9NQcU438Tv5W1w7guXBOSmGHXP5YQpqyShjNSx3EKqGn0IQVhIu/Kemc2nDz9doaQsv
	 y60+UwW+qcbk0eFIXz/h7aj0Tc8W5qkw0eWPf46FTSXu5qWkFYrhU9dZNB6VspWkSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108980;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=usL2uzWF6vntIJNWuOwNTir7zjGpgzKT2T5Blp3UgKw=;
	b=GzNfT4NWrwQcBb5Sqo5SFGMzu5G8GKTTGX4dJjLHTXqxJA/nc95a9erv4201BfTTA4vJ
	 mmJAkYF2oD063aJBvxKiPY95q4u96rjQc4brq9YBiVorR4nl+zTfLrmud1UVuS8EArvu1
	 XMWjJlJ4+iRGXX5KHItuwVKHxgE5szUhr+6BczqE6w0wkMZ8O4MMzFieqOGESb1eA2iNv
	 SUQ1hK5kOwZpu8gjAgbEKh5uAUFlA4OMTQjpQW9BFKBoJBQL/AK6T5LZTvtKYaqdxiZyN
	 /qJq2VEhp4dePZuOU/9usU6qlJsRFsmz9OACpoJTIHwpLutWws+n1pcMhYt5WZsKcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbqh6VgB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A01606A31A;
	Thu, 24 Dec 2026 10:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbqh6VgB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC88B1F000D9;
	Thu, 24 Dec 2026 10:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108980;
	bh=usL2uzWF6vntIJNWuOwNTir7zjGpgzKT2T5Blp3UgKw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gbqh6VgBQlyu44sZpOXSpvJMwNZkgOoHYOoovUsN57hRe1RP4fOX4hVKBn22tNTvc
	 4WpQDEwyp3uQbCFeenthQZjAdlSFMlvH0kUh/Ox+zg+wBpXFtN2EUMuZIeUpCNuNS8
	 A192mmeGRdA9lD8SoK02t54EmdvFkZ5OuRK6tQV6GUGy2qTQUoTxTQlylNOp++BFke
	 bIW5AHHpZBS1v1+Dm3FyZKu15Wjs2ZplA+3Hda/wFZhNMkEbapMnk/o9sLy1Jpqgo9
	 2TEE1I1ih7pripw93XQ0lBIpnQ3O3nRaEY+AJ5qAAmC/bxsH+3ExcwmV6rCn+wqSis
	 cv9DzXClLk7GQ==
Date: Thu, 24 Dec 2026 11:42:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: tzimmermann@suse.de, simona@ffwll.ch, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, 895761900@qq.com, brgl@kernel.org, 
	dave.stevenson@raspberrypi.com, maarten.lankhorst@linux.intel.com, airlied@gmail.com, 
	neil.armstrong@linaro.org, conor+dt@kernel.org, jesszhan0024@gmail.com, mripard@kernel.org, 
	krzk+dt@kernel.org, linusw@kernel.org, dri-devel@lists.freedesktop.org, 
	dmitry.baryshkov@oss.qualcomm.com, devicetree@vger.kernel.org
Subject: Re: [PATCH 5/6] dt-bindings: display: panel: Add Freenove EK79007
 panel
Message-ID: <20261224-loud-cordial-pigeon-cd3e62@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_D7CFDF203170CAB52C5B9ED3DAE93DD4F409@qq.com>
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
In-Reply-To: <tencent_D7CFDF203170CAB52C5B9ED3DAE93DD4F409@qq.com>


On Wed, 23 Dec 2026 10:31:04 +0800, Zhentao Lin wrote:
> Document the Freenove FNK0118C panel, a 7-inch 1024x600 panel based on
> the EK79007 controller. The panel is powered from two supplies and reset
> through a GPIO provided by the on-board MCU.
> 
> Signed-off-by: Zhentao Lin <173039613@qq.com>
> ---
>  .../panel/freenove,ek79007-7inch-c.yaml       | 70 +++++++++++++++++++
>  MAINTAINERS                                   |  5 ++
>  2 files changed, 75 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




