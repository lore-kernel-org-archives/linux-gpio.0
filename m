Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945667;
	b=bu+WuJJswzrUAYs6BBYoutZSc3Mvz5RBdektuhykP2YlR4p/+MFkqwW9N15nyh1tYCmw
	 M3bPocbn0rATMQcYK7I5fUZqxvq0MjCIrAdU2wxSUIV4u47k4autJXq8HMh2KjNCYZtLm
	 pMOQxFyO319G8HAdm7HWg8FVwFoGDM415n87ihNcbtpCSA0wFsupWxvbnjTdfCZ5fun6p
	 xJhwrc5uRxxSedm26TGb/qmwLjN93iEcr9rcNCg21oDvpMJTDod0h/EVFI1Un6yTfmrDl
	 y+tCR40Os06scc2DW8eROETrtQxCVab27Wmk4MKtn0XRVWGUVuKdZR7rilyEuT6IxLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945667;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ioRIzOjQ6yeKou8qGmWnrYdkAqUH9GSicG+bO/SIoZg=;
	b=pPdLsItgL2i/0zim0YQSpC1efvHm8GdiyK8hxw+u7UFdiEXcPMyrMBBljYV8MfZ/oe0L
	 woJUwaZmYKwVVP0GkIsP0yuhFShBKPwG2VyKSPf60b39Ft3pWbfunUM/rcqHLLZFC/fuI
	 5rFB5eh5GnB2EcoAagSIwKe8GyjimCUm2eRxKDROIHNVy+ZxnhJOB2M9DdtzQkQ7M5EvZ
	 25ttTgiiClbJ/FA7WI9YvdOyQ3ZgUepsk2oiQWwenrF9NrVx9l5w6A2ywWnBC8zQdjxwz
	 czREWtU/O8+3XZmdOCAy9DlGmiyxVuqAlzbh/yLceWY8tNkSq8kqKaTd7/9q4lq8wwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LAOJp3TZ;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4C3606A323
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4C3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LAOJp3TZ
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f93;
	Sun, 29 Nov 2026 17:47:37 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: linusw@kernel.org,
	afaerber@suse.de,
	mani@kernel.org,
	andy.shevchenko@gmail.com
Cc: linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] pinctrl: actions: Unregister the GPIO chip on unbind
Date: Sun, 29 Nov 2026 17:47:36 +0800
Message-Id: <20261129094736.1691718-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b3f41f03a2kunm29d95a773ff262
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTE5CVk0eGUJDSE5KHRpITFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=LAOJp3TZwOo2fevjLY1htIxr3JpByczshzUOmsc8aacqxJG52BT2yW29nI4Z3lZku6bxEVNhiWx5AOxxTHnhU9qo9vGTm+nIeWmhIIYyt9P/+7UZ2QlekyVlSLOqoHn1gzi9GCJ9Ghqf9+aQ006CoGDEEbvNhUFGwG0ZmxWKxSs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=ioRIzOjQ6yeKou8qGmWnrYdkAqUH9GSicG+bO/SIoZg=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The Owl GPIO chip is embedded in the device-managed pinctrl data.
Register it with devres so gpiolib drops the chip before that data
is released on unbind.

This issue was found by our static analysis tool under development.

Fixes: 33257f860a13 ("pinctrl: actions: Add gpio support for Actions S900 SoC")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pinctrl/actions/pinctrl-owl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/actions/pinctrl-owl.c b/drivers/pinctrl/actions/pinctrl-owl.c
index c6d99af6b8ee..e3cef137506c 100644
--- a/drivers/pinctrl/actions/pinctrl-owl.c
+++ b/drivers/pinctrl/actions/pinctrl-owl.c
@@ -917,7 +917,7 @@ static int owl_gpio_init(struct owl_pinctrl *pctrl)
 		offset += port->pins;
 	}
 
-	ret = gpiochip_add_data(&pctrl->chip, pctrl);
+	ret = devm_gpiochip_add_data(pctrl->dev, &pctrl->chip, pctrl);
 	if (ret) {
 		dev_err(pctrl->dev, "failed to register gpiochip\n");
 		return ret;

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

