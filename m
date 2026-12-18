Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595301;
	b=FMT+mysHE0S3/dnGD14JeZFqvC1I4TDNfj+7CYNVKtE03+pSfBYUIocAeJo5/v8WI7Tt
	 XdvHc3FNckeoCGeduC8SRjYxMzroxxKgrJw8NHrgEb9oeNlCiBgiWemE95H9HiKMM0L8M
	 ZWpxEXhvedygmg/rtqykedmHFpIVR42lqlq2dkf9jlfP1OEBVu5LKPY+3nV8HPaFmr+OV
	 2XC6Iy5BMqPo+mSgfnovbNsXPSCrnVV3JOYqt81xEW730ZrWOyOA+qMVZzp+3T7lE2DWq
	 TniAFlW2WCghJqLSQIdQmpkh/N9YcASsfKmORtDWpEp/v0UH1LZaJrfgajRCf1CXxSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595301;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=SYMbFOmd9uPqbXfdhlK1jtaVKWxAc38akdMsEFgaXdY=;
	b=iFiKFWEqMSJyJUE6FPGw3a5XwlRXWiJl0m+zG0G2X5NYSfRnueK4OA6zcnJwnPv4OVXc
	 1yg6NAdbPc/AGFPIszkx4PFxNiLgAqTzqSWIApTkJXwnPJ8xxZbhokcdclWwqFe+W3u7/
	 6ti4+40aM1nI2oKqMtIPo2jT4a69joTHGv+5lEJ6Qciw7W65JLrMPkIgctKUP7FR5YKbf
	 PShHBR40g8ORJK2CIVHBNhe+oGT1Qq/1xxUPM3bhZabtENAQiaVKxC0SIIFQtjAijWO2M
	 d9Fj6fxETBz8DuhLG7M6vVq+Dy+l1LHtravQyrtn4OT7ZNi82rvBunNpVUrmE7RQKwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="G9bIl5j/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF5F606A32D;
	Fri, 18 Dec 2026 12:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=G9bIl5j/
ARC-Seal: i=1; a=rsa-sha256; t=1797595288; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=blCvb9/x45lC5dBEdqRiYD7ELbDz/AGWy7Nfr8uhDVAxYCMi0RXaHIU/5rTwKf/XZuyuQsJE9pkn2PmI+HUb5+Q1r/yNGS45mr6mIraZCgptfJntvj/Yjz7eOaphXgGfi4nSl2hlZRvKMQmJDSC8un2YKpOefmIuoJTMMfGDAWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797595288; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SYMbFOmd9uPqbXfdhlK1jtaVKWxAc38akdMsEFgaXdY=; 
	b=SSQGIGvBTn8vM9oM53wtHs98D3J/pjapeVvqUN3lgFTF0oLcf00nY/eD+oBS3EkjIyRRdl3v0WckLgTrqhASBuiJBHUwIHhU704Ox0etl56uxFvkQc30b3WTDn2lCq0rkch2CW5nxg11qPF5FlsCZoVY9ELN1PU5DoWYv3morDw=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=G9bIl5j//RCw2pW9xkQNyyJhM7uS+r08u/3XkH+ChFAXngJNd4gdgfYCx4eUce4c71dwAgymFGOnzzYD8q1/V7XUAytyYp3ZHxqOoDR/cFqC4apPu80Ys5InBXASb7Dl9TNxbhPLNYb/LI9b0bUK7zkn90755RJ8coR79Wz05bc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=SYMbFOmd9uPqbXfdhlK1jtaVKWxAc38akdMsEFgaXdY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 179759528581475.35386107130523;
	Fri, 18 Dec 2026 17:31:25 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:01:14 +0000
Subject: [PATCH v4 1/2] dt-bindings: pinctrl: document the Camano Top Level
 Mode Multiplexer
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
Message-Id: <20261218-camano-pinctrl-v4-1-11a73b40a6b7@inferno0230.in>
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
In-Reply-To: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
To: Konrad Dybcio <konradybcio@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Top Level Mode Multiplexer on the Camano Platform.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 .../bindings/pinctrl/qcom,camano-tlmm.yaml         | 131 +++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,camano-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,camano-tlmm.yaml
new file mode 100644
index 000000000000..81cd38808113
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,camano-tlmm.yaml
@@ -0,0 +1,131 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/qcom,camano-tlmm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. Camano TLMM block
+
+maintainers:
+  - Aditya Choudhury <mail@inferno0230.in>
+
+description:
+  Top Level Mode Multiplexer pin controller in Qualcomm Camano SoC.
+
+allOf:
+  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
+
+properties:
+  compatible:
+    const: qcom,camano-tlmm
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  gpio-reserved-ranges:
+    minItems: 1
+    maxItems: 84
+
+  gpio-line-names:
+    maxItems: 167
+
+patternProperties:
+  "-state$":
+    oneOf:
+      - $ref: "#/$defs/qcom-camano-tlmm-state"
+      - patternProperties:
+          "-pins$":
+            $ref: "#/$defs/qcom-camano-tlmm-state"
+        additionalProperties: false
+
+$defs:
+  qcom-camano-tlmm-state:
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
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-6])$"
+            - enum: [ ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data ]
+        minItems: 1
+        maxItems: 36
+
+      function:
+        description:
+          Specify the alternative function to be configured for the specified
+          pins.
+        enum: [ gpio, aoss_cti, atest_char, atest_char_start, atest_usb,
+                audio_ext_mclk0, audio_ref_clk, cam_mclk, cci_async_in0,
+                cci_i2c_scl, cci_i2c_sda, cci_timer, cmu_rng, coex_uart1_rx,
+                coex_uart1_tx, cri_trng, dbg_out_clk, ddr_bist_complete,
+                ddr_bist_fail, ddr_bist_start, ddr_bist_stop, ddr_pxi0,
+                ddr_pxi1, dp0_hot, edp0_hot, edp0_lcd, egpio, gcc_gp1, gcc_gp2,
+                gcc_gp3, gp_mn, gp_pdm_mira, gp_pdm_mirb, grfc, host2wlan_sol,
+                i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws, ibi_i3c, jitter_bist,
+                mdp_vsync, mdp_vsync0_out, mdp_vsync1_out, mdp_vsync2_out,
+                mdp_vsync3_out, mdp_vsync_e, nav_gpio0, nav_gpio1, nav_gpio2,
+                pcie0_clk_req_n, phase_flag, pll_bist_sync, pll_clk_aux,
+                prng_rosc0, prng_rosc1, prng_rosc2, prng_rosc3, qdss_cti,
+                qdss_gpio, qlink0_enable, qlink0_request, qlink0_wmss,
+                qlink1_enable, qlink1_request, qlink1_wmss, qspi0_clk,
+                qspi0_cs0_n, qspi0_cs1_n, qspi0_data0, qspi0_data1, qspi0_data2,
+                qspi0_data3, qup0_se0, qup0_se1, qup0_se2, qup0_se3, qup0_se4,
+                qup0_se5, qup0_se6, qup0_se7, qup1_se0, qup1_se1, qup1_se2,
+                qup1_se3, qup1_se4, qup1_se5, qup1_se6, qup1_se7, resout_gpio_n,
+                rffe, sd_write_protect, sdc1_clk, sdc1_cmd, sdc1_data,
+                sdc1_rclk, sdc2_fb_clk, tb_trig_sdc1, tb_trig_sdc2,
+                tgu_ch0_trigout, tgu_ch1_trigout, tmess_prng0, tmess_prng1,
+                tmess_prng2, tmess_prng3, tsense_pwm1, tsense_pwm2, uim0_clk,
+                uim0_data, uim0_present, uim0_reset, uim1_clk_mira,
+                uim1_clk_mirb, uim1_data_mira, uim1_data_mirb,
+                uim1_present_mira, uim1_present_mirb, uim1_reset_mira,
+                uim1_reset_mirb, usb0_hs, usb0_phy_ps, vfr_0, vfr_1,
+                vsense_trigger_mirnat ]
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
+        compatible = "qcom,camano-tlmm";
+        reg = <0x0f100000 0x300000>;
+        gpio-controller;
+        #gpio-cells = <2>;
+        gpio-ranges = <&tlmm 0 0 168>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+        interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
+
+        gpio-wo-state {
+            pins = "gpio1";
+            function = "gpio";
+        };
+
+        qup-uart5-default-state {
+            pins = "gpio22", "gpio23";
+            function = "qup0_se5";
+            drive-strength = <2>;
+            bias-disable;
+        };
+    };
+...

-- 
2.56.1

