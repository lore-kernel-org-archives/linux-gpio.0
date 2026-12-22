Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935439;
	b=a9emlWeOzmLv0LZ187XqzckxElsxQ9XSYDkLxLnFrczaBQI6YarGAR4aMmytrYV4a6w3
	 Ea++ZJZAjSdno8+2C9s7lyQkgbY74QVjoxHvJzMLKUsdTXKGRd16huzVhwgv4KUK+3u1X
	 J+CqgEhnKMi8Q2uDdXex1jhk1UdpoWVkJqSEuP/roDojeer8OVePN69ZGtbFGWNcKbnOF
	 XyD/CUOiSJEuqPD6RR5k78C7Ajd78uEsnX4bTl2WVVJhkTorBwMeaZBV70Olnbmaiibna
	 sGqYmbpQ2NLvgaYpsUEQYgllR6Ry11f+vsyq3IILWJSvYHFhXGFeo+4cZhcvfLQZy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935439;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=eSlB/+Ka3dBBOQ1CsWiO6APgvuhQhZrJY8kyLYhROwc=;
	b=qshdJ6FoGPzFqHjJUy17H/fQp0ztB/n6So1IXOT183micIl3BMB/gkW+zHyNuT/pg9da
	 jkNohngYHAOCv4pi9em4/qt3TJBTzbQRsUAX9n5LI564f8b8IocdDRLkLr2N1kvZVj0fX
	 ZQOXnes/lDedhWRXTLldkacWJ548rFIBPN56NQ4DgdVU0XnezY52MyKKpWmoGEFNE93rp
	 3hO1VjnrayUEOMcl5fxXOMQNE/16vk+7DVQGxU280yQHo3+oXMJ459xx5rOpY3fbU/UVf
	 j3tX/1lM8FTjpftYAtEjOnuU7f7JHujOV5pHE93KaB58JX/ylT8eLnZOqq9H/LqpmIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87032606A337;
	Tue, 22 Dec 2026 10:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87032606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BMAUS6v008869
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 18:30:28 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 22 Dec
 2026 18:30:28 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Tue, 22 Dec
 2026 18:30:28 +0800
From: CL Wang <cl634@andestech.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
CC: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <tim609@andestech.com>,
        CL Wang
	<cl634@andestech.com>
Subject: [PATCH v3 0/3] gpio: Add support for Andes ATCGPIO100 GPIO controller
Date: Tue, 22 Dec 2026 18:30:17 +0800
Message-ID: <20261222103020.557215-1-cl634@andestech.com>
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
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BMAUS6v008869

This series adds support for the Andes ATCGPIO100 GPIO controller.
The driver integrates with the Linux GPIO framework and supports:
  - Up to 32 GPIOs
  - Input/Output modes
  - Debounce configuration
  - Interrupt generation
  - System suspend and resume

Changes in v3:
  - dt-bindings:
    - Added Reviewed-by from Rob Herring. No change otherwise.

  - gpio: atcgpio100:
    - Dropped atcgpio_read(), atcgpio_write() and atcgpio_update_bits(),
      and used regmap for register access instead.
    - Dropped atcgpio_calc_cycles() and merged it into
      atcgpio_set_debounce().

Changes in v2:
  - dt-bindings:
    - Dropped "andestech,qilai-gpio" from compatible property.
    - Dropped property ngpios.
    - Made "pclk, extclk, interrupts, interrupt-controller and
      #interrupt-cells" required.

  - gpio: atcgpio100:
    - Dropped unused <linux/mod_devicetable.h>.
    - Added local variable "struct device *dev" to hold "&priv->pdev->dev"
      for better readability.
    - Used devm_kzalloc_obj() instead of devm_kzalloc().
    - Used devm_kzalloc_objs() instead of devm_kcalloc().
    - Dropped redundant comments.

v2:
  - https://lore.kernel.org/all/20261202004636.1969718-1-cl634@andestech.com/
v1:
  - https://lore.kernel.org/all/20261116040914.368298-1-cl634@andestech.com/

CL Wang (3):
  dt-bindings: gpio: Add support for ATCGPIO100 GPIO controller
  gpio: atcgpio100: Add ATCGPIO100 GPIO driver
  MAINTAINERS: Add entry for Andes ATCGPIO100 GPIO

 .../bindings/gpio/andestech,ae350-gpio.yaml   |  80 +++
 MAINTAINERS                                   |   6 +
 drivers/gpio/Kconfig                          |  17 +
 drivers/gpio/Makefile                         |   1 +
 drivers/gpio/gpio-atcgpio100.c                | 621 ++++++++++++++++++
 5 files changed, 725 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
 create mode 100644 drivers/gpio/gpio-atcgpio100.c


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.34.1

