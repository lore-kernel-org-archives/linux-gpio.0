Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749297;
	b=0WFdExarWvf8mXlu9/CDnisdBxvCx99mfQ3g7h2IXvMLq+QBAr/Jx1AqgZv9gvi/GZrI
	 VhDTXA/kn9ggGO9XLW7JLEkM85k5KBPMMZUFMg6ZWkQIT+93NWURJuIsppj1MTwoUOG7p
	 z9Wowe5yVQOaGTWPA5LPpHBqEdPPMn0tkNd4Vf70/yKN+qxLEf2ExX0ApOUZjE9VsyTlg
	 w0K1qZ2lVUIgLxzF+SNZNkETV/BMlGe2smOdjPIF3vv1zCz88Og+S8RXvcqB5N33bBJ+1
	 ocRkeM2qjnf8PngX8u7Aos3q/BJd6oCQmb1i2ntkU7b6zhY6Y/WXL4xOqNJKuNGbKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749297;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a0S1Xy+sDa+k4TvDvy55jL88XSDRyqe06KBPpn7Hgjc=;
	b=3HC64eqga0u3fF3Ob/yrhw9FOrReQKpC8EfROEjcn6ZmnrWExLD5x9NoGv/wJBnSNLQR
	 cIxV0FjfFayOI5Hk83Ba664Ei1pxOlUDWF3Kyfq8oEgm8eSOmwdvo85fCIjUg+FPxzi/z
	 7lhln2TxHutL4Z/g0MVpCMdWTBH/gue6qSd5w/uLGNqUqkH8+q5/AlvkXHadcpMHOiY+7
	 31hcXnpKS2udYvsJQ+JUI3yDWF/bqswPQPjGSc2rv+eXlStyzi3om16mIn+jIoYR0E5hL
	 rYxHKW5oYYO3U9ZHz3QnhDucjEbDyYrcxP72xQSQI6ENdbeN2xU5ats2MBTWoKQFJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3I42dSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F343606A334;
	Tue,  8 Dec 2026 17:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3I42dSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAB4D1F00A07;
	Tue,  8 Dec 2026 17:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749297;
	bh=a0S1Xy+sDa+k4TvDvy55jL88XSDRyqe06KBPpn7Hgjc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b3I42dSLYze5DAs8uyp1L7hC9MTzJSbwGR9SZMkgW/xKSUH5TmK1jyZJCcMtcEyeC
	 Z4au1e4SklecrSUMCrLDA3Kb+uRnAQ6eM4xBImqjwlJ/Ib5fqlDu/ol4zq3FooHwbq
	 Ty5kHCbhkyWXiyJka3IsIIaoOSAdjcKPcbembs3Gb01RXK3/URR3L2K8OAUsJHnUcW
	 sX4vML8Reiu9sSZqcB+c/rxCbW8WP5SjM5ftmOEC1I2NTM7bo4TXdorovRZF3NYSen
	 vxjYswpA8JFl4hp4SNjpw64KiBxz4XTIrrfZiqmFU5vxKFSfuk89HKlpChTm5eBTs3
	 z6IpmT7I2k/dw==
Date: Tue, 8 Dec 2026 11:01:35 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: CL Wang <cl634@andestech.com>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, tim609@andestech.com,
	Bartosz Golaszewski <brgl@kernel.org>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: gpio: Add support for ATCGPIO100
 GPIO controller
Message-ID: <179674929502.957158.11770852563960024238.robh@kernel.org>
References: <20261202004636.1969718-1-cl634@andestech.com>
 <20261202004636.1969718-2-cl634@andestech.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202004636.1969718-2-cl634@andestech.com>


On Wed, 02 Dec 2026 08:46:34 +0800, CL Wang wrote:
> Document devicetree bindings for the Andes ATCGPIO100 GPIO controller.
> 
> ATCGPIO100 is the IP name, which is embedded in AndesCore-based
> platforms such as AE350.
> 
> Signed-off-by: CL Wang <cl634@andestech.com>
> ---
> Changes in v2:
>   - Dropped "andestech,qilai-gpio" from compatible property.
>   - Dropped property ngpios.
>   - Made "pclk, extclk, interrupts, interrupt-controller and
>     #interrupt-cells" required.
> 
> ---
>  .../bindings/gpio/andestech,ae350-gpio.yaml   | 80 +++++++++++++++++++
>  1 file changed, 80 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

