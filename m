Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264560;
	b=ifK24aZ5FVIZncl5sHTPL/I4ZdynPac1Z4DFnBtDelQ617wwmBJjvuNqemLh9Z4xZfp2
	 LmqUyNP9UXH4CS6EKsc9hs/Rn3/e0S013opFnCGr+XDzYj0iD5TfUO7fPLDMGNtbuLiXh
	 /49YujgJym24/hHQw8k5rkBcgafk7aqzV4j6HGOuGrBt2gZ6ZCuCMdUh0D1q/ep/JQUvo
	 7IBBEsPtO1M44VH+ipp8bpe3/NGz5VzQTouMbFLO+YuDEGIftE8mk+uB/BDVavWzHLYOj
	 vkqNwe8UD4fWZt5bBtf//PZFqm1ti541bh1+zuwa6UW4G0UF9/6SB0KrW7AbKAsSGcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264560;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=h42TRw4dKJ99OTF2wDFQgGqF3amA2CyDX3k8rthgIFs=;
	b=tnKlChDataWSwRuXc94tWp8FRcB2hV1yGyi1VRNx/AwzI3V4d4g6tmFcpjcUOVzyf9Bd
	 JToO935LtF4snLnwbxI2Z1qEfu7RCBa7Ufd1g+KJD7pkkIK5of+tLhQNM0VVub0Gyn5Bc
	 +x/xZZMr+QTKDN5icn4eJ8Hiptpi8Cw7+6hhsILjrH8z0PSjhbYPrF0mkg8YvgUigkG/g
	 eRqGkVx9GCmf0DS0IaYCjDeo6E/c7AqkhClBPvh83wiQ21DkSfWGDG13Xz1eu41ykuBMt
	 Y4APCGqDkJ36LL4TurUaPlPimvah4wy/Hz/63q8sm7X05Y23zamR6SnvVotC4QMrfzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FvJ6MGWZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA24606A327;
	Mon, 14 Dec 2026 16:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA24606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FvJ6MGWZ
ARC-Seal: i=1; a=rsa-sha256; t=1797264548; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=MSHaiK0f7MKAOeqOKkcj2vWYZNCN9IH91cUmG+xcrUbXGL6UpdBZxP6KECGwE9aQD2+Ap1ifZPOLSvZmdNNvilbODV1l9QMDcrGFeAhqKzzapnp8wTFicI07g0CgmQc5uL9QIXWl8oOVTOWMFQEV8lyhii1iA4tY4TIdlIiBI6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797264548; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=h42TRw4dKJ99OTF2wDFQgGqF3amA2CyDX3k8rthgIFs=; 
	b=WBqQ35CH0l6gee+7c3zWngj6hR8ci57/hTcVy9iCeM0rgwtVts3TkRECWZoegOEuhzchuRtfESP4E36QcjMKnp8Ua19mG3+QQWOmkoq/YeHpsjnEyXxizoyIugYx8Nw9X6eU3DSba3hC5AcMTb0u1ac/b42LetF1qzOGLwGMb84=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=FvJ6MGWZbmVie13VWCVQLYsRK+9q5G7D/k7tkeQbF/4PGa7fOwFUFoIlqV25U/skNpiQXSll0seMXrnLfIaFtRZSddhnk6SeitepF3hj3f1RpkaFoMgVGE1hbz3QWDphGjL8O1a2IknTwZtFqPCst+MmD/pPPgGPFcg6QzcJMac=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=h42TRw4dKJ99OTF2wDFQgGqF3amA2CyDX3k8rthgIFs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797264548007279.3216531042158;
	Mon, 14 Dec 2026 21:39:08 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 16:08:56 +0000
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: document the Camano Top Level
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
Message-Id: <20261214-camano-pinctrl-v2-1-bbc722e61a6b@inferno0230.in>
References: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
In-Reply-To: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
To: Bartosz Golaszewski <brgl@kernel.org>, 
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
index 000000000000..8c65ed749f09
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
+                uim0_data, uim0_present, uim0_reset, uim1_clk_mir_a,
+                uim1_clk_mir_b, uim1_data_mir_a, uim1_data_mir_b,
+                uim1_present_mir_a, uim1_present_mir_b, uim1_reset_mir_a,
+                uim1_reset_mir_b, usb0_hs, usb0_phy_ps, vfr_0, vfr_1,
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

