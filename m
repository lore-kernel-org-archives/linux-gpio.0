Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108654;
	b=JCu9vMZaBPs3GrDUM45zm2BlK1t/4EJrw/KApWr+Hw6KcBPd65WFGVGQrijbjQ5npLLV
	 1w3EdMfbz3HvrCGBR8Z7Xdcni5q5ooRtK+AW7lvFFgf7cLre868fDntf9gJoIC+uSbgiW
	 rCrVQCBviAnyel3s6Wni5MiWk7dq9t7ZpZJcxEx/zaERyfKCnxV455IK1WKI05MPtZqfY
	 ZKnBdThbZ+4PmX30c9ItoryD+PvojB9AYdnGXm4InMh3naniz3EnPS/bUp6SpU0+xjVvQ
	 icB0Bc39b7q4iTFu5Ft0UEWFxsnnX9sZgIteKawd7ZG8a3F/FEmLurN7BKKZQNdi0tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108654;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=il1gbqzpH1RtV7FavmnElSm+x3nGmnblzytR13PThto=;
	b=HjWT7VEDs+dl7xHufc5Ux1sH8j4CC8iXL2cxRj0XqA9x9e7bH9x2IvL1OLA0Ojf5OM5d
	 sDuU0xn8WdgAhuBIJzqJOfOBls5ZRJaBzxk/JuU8tcw4gcCacbcdf7ADdeZdj/PLQtMvV
	 kauFy6TAG63JhbXAfFRYMgmFJJnkzSZgT+MklJrwwGAFZbRupo0ZXp/0tyKLpBv2kGK7G
	 4whZzXo73oZZs9S1QoLPZ+quSWsLKCbpUtoxSYZ0WZC8HsEqlhuXZLS4j47NMkKNYWwqs
	 uiKrK6traTJfbXGvfA18LciyxsLW0BkFDtO6NhqszMFCJbe6n7ga1+apL3KLpXPHOTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7hIIQbp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3DD606A31A;
	Thu, 24 Dec 2026 10:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7hIIQbp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6811F000D9;
	Thu, 24 Dec 2026 10:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108654;
	bh=il1gbqzpH1RtV7FavmnElSm+x3nGmnblzytR13PThto=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P7hIIQbpgc7Sk0QsikdUf6l8mEK68dVO+T016xDS4tcIJayRntBGsUgZFUDOl2hx8
	 MxDLfBJvYdt9Gktj/PLyAc+fpsXZYgRfG2adfDKejcxX5shHXJFGgWL5FYiYnTigTy
	 Oj6G9KQzCiHP8bd+FXxR2fXG6znWFbckMbcLRM2rUm4oOoGgaP5trpZDErSTujY0k+
	 mJSVjuPaojyi5lsafLZersftBf3p5WS5ShjamaPc/i9aAJis/MFToKmwbZLAeoGXvh
	 5m6hRMuMELcmKxBhrFIPjmx9nhaHZudJ/+VLBRL38lyTKmm9FbS8Bgqz6rHu2Ie5dZ
	 LWUh6h+A7nn6Q==
Date: Thu, 24 Dec 2026 11:37:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org, 
	brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com, 
	dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: gpio: waveshare,dsi-touch-gpio: Add
 Freenove panel MCU
Message-ID: <20261224-finicky-silent-ibex-bc2cfc@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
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
In-Reply-To: <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>

On Wed, Dec 23, 2026 at 10:31:01AM +0800, Zhentao Lin wrote:
> The MCU on the Freenove FNK0118C DSI panel implements the same register

so freenove,fnk0118c is your compatible, no?


Best regards,
Krzysztof

