Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051662;
	b=cUHEKJuTsBMi4NnYWlHlrseq3BelkbIqBhwEsrgIue7KRNLWEd7NMPjGv/BfYYyHo3Fs
	 CtiZ6IOis2g5D2HXOkZnpLnFY3G23P61QaiGTmhnTdXsTZ9uxA7EzFcUmgvH+nqRr8nrO
	 UD7COGLtsLbbzGmAYihS2h23yv5CGG2QlQr0f0QfIe8ZP4f6h9/lYuF0BoPWeMSM4Ycyo
	 boqfBqEH7t350KwDbOhm4PeuDd083i/DU8NqMPcssX9RL+8Ya/hqy+OstsEcvSDuGfO+3
	 eY1TTe6LAOHGlblSPUDos2Fcc50+KfjG49vC/CM/YIGsoduMpCWjIaoS34GlI8QLCWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051662;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GN/rE9l2TUo5KeQbQd+r0Yzh07y7GKadxAB5E+bCezw=;
	b=XwvHoQMvbHhZnabeAjhiEBvgxaiWlZr1RDR9UzWbcoNZUPNkK6wzrf+5hFm+n0AlLXM/
	 GPspO+ZLaop/SMbnkeePRktkmmtnrFJfmJPwBk3KdZewFwjbbyFMuGucOq8+Dax2mrp2j
	 4FLRZMtWHHUkIWx1ODK08Nmw2p2JGg5TvplAHywBFFKmDnQE1LgmVKtCNSomNWPACBnzK
	 sRBSnIbMzIWKA2DKl+scRJysnvSlu+QK2JioaTvqF2TPjm8pJORtvAKdA1cWACGvJ15J2
	 WaDt+vyYRwNMrTpHi7E7AYySBUB0MLhKQiuhLAW19li89bVvgMJ7egqjz98g0foSrfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJIiMftK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B0122606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 15:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJIiMftK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 948EA1F00899;
	Mon, 30 Nov 2026 15:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051662;
	bh=GN/rE9l2TUo5KeQbQd+r0Yzh07y7GKadxAB5E+bCezw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fJIiMftKVrz/8NbE5pRElq/J0UDWdv8+UoaxdjvehZVwUx2qHxYkaWBkCiXhkil74
	 bUESexaGv8215cifKcO6bK0Igpb/5h6OMSpmP1qQL2h3jqHujBPMYHSbuJbXvTFnH8
	 IPWamFXD667j4/ncVIXPfOMR5LO7K5qmrby6Pb3owOsY9kPIRlMQHVHRsH+WUB4O/e
	 8t+ErgcYODN5D23J+Pi62Jl7iz0WrlNCqzhxkUYcGvQ2BjwQwnz1Bp/1FX1B0fCWWC
	 D0zo+u+FLRqibfdO2G3EF/+lvcp1lJHeO30M8SDhgMRBoSr6jDMs057V3ev8dzvrkz
	 lXTueSU9KtAwg==
Date: Mon, 30 Nov 2026 16:14:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: linusw@kernel.org, pjw@kernel.org, samuel.holland@sifive.com, 
	maz@kernel.org, atish.patra@linux.dev, wesley@sifive.com, yash.shah@sifive.com, 
	kamlakant.patel@broadcom.com, linux-gpio@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 1/2] gpio: sifive: Unregister the GPIO chip on unbind
Message-ID: <gscwqts5uy3c3bnlldswsqsdyilaeekw7gxqal3fnr6m4upt7x@dryosljaxhxo>
References: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn>
 <20261128110229.875394-2-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261128110229.875394-2-202300460064@mail.sdu.edu.cn>

On Sat, Nov 28, 2026 at 07:02:28PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The SiFive driver registers a GPIO chip embedded in managed storage.
> The chip remains registered when the driver unbinds and that storage
> is released.
> 
> Use devm_gpiochip_add_data() to unregister the chip on unbind.
> 
> This issue was found by our static analysis tool under development.
>

Please stop adding this line to your commit message, I keep having to
remove them manually.

Bart
