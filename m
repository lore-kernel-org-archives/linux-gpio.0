Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=L6mDMEvTiQeorh/g6Bcwd6GJxbzRccuvJH9Sgy+gSJXS/hShkUMfKUlcqeoHJBhWuCJb
	 BAACBQeNsXo7EdKQmq7alv8Ts0uYh90B8Q8taBCBLDaKddBCTVuyAU7zaUsMaf9RdqDRN
	 CwKKVxEfSMtGk03pim9GH3hfdmR7pwApG3dTU9er9vA7RmjWMG2y2twaWQn8G6s0MJjxL
	 AmQfZi4q1RjpA8NEG3qyN7EXNfN4pGULmKkuBX/n4kghSoC2K6inxpj630uXDw/oJl1iV
	 RVucC5twF8m1oCo778ybsuBOE8ECP/E01skxLsxOJpGpx0YwN8s3iuRsmedXtspBLLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HO83rjysna2V8d+5FyO2rNiwwWxnZeBfB7/kSf99kD8=;
	b=V77yyBDQGgCVBNlHWbwXszTxpbgjYRetj5H3SLuJ8vk7WxNIItA+2ySfssU4LPI6ZDIY
	 jDqm+UGts7HpX/DaOfuN6zBd4IOBLIaT8Sia5AvpyYK435pHQpH0/EuvwAu8XR1UHVaUD
	 mhLMjbRTRdMP9avQcumzQr/p48d4fWVUa+cPzQS8C3/shCWmOxUiqJnGrsRwr3D+YSp1E
	 eJw5gqTtUJu/cIRiuZJeNaEOu8ELFopJ56JSotgQt4Bmw1VPEGKdFq3mso6+7Wggtp9i3
	 kRmJVaJo3hII3jRHgZO6BzcT1D0MHmaeOLj4fEHXwmPyV3HE04+qQkY0leIZP5RhAFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSHEAnZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3347C606A337;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSHEAnZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347F41F000DA;
	Fri, 18 Dec 2026 08:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583435;
	bh=HO83rjysna2V8d+5FyO2rNiwwWxnZeBfB7/kSf99kD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kSHEAnZsIZov/783VCOSYYfOauxFx74dwd5U5k/0YqGJXiPduLuM0h0L/qgakGSpk
	 5A9SB7AIP8lJcfg8kLdWYrx4vevWc8ArU24vHVU67Jz4ZRO3TsT/kp3b8vOVf5Jtfy
	 0wInoT8Wm5G6P1KRzOCk0r2V2CRYS7K5+U5i9Y/xc9lBk9S0zzlr3oUE3yW9T4g+rp
	 WkbByAkR4yBVjf4wRcGmh6JK4S1K1isyenR0rszwwVFs/neaEg2kJ7NmqHcGZZbZyE
	 yUwZeps27zNI5no3Wgv1ggPAozqgnKA1zP8Q4KTsF60DaRppwLrSJpoum+1xH5yvX3
	 aLqJE2dejGIrA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Alexander Letuchiy <asalde.le1@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-mediatek@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, phone-devel@vger.kernel.org, devicetree@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl:
 Add MT6983
Message-ID: <20261218-accelerated-tasteful-boobook-f5191f@quoll>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
 <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>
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
In-Reply-To: <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>


On Sun, 13 Dec 2026 22:20:39 +0530, Venkat Yadlapati wrote:
> The MT6983 (Dimensity 9000) pin controller has the same register layout
> as the MT6895 one: the same thirteen IO configuration groups and five
> EINT blocks, with the same names, and the same pin configuration
> properties.
> 
> Add its compatible to the MT6895 binding. The MT6983 has fewer GPIOs,
> 234 plus 11 virtual EINT pins, so limit its gpio-line-names to 245.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/pinctrl/mediatek,mt6895-pinctrl.yaml   | 21 +++++++++++++++++----
>  1 file changed, 17 insertions(+), 4 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




