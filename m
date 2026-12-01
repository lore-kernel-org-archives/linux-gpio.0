Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124129;
	b=YL47wIhWpuhxlKFPnA6/Dn9RMgdV7cbxg7l8HYdkbwOJ9pgLyvctRvnn5NRtSinH2YTc
	 l0HHgKw0gyPv0HiDG8Qbx2omdFyV+p3aGcRTRqib2wj/KwVF2r4ANDby5kfy6A0QJfrNf
	 IxQmJs5s2yJk8F4xcudXq44q2PdRXT0GjA0xl2R2iJwJUjgJg5hJFO4W9Pd/UwW1NNzD8
	 QEHp6cTBhES62yk+RKtYK3ciFe/hdxLvYci2vqMzWo8C9BYmvIxg+k2D+pILzaHasUqrk
	 zNzzqnQgjkjTnyXVVfqgKXT3N9pib++ja6wM5LjIem1dTYF5rKl0wPHGbIjQxQitIlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
	b=iWsV6svfAmMhd/gFORC/ijsEr7OwyMDnbI62BkLBa5LUfQkpuKQD8d6EyN2csLPjqvrb
	 jeZZLQvgJ9S1ZBRdCPcrWsCUWJSEbx31pYmr4QyUZGPy6KXbYl8Zv8nFq/zVBxWniiBt8
	 FCd18DxRCgiQDEJ7Sjluje9AvO9/ZtxyzhjJeYykMD7gy5Wky5R8cV1dQRHatjBBT9Qwh
	 EfiHz+kwVzZ2xkARu3AyrO2z5Eiw1teJQzCvB7j2PhqzonPqa1NHdStXz8eHqJzS/tNzP
	 ovUVkW2lsmrpy1ynt49dW0o/W/Cb0Cr7KVMxjxPeu37vUEVxfNNkfXxgehnVijVGG/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHiGXXAw;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9A8606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 11:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHiGXXAw
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso116726385e9.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 03:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124127; x=1796728927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=pHiGXXAwHvqei5CaTTUIXq4ijRPzwV44V2aLv8QDNFFSIPUB0NGaChUVW9gFz8qVr4
         yJEHPGmTJfSNM/E8vI5UWgVZlNOPyPKhz78qu1NsvXEBfK2C/wnz1u1hG1STdGu0bbZj
         P9rljsA7S7myNAS1aQH26hIBeZsLH8TFIbHJ8dt9rjFtMme9WQESSyCZMhuAs94YuMEJ
         xB9RZtfgkFmuP0rfWz8lJOjhsww53JjwrALgYjbhDA7wJ5dM7H8lSWm37DfPejcAjU8i
         +uS15h7hulH8Lmn77GUw5JoYb40c3MSqWY9iKbm7BexyorTw1qVn4P84TkGxdvn6tzAT
         GVlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124127; x=1796728927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=siGvEYcc71PoAURrLw9uykO4eb6zDTyzZhHKKvlUwT1jDSXKXXYe8m7iPK2UzQJ5nc
         hi52P/s9RkG6d9xhe7zpP7n3YUV3Lx3WAaE0zU/xNYsDhOpVMpCqR9fmu96yDK2X1PjZ
         N/qyvkRbX9OyiZlUk/caxh+T5DENsgbKk6G3hJyprH0ZUD2djwCG0boTbCpbJdpaShUm
         2ev1Y99Raw4P449GrxS47RQ/FtKO+YARQQYnVeqxicNdypRx874osAjuz0GpSW3sxWRe
         LQ+zf8szWDUUha4dFJZyyW4bw0G0j+o9zjxn6nm/Az315sv2HYAji+CusXVNzvKCiTPl
         cjbg==
X-Forwarded-Encrypted: i=1; AL+hErH3+pA/9zeDGvbxxiTBGSt/7Y2AlkWi0kw/4gzZNOtWcsxnojcyqieAmHVcM4cViLzbG6C9wvO3Ib5l@vger.kernel.org
X-Gm-Message-State: APuU4Z8d3RjN69jrKDOtpbnbgYfWUMlRuPK7SFgL/RXk1VuCpN/F6P4T
	QjjHmyCEsJYMSN48a1TYjqfKtAAZiqnTwzEeR/eQwZDxI1phhjHgs2le
X-Gm-Gg: AZFdTZc+JvE2aP8cyV8aj9446yvV+0x5q56S+U6qFYKpmZ92beymqf4jeYUcaQNZzae
	UxQznQ6IPiuPq3AAX5C7XLnVwnlT3KTN+8fUwu2UdBP1dSJBUttGUWLEcyjchJjf8NWCqHeEPxq
	vFdbhb+oEDAaRo5+RQW5jDTBZKzi/rT8uQSQhUP6nCy3uQ6MHtgzTrtj+mk1obqmR8bp+cQeDdN
	RpTQzraPBmovODYaCS2D05ogzD/5/Lyy/id5g/944MJWB3VnUtL//4kgemMcyD0rAMXHeoxs7S1
	0CA0aQgsQYQf7m0zJwfr8ksud2tteA5kSqidwSzkl2OcdKRIXXhicA12MAUMwp0BLiBLjM/LkZF
	iu1DRE/ilrPubzgACG1piKrEDP3ech+92jN2YkEzkFoXHz9B+1cL5/SUg6ije643weL+jUBWCHW
	T7/PgeHonXFNIsOSPl07Zi5bpQOnhcrQDtewAzth7TiqrtBNnuUPSBc/aXY69dVk+Zqgh5dmfjT
	hPotx54ERmpARx8EDpw1/BGK0Xg5egMSaquJdKdLRC7rwnnSsIFBTToWpqUuhNb9gIm1+LJ1I+f
	/saP+hCJ668A48HLD8c43Coyq+OSS7pO6O6bsE2DNoSKKYA=
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr694942795e9.12.1796124126739;
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm72545503f8f.8.2026.12.01.03.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ye Zhang <ye.zhang@rock-chips.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
Date: Tue,  1 Dec 2026 11:33:49 +0000
Message-ID: <20261201113351.342509-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
rockchip: Add rk3506 pinctrl support") the probe returned the error
of the "rockchip,pmu" lookup. Now it stores the error pointer in
info->regmap_pmu. The pin configuration code then uses an error
pointer as a regmap, which leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Return the error from the
probe, so that it is retried.

Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

It's one of three related changes, but for different trees.
See https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

This is based on the for-next branch of
git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
and applies to its fixes branch too.

 drivers/pinctrl/pinctrl-rockchip.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.c b/drivers/pinctrl/pinctrl-rockchip.c
index cad602fa41ae..76e6ce2d52bc 100644
--- a/drivers/pinctrl/pinctrl-rockchip.c
+++ b/drivers/pinctrl/pinctrl-rockchip.c
@@ -5022,6 +5022,9 @@ static int rockchip_pinctrl_probe(struct platform_device *pdev)
 
 	/* try to find the optional reference to the pmu syscon */
 	info->regmap_pmu = syscon_regmap_lookup_by_phandle_optional(np, "rockchip,pmu");
+	if (IS_ERR(info->regmap_pmu))
+		return dev_err_probe(dev, PTR_ERR(info->regmap_pmu),
+				     "failed to look up pmu syscon\n");
 
 	if (ctrl->type == RK3308) {
 		ret = rk3308_soc_data_init(info);

base-commit: 948b743d6ce070e3d6a31806b8aab4f151e69178
