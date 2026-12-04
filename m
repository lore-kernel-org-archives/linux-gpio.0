Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393474;
	b=Y2L+cynr/hpWMB1LXKXm76D6CdJAYXXuHgFuZcdA1HqX5K8Fb/KDwk2WJz2fw54rRTcE
	 vDai95g37+o4Qdge2Tb82/WKMrP8/Cft+Do8uP+PwvuHgFvteqDQZne3jrYl2WG9FFlQT
	 K5AigLNTg3Y4yUKbH2bVboxpfwBCKI4thmunWgXmGeLzT8Cnqi6UBK+AYGQU2dxv/kSCT
	 1JoRkk9AjdNiDNLby9A7m4qTAodvMtSPXrZfX9/Iy+SV7t19H6DhWNBUONNXG+BihMjfa
	 a5oJ6JyY2inzvBruOAfh+1T09v1gSkDXBQ4PIjxfc+rF9miHhGKL7PYzH4tuWKTQVBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zlsyS6Y6qSq2/Lm6NC3l++45H3LkXG3dZeYvRbp1LU=;
	b=uQy7g8hkawcOUjWz5rlbDQ7vGVJ6kvysJKJLIzSGKQOLEAqZeyCkGjLcWJwDEQNq9uxa
	 IcmA1Bn3DNvmokto0otDz7fDFjcK/WSGEY+xMC6GDOu5PIMgUSImiBv9szTy8mt8pfrMK
	 3dvQvJLhqee3UfmBPkQNBuBbLHrm0nZygh5Yo5vW3cRBDAbWGyVveEBkVyCL4BfAm8LfS
	 ZiZop0NAdq6zmOCu//EeGCd+hEYJcYf7NkdzlRTRciABfZa1pd7S531OWTkN4LCsTqrBV
	 klBqpMXfSLwMn1o6qmbm45t/jg/qdL35TcR/KjgxLa9Tn1uKP5++EpvrxZAOGTdAq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lNHRRuYn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C494606A339
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 14:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C494606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lNHRRuYn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso17886885e9.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 06:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393473; x=1796998273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zlsyS6Y6qSq2/Lm6NC3l++45H3LkXG3dZeYvRbp1LU=;
        b=lNHRRuYn9TSyGuF1rukF4V4hcaFk58KTRuqtSQJ4ah21HplSwoPzuSFA17Yqci0Lmu
         c15KcscWKCW4tFo+mpcqlDWoXBTC4bIm29u3QEFtrmJ3Ap3Qznuk70v69wYv9Yr1oUL+
         nxej3zS9WYg629KT8uAd6Uc84VhLHxeMEtKzDiYaSNYRlxHyQzW8M9cUw9PGEZqNZ1ZD
         k9dIG+r2e0jxWfOCW22eAZN94y9xxvkplUeSMm8Is7YQzJzvSWhPWLsoS+ii9vWdJbB/
         mWsen9MCieA5DGraq3qzUny0avqwbUmFGMsVG8skxn/A9A9aOwV6vrvtlPZfY8LpoHeN
         i1yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393473; x=1796998273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zlsyS6Y6qSq2/Lm6NC3l++45H3LkXG3dZeYvRbp1LU=;
        b=ZFToWyVS09OkFxxKxagbMK93A5KiWHbpnpagC5X4rBxJClnCc6eqd8BCfdAX5YaR1k
         azZQY4EDDfLTD8JfRMQg0CPtAOCH3taSBW5E6cLkJPI/uGFmOrWFTIGhfIkWi8W4c041
         VcBMXvKa/WlxMyEmSexH524W1hs/okJd5dQ8/dVJay+WQxCni9jb3b0wsIAzaEPy6nmH
         9VzxC1bFNKQOsNotxfDCt0h9m8PQG6ksZ8I2YdnH0hrPbyOYkcONnBBodswG4JdZDLQd
         TevfQGYbo/Cu+Hz3h7SPtpk/I7scbJQUy/LnchX5VGum79RXZuuBYfXv8dHnYdw/YUwv
         9Wrg==
X-Forwarded-Encrypted: i=1; AL+hErFMeCAGunHWDqRB88oUCexSPBjd9E5F1pARGD8zJUExr9ETVRo+LJYrJl8ypcxyR5KbvoWUo9bAGDPn@vger.kernel.org
X-Gm-Message-State: APuU4Z+nN73G0qleKTPEXbIpsGp1FNIDvqd9IpzlXtcWjkUn4jPGkgHl
	0//rKO2QGTzIuuOVND/ZkEI+GwJAjOdC+mFs74YPb5aer7BENAcBd9x2hxkzDw==
X-Gm-Gg: AZFdTZe6pvpuOHVU0cfN7qIMkqCksfbVwkPKAs+PgAQYomvkKQXga70AxteiV6CzuaE
	pon3BsshaHV5NDxCagTuTUSdSjZfAmJ7M8m2F1m75WnpAAU0DnBjkxWRkK7rFq9nHjtmxdgy91+
	T2iKlRdtJyGM3cqrzaV235vh6uY+QFoN6pWf6kSGZ3L2VT+jnLozs4h64m+CNcMLMH0ljPVk6LE
	wPGmME2ypc6b+eOhMpxfvfTiMLgkBI+GMZkeyYKnMv94jki6K3Tcz7KoieBEvHdzKbpfyoactmf
	RHJFuQ4PCaBt0dkRnF5WueF4tsravhf3GCnccedDzpXDodAy3qpV0WgXq7VXZk5hZJ97JYZXGAK
	IrYbcTTr6u8/E8F/0VXx2/PPCeYksWceO3DY/4/i2Y49KTaLKKCUxrmpy7JqKRO7JC1EYcnBQ6L
	nVMIhtk3s3pcEd4FtWrWv2GjmRN7zVbahWXEnzii5rTcLgaI7jOs8ahCSTHk7bj+MI4a1zG+4xf
	BYA3a+5I/aCOOZnnYoLIaEmPf5QyNIzDkMwzqVY+VscVhbx2S7nvh9x0C9iA3x+9oCaK4NRORPq
	du3deWFRXNuevOQTUO8KMj26jmoax+3KkOnnB5uMwrbI0q5yW1DlA2h6gGQHQxvi
X-Received: by 2002:a05:600c:81c9:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bbeb8bc0e5mr43914665e9.16.1796393472966;
        Fri, 04 Dec 2026 06:11:12 -0800 (PST)
Received: from x230 (gw1.ms-free.net. [185.243.124.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm61607845e9.14.2026.12.04.06.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:11:12 -0800 (PST)
From: Petr Vorel <petr.vorel@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: Petr Vorel <petr.vorel@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add SM7250 TLMM
Date: Fri,  4 Dec 2026 15:10:58 +0100
Message-ID: <20261204141059.90918-2-petr.vorel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204141059.90918-1-petr.vorel@gmail.com>
References: <20261204141059.90918-1-petr.vorel@gmail.com>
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

Add device tree bindings for the Top Level Mode Multiplexer (TLMM) block
found on the Qualcomm SM7250 platform.

Assisted-by: LLM
Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
---
 .../bindings/pinctrl/qcom,sm7250-tlmm.yaml    | 134 ++++++++++++++++++
 1 file changed, 134 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml
new file mode 100644
index 0000000000000..2d7c3a8e11103
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml
@@ -0,0 +1,134 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/qcom,sm7250-tlmm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SM7250 TLMM pin controller
+
+maintainers:
+  - Petr Vorel <petr.vorel@gmail.com>
+
+description:
+  Top Level Mode Multiplexer pin controller in Qualcomm SM7250 SoC.
+
+allOf:
+  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
+
+properties:
+  compatible:
+    const: qcom,sm7250-tlmm
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: south
+      - const: west
+      - const: east
+
+  interrupts:
+    maxItems: 1
+
+  gpio-reserved-ranges:
+    minItems: 1
+    maxItems: 73
+
+  gpio-line-names:
+    maxItems: 146
+
+patternProperties:
+  "-state$":
+    oneOf:
+      - $ref: "#/$defs/qcom-sm7250-tlmm-state"
+      - patternProperties:
+          "-pins$":
+            $ref: "#/$defs/qcom-sm7250-tlmm-state"
+        additionalProperties: false
+
+$defs:
+  qcom-sm7250-tlmm-state:
+    type: object
+    description:
+      Pinctrl node's client devices use subnodes for desired pin configuration.
+      Client device subnodes use below standard properties.
+    $ref: qcom,tlmm-common.yaml#/$defs/qcom-tlmm-state
+    unevaluatedProperties: false
+
+    properties:
+      pins:
+        description:
+          List of gpio pins affected by the properties specified in this
+          subnode.
+        items:
+          oneOf:
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|14[0-5])$"
+            - enum: [ sdc1_rclk, sdc1_clk, sdc1_cmd, sdc1_data, sdc2_clk,
+                      sdc2_cmd, sdc2_data, ufs_reset ]
+        minItems: 1
+        maxItems: 36
+
+      function:
+        description:
+          Specify the alternative function to be configured for the specified
+          pins.
+
+        enum: [ gpio, adsp_ext, aoss_cti, atest_char, atest_tsens,
+                atest_tsens2, atest_usb, aud_ref, cam_mclk, cci_async,
+                cci_i2c, cci_timer0, cci_timer1, cci_timer2, cci_timer3,
+                cci_timer4, cri_trng, cri_trng0, cri_trng1, dbg_out, ddr_bist,
+                ddr_pxi0, ddr_pxi1, ddr_pxi2, ddr_pxi3, edp_hot, edp_lcd,
+                gcc_gp1, gcc_gp2, gcc_gp3, gp_pdm0, gp_pdm1, gp_pdm2, gps_tx,
+                gps_tx_mird, ibi_i3c, jitter_bist, ldo_en, ldo_update,
+                lpass_slimbus, m_voc, mdp_vsync, mdp_vsync0, mdp_vsync1,
+                mdp_vsync2, mdp_vsync3, mss_lte, nav_gpio, nav_pps_in,
+                nav_pps_out, pa_indicator, phase_flag, pll_bist, pll_bypassnl,
+                pll_clk, pll_reset, pon_beamer, pri_mi2s, pri_mi2s_ws,
+                prng_rosc, qdss_cti, qdss_gpio, qlink0_enable, qlink0_request,
+                qlink0_wmss, qlink1_enable, qlink1_request, qlink1_wmss,
+                qua_mi2s, qup00, qup01, qup02, qup04, qup05, qup10, qup11,
+                qup12, qup13, qup14, qup15, sd_write, sdc40, sdc41, sdc42,
+                sdc43, sdc4_clk, sdc4_cmd, sec_mi2s, ter_mi2s, tgu_ch0,
+                tgu_ch1, tgu_ch2, tgu_ch3, tsense_pwm1, tsense_pwm2, uim1_clk,
+                uim1_data, uim1_present, uim1_reset, uim2_clk, uim2_data,
+                uim2_present, uim2_reset, uim_batt, usb2phy_ac, usb_phy,
+                vfr_1, vsense_trigger, wlan1_adc0, wlan1_adc1, wlan2_adc0,
+                wlan2_adc1 ]
+
+    required:
+      - pins
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    tlmm: pinctrl@f100000 {
+        compatible = "qcom,sm7250-tlmm";
+        reg = <0x0f100000 0x300000>,
+              <0x0f500000 0x300000>,
+              <0x0f900000 0x300000>;
+        reg-names = "south", "west", "east";
+        interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
+        gpio-ranges = <&tlmm 0 0 146>;
+        gpio-controller;
+        #gpio-cells = <2>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+        wakeup-parent = <&pdc>;
+
+        qup-uart12-state {
+            pins = "gpio49", "gpio50";
+            function = "qup12";
+            drive-strength = <2>;
+            bias-disable;
+        };
+    };
+...
-- 
2.56.1

