Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585926;
	b=xd9rdEOW3O73bYtAuatQUyZ14X5NNQlKdc4qCvDIlSDwBOVaGSZcOn5LOhxJ7r1ojosB
	 PepacdKePM6+JRp6uc5DlE6KbQui7tBzseFpguz8phFVYkpD6t+SHU6kSIIykZgreJB5L
	 yOGOHbaG/+UG0sbHNTmq/xcxlqODqf2iEY9C2axPgtkQuVML2RjMhrMCjgG0MzXjqcA+p
	 cZIGUa83YUvzorEg1yG5I0jXM7KAPWbQBkprzDzF1Nn8YUxxD4loBpULK2rnVHsnPiI1H
	 IzQLiX+v96qrr5NEwZN54AfmP/LcdxgE24AZuYc1m6Wu7cnyk0l/uBIR7oCnMDv2fGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585926;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IZs/oltlFfS8EIm4WLdbLbTjpyp9nqJlXWIH7D4GpX8=;
	b=z8+Uufrai32jeyLhftvvB8P3xnQbkbXYTzvZ68ThyNnAuZrxP3mbIL0nCcMJArZQRHFl
	 8KDaTTREi8QOtWRj95MZEarhRyJmx1WXNT02IVU9cnNMYj/4k+Ux46IHJbn9M8OFgFZ1a
	 a5+jRaBf62upMgZmjWNEvLe7bfungV8QW4f1Qb09pfn7pc8jDjI7lWHawFy04lQc67yi0
	 K5++CR2A/DFz68xIL/4KByhgamkJwmnPIphivwADZxDKMv+EY4qETRVPba1n2EaGpr+la
	 ACQlEuPBnm5uEjN6YRap+gG7zTS1p7CjADlePP0kOJff36E9HnAAE0ttdgJTeHgFzQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57A46606A691;
	Fri, 18 Dec 2026 09:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A46606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 48AB4819;
	Fri, 18 Dec 2026 14:55:17 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Date: Fri, 18 Dec 2026 17:23:36 +0800
Subject: [PATCH 1/2] dt-bindings: pinctrl: Add Qualcomm Netrani TLMM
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
Message-Id: <20261218-netrani-tlmm-v1-1-17d3fa056367@krgm.moe>
References: <20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe>
In-Reply-To: <20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe>
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 SignKirigami <prcups@krgm.moe>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5496; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=fqL3Q6GQayPH6IrxWbKfeel8KJoBjofyWIi9aNNDl3M=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrJPu4abtCoOs1J9wlVgaVULGMccaBGIURhDZVh
 sDlPtbM/bGJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCayT7uBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmPE4wv+Nlm3WK2ruRSPJD0lH4sZbX8lKbSk4L8
 dbRln/LBh88HLCvZwV6Y5ZslbG7kNKjMIwSyInx/yNKD7v2u6eVzTQjmg/4aIoBa1nE3ZoLTFYf
 IEECXyeX+ACN20JUu9ssNMstioRCWQ0U/i/bH3OFDQkL7wx1+sGSuonDJPj4oHAvPt/4W1omeQ7
 mwYk6GihbyVnif0fuK7kL8DVyOxBG7LW7SZQHvu86mL00I0IrNaQuEFH/jkOWgBO4gjMCM+TwFC
 KuzMOcpsTCoK5i4ZntFXD/XMzaKL3b8XAO2h9+l/zTIMos/EmfV/ka4bhzpe7M//NOOlmSh1/Ud
 Q805Lqfu/262U/cId4zOwaI1uuLKrd5xvoKePnTqoHz9e4rSdhtbV4eEdRJR2iVjQ+5GiXO9e5f
 vI0YItGozPRuc25c2bLUeXCHksDniazxcRysZX83r69vbKnsYbcwz6133DzQgm+xSPa9TgOu8Ig
 /mNZKyspofSAB3732Sxo4wHDPqfEEoM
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
index 0000000000..10c8ee2928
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
+                audio_ref_clk, cam_mclk, cci_async_in0, cci_i2c, cci,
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

