Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820411;
	b=QpLo+6ZwV7hnn0SWa4ZRNfZLJ7IeAlP39tJQ18a0pjVslCDyQ3XOmYoXomj3QIR8HFmi
	 ur5yLJYA3dXUGTZ+GU/9Q0R+j3SKw4k/VjKJJZLHOdNRPi6ApmksQr7sgJ9ILSeD4ASe2
	 6zz2I+1lwK6031qri+zzsUJ9JrdLs3Hl/d6JIpiNSbnCr6OtQ3O1juH0vxGftKIxXq8XK
	 /K+ZPs+y8aZJJG39QvdzATzwHKCndaZc8Wp76gZGDvd7jMQTKqSEi8U42T7JS3csfNdwL
	 wJ4w2SA6Qn/f9CzwxYggSmKEVqpBROrj7lsjOtvxHVncRlCMEfws5wOLEAVBXi6+ldQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820411;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vk2ahsh5bbkxW2dhBCkzXjxnRFYGvMD8wkrGByQDTrg=;
	b=4KD/YErXceQJKuIxIGwj/uPEzqBX5WYIhw7Awzme1uza9+/I7mohTvkBWA11eBnDQWO+
	 kMz1xdIL8xiB6B7+3BNecq/Of5MN6rHa0QPdKRYYDpKCF9J+l3huvLjkpN9waZeYAlTmr
	 lOx7q33IPnG3a4vK5wOzko8ZBi3RhFQGGjzWqEUkhAGWmbXStHWwUAHW7vbAkJGFAsD9F
	 d4L09eWrWDvBZfvqm/SafuUhXdLzXJcl7+VPdL9yorhls/MgOwiK0A9C2/hUedX5s5LLM
	 n8OJIXSdgYsf69NZS3xFxZpPdDIG/uoU78m0iex0bweew4d7Ig+zNYUe/bhTD29xP6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46060606A68E;
	Mon, 21 Dec 2026 02:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46060606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id D77A5819;
	Mon, 21 Dec 2026 08:03:22 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Date: Mon, 21 Dec 2026 10:31:53 +0800
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: Add Qualcomm Netrani TLMM
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-netrani-tlmm-v2-1-c09be3da8a5d@krgm.moe>
References: <20261221-netrani-tlmm-v2-0-c09be3da8a5d@krgm.moe>
In-Reply-To: <20261221-netrani-tlmm-v2-0-c09be3da8a5d@krgm.moe>
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 SignKirigami <prcups@krgm.moe>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5502; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=wcFq37qlhPLPOeS7VGpLiUBytS12tMAx+r9etXfHGag=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrKI+rFu1GGYooozFZb+1EopJ/PhHyCopCxWlGu
 AAcgwULsX6JAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCayiPqxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmMy9QwAitK9t3uuoTVC1sTRHuo+Q9bYr3ikU0s
 U4Q+4Qn5XlONTBxW6i3Rra7rUPvENmQ/O8tTPeXEwDuNpFhKSGLFF+3h95z4vP4ZYkKQWxNJtRV
 13PkMSmIGPIBtRnGuNRGU5jK2/I79ScpyzvWzoYfQyaoS47y84BulBahef5I9MI2csAZyBDdoXq
 y2qc48xZfeRAtDUjoHIn38lMGQUrICh4MYz0Mn+SoqI/zq/QeYp0iVLONRHNr6L43ubM0t8e9Ob
 VUH2E/Zz+ZidCTtX1FBIubUdxYUtgoivclNk/oMb0EiRFZus3/pKP5TuW3AJ3wzsSzJ9SF4i2f0
 1ywVDuwOJVUxaPd51pp/ieUxnpJJZLguM/1v7AmF60eeZJRpY/Mbd091DBjEvqcu6VzMEPlfU4j
 BHeA6iciILBb1FhCK4aMzlnn88r4fGXM9anizX6h0tC3x4lEUqWThZoMCqzd5YczYrVnC4BN335
 XEE1sM0QP5xf6Ww1U+8GJeS8Od//93h
X-Developer-Key: i=prcups@krgm.moe; a=openpgp;
 fpr=520A5276CE39DC51D354D0515D1D389B76BA6263

Describe the Netrani top-level pin controller, including GPIO,
peripheral mux functions, eGPIO selection and dedicated SD/UFS pins.

Signed-off-by: SignKirigami <prcups@krgm.moe>
---
 .../bindings/pinctrl/qcom,netrani-tlmm.yaml        | 144 +++++++++++++++++++++
 1 file changed, 144 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,netrani-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,netrani-tlmm.yaml
new file mode 100644
index 0000000000..53b14ee08e
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,netrani-tlmm.yaml
@@ -0,0 +1,144 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/qcom,netrani-tlmm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. Netrani TLMM block
+
+maintainers:
+  - SignKirigami <prcups@krgm.moe>
+
+description:
+  Top Level Mode Multiplexer pin controller in Qualcomm Netrani SoC.
+
+allOf:
+  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
+
+properties:
+  compatible:
+    const: qcom,netrani-tlmm
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  gpio-reserved-ranges:
+    minItems: 1
+    maxItems: 71
+
+  gpio-line-names:
+    maxItems: 141
+
+patternProperties:
+  "-state$":
+    oneOf:
+      - $ref: "#/$defs/qcom-netrani-tlmm-state"
+      - patternProperties:
+          "-pins$":
+            $ref: "#/$defs/qcom-netrani-tlmm-state"
+        additionalProperties: false
+
+$defs:
+  qcom-netrani-tlmm-state:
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
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|140)$"
+            - enum:
+                - sdc1_clk
+                - sdc1_cmd
+                - sdc1_data
+                - sdc1_rclk
+                - sdc2_clk
+                - sdc2_cmd
+                - sdc2_data
+                - ufs_reset
+        minItems: 1
+        maxItems: 36
+
+      function:
+        description:
+          Specify the alternative function to be configured for the specified
+          pins.
+        enum: [ gpio, pcie0_clk_req, qspi0, qspi1, qspi2,
+                qspi3, qspi_clk, qspi_cs_n, atest_char, atest_usb0,
+                audio_ref_clk, cam_mclk, cci_async_in0, cci_i2c, cci_timer,
+                cmu_rng, coex_uart1_rx, coex_uart1_tx, cri_trng, dbg_out_clk,
+                ddr_bist, ddr_pxi0_test, ddr_pxi1_test, dp0_hot_plug, gcc_gp1_clk,
+                gcc_gp2_clk, gcc_gp3_clk, gp_mn, gp_pdm_mira, gp_pdm_mirb,
+                grfc0, grfc0_mira, grfc1, grfc2, grfc3, grfc4, grfc5, grfc6,
+                grfc7, grfc8, grfc9, grfc10, grfc11, grfc12,
+                host2wlan_sol_mira, host2wlan_sol_mirb, i2s0_data0,
+                i2s0_data1, i2s0_sck, i2s0_ws, ibi_i3c_qup0, ibi_i3c_qup1,
+                jitter_bist_ref, mdp_vsync0_out, mdp_vsync1_out, mdp_vsync2_out, mdp_vsync3_out,
+                mdp_vsync_e, mdp_vsync_p, mdp_vsync_s, nav_gpio0, nav_gpio1,
+                nav_gpio2, phase_flag, pll_bist_sync, pll_clk_aux, prng_rosc,
+                qdss_cti_trig0, qdss_cti_trig1, qdss_gpio, qlink0_enable, qlink0_request,
+                qlink0_wmss_reset, qlink1_enable, qlink1_request, qlink1_wmss_reset, qup0_se0,
+                qup0_se1, qup0_se2, qup0_se3, qup0_se4, qup0_se5,
+                qup1_se0, qup1_se1, qup1_se2, qup1_se3, qup1_se5, rffe0_clk,
+                rffe0_data, rffe1_clk, rffe1_data, rffe2_clk, rffe2_data,
+                rffe3_clk, rffe3_data, rffe4_clk, rffe4_data,
+                sd_write_protect, tb_trig_sdc1, tb_trig_sdc2, tgu_ch0_trigout,
+                tgu_ch1_trigout, tgu_ch2_trigout, tgu_ch3_trigout, tmess_prng,
+                tsense_pwm1_out, tsense_pwm2_out,
+                uim0, uim1, usb0_hs_ac, usb0_phy_ps, vfr_0_mira,
+                vfr_0_mirb, vfr_1, vsense_trigger_mirnat, wlan1_adc_dtest0, wlan1_adc_dtest1,
+                wlan2_adc_dtest0, wlan2_adc_dtest1, egpio ]
+
+    required:
+      - pins
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    tlmm: pinctrl@f100000 {
+        compatible = "qcom,netrani-tlmm";
+        reg = <0x0f100000 0x300000>;
+        interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
+        gpio-controller;
+        #gpio-cells = <2>;
+        gpio-ranges = <&tlmm 0 0 142>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+
+        gpio-wo-state {
+            pins = "gpio1";
+            function = "gpio";
+        };
+
+        uart-w-state {
+            rx-pins {
+                pins = "gpio23";
+                function = "qup0_se3";
+                bias-pull-up;
+            };
+
+            tx-pins {
+                pins = "gpio22";
+                function = "qup0_se3";
+                bias-disable;
+            };
+        };
+    };
+...

-- 
2.56.1

