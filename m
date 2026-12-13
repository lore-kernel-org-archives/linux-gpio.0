Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188225;
	b=xMVnG0wxccmDqEiV7Do9xm3qEI8GF44MTNSMZx+/a6Av5IhbQnVUvnO5+U+wHfDlgjPe
	 BKHelRApzcsgfpu8sLyMmPR7xZytPg45lVxx96v4QxALeMWpp1rN0eGt+1C/wX4ZLWL+X
	 8likzWiuBqaX25Yo7wqwpZXiJHRA+hv9kiqWiV3qtNsbrDqYxlNfiTiFQXubFXjuoYCCS
	 qWlwl0k20MEhuErEJkUgDY+vEygPfI7cXgaRlrGmb0AZUcZ/nUuhr2VpG8508RVYBpdQv
	 38DGJUdCyzj6pfpp7gCrPQRp0tWmnCkWM6jxJAtj+Xc4vYv/CqZr1El1dwR9FVoDXOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fe/UOG6oLk4F+WRhXji0oGTqHQgSqy3qwB2KozgvhU4=;
	b=k8707UJdAk3UJZiA+1XZXVnYXc2MDgUvjSuoR7bHOhZADRTxxNNt1jdS9Wtl8ARFeQkF
	 cNMZY6RjXc3ahatEqZSMXygGBJjPPMi/ydfFNlNxdAyg3M5pJB7AaAk9oUa7dtRaO5J5T
	 aBWwUq2e/YDdOGuED5/bcG7Hsne+f0vD30NqYEmjpL4Pk4mCYCj7BjMh8Ek+Jx0RmdSdZ
	 DTW1r20zdAZCLyJZLfbnmdWXt5CWUD8J//LsURadXDjGsPRw8PA9MBqOEUsOHxVarpQNI
	 jRB8TeRrmtPoIZ7ZfpKLcfk9LCHPfdbpi0l4kWydNZaEteOfUGUoNbpsuQYcA6dOneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHEFbDVv;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E209B606A68C
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 18:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E209B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHEFbDVv
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so1343027b6e.1
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 10:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188224; x=1797793024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fe/UOG6oLk4F+WRhXji0oGTqHQgSqy3qwB2KozgvhU4=;
        b=IHEFbDVvd7X/ALKsOTEFyCo1CB7O3+599cTb+29drYxjEERUQUi4BRRRx1NFgV7qg1
         cLZSu2M9G9B46AmkfkxUO2ToHyOBafulV9sjYGJMidA4rqjSORysvjRa0BFxiSeB1csu
         4IEqYG94ziIPsh/fCuRkmIxOibtl76RwzlgYwf2c2GPdIbtlgf7XerZXOB6SH/5ygijp
         pSSd+y9mK2pZZtvglvdTkpaELnBHh2TePOIvvWakvIoWrsFlqe0ZNqSFumyCBychKF78
         boqum3WbC/HXo9xq7XPBssqJZhQ2nyTQdlzjtgRPgOzA0hLAw6RkFBb7a/Z/gjqvt+CR
         0HBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188224; x=1797793024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fe/UOG6oLk4F+WRhXji0oGTqHQgSqy3qwB2KozgvhU4=;
        b=gima2hr8i/nCyrym8eCUWt8Ct1/ohKlvHDWh+MtwWYX12nqFToNX2Zy83YUSBvbr8f
         jiU56XBg49Q2h7pn4MObMY8legiWLR779DUdgYygvH45yGeUJCb9DwdhXjKX+aasNVIc
         76ZjmwiV0tNp08bAVr8NXuvS3nDiLOgwEl/yq6Em9pZk8EFMhRx5UbeF/KkbG21QNF62
         JmYJL27ueLzjps6OwQKXMLSZ7IAV21liN1egG3ushNB5PVvEIEdaZCU0vbNSRmOz4GVS
         QeEuzG3LW4W20QTapWroVSlXe5aFeAYLg+ADequEku8e6ujTEMXzt0bUC0y8HP2kgeee
         5YZA==
X-Forwarded-Encrypted: i=1; AL+hErFTqCuXWci/EWPAqxjqn0grOhshJbfWZDMun/H8QF0ubcViPrm5zYGHbaKkVYFjLPHHdvFUO3Gs6B3G@vger.kernel.org
X-Gm-Message-State: APuU4Z/mwqENamIaSykabf5lrBKv6nNGVg5Y5fRjtBOwjd5C7MQgCUOx
	3Kw4RiuorRu/rc3h6RfJpbe3eXSI5AwsdtZAJ7ybiOlsBUk6QOfyc9+6
X-Gm-Gg: AZFdTZf26qCeD0iou1uaf4SqxIKiZmyF4SZT3y9WF3OwFrzHgYBkKvKd3hclGXjmN0U
	eeLzLL4WkAvxJ1g7gnknOkikje+XrQiel1CYFr5EX3aHY38LvbYxWlTyyShfUI/AZD40DJhSq9U
	j4mr3ZC6a+zhk2yJzRnQCWvOeAW5xdU8wlfrOmpjxNrOmTMDh0YWct7TUnjxii29/2zf28mF76g
	LfIsc9eD7aVT5E1KUsN/1OrGhMza0WcAwvLl3KLenhVkM3iQzPAUt92UXjDDNU1qZ8RnXjlGZWk
	LvhpSEOkA3+KyLdl2E1oDNx+ItYnEHWtq8kmuegURpjO6zMUjDHH8RgfOSITTiUJRIwb06u0Rdx
	XnHESsUIEQ70/ihe4GPoxx9sMsV37oa2HvIQS49rs0EOmRfqt+8PJhweeti8kgJpcnxN/7UuZyH
	g8PR6TIJdL8jgZGFbrvMyUiAZd4tNpkik/yiG10ZIS74pYe4mqcU6eIBbtJaGP+NctrZVeK8luU
	f8GmHvXAFkjhlZK5waNYtgz5kGWwe8d3ysTR/zH6rbjQuu7/vuZ4Ww6dMufBosPFRT0nzRzqs5c
	U5BZRbUGjz/XncdxEuYc1Krwi02BxnCUsUXGrn9MVenzmG4=
X-Received: by 2002:a05:6808:2383:b0:557:4340:4d47 with SMTP id 5614622812f47-57fedbed82dmr5104475b6e.35.1797188223698;
        Sun, 13 Dec 2026 10:57:03 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:03 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/6] gpiolib / reset: resolve GPIO references via gpiolib
Date: Mon, 14 Dec 2026 02:56:50 +0800
Message-ID: <20261213185656.204894-1-cyan2254650260@gmail.com>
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

This series moves fwnode GPIO reference parsing and translation for
reset-gpios into gpiolib:

- Patch 1 adds gpio_device_find_by_reference() for OF and software
  nodes, parsing the first GPIO reference in a named property on the
  consumer fwnode and translating its arguments and flags in gpiolib.
- Patch 2 makes swnode_find_gpio() prefer a consumer's parent
  gpio_device when its fwnode matches, so multi-bank controllers sharing
  one fwnode resolve the bank selected by of_xlate().
- Patch 3 updates gpio_shared_dev_is_reset_gpio() to match the
  reset-gpio software node offset against entry->offset.
- Patch 4 makes reset-gpio read fwnode_reset_n_cells from platform_data
  and return 0 from reset_gpio_fwnode_xlate().
- Patch 5 converts __reset_add_reset_gpio_device() to use
  gpio_device_find_by_reference(), moving "reset-gpios" parsing out of
  __fwnode_reset_control_get() and removing the #gpio-cells == 2 check
  for devicetree providers and the flag check in drivers/reset/core.c.
- Patch 6 adds KUnit tests in drivers/gpio/gpiolib-kunit.c covering
  gpio_device_find_by_reference() and parent gpio_device matching.

Changes since v2:
- Rebased onto gpio/for-next (7da9712c2b3c).
- Replaced gpio_device_find_by_fwnode_args() with
  gpio_device_find_by_reference(fwnode, propname, args, offset, lflags),
  moving reference parsing into gpiolib and dispatching on the consumer
  fwnode with fwnode->secondary fallback.
- Reused of_find_gpio_device_by_xlate() and of_xlate_offset_flags() in
  gpiolib-of.c so multi-bank OF controllers keep -EPROBE_DEFER when the
  owning bank is not registered yet.
- Simplified parent lookup in Patch 2 to gpio_device_find_by_dev() with
  kernel-doc.
- Updated Patch 3 commit log for gpio_shared_get_proxy().
- Simplified reset_gpio_fwnode_xlate() in Patch 4 to return 0 directly.
- Added KUnit tests in Patch 6.

Changes since v1:
- Moved specifier translation from drivers/reset/core.c into gpiolib.
- Added support for non-2-cell devicetree GPIO bindings, multi-bank
  single-fwnode controllers, and OF flag conversion.
- Updated gpiolib-shared reset-gpio matching to use entry->offset.
- Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.

Verified with KUnit (drivers/gpio/.kunitconfig, 19/19 passed) and W=1
builds for arm64, x86_64 with CONFIG_OF=n, and x86_64 with
CONFIG_GPIOLIB=n.

Pufan Jin (6):
  gpiolib: add gpio_device_find_by_reference()
  gpiolib: swnode: prefer matching parent gpio_device
  gpiolib: shared: match reset-gpio against translated entry offset
  reset: gpio: derive fwnode_reset_n_cells from platform data
  reset: core: use gpio_device_find_by_reference() for reset-gpios
  gpiolib: kunit: add tests for gpio_device_find_by_reference()

 drivers/gpio/gpiolib-kunit.c  | 322 ++++++++++++++++++++++++++++++++++
 drivers/gpio/gpiolib-of.c     |  79 ++++++++-
 drivers/gpio/gpiolib-of.h     |  14 ++
 drivers/gpio/gpiolib-shared.c |  70 ++------
 drivers/gpio/gpiolib-swnode.c |  55 +++++-
 drivers/gpio/gpiolib-swnode.h |  12 +-
 drivers/gpio/gpiolib.c        | 116 +++++++++++-
 drivers/gpio/gpiolib.h        |   3 +
 drivers/reset/core.c          |  61 ++-----
 drivers/reset/reset-gpio.c    |   6 +-
 include/linux/gpio/driver.h   |  15 ++
 11 files changed, 638 insertions(+), 115 deletions(-)


base-commit: 7da9712c2b3ccf28eb0775bb21370fd9cee6d243
-- 
2.56.1

