Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241195;
	b=lJSEYxcogQSId2JPkOgwE0hX6IkXSlfSGvYxbsVDGdzACWok6OZFjksGxweXb6ssA6nH
	 Bgq3UrZqw85jY9U+or9BikbY2a1wGOeQN33bruQx+6MFdUcDLm+zLgnYsqwHy7YoAss0v
	 kQNF7Tle9ahcOHo9kImKKl2tre/GCuBOoSW4zdr9EBt+/EoLvzu8YjtMae33VHtZxqxWK
	 CPzZ1co6Tu5ROyryFjABgecOyuIWfs/lZsy0Lyp9ZapO6/nJXi+ueyO+/lSvz79qdAXq4
	 SSfuJf01UZyXcc8Aj1JvOVNu0h25mRAALWWNS9+PFOhthbOyrlS+5Ww7f7Yu2mI6t9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OCMr84ke8SRQdFiF5eG6MdHJzodixCQTdClYSXZTDSo=;
	b=n4SuXWHyjJbX/l+OCnkxENdfnnTC/VPp2yXBEF117okW6QybF1ERWKwm3dTHXv/5NrbM
	 ZIqST8ZwalQt1eL8wOwieRsSDYiOflgWNP43gNefUGiypgxbxEgOwq1kba2GZ5vazTrS7
	 ka6FmMN/WCGHnZGNDScWg2EINfs9VaBBv57qw/S3SafXrLIKV3YKeipsIA7OETaO6c4TK
	 XCNOb6lN4GRjFNUperYW1YHACzzaYlZGNfO+zyvycgbvgZV3R3lGEzAIyPdupExTxImKs
	 7TgeyERr8pS9s1pk4SAHm2zRlhP+i5q41vDjHCXSIkC8qUqz9qJPJin9w74TFTN7KwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKOQ+Ctn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEA4606A336
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKOQ+Ctn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3511F01564;
	Mon, 14 Dec 2026 09:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241195;
	bh=OCMr84ke8SRQdFiF5eG6MdHJzodixCQTdClYSXZTDSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKOQ+Ctn9tOOAIXjZr3tgXNMrlYNngysnQGvMSaXo2eOlK+gt4Mi73a5XuEtyuM/O
	 ul1HiWer4hVejfatJP+PDQPn9IPkljEql070lgTrO9EboFsKg5E+kcF1hENPlZPFOG
	 c0JHS5Fgd6XXt8A3yqMIGswCUL0PbagowuJR+hI+z2A40jUY2KCoPWVum58aYh05Ra
	 H6cf85USyW+rp+pzy8GT7CJ+CAWi3iF2C68hYgrk1kB7xPrlEIUt1wLgKR/5GfKZsA
	 MDmb+/VVc/2zXs8zDBLr7FdvXD6qy6G+jgzqbSv+9cRzPlugYJP8gjYhdPU10wo8cC
	 nqx9kjG/XkjPw==
From: Michael Walle <mwalle@kernel.org>
To: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Michael Walle <mwalle@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>
Cc: linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v4 01/14] gpio: regmap: use the correct number for .ngpio_per_reg
Date: Mon, 14 Dec 2026 10:39:09 +0100
Message-ID: <20261214093925.367529-2-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214093925.367529-1-mwalle@kernel.org>
References: <20261214093925.367529-1-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Setting .ngpio_per_reg to 0 means that gpio-regmap assumes there is only
one register. If the number of GPIOs comes from gpiochip_get_ngpios()
config->ngpio is still 0 and it's taking over the wrong number.

Fix it by using chip->ngpio, which uses either config->ngpio or
gpiochip_get_ngpios().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-85577bd9-c441-47ec-b415-cd40acf50e01
Fixes: db305161880a ("gpio: regmap: Allow ngpio to be read from the property")
Signed-off-by: Michael Walle <mwalle@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-regmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
index ac6ad56f4479..65e87177baf0 100644
--- a/drivers/gpio/gpio-regmap.c
+++ b/drivers/gpio/gpio-regmap.c
@@ -523,7 +523,7 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 	/* if not set, assume there is only one register */
 	gpio->ngpio_per_reg = config->ngpio_per_reg;
 	if (!gpio->ngpio_per_reg)
-		gpio->ngpio_per_reg = config->ngpio;
+		gpio->ngpio_per_reg = chip->ngpio;
 
 	/* if not set, assume they are consecutive */
 	gpio->reg_stride = config->reg_stride;
-- 
2.47.3

