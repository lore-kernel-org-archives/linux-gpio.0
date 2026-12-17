Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485217;
	b=PfQAHOsSF70LqNdBVOCudHLNQkWIL+AMtxSeMom3eKyNxPUZcBUDoExOkGFyv2YqhLkt
	 Kjsz7+gTmeXybx19LQI5yadBEjfFtd9C1plZkWsnSjI2fnFvL4QIkufDCbepkgqES6tuI
	 xyAamRQfZVYRpHPCmxJoZehe5WRcWvit48a6RASVs9HzQF5JPxICuU6Q2PA5dNCmqlGO4
	 otmaEtdcD8Y23/l2a475kmt2mBZToZSRyY2q89Dq+6Qplk8CZCQB+94G5IcRpmT2oQfOO
	 tbc0Q9GSe8k+XiY+pcoLZf1jrYu9pokFvoccPBwp3UOkbXga+Tbo13SdgU22aVj6IBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=50d5YZbbncKpfzNMYn4d6OYNpqA8CE3vzrpm+BMaukU=;
	b=1pEtjXfBAc1HU74Mrh8ErrZ1cf5ibNcfhjHNvbRp4R6dkW+W1ywWeIgDhwykYXufI8a7
	 myAdZ8BNGIr00gUAL3eLZa0OMhhHZf7HB8jazSeN2kDgRiEk7Qd/wDiReU8YP2sNbTybK
	 pfFK8vm0/9rZgDxq7va5MvtkpKsQclb/fQvEIpRgwGcQ3gUjYrTm0NmxwA7hZF10QqVMZ
	 LfPLtnBqFTeG+QyXcVt+uiMKk8aZKiNUrvBirxw/O9fofVPv5kulC0BZJUiKXSyl5ank1
	 EHg8N9m8EIUX9gMXLpZEs4TgkGx2urnBzlNzomP7sofXR7Gwle2SIyvB5VHOIaRLYfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROid5g+i;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24384606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 05:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24384606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROid5g+i
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so231360a91.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 21:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485216; x=1798090016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50d5YZbbncKpfzNMYn4d6OYNpqA8CE3vzrpm+BMaukU=;
        b=ROid5g+iSwpk9CbeMFXXm83NYrJTHvRGZEgc9oNeszIrCuVEyeZBOFYcCswA7PxkSN
         USt+HkdCjvteAcEigGHcJf5hnBpA+Ftv7ckmvKmjB4NwWzE8GC8IbncUvsbq0G6Ykw4d
         SCZyNGeTGkKBACAdjS0z9BF1rm9gegCcayNDh6XmXyJkrlfD5WoRh8k8M9ooBB92pnxX
         uARHYwaQr67mZTnn5hoq+Qgvwg7/L0j0toOPIVz1eGn6nOwjSN2pK7GYPVKQHSUK1Vfc
         k95iVyC9SEIRGQON0AEb1ZGQ184Mr21seBBIh5ZZMSF6B94g0uNYmIy9ChPAW7Vtm+8u
         CqPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485216; x=1798090016;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50d5YZbbncKpfzNMYn4d6OYNpqA8CE3vzrpm+BMaukU=;
        b=t80mqYzNZgMgRIEXTtn7fNLYDVl+fpUD4oIjbDJjAnvuD6OfhwgGyd03xRxf5EErBZ
         udFcSJy+9J7RfJ6SgfnFrj+tvIjBorxkk7OMpdptCBmt8RRkIMD3nrFOH+iUeKyFCcow
         yNJpFmo6czTSBYTklrOOwCOEXFU5A6FLyGDrsPyJgFwG0HKH6Ik+Q0+XU5sOGS7DCZou
         6Ng4xMQtSJDNKEr78wtTSgr+2ixkT/3HERRngQOVsngPpwSmNudVjET/YPvgT2V+VhY1
         gR8nCNO7oH8pNzvoP7itrpdTwuHx9UZNFXz+8atkKzNoIUf8bKE+6FROgTbp8J9VnAcJ
         KU5w==
X-Gm-Message-State: AB4q+uGaFb3KLSYf3Uslp3MW5dpRmAuDoWMonyyxQvygKrEfvPRSlSNo
	BGBjETfs3dWJKx8niRKqm58uJtx3erfjlayDpZ7UrbZgQtTNnWhl3I8Lg9tmHw==
X-Gm-Gg: AZFdTZdUWV0abmqfsU1CTDzRrFSnf6fK+KyOcH8fS501UfRyRvbCsJz8Pkd9qo/fzRz
	VZCQpBrtYIv2CNhuXbbUCZ9xFxZKF6DMKX58me9yXJMVRDYctTxg+dJb3Kid4ul5zMdQwmDPOMU
	/JOXeOMUyvaECunkiFFAYBO+AGkbEgT8w47eVXqmVILSkOpr7blOZB9zOlOrNIRcQ3MBbA/qe42
	CUNbAJojsA7zZcN6pZXxNx9XFY/ZcPhEGF+a0rQhD4xj7zpkeQkTjKJ7YLPJP/n3YAnkqq53D+S
	MGsigpmSi2U6XhhSs6ZRwCRBkM4readHh9gLmn4kjCVPS2FtWQkzcbYD28sz9ZK7vizBY7eNAJu
	nphbw3cAXqr+CuqyQpF+ETkV+r6Z30O+J2TJznhiD3M8DKy8FM5UAPZiBxsbF/sgrEvuqR20hGG
	DKvLSEPmO9m5hxdqpSAw10I4JlCCoYB6jJgIEiMmMv6V/p9Y0Blfo9y6xNSZEgGS0eygRDr3xAB
	uMnbYJKzQfcz4hmXKfkXLUYILmtpx+W7kMuydjxP45Rz+ek0gmgKrKZL99Asvr1BHvtUfq5OQAC
	sJVeRk3+mVy5aPRCgKobknfSzJQQRczxHDtNj0WOtEHb0Xx3b5VqJ/tGV3cYhsY2nDn6Rl8zJJA
	eL8snUfmDK4DKLea3Z+PgIAxwy5NWHALvQ5Q1xeWNFBPbYcBDeUX3B7eYlT0zFxQV93Lz1VLjUk
	jCQiqnKZzrYG5O3nKxP4rz/tj0ZJXDEAYYKQoizzl1YYl6axH5xNZNl/7vxDM=
X-Received: by 2002:a17:90b:55ce:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b9702534d2mr579266a91.40.1797485216259;
        Wed, 16 Dec 2026 21:26:56 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm7626435a91.10.2026.12.16.21.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:26:55 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v2] gpio: mockup: allocate lines with main struct
Date: Wed, 16 Dec 2026 21:26:54 -0800
Message-ID: <20261217052654.851929-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Remove no longer needed devm_kzalloc_objs() to simplify allocation.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v2: use devm_kzalloc_flex() and remove counting variable.
 drivers/gpio/gpio-mockup.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpio-mockup.c b/drivers/gpio/gpio-mockup.c
index a53d9379d4a5..50d0957c96a2 100644
--- a/drivers/gpio/gpio-mockup.c
+++ b/drivers/gpio/gpio-mockup.c
@@ -52,10 +52,10 @@ struct gpio_mockup_line_status {
 
 struct gpio_mockup_chip {
 	struct gpio_chip gc;
-	struct gpio_mockup_line_status *lines;
 	struct irq_domain *irq_sim_domain;
 	struct dentry *dbg_dir;
 	struct mutex lock;
+	struct gpio_mockup_line_status lines[];
 };
 
 struct gpio_mockup_dbgfs_private {
@@ -436,7 +436,7 @@ static int gpio_mockup_probe(struct platform_device *pdev)
 	if (rv)
 		name = dev_name(dev);
 
-	chip = devm_kzalloc_obj(dev, *chip);
+	chip = devm_kzalloc_flex(dev, *chip, lines, ngpio);
 	if (!chip)
 		return -ENOMEM;
 
@@ -460,10 +460,6 @@ static int gpio_mockup_probe(struct platform_device *pdev)
 	gc->request = gpio_mockup_request;
 	gc->free = gpio_mockup_free;
 
-	chip->lines = devm_kzalloc_objs(dev, *chip->lines, gc->ngpio);
-	if (!chip->lines)
-		return -ENOMEM;
-
 	for (i = 0; i < gc->ngpio; i++)
 		chip->lines[i].dir = GPIO_LINE_DIRECTION_IN;
 
-- 
2.56.1

