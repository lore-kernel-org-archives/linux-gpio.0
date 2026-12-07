Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615568;
	b=YqP75DG+5iE02tQFLOKYFDwBdPksg3piiG95086joJCV2oN4Bxf3tP+argJs8oSB8Ucn
	 hHIrrGqE950SS1Sfl+biZYxSJhi8cOolpsn9Tj2B7PZ29e1IWcUVp4YvTElnyxLzgrZet
	 fR7VqyNPW3vaTnuFfZvYcmNgIopkuMt5lMCySbmeiQGksJze1/zNz+VsFyTCRWmr8in0U
	 TdlB2+Nogo1AolDB5V6rX7yr+iJJh+X5Il+lIdgVo1/Nik0JXR35ZVhhlN+xqtj7G/tB4
	 OOVJAfVkqoIlvkBmR7SDlaUjzxOySmFfz0gtqqjVha/XaYrAg7XCip+2hVL38D+JcSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
	b=Gfnb5hVVvNijkg50YXoeCpsKhzo7dvskquWoe4fXGEVgRwiX15ValWa/vBrosEZF1b9s
	 qc8lVfuLt2XfoIRnty9yHSgkJnkNM3BtrbqqZ9/oZkr2TIbqj2gjOAXYLSwAR7AAIp9f5
	 yCkSWzANrLhh2xlrli7jm2RYQQSJSOynLw4n8a0LxhhO9vn68j+JhgrGZpQlKZDzELNW2
	 YsYyVwkuux1xD17shP4elq9ND2dsRY6dal9eFulORJpCUSKwHxaSoU4ebey+Ev37EqNW2
	 zUQKjP0z4NeU7zp/YkWnsl26FdHsh7np4goquF8N756Wf3W4PbvWaRTCJ5wbVBWjejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/lIJIMk";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5187B606A321
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 03:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5187B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/lIJIMk
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso3554679eec.1
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 19:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615567; x=1797220367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
        b=b/lIJIMk2yFjV7qSa9W8BK6KoADQAIMLCjX1E+DI8Ag08lakMTU2+Wz73NcAyQgPOi
         W7L3RqFwJ/MaQJPxr+OIzKp5siBU766HmAo6yIsf5NafUQrb+ryTjkfk84nmcaqBpray
         VvGAadjRbMyodDasNfvQkdX4W22+VQwkS49HhcULjYKYR4PMi13sTn4DWLc47hMgFHkN
         jt6viAmcWYhf4VoUCAu2ogRvlWexHyY9mBSk7Hg3FMBM5qfpZwExxyBnbmu5sCTWQDYS
         UAPjSBiHwb6wA0eLmMI2Qk/WM3iRMACza3YUNNEwyhcsXG62Vi2DMB2sM0UVHIlfHowF
         ZOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615567; x=1797220367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
        b=amtuR0p2qvt6ZJffVbnmMn6EBxAAd4ffYnvwsuK6MlntqlE42pPsY2gHG+gXUUaLtk
         3OQPicMisb8xDeWgR2PdwRFYgrhO3EgZieNZsIQ/HaSev0hpVpZ8MrBL3XYCQjJJwGYn
         Zadf56AQ5qp86BjMnzgoAJbvmJhE+wGoZNZ83LP3ZEueNpX1hpHlh1Is3ccD1SiYZj8P
         caERh7l/RveKSMPFKAF8CUr0CpWBQixibXxhRcEpXCwVaTaojfw3oav5mzI50oYubk4t
         Rz8thZua4dTxM8Y7H2wbsjy+fxRNfIRkx0JSR3q5c4gt8xNs/51ccXo/Yv1iQ2sKlg3U
         IShQ==
X-Forwarded-Encrypted: i=1; AL+hErEE9JfpW28zBYTE/t+2RCSveCZdf/HmKYVkdqs5u0AGqaDQIZdSNH8RfFZbefgwxtEKzTWTsLGMd8Yu@vger.kernel.org
X-Gm-Message-State: AB4q+uHhZYonl8tvAABscyVnt7AjeZ5a1SvDvL9u5b5YWgODE/K4fv0C
	pS82T7VuWP07oZsrYJIUX4NJMeWX8jjPR3T42g95vH6I9ijmXcX6uPuj
X-Gm-Gg: AZFdTZdtaXv42tm6q9NLpsFYymNWSOeip3LHzdcl/qoKVPCmIr//NB2iRbQjJefggQU
	Dn2INrEEke1NtqaUsB3/JmnnBXAOFR+JrM1cJ0F0zUzpco7MqwlXW4mWbzfeoAtn1RPdNh9L+xq
	L636D9X5T86jVt1ZDKQRDQbqmnz11wK2kgqN/2E45nfPVi67G7d8TFOkvH+1DuGQ64tYXPRGiYq
	mZlYoafsRkIyAJGPOwqwouxSfO4qtsO0tdzOS+ArjMzCYa69AjlMBu6NWJrdCvOfeqRhz43OEuS
	1K0Rz9OGrx9Cce86afR7V3TdXnsO181p1DFW3lLZc6OhVtxUgrYrxtmCvSh9C+GYYGUDsfPiMrY
	tlZ9i76V8vITF7TB9pysZczXn1HBm/cI8y50eKVqAUrNfN3byL/uekjisEytyeSmjY/YCoyqq+M
	9sd3EgJgKdgrWYL6gyvm2KpWpbnOxklIk5Ma8hKkjashuZHiSNeLNlA5Zp5LS+LZH19hfLgoCP7
	zh7LX6CfiZA1O0+lnOuqLX/c0n9bAsOMz6bwxVkKuYomBfcPJkF0+Zrr9FHTNzrSlJahZhKwFg/
	vq+6hDX3gF8T1HeglEb+STKTM9Uoh+Mc4JIGnS5lr11HYZkNhV01Q1Mr8nG1MLlxPsaO1L9Bfp4
	D
X-Received: by 2002:a05:693c:810e:b0:386:b076:a940 with SMTP id 5a478bee46e88-38742e055a2mr13699894eec.26.1796615567423;
        Sun, 06 Dec 2026 19:52:47 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:d2f0:3e7b:2410:a605])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm28360680c88.3.2026.12.06.19.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:52:46 -0800 (PST)
From: pg.radadia@gmail.com
To: Linus Walleij <linus.walleij@linaro.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 09:22:20 +0530
Message-ID: <20261207035220.15620-1-pg.radadia@gmail.com>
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

From: Bartosz Golaszewski <brgl@kernel.org>

commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d ("pinctrl: provide new GPIO-to-pinctrl glue helpers") upstream.

The 6.6.y backport of commit 45d2055b0067 ("pinctrl: remove
pinctrl_gpio_direction_output()") changed pinctrl_gpio_direction_input()
and pinctrl_gpio_direction_output() to take a struct gpio_chip and
access gc->base.  Unlike mainline, it did not include
<linux/gpio/driver.h>, which is where struct gpio_chip is defined.

drivers/pinctrl/core.c only includes ../gpio/gpiolib.h when
CONFIG_GPIOLIB is enabled.  With CONFIG_PINCTRL=y and CONFIG_GPIOLIB=n
the build fails:

  drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_input':
  drivers/pinctrl/core.c:886:41: error: invalid use of undefined type 'struct gpio_chip'
    886 |         return pinctrl_gpio_direction(gc->base + offset, true);
        |                                         ^~
  drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_output':
  drivers/pinctrl/core.c:901:41: error: invalid use of undefined type 'struct gpio_chip'
    901 |         return pinctrl_gpio_direction(gc->base + offset, false);
        |                                         ^~

Mainline commit ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl
glue helpers") added this include as part of a larger rework.  6.6.y
only needs this hunk to fix the build.

Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
[pragnesh: pick only the missing include hunk]
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---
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

