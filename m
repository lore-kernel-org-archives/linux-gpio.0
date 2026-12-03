Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319039;
	b=oeDxbFThc48AqpOlSvdquiwExmGkjmvSmEtqAAn+S+lnpMZG7RIkb/6rY27hf5Xju5Fq
	 jEqit1RIO7lh+RTDvOMVX5MeXK4wUN1XJMexyWGF5Lx75Y41Zi63oIOsLF7W9ObVOJB13
	 Tg5bYzUMZPJg9mxJphVQ0fJdABnPH7ptxfLxnB0vUV2Y3ZGI2zQ7wz90WhfutV6gTLHWm
	 rsTMS3LqF8q6rSyPU6dQS2MsesUtam1NASah290VeND1JMkCFvXmMDR1dOIeA4tD4KExM
	 xuoIMMpUhTGZS4AO/o26NMzTmNuMCXs5Mb904kuPJ7gVz4K2STwPdW7DCYOJ4GHGiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=FK07E+f8uYT+K+bL35c5MxcTso4j5Y7wYDPT+qYQlYU=;
	b=SQ3bl+ENbVq642QaPEt55CeYpiL0J+jcML96ztrUSd9FFvvQtosLnkzT35xrZPNgFPW9
	 APwvnwnVjeKgAtx6naNttu5R41rMs3vvB3ygI7Y2RDqd9L2RK4ixKLTtYCtk3lDX+ZOAF
	 zyaBzQtxmHMt/XdhxJ4c/jmWLyMJa0V579Uwv2v36bSn1KJ5JN1ZCmOd9U31SmmeRC2CA
	 a9a52TXQuvPNHkJjzWceBZi21HqrJnDRhb83mXfi1Csz6IuEfFHI/M2KZvdxMVRN0qz6z
	 3S7hpLkGD39xYLiHSpBLAk9+2pfMszm13eMaX1DpSnzcicNrMEim7BUtVW4dJqNvkfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEtiNEoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317FF606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 17:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEtiNEoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7FD1F00896;
	Thu,  3 Dec 2026 17:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319038;
	bh=FK07E+f8uYT+K+bL35c5MxcTso4j5Y7wYDPT+qYQlYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oEtiNEoagxzYQFrq21lS71ge8Leo5gv0BpoqZv2AuO2bUw3ug7AebG/52f+MtGM1Z
	 BtADmv0Ojj+5N5L/q4cgTkaZf6opHnwseKnD1qVyIjGyngZiPovI2pnmht0kHM69yQ
	 pzxiyYf4sNVN7ZRccJVY+NrHM9mCuxBgucbNdB0NsN1mMis8kdlWj8iaZfGgHb62Aq
	 VlVLXgPVYfmQdeFW7VyNFJ+m0VPhLE2vlG3oCaniDR4uyToYwtN3XLHFe/fYRKtisO
	 7mDwInGpgntyrLzv/IHYxHSc55OtxPzVBzFLi+x93PBZQjzXWmeiGIDm8/v44AD4Gn
	 idne7nQnf2now==
From: William Breathitt Gray <wbg@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
Date: Thu,  3 Dec 2026 12:30:29 -0500
Message-ID: <20261203173032.636221-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127145232.814492-1-mwalle@kernel.org>
References: <20261127145232.814492-1-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=624; i=wbg@kernel.org; h=from:subject; bh=FK07E+f8uYT+K+bL35c5MxcTso4j5Y7wYDPT+qYQlYU=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNmCy+Wynqz8Hb91Uf23NyVTbAWsxNevORxe3BDiMm+ey JKDbr7BHaUsDGJcDLJiiiy95mfvPrikqvHjxfxtMHNYmUCGMHBxCsBENG8yMlza3a3k8cog13r/ yWBmq4J/aQUmfPd5mOqWZ9q/azza8I3hv2+E7hGriVfV7kx6uXljkdCBmg1zPbpOb+VIj8ievfQ VAw8A
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Fri, Nov 27, 2026 at 03:52:17PM +0100, Michael Walle wrote:
> There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
> now lock their interrupt lines and cannot switch to output while
> they are locked. The remaining ones already used the locking or now
> use the _nolock() variant and retain their current behavior.

When are the interrupt lines unlocked? The 104-idi-48 features only
input lines so it won't need to configure GPIO output. However, I want
to make sure we don't regress on ws16c48 which should be capable of
switching between the two modes as users desire.

William Breathitt Gray
