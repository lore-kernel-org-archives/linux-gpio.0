Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484770;
	b=YiN/vppNSIUrtYq7Nut+SjrjImEHQy/JM0UqdiMQ2P3odNx4CISt+h+FIrFtPrGoWlvd
	 P82MyFwKRCjmgVtixhCddJugOhWMaHhlm+RnlX3G87h9feL8Y9AmXw/4+SYcipUFz1Rnu
	 B+lDRLmazu5UFgez8uPrGgGk3AjbSBhjFylxc1xnsSSdkTMqHk/bqaOi9v60LqI8aYDAc
	 SQqYqbM8d1H0dWw/o11twYEvmqOEANvxARvkzPWJU7NetuW+ih9ikOJ4jeyrP5547iTLG
	 +n+BINK72k7QAtQvMBhyXFK/TQTBrvs6Ad670ht0vMksVpjTDhtUphX2KvJSzZxQpDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lc5T1Y6IB2q0Y3l/7jQsd20uGzVCdLk2sDS6YaCYbmE=;
	b=U6ldsYPeYnaj8uvAxrjvyBlNNsMy2DoYYFnIJQW7Cif5S+pdUdwmeCV90J/BQLEaz4Vr
	 KdVzB4Y+V9pobpeXSV7AQsPUg2zDqid2e6TcVILNTf8g1Wa8kdWeVP9jdBEUetMgI6gij
	 PNGMlnqBdGNgrZxhGuHsjf1DxfebTTQn1HM87XC3du9aHCu5hAOIYX1gdZ/KpqGLz530R
	 3Qj2jiMSik5hbWescESCyCxxgT9OdKusf51BNYoNzkq7TZJg8Ya5CCUHhP9SzU9lt3r1U
	 oHH3rvj/TiDTkRuLpJim0+j4sVyWsQmqHYFMgGLtsjKn89omZpfPznJJov87nimmQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/ip6fjy";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FD5606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 05:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/ip6fjy
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so408599c88.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 21:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484768; x=1798089568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lc5T1Y6IB2q0Y3l/7jQsd20uGzVCdLk2sDS6YaCYbmE=;
        b=L/ip6fjyrGHNV+znN6UuzXoXwb3wHpvILZvOAmNF0vp+/UzEmzAlGIxV7lCFSsHAzB
         5ARIpCVws0DISMmPiSbvqhL7nGTBjD5rx4jipwVUpOxXqDKyCcHvwHZoutGQ2l12R9bo
         v6ArpT83KShTndhlSYj0h8DEZcblo9KuKKDKLbZPIfkiA9b3wGnpYtsEWRMp2W9SahxT
         Hzh8M2r4PS5zOaM3aSKh9uLcWB66WhLP+mso8YS8GmxvSgUZLQzAW2iRqoFRyw8AfH9T
         4ncM4hiEi4bWhleviuwDBMSfV29jlIi3h1vW5R1Qz1bm1zgRxRrEUBd5ab/R9Swr/kP9
         d8gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484768; x=1798089568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lc5T1Y6IB2q0Y3l/7jQsd20uGzVCdLk2sDS6YaCYbmE=;
        b=i99Mskyux/Mmob5D3XPjoLGWo1KH1PygGZ2AAC45GoyGb+1oYFZN2qboRmxjgrSGui
         Xk5VWGoh44ag/ffB3R51CxObudVDcLvtPsFsY0B9UBU3B16vKQFuRDMB354DV8DcsaGF
         qej3yrV5yY5jAVghiTf8a5XPSau8OZ5oL880xFp6ud9l0vyeBVay4WmefiQMzIyTf6fH
         xmLH8LzPzzONcURBiCZztfoKXtctXa9pa/VshTBveLMi4f5s+CUwFXWOEWMqFHoY9Ae4
         X9EYUfjRNw8I7jUhhJaPyvS00uuK+An3BhV8TRADjU9qQGuuBc5MCpRMYaSdHF944cJL
         qRWg==
X-Gm-Message-State: AB4q+uGYK220r8h8hjBd/SKejZYU3sqZEPcjZULYNhY5zRKTmCEkBlvu
	rluk3kxElHuA4U/4OX66/PoxL533Sr+nMc2zg6+2iPyjSxYkmOJdXswyuvP49Q==
X-Gm-Gg: AZFdTZeOq4NTmDBcr/Jxz4AXazPmzXHIId/uuZC+Puw4FGqfnmVm5Y9+HMRNHlcXyEc
	yIqwHAG4ZWUxtd1R13xEArfiEtFsTIJKnVvN7n7Gp/mdgk7JMMuEts23LXweRQaEQMAAVItx5Px
	5utZwscHrj9hMFK3RpjODKEQzCINAUhNV/Z2IoDKw/AHGgGoQEpQQbDpzSzCPcrYs9YFzRSuOhB
	FUtAqh+wvCbRdUXrCJ8w08qXUkv2Np8JkVA7HWV5XIi9jist4DAh/5YTFv+fxe339Yh4kuVFfVc
	xaP1dBN8PLnpzl9MHcEwEby0DRqOTn7nDovQRA6LrK4LCnUrwuFpI2tIFrctDHWfK5OHpnUrOFf
	73WN2Gmv4K0YPztGLHETd+nOeHBR4r2OwLUm3wkJZo/PRQow5cvEiFeABSBV5AvNYYtIp+jPs8b
	8+/6HZOylVqRpIzX9MIBuwWLPRljrCiwjySZ2/aZMTUMnz3+oaOqlEQCMv/MFAhW77d1hilv6mw
	kPMtTcADq+dvKpDJ5tgR4Qj7CtwUuZ/ibYZvnVvhD66AJi3GVEbh3L2c+Nr+cQc5eOzelbulYel
	U5ZizHY4H3V28EQS4DhWxT+2hfEqZgjpH5qZK++hXn5vfLhRVq5mWK5i+T7oIrOCpv0aIMIVf5y
	nalDREZ4GvpIqkfFz/BxX0VQXlcZHGWwqywQY7BK5SJT5aJKgUnf+DwYmiGzivhoIYs8d20RXiP
	1/4joXZ1mdKaX6axwqUVLWhS441fb6pA0GU6CBna9BARa0SIAJd/LrkqFo2VQ=
X-Received: by 2002:a05:701b:4191:10b0:1b6:21d7:4140 with SMTP id a92af1059eb24-1bc09c4fa06mr664460c88.28.1797484768481;
        Wed, 16 Dec 2026 21:19:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm15338732c88.6.2026.12.16.21.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:19:27 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Lixu Zhang <lixu.zhang@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH] gpio: ljca: reduce struct allocation
Date: Wed, 16 Dec 2026 21:19:26 -0800
Message-ID: <20261217051926.846979-1-rosenp@gmail.com>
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

Convert connect_mode to a flexible array member to avoid calling
kcalloc and to combine the allocations.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v3: remove counting variable. use devm_kzalloc_flex().
 v2: add counting variable
 drivers/gpio/gpio-ljca.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-ljca.c b/drivers/gpio/gpio-ljca.c
index 53cae92f1743..e7c4ea8d183d 100644
--- a/drivers/gpio/gpio-ljca.c
+++ b/drivers/gpio/gpio-ljca.c
@@ -63,7 +63,6 @@ struct ljca_gpio_dev {
 	DECLARE_BITMAP(enabled_irqs, LJCA_MAX_GPIO_NUM);
 	DECLARE_BITMAP(reenable_irqs, LJCA_MAX_GPIO_NUM);
 	DECLARE_BITMAP(output_enabled, LJCA_MAX_GPIO_NUM);
-	u8 *connect_mode;
 	/* protect irq bus */
 	struct mutex irq_lock;
 	struct work_struct work;
@@ -72,6 +71,8 @@ struct ljca_gpio_dev {
 
 	u8 obuf[LJCA_GPIO_BUF_SIZE];
 	u8 ibuf[LJCA_GPIO_BUF_SIZE];
+
+	u8 connect_mode[];
 };
 
 static int ljca_gpio_config(struct ljca_gpio_dev *ljca_gpio, u8 gpio_id,
@@ -405,22 +406,17 @@ static int ljca_gpio_probe(struct auxiliary_device *auxdev,
 			   const struct auxiliary_device_id *aux_dev_id)
 {
 	struct ljca_client *ljca = auxiliary_dev_to_ljca_client(auxdev);
+	struct ljca_gpio_info *gpio_info = dev_get_platdata(&auxdev->dev);
 	struct ljca_gpio_dev *ljca_gpio;
 	struct gpio_irq_chip *girq;
 	int ret;
 
-	ljca_gpio = devm_kzalloc_obj(&auxdev->dev, *ljca_gpio);
+	ljca_gpio = devm_kzalloc_flex(&auxdev->dev, *ljca_gpio, connect_mode, gpio_info->num);
 	if (!ljca_gpio)
 		return -ENOMEM;
 
 	ljca_gpio->ljca = ljca;
-	ljca_gpio->gpio_info = dev_get_platdata(&auxdev->dev);
-	ljca_gpio->connect_mode = devm_kcalloc(&auxdev->dev,
-					       ljca_gpio->gpio_info->num,
-					       sizeof(*ljca_gpio->connect_mode),
-					       GFP_KERNEL);
-	if (!ljca_gpio->connect_mode)
-		return -ENOMEM;
+	ljca_gpio->gpio_info = gpio_info;
 
 	ret = devm_mutex_init(&auxdev->dev, &ljca_gpio->irq_lock);
 	if (ret)
-- 
2.56.1

