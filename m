Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556215;
	b=vh+dQJ6D5whZvHkmHjrV/v2CQLss+7yrzVspnVRxgYiHjgIu27dRTHD6w2Mf8p33mkLa
	 JF/4tfX+o5s9P7/rmBhB4Hx/47kbV/UQMVEsBmPHsz4IQo928nwfBZdkxGexAl94pDhJq
	 nsLlApOV9buhYrinFNt6KL4dZzVMeO9tV/JMXQTMaY6qUlKMOuN1ufrTPEuDQjbb5SbMh
	 4+o8DWlKLuj7Wfh+hLfkCCsO3j7gA+kydLjGvwfocvqJ+fmaBPttg/qKBNLJXqbwgLeQy
	 DvmzK0cEob6AU+lhKq1wAMLRZf9k3XmQNIPoxBfogMVCxggGSTUSrDtCofjtpz1Zb5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B5KlmXhpf8kjvUNg9xZBGNRlenEgEhuoAccBJvH7gXg=;
	b=qtWgPaEAfA445Fw19HZObNNfCnum6uV9G5Vf64YKI+1z+McYNtXGG9DOc9Ftmch8t7Y+
	 YDc0XCXILfBLztxjElA3meoQSfCF8Vknqpsmz3835Ydc5l4cnSokvpb5Yb7H3jeyOVgxk
	 J8eehifPg29APzicvKiwUdblmZUmTK4I4kECow4Bk1a1tWUvPHN1qG2DtMxLvSwsFvPD6
	 gQGx1ln7U52HKScuQQ+6EFGcNXUoR6r1A550Bdsdsvke/tE71dL4j8pFkRmpBWy1Jo2xX
	 NB18yuZIWpvadqRgF/QzsIOocZt/FEQDc3Jc/tNueeBJIIbszDoz26Xb66Dj70aJCfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ch/9rfSk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB30606A33A;
	Fri, 18 Dec 2026 01:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch/9rfSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4BB91F000DC;
	Fri, 18 Dec 2026 01:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556215;
	bh=B5KlmXhpf8kjvUNg9xZBGNRlenEgEhuoAccBJvH7gXg=;
	h=From:To:Cc:Subject:Date;
	b=ch/9rfSkJ1+4/QMeF6aMcX8ypffL1srj6veUQpvL5S7LHjIqhsDEib0UOnBVXjcBk
	 56cpsNz82u/kZTQMz8f+8pddepP6PAgx3Maf/uzmN0ZGCJFnd+gD9RcV3EC8/3L79L
	 w3k3cqyO18K1yAmDdjQDK7xw2ypf1ME//zz9WfI1YSBigP4Qf8NrHn8mb/wIJb7nZs
	 S1jRuKlJta/6KKnF1RUZNIWVc02055I9lvTwY7E15kCsLqJBEwjn0TNbRAYc9PSTtd
	 i1v4ixBKxT+eGpS2V6iMzmYqNh3jfMbvmgut7lUp7jWyxjJap2E4so612Tfh4Pu/Z5
	 D51AITCdnfBSQ==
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
Subject: [PATCH] gpio: imx-scu: mark the chip as sleeping
Date: Thu, 17 Dec 2026 20:10:13 -0500
Message-ID: <20261218011013.1668682-1-sashal@kernel.org>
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

The get and set callbacks of gpio-imx-scu take a mutex and access the
line through imx_sc_misc_get_control() and imx_sc_misc_set_control().
Those call imx_scu_call_rpc(), which takes the SCU IPC mutex and waits
for the firmware's reply. The chip does not set can_sleep, so
gpiod_cansleep() is false for its lines and consumers may use them in
atomic context.

leds-gpio is one such consumer: for a line that cannot sleep it installs
a non-blocking brightness_set callback, and the LED core calls it from a
timer callback for the timer and heartbeat triggers. An LED on one of
these lines with such a trigger then sleeps in atomic context each time
it toggles. The GPIO aggregator likewise calls the line accessors under
a spinlock with interrupts disabled when none of its lines can sleep,
and the *_atomic attributes of gpio-virtuser call them from hard
interrupt context.

Set can_sleep. leds-gpio then uses a blocking callback run from a work
item, the aggregator uses its mutex and gpio-virtuser refuses the atomic
attributes. The only in-tree user of these lines, the fixed regulator on
the imx8dxl EVK, switches its line through the regulator core with
gpiod_set_value_cansleep() and is not affected.

Found while looking for other instances of a report from slockdep.

Fixes: 0bd459ddf9e4 ("gpio: imx-scu: add imx-scu GPIO driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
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

