Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831605;
	b=qWwq9rvOlCv5kndNfLdKmS61wIV+S5vHfZRu9+77nrbcU4i/nkR/bY5W1s/sudc7NWnl
	 ntyisMmdoJMelwfLlHBCTwQTAwLqMZ893GeUtb6nhAlFBA9HDqXEnr5Etl++pXOvf9ecg
	 nAoq2TFuCjBUW4B1jqoHyxKqtYK2KEQ9avwHKGkad0KpIRKbAXWkMp4p6l8BKHw+Pds5n
	 68+ZTQwnfAqOLfRAWjrXjN8mUY+YF1FkXZlpfbi/uXwDx7D1pR2N+Xiks3n4CYBZeU+li
	 h1wj4msqevMPmx/73FLtTHjqKKqdvpzJyxcDjY5guOVs+wEG4+XtSnZdmBkoh6oHFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z3RMPIOTCKavPC+NG+Y6yivskdZ9UZyuuvcCiUIS/fY=;
	b=ftCF+lEsB8KdFdSlfK8iwpQMcpZJJVSmcdZ1LbWHxjy5JIZbEKXLLA0VCZHo6NkiIkLV
	 M7OyaAakIZS+SNnVmyvf9dAL/JQj+lgzN+ItnnpJSy1ULt5wUct0/pXHwXmvn0MpcqN6s
	 y40Gz3TX9pU3ZfcltS7XxNurO5xGVXP+NvkXuN89fFy4//EMW/Yj/PGUjfL8dYMVQT/II
	 /i37+fCLB1UBKzf5ALLOpC8tJ0Q0BxBpP7DsfnovC8KvkmqDzzeFMd9H0pClfk/Qg+IUf
	 xMXNk0XFYk3DlYJ7rfskT59rNm7A+6g3AcPS9Ktg/SWPKdj56b5y12fuqHsIWNmivow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3JMZByV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964B4606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3JMZByV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0EB91F0092B;
	Wed,  9 Dec 2026 15:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831605;
	bh=Z3RMPIOTCKavPC+NG+Y6yivskdZ9UZyuuvcCiUIS/fY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f3JMZByV+S6IqMeuq5k/PS2pPGU2kkrXlL4688I2ZY424M2eXaChxK0Zs1M/gmVrF
	 VeGAz9vHcfFoSNsNMzQ55aajGiep1r1B/EhZaUcLCL1IfvIIzve6Ce0YKuToo94Ash
	 yZntg/004jfvYSNVDb4JLr+Iv6RIwYLuVcH+rmACT79IxY2l/wfDhDkYIpkqwTiHGl
	 84B0qfZLFPoo+6dh+livJMa0PiiK+B2rNk1qJQfcZ6KCar0ksKJZFxAyNbY/9MJ66Q
	 1CopglNuUcwvOn+NX95EzpLEAhmsAnFvJOSCbhObVOgC7/yB12Bc0YSq+DKlJLkkrb
	 0OWMBN/kZbsYw==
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
Subject: [PATCH v3 01/14] gpio: regmap: use the correct number for .ngpio_per_reg
Date: Wed,  9 Dec 2026 16:52:59 +0100
Message-ID: <20261209155314.2686390-2-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209155314.2686390-1-mwalle@kernel.org>
References: <20261209155314.2686390-1-mwalle@kernel.org>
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

