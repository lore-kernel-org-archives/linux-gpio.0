Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598860;
	b=FPEuYsx/pBWOvngSKQfrO2tEFcqX06q+qP7tdQh7cNpT1BCLsW4NrH1q7EZJ6JfrzjDz
	 qI8qELuXCoB5TgZT6HP9n/1OOV414xR0HuNyjigUhE2DqQXkZf7Mdssw8IaMGJ7/zCcSB
	 Sjb8EuJLbCF0SdLOXQQYHRvfOWVviyOp6je3RWKDC67la0/8gF/VSZoAK8iHf9BbpQakQ
	 jrg79MSEVvW3Y2hp6ic1FSNj+BIrDUkXZ8OntRI/G+QaMUZ+AHlRcw5iHe1WxMMeLlusz
	 d+8QUsdSGyXFj/JBvpCvkpkqMJyoZCHltlRNww902ZaI7qvhAMpnw0mX7tSIHCLKRRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UlvhDW/aFN9YkoqOLXmMX6Rw7yr+ly8cyALtsOO2bKk=;
	b=1mRnU4veafFSvdOmvA/WQHKjU1xZSWBFwukbEc0BcL/EeNP0bS+/EgOrGTLYhF9jL3iM
	 TNeabBiIH67Uz/Q221oyXiVGd+aLf/7jVvP7Vb/2VREekQleqUNi98kom1BcSmAMr6xXi
	 ht0NqrDGYodgR8CFCqBLCherdBQ+k5pDhUyASZe2IH/pGosJx1B8kCwPc0PTtZpoo5A5I
	 ZzH3mGDBvE4BOyfwv+zKISQLKvEk7TYivFpozrJgh5qlj4yQa5fQ1tnPZZZrbz0PduWJ0
	 7+xukMnzRoij6529dSmauMaZn+ZPF7KiDxMQzzMcAfCZeUDMD84zBORQ1gH0+n6+kDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBogrRkZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB57D606A6BF;
	Fri, 18 Dec 2026 13:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBogrRkZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5864B1F000E8;
	Fri, 18 Dec 2026 13:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598860;
	bh=UlvhDW/aFN9YkoqOLXmMX6Rw7yr+ly8cyALtsOO2bKk=;
	h=From:To:Cc:Subject:Date;
	b=fBogrRkZfzHw3MEhRftCx58QZVGm3a8W10MGxuBh8BQyEmpttqn5MjSfrbtgKhY5a
	 FUCaC93J0D2Nj74TttN5eS+kP+lTy/7zbZzWP0T1GDeXluAyTmGxh757GeQYBJSUWY
	 dMUU3FvXnB6ju2OdS1n0Ik6Q+IuSbR5QnQJo7GKYZtfOnle9g7yuH/F2eHb3YxyvOK
	 PKwsqzUufwodXacGlrvz2kpaZZ6s8FBBLdh7iDQlFnLY32XnJXTdOu8l3ue4APR1Oc
	 ag0qyP9+JhMN/ibrxNj5gCpmaekRrnBiwRxYFnhB+Mc4Xfmh2Y0BtN3mkU89YAxFQh
	 cUdywb33UtZUw==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] gpio: imx-scu: mark the chip as sleeping
Date: Fri, 18 Dec 2026 08:00:58 -0500
Message-ID: <20261218130058.2898738-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

imx_scu_gpio_get() and imx_scu_gpio_set() take a mutex and call
imx_sc_misc_get_control() and imx_sc_misc_set_control(), which take
another mutex in imx_scu_call_rpc() and wait for the firmware's reply.
The chip does not set can_sleep, so gpiolib treats it as safe to use in
atomic context.

Set can_sleep so gpiolib knows the chip sleeps.

Found while looking for other instances of a report from slockdep.

Fixes: 0bd459ddf9e4 ("gpio: imx-scu: add imx-scu GPIO driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2: shorter commit message, no code change.
v1: https://lore.kernel.org/all/20261218011013.1668682-1-sashal@kernel.org/

 drivers/gpio/gpio-imx-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-imx-scu.c b/drivers/gpio/gpio-imx-scu.c
index fee133c6812bf..ec65a21909259 100644
--- a/drivers/gpio/gpio-imx-scu.c
+++ b/drivers/gpio/gpio-imx-scu.c
@@ -101,6 +101,7 @@ static int imx_scu_gpio_probe(struct platform_device *pdev)
 	gc->parent = dev;
 	gc->ngpio = ARRAY_SIZE(scu_rsrc_arr);
 	gc->label = dev_name(dev);
+	gc->can_sleep = true;
 	gc->get = imx_scu_gpio_get;
 	gc->set = imx_scu_gpio_set;
 	gc->get_direction = imx_scu_gpio_get_direction;
-- 
2.53.0

