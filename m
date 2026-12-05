Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453044;
	b=kFAX4/m9Memkuvw7gTCDz0lP1YnBeGQl+9VKn7Q6RGNBMjMUzEziVhN26Zr9wHTKmOx4
	 rO4R/zvjxigD8vWvOhhlUnTn74R8PLUBFKSJ9xFq61oDFkNsyFnq8Zfv9LLWZWq9JCRSh
	 qUyEMY2TzqgpD0mxrldC1JvQIdJrQX6Ypq9Nw9qmrvLdpIKBeH3gPov9BBID9zX96i3Ku
	 IGVKSfLcSmmThFO4qP3K61gqA6NDT1ncA2T5dnLH2YA3mw2pvqTa8QtJtkat1w80FKoc+
	 Er0NozhwKjqDaAL8wRTpKgJej++XNjZYWlYQuB8kcWz7fkTz7Ys13RerWzDwVJqw81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/LIVyq6GChLQeWSyDCV/bIddYr5YmByJfWBslpY28M=;
	b=2VB3x2H4mR9JekY+DkBaV6GTmB+/4AnYaJiUbF5LRm0DeEQK7T0imhr9YF/UjMGGso0M
	 jExDfn383GGFfz+9ftjr9duwplwX9vTx99/5H7OMdTtfZZFy0i+q3nC/2jX6APFzmqcfc
	 sDxSVxQYxJeXwh6Uy1KGM/xEfRP4cQCV5El5b9ba7mmHhMa2GbQ2HuN349Vl6LdMmE/3T
	 It2V9IrgI2Dtmvyw7f5Ko+VgacfvtpkWTTFy17CvO+qp2lhq+Y+4F7QEQK8BNB1TXzgU1
	 XOAk9MEApn0n2yod9atiYdeUeM+0VxVMnC1vcqfnRwuRH2OCV5Un0l7T3AfelDqL4Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUfEJnec;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC90606A32F
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 06:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC90606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUfEJnec
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14313e64eso6177325ad.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 22:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453043; x=1797057843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/LIVyq6GChLQeWSyDCV/bIddYr5YmByJfWBslpY28M=;
        b=rUfEJnec17ahmpezCeeSybLXMlI/sqQMXyPRwyzVO8ewnYDOgYX410C1quzaVMYPTf
         nx0Ei4ZUjpwwVLJKzU0H/gsnwmXypYyhK3uadS5qSxosLE/kFaXPS6uCGd/SUAush6qM
         xQX8glJUbSR1rSQ1g84TDDOdVgilsqy/oPSZis4Yw4OmqHYoTwilL/KckS9QDr0qlwyp
         RWmpA2NFQZMILsp1FuquBEU1k+yMOw5NzVoPR8K3Hf3HGRZtrH5K8r+3BuWh6ws2wKfB
         PMKyahDpj6icmmbFO+5MYebWk5kj5Rf1aQtGLH4kMnLFI4EdxxlM93E6v53VS+/tnoCB
         aWQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453043; x=1797057843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/LIVyq6GChLQeWSyDCV/bIddYr5YmByJfWBslpY28M=;
        b=xImctuzQGxJLYAXsr/l49AiXh+XFWBbfwKQkMfWcmK1ICLYlr0AAH4VgDsdiiYQw05
         SfKIqqM3XzkfUxe6Rebamh1V1klK1WVwWgvJeL4zxJ5Vc+TopOXF6nV1/GzxvFdxZZas
         C6WdacfmFWEsxCXi+fu1A9AjdgW7b7pPLy7vI5z8KmeVb7mMiJFwpjUMNt1pabeF4Unj
         S/N2h/VCXQ22kutlDwrbP/xDLxJiQMSjD1s6Juxiu3hUzklSl6T3XvpCF5czJK9zvx87
         nMzWf/2dYfgdvwyAPqyS+MUwWJiNuDEFEXV1hvRaUbdx0vKEfpucMUqVD0YMkSEjH8VK
         rgqQ==
X-Forwarded-Encrypted: i=1; AL+hErHUs8HP24O1qKcDZjZimpZaSUwkt7IRgDh0pmtlDw7JhK5pdmaQijhmO765MFZ05x2X5ReFKBwbxSVG@vger.kernel.org
X-Gm-Message-State: AB4q+uG6lZL9YN4Ly35pteJJ43KgWOsKiNrVVLt9iojqee0ammMVXuXt
	sU1QwdnrfVqozzg6UQbFUYXRXOY0oHfoTITa/05oDuNhoUTVcpTiPcTT
X-Gm-Gg: AZFdTZcDi4Fdo3vOkYus2y8L7fMUdtAbl4EpfhZwGGn76GFyUIggvCYZ4/7n4GTmMf4
	YqwkVBon4c3w1Emapi1MV78LgrZ/82hCM7zurQBqkMFkFPa4L/3LrPrHvHdWl6M++9g9nfbDOfD
	ekV34+Ki4GesfV++fEth2N2hCrMsBtsfeZInVZI+L+YkpcAYTCS+BSpWF+yxIO7DXH6p3Z8VNJ5
	WZTfRLwctmhmKFxeg2yQMp5zoVGGeLgfw8raJMSMA69LuEw8fXBlvcjR5Mv+Ioc8Y+eVIBppKBG
	5c+qldZrX2Oom8cyYbgYZOnfUO5oG9tXX7nlTnurlwhycJX7MwNdaK2trb4OnBbG8CpcVjoLjyu
	HnY2GpH5xtQzWAs1dyLQcUIK7EEG7FY2/CgUuwNEz15rp0M3O1ue5JNV1qMRiciGdmZuJfDXZrP
	ws3bW7wlgF+xJNOU3hlvgqqumcYS1aVUhECMPFg/+Xocz3Ho+UnqqLAFj2fofrRmrkyta3sVsZb
	GJRVhtcVrTRg0pxXSntZdMV//2E+jQ2dgXZj/b0Gl8ianxMrIH5iFanFNZhYP4RzWQaxZTva2h3
	Zr1+K9Fx86HoChn0hRzWxLRLZhQCUw==
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr38672635ad.46.1796453043167;
        Fri, 04 Dec 2026 22:44:03 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:02 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via gpiolib
Date: Sat,  5 Dec 2026 14:43:50 +0800
Message-ID: <20261205064355.137581-1-cyan2254650260@gmail.com>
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

As discussed on v1, drivers/reset/core.c should not call
gpio_device_get_chip() or chip->of_xlate() to parse reset-gpios
phandles.

This series moves fwnode GPIO specifier lookup and translation into
gpiolib:

- Patch 1 adds gpio_device_find_by_fwnode_args() for OF and software
  nodes, translating specifiers and flags in gpiolib.
- Patch 2 makes swnode_find_gpio() match a consumer's parent
  gpio_device when its fwnode matches, so multi-bank controllers sharing
  one fwnode resolve the bank selected by of_xlate().
- Patch 3 updates gpio_shared_dev_is_reset_gpio() to match the
  reset-gpio software node offset against entry->offset.
- Patch 4 makes reset-gpio read fwnode_reset_n_cells from platform_data.
- Patch 5 converts __reset_add_reset_gpio_device() to use
  gpio_device_find_by_fwnode_args(), removing the #gpio-cells == 2
  restriction for devicetree providers and the flag check in
  drivers/reset/core.c.

Changes since v1:
- Moved specifier translation from drivers/reset/core.c into gpiolib.
- Added support for non-2-cell devicetree GPIO bindings, multi-bank
  single-fwnode controllers, and OF flag conversion.
- Updated gpiolib-shared reset-gpio matching to use entry->offset.
- Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.

Tested on NVIDIA Jetson TX2 with tegra186-gpio and BCM4354 Wi-Fi
reset-gpios, resolving to PN.00 / offset 85 with ACTIVE_LOW, and with
KUnit covering 2-cell of_xlate, multi-bank 3-cell reset-gpio,
invalid specifiers, and software node lookups.

Pufan Jin (5):
  gpiolib: add gpio_device_find_by_fwnode_args()
  gpiolib: swnode: prefer matching parent gpio_device
  gpiolib: shared: match reset-gpio against translated entry offset
  reset: gpio: derive fwnode_reset_n_cells from platform data
  reset: core: translate GPIO specifier via
    gpio_device_find_by_fwnode_args()

 drivers/gpio/gpiolib-of.c     | 93 +++++++++++++++++++++++++++++++++--
 drivers/gpio/gpiolib-of.h     | 10 ++++
 drivers/gpio/gpiolib-shared.c | 70 ++++++--------------------
 drivers/gpio/gpiolib-swnode.c | 39 +++++++++++++--
 drivers/gpio/gpiolib-swnode.h | 10 +++-
 drivers/gpio/gpiolib.c        | 80 +++++++++++++++++++++++++++---
 drivers/gpio/gpiolib.h        |  5 ++
 drivers/reset/core.c          | 37 ++------------
 drivers/reset/reset-gpio.c    |  6 ++-
 include/linux/gpio/driver.h   | 12 +++++
 10 files changed, 258 insertions(+), 104 deletions(-)

-- 
2.56.1

