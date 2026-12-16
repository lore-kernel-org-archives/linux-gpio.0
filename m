Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413550;
	b=rtnzfjtnB+7GmemMEPm5OklOjcpf+2+LRtRD/BBwPZkkB8fsns2m8aMXU3S3nUJ5z6YZ
	 K/eXivJbJLa85ZmKLznhCFGxHDUDi9zoaMQoQBWNIPKSCl11xgXVghZoCVnfPWPeW7FRg
	 /ptUaH75p2XsQDaYo8jdf3cfFtey8BRR4d+PBX/junrlOs/RDvOgXCzmthXmi/JPSEJxH
	 zLZghWESnqwACXniAvSCiBO1TRoQ1MvXz3eba0uJnKey4N2OvYyNEvhnvf838gjirfMJy
	 PbMqIxjbFXfPKgodBGsfWPKWScXdslbseCcyyR9a1HPwcHcsNgo6wO5TQyFi1LAmiEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
	b=UTATLk31PLXUt9ZqD6dk0NUjR2KfFGc+d3rgVzzDTepgKToeq3q/euWhRNrUujna81NX
	 GFgXIr7OVDxLr2cYFu9X7pNkKUZ5R44q3UDLmhqgPYCOS6II6sSpc+5Z/eNaMLxgXULd9
	 jgf8cCoU2DXYo/GgedJtRozaA8pcxQumPlcqTXgi2I7sBuMGArHLQOLQ3UfaDyfMqhZJP
	 OGXC69cuaIV12kFbxbc3SU7GWT5pTveY0pC/AVoyZPZoZXLcxAaDphwdbvMbQajyIRgrC
	 pQESpg7cAfx62c3IvyLkoVPX+UXk285dBRD0qJuq6V2ZwhGBj4DW/hYTwg4NtIXQk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBUKIjTA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76028606A32E
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76028606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBUKIjTA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14482855e9.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413549; x=1798018349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=SBUKIjTAR/cEoK+6435kUxpRltYZQxyJEU2c6ov88G9MMnMjQpO4C8cYNoEkksWLsS
         4wDwdkrTLvyXvOYCm3NEiy/aQIgpbsiqSqzqwUfQtlP9/a3KFL6o6/EfA5hm9EBVCbkj
         bNbC40TvyjYpqx9YHV6A6tMyAUnTyYEgRBG1KnOFngeL92P39OsQiboAlp2weTj5t5b0
         aLWZzw/TRCQVCam8NCW6dbEuqp4vxodalfrwvt5mprrp/wvyeVfbUaowFWaEa388EwqJ
         w8CvmVlvsqgktjDadHqkADEABXAYxSYA747PUr0HSjEO9N/1tlLwbRk0zTRR9HdAGzFR
         K3mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413549; x=1798018349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=jMHfFqPhFLhdqpgAJY3E59x6lgDe0RmYR4FwNpuSSC70lTeJmrmI7j65TM2aX80S4a
         AyRuA+HXyTPy7JhboZ4xzOTq7fz/RXlvdd408YFJlN4UGBHlrxFOy9xDQt0J46BjGAT1
         JlBhnTKgRiKQwJhyTN9JsOmFE6tJfevw9fGu5L06gcU3f/HxrESYbRE6E/7YQSVBcovZ
         9ILvb5Scn3DrGsTVsr3elKLNHxkVijC2r9yQilVw6mmRcud6AaBYaN8TC5hTg7rvMz87
         3IoFqoAuWFveJ7FLWIsMDKfqsCTBcgi0ObLHths7u7uy0mR0IpOCIIoNhy5erCZ8kFYR
         yeeg==
X-Forwarded-Encrypted: i=1; AL+hErE+vhX+lgu2F6yK+F36nFKPhGg/FEaRs9SO8ZNp05u1OOdf51igOdJ9+yxdXlEMMgwsmLL7dcp3YkSv@vger.kernel.org
X-Gm-Message-State: AB4q+uEhiVfFLWgODFj/MTr2B331BKHu3tbJSUdB6wsad7YQqKrjuPPA
	h03C33OwgV5MScSNIfmsI978Ygcm2RCAxZLaNLf3i41HuCvM4aPtgr4J
X-Gm-Gg: AZFdTZftuamgQR7EEh5bnu/Ugz43UrzVLh3IEs0iNLREpvKRZvvkc1/2cD9v6jymzRE
	/wXYDMwnkXcipepWsF2V/JzkOKlhbvztgkE5R1nymZwnpOZN8+F4h7Pv4K2N7YBnoh9WhKZ36xl
	Ux/hndImtScHp8Y0699XIA7MMVBo9n+bYLHS6OSeB9T3mNLyZzEUfY7/CRl+oagO0b244dxmm0w
	J/6nzQue/nAP44f6GMXliXK3iEnYGKeJl4aNSVVDdMOPFVDCOgNhVE80sR2wTO3TYpjTMGtMIGO
	BfbtyF9C9JyeMYmkcJS4JmMsxwZqNNknliWgahr7g3f92Rz09dwJYXFkC+LK5RH11z/guWlQXfp
	h0E0K8h2Gbuct+L4w9DBwVgw33HaEG07q0re0Ku/7k2CzsvV0W3kWL1yLH3tCy/QQ9Q33O72BAM
	aOjlvP1RTVAyi2PujWBikCia/BKbN5RULWePH9jTv2vMQsygcwVB22Z6gGGwG3PRCW7T2xCukFe
	dJVjYAVbRov0wZoNOOIzR+i79AE7cNBB8mHpDLbnauIGJqY/7N1Kc1aVaMWZJHY7V9QHK7zN16E
	y/VGmJscT518a/z1Gf5NRskGogkDQ5rZH8/9fFF5UomKxozMsHLptWglTwk2f47fcp8h1Q4PRuE
	=
X-Received: by 2002:a05:600c:c166:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bd9368c058mr33670505e9.3.1797413548765;
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
Date: Wed, 16 Dec 2026 10:32:23 +0100
Message-ID: <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
References: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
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

Add a binding for the pin controller in the CHIPTOP block of the
SigmaStar SSD201 and SSD202D SoCs.

Each peripheral has a mode field that selects one of a few sets of
pads. A function is a peripheral. A group is one value of its mode
field, named like the datasheet field: UART1_MODE = 4 is "uart1_mode4".

Only the modes whose pads are bonded on the SSD20xD package are listed.
Mode 0 gives the pads back to the GPIO controller, so it has no group.

The compatible names the SSD20xD family, like sstar,ssd20xd-gpio and
sstar,ssd20xd-timer. The SSD201 and SSD202D report the same chip ID
and differ in the DRAM in the package (64 MB of DDR2 and 128 MB of
DDR3). Their device trees already share one dtsi, so a compatible per
SoC would not tell them apart.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the file to the ARM/MStar entry of MAINTAINERS.
- Explain mode 0 and the family compatible in the commit message.

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 89 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
new file mode 100644
index 0000000000000..a59ba5bebb3f1
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/sstar,ssd20xd-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD pin controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each
+  peripheral to one of a few sets of pads. Every peripheral has a mode
+  field: 0 leaves its pads to the GPIO controller, any other value selects
+  one set of pads.
+
+  A function is a peripheral. A group is one mode of that peripheral and
+  is named <function>_mode<n>, where n is the value of its mode field.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-pinctrl
+
+  reg:
+    maxItems: 1
+
+patternProperties:
+  '-pins$':
+    type: object
+    $ref: pinmux-node.yaml#
+    additionalProperties: false
+
+    properties:
+      function:
+        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio, i2c0,
+                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1, ej,
+                dmic, i2s ]
+
+      groups:
+        maxItems: 1
+        items:
+          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,
+                  fuart_mode5, fuart_mode6, fuart_mode7, uart0_mode1,
+                  uart0_mode2, uart0_mode3, uart0_mode4, uart1_mode1,
+                  uart1_mode2, uart1_mode3, uart1_mode4, uart2_mode1,
+                  uart2_mode2, uart2_mode4, pwm0_mode1, pwm0_mode2, pwm0_mode3,
+                  pwm0_mode4, pwm0_mode5, pwm1_mode1, pwm1_mode2, pwm1_mode3,
+                  pwm1_mode4, pwm2_mode1, pwm2_mode2, pwm2_mode4, pwm2_mode5,
+                  pwm2_mode6, pwm3_mode1, pwm3_mode2, pwm3_mode3, pwm3_mode4,
+                  pwm3_mode5, sdio_mode1, sdio_mode2, i2c0_mode2, i2c0_mode3,
+                  i2c0_mode4, i2c1_mode1, i2c1_mode3, i2c1_mode4, i2c1_mode5,
+                  pm_spicz2_mode1, pm_spicz2_mode2, spi0_mode1, spi0_mode2,
+                  spi0_mode3, spi0_mode4, spi0_mode5, spi0_mode6, bt1120_mode1,
+                  bt1120_mode2, ttl_mode1, ttl_mode2, ttl_mode3, ttl_mode4,
+                  ttl_mode5, ttl_mode6, ttl_mode7, ttl_mode8, ttl_mode9,
+                  ttl_mode10, ttl_mode11, ttl_mode12, ttl_mode13, tx_mipi_mode1,
+                  tx_mipi_mode2, eth0_mode1, eth1_mode1, eth1_mode2, eth1_mode3,
+                  eth1_mode4, eth1_mode5, eth1_mode6, eth1_mode7, eth1_mode8,
+                  eth1_mode9, ej_mode1, ej_mode2, ej_mode3, dmic_mode1,
+                  dmic_mode3, dmic_mode4, i2s_mode1, i2s_mode2, i2s_mode3 ]
+
+    required:
+      - function
+      - groups
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    pinctrl@203c00 {
+        compatible = "sstar,ssd20xd-pinctrl";
+        reg = <0x203c00 0x200>;
+
+        uart1-pins {
+            function = "uart1";
+            groups = "uart1_mode4";
+        };
+
+        sdio-pins {
+            function = "sdio";
+            groups = "sdio_mode1";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index d8493a7a2c692..52b064c9bcc18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3331,6 +3331,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0

