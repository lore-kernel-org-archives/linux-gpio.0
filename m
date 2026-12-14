Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267976;
	b=efud946lOUoCvOt0IpOxQ9ToYvYtiyeVlPaa2PGRPzOz817O+ZvZI4Z5mm2f4WrjakGi
	 xpIyA3zG2dF9SJ6hHtTwQyKDUPtodK8yLWvIzQxD0X9gOcnqgvFvspEzXuJgbBOO5Qne/
	 K6UVrQM4FkTaioIaAKRdurNK7COScFmr6GyLWpuIHw8Y/Q11F1lCes3r84fRNqWWMwJ/K
	 +z/mkE8E84JXP3gzu/bC1NY0TGMO2o+BpmpH0vwFxiCwhEYEaYL1kUtUQ7oxM09xuOaxc
	 wqh8CY1L5rTzopxZNXx6yqVrCvQtLvrGd6g5pBAoLQAH8v7vECIX6VN3kQRu7QPTVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wv3alA3kT2/0aZW2qnabkG+uLxa1tjPP/DYWOzFwFSQ=;
	b=qFCZOrnAHnpW3vEibCtVMFSHsp8YzO3fJHZKlUEPnggeqKFcI8ESskA5NgntBNrLUVTk
	 keNjrmTgfXspU+mZQbqMNzpYjbOw1XGkuRHThDe3mEh4IKuIhT1WRTo3ZTAGstdCxM06x
	 BaXhjYwu2mchfsMmJIipRFMUJNICH4fDCSFyH0T6+9thfTf12zXqiYrgUxPYbMIZrJiK+
	 nqeh+BIIqJ+NRIo6uOFJrn/28GrzabMH7qXIZ4aPtiECotdaVEWx8So3tmPJp771UlQPk
	 NSAUG4xxbWyCYaDc865Tdo9EaHnZA6vLlxRNxebVZ16lbUpMLQ6Tzm5DwXfh0k4UXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm5Huw43;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E75B606A692
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 17:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E75B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm5Huw43
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2685254f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267975; x=1797872775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wv3alA3kT2/0aZW2qnabkG+uLxa1tjPP/DYWOzFwFSQ=;
        b=nm5Huw43Ndi+FKnxIhQQVPfgTaNS9+EZQI+jSb4rtE/Wkt2/e19S+QxiqJBC2T3ylO
         Ey3ALqGxpxa91TKJxmpfOX14zZB8rQuq958FUNeo/vYtqPNw6agqGd3UB47U0N+5xzIQ
         bTQD8Tb5ZJakuHEwSUnlDQG4DE5xLw8NnRynD+e8YS7GLz0uiaaYBkr5MWZvcIgPE9Qp
         tJJuOR5+Mb3hYr4qhp6nS4utPcgQkhaLYDpFn12vkdZDcWA6pEtmIoSBRM9own0NvW7V
         0m9dw9x9PkizOm51TnEiTAIUIbs4aJ6rO6acC9kMrLGcNHX62dyAQxoNMWLisTq3yFtn
         i6qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267975; x=1797872775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wv3alA3kT2/0aZW2qnabkG+uLxa1tjPP/DYWOzFwFSQ=;
        b=Tt/gVVvBf7oom33GkfDprgKzH/HLXSR/8ZOzBKGJbqxTV4bNgB0nW5u3gSmy91LVFa
         3IPXlQb55hvYPj7UJK/1dcyPtb5NGr2RTVyEG6Hbs6gZemAdQ6GfzuPLy63YukQuhz3E
         6nduJyGt/ZL7Zs6DwS7yHdvNbMvXLXgZt0gzf4spCqdEYPcjOvL+b4XcxEepuNGKVbCM
         93d+T1QfV1SHQbyDelNZQ7xvLO7z9RkNw5HKSs2aLZzEJf17TYu4vbgp4hXXkzO5+azB
         YphmQ/2xibi7SMxc0trrQB3yH9d7s1qGt7gSEHzJEf0Ai0AWaqDNdirkQCAidBqni3xc
         g0KQ==
X-Forwarded-Encrypted: i=1; AL+hErHLABNz5eKM7SotdxWm2nVqntELRVHUDwU53qnfmWkWI25jyfZUJZtpfQG1YMi78vEThU2tIgKpjyOd@vger.kernel.org
X-Gm-Message-State: AB4q+uHX/g2gEveMCXbY5W1koYK6j9ZHy4K0GS0t+q28f4IOeeNl1hoQ
	EOn6KRoIXM5DpnuH3W9ZRRK6fF30ozS03dvuaq9JVslo8ZbooLJz3i0=
X-Gm-Gg: AZFdTZeBBZfZQN/5nsjDbHMlovFCu7wgB55r6rxjZsfydYvaRJoVtv9pSr/Cu2DbgjU
	ya8BP9mLKe9fgge5vbDlABmUYdpWuWHDARAL3EugJYAvUWiYXL7jOd793Ett7YOK2f5L3w7fFYY
	oPTNazulJ0Wz7MOuJEshdvQhkvUN1Eo5MlKwsMlQDJAIJxu9uHnigQUKq6WYE/FAfn7Kk05NMqY
	0DqkR/UqqZB5M4k7pKJjj9Ji8bfUyYR2LT6lpTjHV+sRdr7Q6QVbcEQJqHW+w790V7vO5a0gFsP
	Z64nqGbUYI10nMbMR9MtfdB4dgiuIKZPQa/XaVASc7fxxUlN5+DHXjgnZPuZpry+cyxU3AtatM9
	VNBwjdCeSOKqZFaf2mIiN/KZej30qBIUYnlrBGY1+Rh78+bPlv8nMmpaSqhjcsCpCgMDuY9Qa4E
	voL9xSRf1VCSJp59lsgDgsGY5QDbZ/hZd4RrGZKXoY7sTNBr7JImJa9skg3ATNxtqBznmfOockt
	DevYwy/Evmn6a1GeaHLagPFbAoA7BM8QTSsB9ymUEV7INxYju2G/3cETXqpwSapqFLJ8rCiA6tA
	7QIBNDeSI0xz6O4V2Hz7zOeo9eRWBtuS3obcAOyWs2ukn+jlMYmBXzKli9zUko5kqfISjDokvvR
	2Z9O0/DWGXgfDMNNudQ==
X-Received: by 2002:a05:6000:29d9:b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4e4e69a11e1mr9257744f8f.18.1797267974471;
        Mon, 14 Dec 2026 09:06:14 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:14 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 2/5] dt-bindings: gpio: Split fcs,fxl6408 from trivial-gpio and add diodes,pi4ioe5v6408
Date: Mon, 14 Dec 2026 18:06:00 +0100
Message-ID: <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

The Fairchild FXL6408 and its pin- and register-compatible second source
Diodes Incorporated PI4IOE5V6408 provide an active-low hardware reset
input, dual power rails (I2C bus and GPIO port bank), and an open-drain
interrupt output.

Move fcs,fxl6408 out of trivial-gpio.yaml back into a dedicated schema
to document reset-gpios, power supplies, and interrupt controller
properties, and add the diodes,pi4ioe5v6408 compatible with fallback to
fcs,fxl6408.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
Changes in v2:
- Drop redundant "#interrupt-cells" dependency enforced by core schema.
- Pick "^.+-hog(-[0-9]+)?$" for hog patternProperties to match
  dtschema's schemas/gpio/gpio-hog.yaml ("-hog(-[0-9]+)?$").

 .../devicetree/bindings/gpio/fcs,fxl6408.yaml | 96 +++++++++++++++++++
 .../bindings/gpio/trivial-gpio.yaml           |  1 -
 2 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml

diff --git a/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml b/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml
new file mode 100644
index 0000000000000..bc65903bb3e62
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpio/fcs,fxl6408.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Fairchild FXL6408 I2C GPIO Expander
+
+maintainers:
+  - Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - const: diodes,pi4ioe5v6408
+          - const: fcs,fxl6408
+      - const: fcs,fxl6408
+
+  reg:
+    maxItems: 1
+
+  "#gpio-cells":
+    const: 2
+
+  gpio-controller: true
+
+  gpio-line-names:
+    minItems: 1
+    maxItems: 8
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 2
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low GPIO connected to the RESET pin.
+
+  vcc-supply:
+    description: I2C-bus interface power supply (VCC / VDD(I2C_bus)).
+
+  vddio-supply:
+    description: GPIO port power supply (VDDIO / VDD(P)).
+
+  wakeup-source: true
+
+dependencies:
+  interrupt-controller: [ interrupts ]
+  wakeup-source: [ interrupts ]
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
+  - gpio-controller
+  - "#gpio-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        gpio@43 {
+            compatible = "diodes,pi4ioe5v6408", "fcs,fxl6408";
+            reg = <0x43>;
+            gpio-controller;
+            #gpio-cells = <2>;
+            interrupt-parent = <&gpio1>;
+            interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
+            interrupt-controller;
+            #interrupt-cells = <2>;
+            reset-gpios = <&gpio1 6 GPIO_ACTIVE_LOW>;
+            vcc-supply = <&reg_1v8>;
+            vddio-supply = <&reg_3v3>;
+            gpio-line-names = "Wi-Fi_W_DISABLE", "Wi-Fi_WKUP_WLAN",
+                              "PWR_EN_+V3.3_WiFi_N", "PCIe_REF_CLK_EN",
+                              "USB_RESET_N", "USB_BYPASS_N", "Wi-Fi_PDn",
+                              "Wi-Fi_WKUP_BT";
+        };
+    };
diff --git a/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml b/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
index fe9b14a72d698..aca42dd1ad20a 100644
--- a/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
+++ b/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
@@ -21,7 +21,6 @@ properties:
           - cirrus,ep7209-gpio
           - cznic,moxtet-gpio
           - dlg,slg7xl45106
-          - fcs,fxl6408
           - fsl,ls1046aqds-fpga-gpio-stat-pres2
           - fsl,lx2160ardb-fpga-gpio-sfp
           - gateworks,pld-gpio
-- 
2.50.1

