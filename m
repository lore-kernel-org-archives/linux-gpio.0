Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215974;
	b=zPb03fOFYCmGi5/fxHAJXqL2UwT7A5VA9dILexhNLSU8A/lydqAgXSD+h7QvEXu6WQiD
	 RhDChv3hwIvcUeQw+AEjKnevHVMUf4VfRb/wNFJ6NsJu51z6I3c3wxkHiZQ1tBhPoTnV2
	 4AmxgA//7exRNz0v3KSLKfxqJXjGJvMK8Y5648wNyXcPYBc+ln1egys4W51hjDFt3QIIK
	 tS681CT8mOpOGGjQoFUNACXW3bZX3P7dA7fdJ3aZV1aXhKz46r8I+TFaq0HF1caQghNoE
	 MFT9kS/5VbvKf00TbWEUINVC9IS5ExkEm++71y00PzlqYS+ZOq9HR5bd3O0JmX/lQCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215974;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=VMP1zjOwJQvla3goUt/ib6mD/YUyNRn1B/vhyI1rnyo=;
	b=pRFmEVoSIuy5lsAPPaVItjfyCS2AZQivR9+bw9lWkRl8VSnU53mKq941+AgfzyXOfk8z
	 7rgG5wvFqPeQMn8556/1ZHvqURPRdBtQ0PQx25Jgj8W93PtGSlaaPH+6wtZJ9Mvo43QyM
	 CfhUrtTvgSz+YaPhxzofDVHJsY3J7dW1w1ad2CB6v6IQd3FDcMU/lEJA/oS5FsKU3sDbU
	 aXYc4EToFk7HGCxr84RS+IfEeE3wJRAcEqq+2E3lR46WFCp1FgJSu/m129TokOHGl2n1B
	 m9lmJAvSic7Tcs3HEDr5tRO+79Eep6u/wNPbechjBWYN4h4O6Zfme0l7swjCfWUb7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UNM8D2Bq;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5545E606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 12:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5545E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UNM8D2Bq
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d68c4a9;
	Wed, 2 Dec 2026 20:52:47 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: linusw@kernel.org,
	brgl@kernel.org,
	frank.li@nxp.com,
	s.hauer@pengutronix.de
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	shawn.guo@linaro.org,
	grant.likely@secretlab.ca,
	arnd@arndb.de,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] gpio: mxs: Fix potential stale handler on probe failure
Date: Wed,  2 Dec 2026 20:52:46 +0800
Message-Id: <20261202125246.182994-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa236d08f5f03a2kunm5977d17a4c675c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQx1LVkIZSEJOGkhCTkhIT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=UNM8D2BqRwp8DhbSqIqsY5RdaJXjmQFGppEx7NeIDOqcBsN/sDLKMTIhvIDjIkZg1sY2r6uitLSt9iy0SCN38AzSoP2NTjsNJIbtoj44ksR652RNMi8TWalQEEMe9JXeOE5iFgOlslXmfzFxZ6Zu7s6D5wAPr46Quc00J2kU6Lo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=VMP1zjOwJQvla3goUt/ib6mD/YUyNRn1B/vhyI1rnyo=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The chained handler is installed before GPIO initialization and
registration can fail. Those failures release the port without clearing
the handler, leaving its handler data pointing to freed memory.

Install the handler after the last fallible initialization step.

Fixes: 8d7cf8370d5f ("gpio/mxs: Change gpio-mxs into an upstanding gpio driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/gpio/gpio-mxs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mxs.c b/drivers/gpio/gpio-mxs.c
index 09e16ce6a9fa..70039181da15 100644
--- a/drivers/gpio/gpio-mxs.c
+++ b/drivers/gpio/gpio-mxs.c
@@ -317,10 +317,6 @@ static int mxs_gpio_probe(struct platform_device *pdev)
 	if (err < 0)
 		goto out_irqdomain_remove;
 
-	/* setup one handler for each entry */
-	irq_set_chained_handler_and_data(port->irq, mxs_gpio_irq_handler,
-					 port);
-
 	config = (struct gpio_generic_chip_config) {
 		.dev = &pdev->dev,
 		.sz = 4,
@@ -342,6 +338,10 @@ static int mxs_gpio_probe(struct platform_device *pdev)
 	if (err)
 		goto out_irqdomain_remove;
 
+	/* setup one handler for each entry */
+	irq_set_chained_handler_and_data(port->irq, mxs_gpio_irq_handler,
+					 port);
+
 	return 0;
 
 out_irqdomain_remove:

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
