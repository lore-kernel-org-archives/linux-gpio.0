Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280998;
	b=TPGq/XoN3UGcAoTNAsOXmLUC6DifyUA4OBKI2kArlyN0aL1sIkTidTfrWfmTxLIlMEi2
	 wo47puXt2dcuYB6ln8ejyvKmWzaU5UU88PsMCQYBDWqCt6PBmHO39SAYBR9Ge6bc+IZER
	 smqITS7qgTc49Me2Wr5+/6KQ0jPh4qiFoRun5W80Xv1Nyibn8FuLU31e7haSr+v7Tq/fT
	 N7G7gyzV8FBsKHR78vj1BqITUPrSEnybfgh6Rs0F/0GiJB5Rq6wBGBcwmhg89B7c+48pk
	 kkP0fjLBONO7IgnnEVngm4Rm67UiY89NV4wdyuwhzjYciSgDdxnO/kILQEq3b6WuSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=kX8Q/fKpT2zfVhN2mPPNJWj7Az+0fpx5Vj8GmbwCc5M=;
	b=kPYp709pV0LXdEatf0lT3ezgdoKT16eZyXEoNgCOFIGCnpwJ7MAf937sPyxr2odSvqbC
	 WyUgh3LooW5rCUkyhNby83PuoT9/mRhAnY87zT8VS2SLrJIkG9zUyFifVIfh07bziZhSb
	 Mhqk2R+VzA7jIIJshX2PEjdhGlJyBxZuVyPJFlXFJdYJpKobwu7k/sCKoRCjkpjcu+y7w
	 pwQ5wKO+h8AnehvzhEZkCONBb4aq5K0V2DFvIsFEr3LRygwIq5YN8dwwGUiWeVAzYECY4
	 NCPao1zqDMfsY/ek58TaH6+Wnz7A+7UdlMxwHCjXSdaHtFmtPp+6BpL8z6bixtXWu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKM1UEwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE3C606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKM1UEwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CCB91F01808;
	Mon, 14 Dec 2026 20:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280997;
	bh=kX8Q/fKpT2zfVhN2mPPNJWj7Az+0fpx5Vj8GmbwCc5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PKM1UEwfT5LxY44uWJivH+FOnGi1u8Ra3+I6Tk4oW/8u5FaBPYCeT54q2wYb9IeBe
	 FGw9TMbCm4VF/orhnLAwJRoOIxbTW0FAFmOH1FBXOJKj05+seJAh9DoAIbF7dmU9yq
	 7JrNQnsVJF0E9jyE+n7U2EogMGmcSERGdpwKCeY+itldj+lTjrydArZa4OxlHaMjxw
	 66f4ZoK09gEKkf3L2G9Ml/DMy+uBSM9zDDHMY9b5Ttmd+AX1lCP5F5SN/h8FHQvhSz
	 5qhmX4VRSiyqemWbV2OzSYmxDdbjQDxxAKj8LKj1tfU1iNc/GdR81S6kC699uYZQWd
	 P+PpzpBH437xg==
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
Subject: Re: [PATCH v4 12/14] gpio: 104-idi-48: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:43:11 -0500
Message-ID: <20261214204312.368866-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-13-mwalle@kernel.org>
References: <20261214093925.367529-13-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=R5WaHihm/uptKLBJwZbi+sAqaqrJbvk9XA3+O3hmNb4=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKIRdYnsw9c/pJxnfDvvop06w5j636yf3+8p6dDnPTK n2mfJN27ShlYRDjYpAVU2TpNT9798ElVY0fL+Zvg5nDygQyhIGLUwAmMt2e4Z/O5ryq+B61vTnf k790NU1651+8t8nv17NSueMH9tjETRdnZJh7MaWzR+X42QxWx22feVY3rdJtqTs3o2fNNsU6MT+ +T/wA
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:39:20AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>
