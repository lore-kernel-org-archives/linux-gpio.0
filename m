Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589963;
	b=X1L/k7bDcQX66NXRrYpnY6f2ClH/jdhaCe5dhzF0BCuQ/iG2qtElTsDYjvN1gSoJf2o1
	 zd8kWtMZHZMw6v2S69aGqL28q+3acyH2ew2KPNWbOgFYhlXQOkUrEI9IF1rG7r/b58VJf
	 SSzKL8CjMtVIfurlJrUPuLcVdu2sSG6wPSrJjrSqrf4kNIbzKnoZQPR6LGnKy/QwR8fMz
	 TQuVZcr1poOzy6jnmSrG3pls/Kcx0LN+Gb2XO3MXC2LSNSHubAJlkxWglNIagmFBLe7Ot
	 HGYH/KYGEF6TUsqNEqAlrH0Mf2aQHggf7g/MsN3NeFIv7AXzF1mUfYQpHqdntD6IbPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M+iuT/84FbldFGfNHW2IfcfS0QZu0wjKrgV4zb6lqtM=;
	b=zMnqKrBFk+Co7dH/pwKj9AyPKvJFaWiMdL1anhXI9mcA8ZVpSZR5IBiqRcGcJGAPS+gR
	 iDi400+JDF6ptwiJYyRIs7iak8pGJwrmnXCZbPEGs2UMjvlVUc3galGBL60hC/2vaI+BC
	 AkXGjny9jm/vMklKfzsKbzDvUJCQlrPg4HJRAe6TH+/go5/Kpla1jVeF/ObxcpB7oPBXa
	 eo4AIUE3zvh3Zdch4ZoHf6UDapLhbmJRMG52b0jzoO5SAknCgnusTEBrAmq1FNcsXNmgN
	 /6ot99VsZHymssXpWXR8tfyA8OQbjCyejK4S58ytn6e5qtdr7MLYegP9b+jZ9Fkv4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT0of5XV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76721606A32D;
	Fri, 18 Dec 2026 10:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT0of5XV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A371F000D9;
	Fri, 18 Dec 2026 10:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589963;
	bh=M+iuT/84FbldFGfNHW2IfcfS0QZu0wjKrgV4zb6lqtM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HT0of5XVZuE5Tjw6zXAJ7NnL8mVhcitHYF4PQtApguf8q/Uj+scNzy/BzOvYiL0sx
	 d18f8/NrHn3cJFhKclMmUcoHFtV/gQ4NIUs/K+QPkoPyB8Au0UPeku4IXYGaEsrLt3
	 sSyAiPCUiP4e8hrUTmrIixH7nw2e9M0b9ujurjBAbZwWU9pT4xttn4W1cjia/QE4rc
	 vy9RDTuBiStOl3dHkHbg8Qlhu+MU+aVLD/HGnpvVVdJ9ifxLUt5BKk+G0+Q8J+APer
	 xjsvxpdj9HZXeU2qoXr6pVQcI3TKrbc69m37TyRWXxnjteuu+eqFxIpqrRZlpzJpRr
	 ab5K+i+sxhGig==
Date: Fri, 18 Dec 2026 11:32:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ze Huang <huang.ze@linux.dev>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ze Huang <18771902331@163.com>, Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
	Troy Mitchell <TroyMitchell988@gmail.com>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
Message-ID: <20261218-pastoral-finch-of-correction-722d2e@quoll>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
 <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>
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
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>

On Thu, Dec 17, 2026 at 12:59:48AM +0800, Ze Huang wrote:
> The K230 IOMUX registers cannot be accessed with the APB clock gated.
> Require the clock in the binding so DTs describe the hardware
> dependency.

So how did it ever work if it cannot be accessed?

> 
> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 SoC")

Describe observable bug - device was never working?

Best regards,
Krzysztof

