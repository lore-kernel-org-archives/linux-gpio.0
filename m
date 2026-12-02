Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172442;
	b=jkkwf6sWWeDp4ntevpuJtmYkrKsyX+DOUrTjt1cactoqqOhBIpl6b53Xw+GnZvJFcHB3
	 E3XsrpOgV7qCXHG+GiduZ+xKQ8jDXfk5Cxszwvxs6fEtQ22pndaoKABenY7t8EraYRO3S
	 LGUMQjQYkR4ohG3U5o8pvDjkb7LrD80UdWCBZ3V5RunbapKIpS3Mu5Y8ZOTa3RR6dTPsd
	 YtGvevzfNRUbKkHdX9TYRyumscbAXehvfHBTieN6pyNGY7pdZltC0bxPajAPPU/j/hZ9D
	 33pUJATm9lADoyt2+Fm5vyBdp9BviKHaFd+EMeK/0Zaub5tyWy/i1HlSGrYbFi0zY4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172442;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=4gDPkRyuGR5ocs5txcyHYOB6+KXLTyG3h5/u7x/vCi8=;
	b=vBu+ZZamdW+dcI4NW7BXqYr00qEiFJRvg4+EfHi7tIn7AkFDeqglx1oFpW7vuxPV+dtR
	 gAutGL344uSM+90GG4tOMeyMb697SUz4xPEKMg600LJ7clD1O1eV2MtwggFE75AvMv2nu
	 BAhUz/q0EeJGxcF1lp6foJPzcerWvULmnC6yd59HOD7xOG7r7b8nMR9Zu57bPQH1zYh6p
	 gYlEQkZVTj8vJlOI8WfwWry9ZBhYaZm1YsfhlVaW0gdidpSVOla7OtOgPum7I5U6mXC3I
	 YRvlvqjP6HmdD7M3p80cy3zYnP6tbNbMM3ZzulxjnP5RvgrW/jI30nZWQFZp0BuJTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B1C606A330;
	Wed,  2 Dec 2026 00:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B1C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6B20kkCZ073967
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 08:46:46 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Wed, 2 Dec
 2026 08:46:46 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Wed, 2 Dec
 2026 08:46:46 +0800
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
Subject: [PATCH v2 0/3] gpio: Add support for Andes ATCGPIO100 GPIO controller
Date: Wed, 2 Dec 2026 08:46:33 +0800
Message-ID: <20261202004636.1969718-1-cl634@andestech.com>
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
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6B20kkCZ073967

This series adds support for the Andes ATCGPIO100 GPIO controller.
The driver integrates with the Linux GPIO framework and supports:
  - Up to 32 GPIOs
  - Input/Output modes
  - Debounce configuration
  - Interrupt generation
  - System suspend and resume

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

v1:
  - https://lore.kernel.org/all/20261116040914.368298-1-cl634@andestech.com/

CL Wang (3):
  dt-bindings: gpio: Add support for ATCGPIO100 GPIO controller
  gpio: atcgpio100: Add ATCGPIO100 GPIO driver
  MAINTAINERS: Add entry for Andes ATCGPIO100 GPIO

 .../bindings/gpio/andestech,ae350-gpio.yaml   |  80 +++
 MAINTAINERS                                   |   6 +
 drivers/gpio/Kconfig                          |  16 +
 drivers/gpio/Makefile                         |   1 +
 drivers/gpio/gpio-atcgpio100.c                | 628 ++++++++++++++++++
 5 files changed, 731 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
 create mode 100644 drivers/gpio/gpio-atcgpio100.c

-- 
2.34.1

