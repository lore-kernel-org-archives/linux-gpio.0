Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172442;
	b=jrps29pUhrc2Ytnav09vGIP8n1zgCSEtSgNCK2eFP9NyPK+8SYYhwwKsaT++KbCL6/Jj
	 VwYtMvpzQJj7zyoDGfwdc0RF8QD5KCOcAoUvRcMizl6bUeGkHAp8qYv/i4KVQovqHj1z2
	 LQ9my1abI+OlYBt7KCL0ceFz+Hz7ZYCXM7T6ufTLGiKvhSiA8kst5QIGIv2INB4IHVLrj
	 cMCaPcHT6ClQHCduCshLXdaFurLxgbQmFDPMA6r7VALiw1N1DUQ9Y8fBweJXk3pG+bB42
	 9tZtDqZBlqBjAbb88fV8RGvE+wTFTcRlw3artDL904Ub4DK3zQJTdIDRNZY7CwTX9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172442;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=1pm1IdAc1CMxJMFY7Bo7IV8S03pILNydLKWdsvWdp0I=;
	b=w69fjsCGh8Y2pN5l6hSaeylRrLG/Im84i0ydWBSJ/4/AsdJ1kdkI2Rr8CA01XoZshoXO
	 ConWCBRXtcmjXwfSrqoIhy6bofHSmAYzAX1cruXlWKFB5Zf3i4i/6VhkyDEAWfApLXkOZ
	 RaD6acwrF3zGip2/k9oFndDMIRmCwcjXNwI8Tc8tdyeiskkSrcNvIPsGp3beBMJ39nh7c
	 3cWL8ejJ5A1nne9YClsqS1lOplcW79iUcpdAcFpq0o7k3xgHuA6ohsivPptupwNauTFIo
	 vy/h8IdEL+6qU9KzqSw8EU1erQz/DqGCrsnRfWtZS+1o+/FSl9HdIYRX5Z1zDxRs9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90AE606A32A;
	Wed,  2 Dec 2026 00:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90AE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6B20krt4074021
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 08:46:53 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Wed, 2 Dec
 2026 08:46:52 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Wed, 2 Dec
 2026 08:46:52 +0800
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
Subject: [PATCH v2 1/3] dt-bindings: gpio: Add support for ATCGPIO100 GPIO controller
Date: Wed, 2 Dec 2026 08:46:34 +0800
Message-ID: <20261202004636.1969718-2-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202004636.1969718-1-cl634@andestech.com>
References: <20261202004636.1969718-1-cl634@andestech.com>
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
X-MAIL:Atcsqr.andestech.com 6B20krt4074021

Document devicetree bindings for the Andes ATCGPIO100 GPIO controller.

ATCGPIO100 is the IP name, which is embedded in AndesCore-based
platforms such as AE350.

Signed-off-by: CL Wang <cl634@andestech.com>
---
Changes in v2:
  - Dropped "andestech,qilai-gpio" from compatible property.
  - Dropped property ngpios.
  - Made "pclk, extclk, interrupts, interrupt-controller and
    #interrupt-cells" required.

---
 .../bindings/gpio/andestech,ae350-gpio.yaml   | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml

diff --git a/Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml b/Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
new file mode 100644
index 000000000000..f604c7765d1e
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
@@ -0,0 +1,80 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpio/andestech,ae350-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Andes ATCGPIO100 GPIO controller on AE350 platform
+
+maintainers:
+  - CL Wang <cl634@andestech.com>
+
+properties:
+  compatible:
+    const: andestech,ae350-gpio
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 2
+
+  gpio-controller: true
+
+  "#gpio-cells":
+    const: 2
+
+  gpio-line-names:
+    minItems: 1
+    maxItems: 32
+
+  clocks:
+    items:
+      - description: APB bus clock
+      - description: External clock for debounce
+
+  clock-names:
+    items:
+      - const: pclk
+      - const: extclk
+
+patternProperties:
+  "^.+-hog(-[0-9]+)?$":
+    type: object
+    required:
+      - gpio-hog
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - "#interrupt-cells"
+  - gpio-controller
+  - "#gpio-cells"
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gpio@f0700000 {
+        compatible = "andestech,ae350-gpio";
+        reg = <0xf0700000 0x100>;
+        interrupts = <7 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-parent = <&plic>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+        gpio-controller;
+        #gpio-cells = <2>;
+        clocks = <&pclk>, <&extclk>;
+        clock-names = "pclk", "extclk";
+    };
-- 
2.34.1

