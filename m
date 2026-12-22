Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935467;
	b=EZuRVYrqzwVOEqYHWDfKDm7pwvoZU5s3L02yCXnf7QMB09nFnhTQHqB1ozCyUpRIdKhs
	 N0d4SDobDXEu68OQ62wkcZUDDY0lzN+X7wKkNfccxHbFFFK18So9uARkrChSdYMXTtlnq
	 Ei5Jqi7dO8PguEfHXFupgjDAQVXEuyPtefRYgP/pqw+Ae4UmjGnfK40QekO3ZThp+mJkw
	 P9YMufPbJWBVxOpeJG/Gu//N4/vduvXtuS6QeVSw+NjSJUDCwbiQMsFJYKFAWkdaz/YQ3
	 GKgPzowV2rZG31bACmUbrnrLjccUwLW4bJmfe3pR+7IEASncO7Xaj9UbFJ8JJbO9FXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935467;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=pZZX6BmLi6Dauf64Y3wJVPnB5bVdPUDvzyAyi7x0gjI=;
	b=0cRwcZMB5uvRrSH55Pc211JhYKmvhSNsV0wAK3BZG/kigWrs3VZdJTghcLBJKu0qwiTG
	 aOWdQqbQWKUXItegsfWpBnyVOHtkxzZ7MGeiAa3pyFYovlzUXfW/U4KJs04McXNDqnGDt
	 bXZatT5l7EKZHzXMBAC1a3EmQpIC++h9AVE2Tb1VVIYHxEh9pUvakoLivVvD8Kxb+biUp
	 erbSJu87NSZU5ubKwT0Tfhb8rBQTt2tO9ZgngLaRPISytaG82X7ZtGJwNnzAn4RYGmjdB
	 TE+a6jg9yXNBBCBvHXTknwIjIT+98agHjY0hmzN3w1kC5XxZI5KCf4ZOuAZeg0jyT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550CB606A6AA;
	Tue, 22 Dec 2026 10:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550CB606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BMAUo14009041
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 18:30:50 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 22 Dec
 2026 18:30:50 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Tue, 22 Dec
 2026 18:30:50 +0800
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
Subject: [PATCH v3 3/3] MAINTAINERS: Add entry for Andes ATCGPIO100 GPIO
Date: Tue, 22 Dec 2026 18:30:20 +0800
Message-ID: <20261222103020.557215-4-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222103020.557215-1-cl634@andestech.com>
References: <20261222103020.557215-1-cl634@andestech.com>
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
X-MAIL:Atcsqr.andestech.com 6BMAUo14009041

Add MAINTAINERS entry for the Andes ATCGPIO100 GPIO controller driver.

Signed-off-by: CL Wang <cl634@andestech.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..ba1930a37596 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2042,6 +2042,12 @@ S:	Supported
 F:	drivers/clk/analogbits/*
 F:	include/linux/clk/analogbits*
 
+ANDES ATCGPIO100 GPIO DRIVER
+M:	CL Wang <cl634@andestech.com>
+S:	Supported
+F:	Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
+F:	drivers/gpio/gpio-atcgpio100.c
+
 ANDES ATCSPI200 SPI DRIVER
 M:	CL Wang <cl634@andestech.com>
 S:	Supported
-- 
2.34.1

