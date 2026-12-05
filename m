Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447212;
	b=DbNADFISSqzv+pcSP1LUiijmu+yuiEj7Aed1y7XeaucpN8xEo70K+8CqBoSb0yJq6rVT
	 jZr10hjINPIkJQi/GBW/Pm5zRQ5TW0Q5efxI6a1JzZKLPtDrn1b1hiLFwc/Xfc822xl6i
	 QbxGFFNzFp+wHUb2DLsKIrvwEre3cHNgq3J6E4fy+1h+CXtJX1ilf755C5DJK/CQHLEMw
	 PxFNyNjHH8bl7FDjFk4L6D9H25I9GVAZlcC2D1dYClUuQo995l6wKQoHIEqSDEiZSVyRD
	 7ecXrfSahupNg6v5fDy2gT4QESzfQgYnchEzP+3zF9Mflwhoio2nFDaVT4ypydh2tJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qHh66OechZikSN79vy1DvqU3suerfQyyBhF+hsoNK+M=;
	b=eSPisg9TibN8CqkTQp9wvsiUYHqq0EPMFpnT0hSzBhTibhtDiO80PPMw+49Lp+mU5J2P
	 +YJDYN8bZEbdvsJpSmqEaZFZodpAua+H3CTXMf+MlvOMbfQqpolxIW1KdgRqcrOEreu59
	 JWJPm8/aoeovOoymS6XV4/jnahYArDKwidnzCAXbomxAwckTC2AeI7jSBKFrw880SbjBA
	 3nV4cBbHZPs6JUfjmvXN+IKx6KOeDmioiHco0H2TH43S9xGiBU4aYDBkWiPrcbH2nJbdD
	 odkgOUAidwf/wjpth+uaTlg6TLg7ap/wzumXl7xxd+JOxy7IwZ0sQB+7CRQxBE6T7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0x6Q4P0O;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFD8606A32D
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 05:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFD8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0x6Q4P0O
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so1968173eec.1
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 21:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447211; x=1797052011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qHh66OechZikSN79vy1DvqU3suerfQyyBhF+hsoNK+M=;
        b=0x6Q4P0OG0c99UnDtErKpa8lm9K0tEI0eb/ge5Enmqm/Y3m4glRxG4MrWBr0N7v/kV
         ArpuaEtSH/Y4/ZlsYQuz2av50nJFuPRsdhMvsodjPCPCz+/iFatnOHxxN73Ola0c6Bj7
         4yFsxTgcpaRm0pYO2goB7AxHcOUnYAZMoaSzb5pG073plIqZJf3Zayfk5FXuWq05ysB5
         CdQGAECyRmMrKWk2KT4Nnj9TR9CipiV2ts7deyhSiVtp60LlchlJr/QlrO539l+4SDm8
         8UFqWf42pxHssu4JxiPTSi0zANHIm//YaZqnjqgpj+QPiS81HdE9mkoqD/YfreKy7uqw
         3e1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447211; x=1797052011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qHh66OechZikSN79vy1DvqU3suerfQyyBhF+hsoNK+M=;
        b=VnTCE/hQaZiPi9mVNK41vpFNK/WeT7viQPuEDN6IsZ1o/BrZ2AvhynOtkdX1YL+FY4
         up3jycHAafO9BqwSiURe/W18G0hsLnQHt0yIR2qxzrjAb7uOjJfevkPMH7ujKlm9qhl1
         qJg4iGW+ZyJFulMTxSeNU4lqv74b6vhYt6pwpcrut3GxQ+bwTkZmU/uquKvX5N15u+Ub
         Jg67hnLjYoUqfvILpRxtuz/+vB8/cTKJeVXAs9BWiEN6S7+3QhG5NlpjQOQ+r/tWzq56
         69s8GGrGSYw4RHjfU4/T8nDV1ruyGdceGwpGY548XAA+zFDeEBqoUPjGPZ6J2ifAadTE
         aTDA==
X-Gm-Message-State: AB4q+uHNV2mlPNFVUsxvezYkIAIwVPBY/iJmRqUCFvIZOiv8O0ehgwzi
	qUexJuRE7oFIHpQVzyyz+GmGtQYeoBQDr4NyI8ujLegWHGodIqpO8/9TBQpj4lzr
X-Gm-Gg: AZFdTZf3Eo5UtTrypYYcU04eEJrEk4nG0mvPycuz7fAx7Z3xV3Esy+MMvddhHDVMb6r
	bnL5Y4gXNVZMgdI+RyuidvHFE3LlqgZKZ5SFnjb3Dh1DslQ9tZm4amj84MLmOYGIQnz6rs/wrhD
	KkrORF9/7ETzGKlU4OnW+QItCaUiZH60gfZiJETk7Xtz0saDfcMm0p54nEIxd4kYM90bNZz9HBw
	PY7tTQA6WxgOrvQu4FYruiIu854V0GPvjvQk+zN0SHTV0ZTA9km95iigq+gxdBjFTVyn8wnSQp8
	qokj/vK2o7IPGBsIpDwIcCLQM4xT9Se/aQDrwg9qfOIx9k+yPHzR4+uMqxbYxhZL1tZGEd2TmOd
	mk2pbMrySF3kjZ0EeXn320yN6mU3sPoQqHkBbX5+bDUqlmX1LAvQx2JMGCiycVonqBdTQxPZ8bH
	JnX9+rkuQvmvAu2QxUog6NkQ277XV6wmLoaKpkvd+de1t+edB9JX76rRePely0wKHjiyQaWWl2d
	+3d2WC4i8ibMaedo8EOOoYLJDaqbmXdnqmXyb02Q3Ha94dQA8LWjF5azUintqz86tfaAm4/8sY8
	qpGHabSiI+BND+giZJNKDE6eypbz8og4ZNy1hIkkoWu8wcLbI+86dabXMqfpum32DUdbhhSHuae
	m
X-Received: by 2002:a05:7301:4712:b0:386:b351:d5eb with SMTP id 5a478bee46e88-387521608d7mr4123154eec.7.1796447210865;
        Fri, 04 Dec 2026 21:06:50 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:1cf:1668:1084:6d8e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm13126908eec.29.2026.12.04.21.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:06:50 -0800 (PST)
From: pg.radadia@gmail.com
To: stable@vger.kernel.org
Cc: linux-gpio@vger.kernel.org,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v2 6.6.y] pinctrl: core: include linux/gpio/driver.h
Date: Sat,  5 Dec 2026 10:36:34 +0530
Message-ID: <20261205050634.87948-1-pg.radadia@gmail.com>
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

From: pragnesh <pg.radadia@gmail.com>

The 6.6.y backport of commit 45d2055b0067 ("pinctrl: remove
pinctrl_gpio_direction_output()") changed pinctrl_gpio_direction_input()
and pinctrl_gpio_direction_output() to take a struct gpio_chip and
access gc->base.  Unlike mainline, however, it did not include
<linux/gpio/driver.h>, which is where struct gpio_chip is defined.

drivers/pinctrl/core.c only includes ../gpio/gpiolib.h when
CONFIG_GPIOLIB is enabled, and that header is what used to pull in the
definition of struct gpio_chip.  With CONFIG_PINCTRL=y and
CONFIG_GPIOLIB=n the build now fails:

  CC      drivers/pinctrl/core.o
drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_input':
drivers/pinctrl/core.c:886:41: error: invalid use of undefined type 'struct gpio_chip'
  886 |         return pinctrl_gpio_direction(gc->base + offset, true);
      |                                         ^~
drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_output':
drivers/pinctrl/core.c:901:41: error: invalid use of undefined type 'struct gpio_chip'
  901 |         return pinctrl_gpio_direction(gc->base + offset, false);
      |                                         ^~
drivers/pinctrl/core.c:887:1: error: control reaches end of non-void function [-Werror=return-type]
drivers/pinctrl/core.c:902:1: error: control reaches end of non-void function [-Werror=return-type]

Include <linux/gpio/driver.h> unconditionally, matching mainline since
commit ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl glue helpers").
The matching prerequisite was not part of the 6.6.y backport.

Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---

Changes in v2:
- Add a Closes: tag for the Bugzilla report.

 drivers/pinctrl/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/core.c b/drivers/pinctrl/core.c
index f8d084f9f..66dbefcb5 100644
--- a/drivers/pinctrl/core.c
+++ b/drivers/pinctrl/core.c
@@ -23,6 +23,8 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 
+#include <linux/gpio/driver.h>
+
 #include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/devinfo.h>
 #include <linux/pinctrl/machine.h>
-- 
2.43.0

