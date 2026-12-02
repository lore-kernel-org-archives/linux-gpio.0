Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221016;
	b=fJXM0R4Ttnb+Mbn5N4/u2ijLN7TTezkSA/u/YYFnNAlKIP/tWm3EHi3G7STryydrLmvM
	 gEx8eFyY9VCwKmqE2Rv8RsLA3rgSIX5hMFRd4C1BwGW2+ny74mf9T4uAM5RDHoU8bWvnv
	 sUKmhL+5NR2HmCx/qy0BSXM8GxVQskR+3427T3SpMbUAvBZghpw+5R9F1+iTjKuN3tQsn
	 IB1dxpIh3cRPgNS4DipXm/aD2BaNKVi5xEixig1YipZNNEoPb0zWCJCAftOddsg2Px1dK
	 J6HLlpi1cV6wG3V0Dxdq31n1nf99Xus5nrTurqhwtwNwba/AEPpKSaUA6oQ15bNmiNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
	b=OHedSVhE2CVUukssbLeEZJ3lFV9Y5BAqYC6G966D4J5q4KWhLzOneEBTD+nrzuw4U27l
	 hoOrV4bVs9Au2pGA9UC7FlnV9YdrWUGWIe0/oQj8ntr0tq2ppqU3QKI8QrqSDWOmEzOwI
	 KA79WMyBRCLZh4yRGq6zpeER3OYT2o23q/JYRTYFtLigPupvnQ4pmtkAloiyxnMmsehpy
	 81Q2lsjLXHo9YVOj/UH0Lmo50NaheSBvOr2i0RqLowwZ56yxx9Z3iIWATdZqPz6c5ys+X
	 yI58y6GbRtbyv7oYn/yirtCHVusIgqO/+MlD+q8ST6Saf7O9TaHTDv9bQteX5mjUyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMInoCcw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LqKyrBO+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D138B606A6A7
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 14:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D138B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMInoCcw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LqKyrBO+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAe4Z361318
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 14:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=49YFlJIWuss
	tvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=; b=BMInoCcwPdUQZQ0A3S8K1lyPyV7
	kq2WqYjQrz1U+y9phgInEFoU7GSDmzEykqGPJLdO67Ds08EZ0qpDPggL6ye+DJ1s
	/MrDST944BsiJCVVSs4auTpbbJFF3LaWBcEsqrucO8Wch00SYdTBOZ8b8RktRSTe
	ZnOwUmkDWpsF4y+IRoPupceUC8PK3uk1NSpZG71AdiZkMS3vuVX4wE7PAljSgCF2
	V6RjQKJav4YB/wkrhxwSeq0YJZyNheATbe6vTrk+z2iF/SpXecG5+5KrmuMR0AE0
	HBYfTbRP3BJtYXIYyBKKllINuay1oIStS68g3d5aD3wUzLitkcyXGcoruGA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y0eqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 14:16:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso120369385ad.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 06:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221014; x=1796825814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
        b=LqKyrBO+tI990L1moeIA8dTun1V4Rr/lAy8J8CqVlfxycmok0vfHKFB3NYBBxyGD3Q
         Zdoo0sMykHxYOA7Nh1SHqL+mgH/y9fW7OcLfiMLI4PdepCL0XH3D1mXW+r64KeXs8Y+S
         Hr/gOTXYLSs+vXGlJsLlqM0IPf5gFryds+upshvt1929Mv3MDM/yB52RYWclZVMHRXOC
         gnNEVtc1cZb8VIC3UwWMW1ZFC1pDfzzma/TN7ba3QC3DjV+djTfJOn0sjCpndi+DyOz6
         IpCMsx82dc1CsYxY4RoXe00q7XjZijgrp9sR/ZaQyqDbTIK5nh6xdWPq+Y/eWHgUJE1b
         7s8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221014; x=1796825814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
        b=iKd6mAagqT54fskS4DEC0ADEqZrrSqT7QxKK/JT9Zz3cFCyvfW8OvZFmd9dx0BZrQN
         6fIVNrUBjF7H2fIUPmW4mG07OkVN6rmLpgTSfxhCBmNI7jYblYpQHpoaUxz8gfbCCqmb
         kzbmuFpzxjBUZuvTwUZ6MQM0P6Gcyj1yFFFrtwClwcE58J2oyxTpq9Dl901oaeEGLtTg
         g9HegrA32Cv3GDPy4m7m8a21LD9LDCrxgX+SNkR07IE/Tchlgd4sAqef+UEfxShL3tn/
         HFRvCU9Fic6lquqQ6s0/fQzmCEwyEPVZ0yvlFV2ANw0sIQENAmWPNzvmnPzWXiNFbH09
         1WTw==
X-Forwarded-Encrypted: i=1; AL+hErHpxbz5dPgvlU1O407VFbuNcl1b/WoIIDlIZ+nEhdE/H91pX7Z9lv9P8CGRbUsyjJPqRRyx4ygOYik8@vger.kernel.org
X-Gm-Message-State: APuU4Z8DFrN3L0zf5n9ea4m4nOYG3cCPSyFsuR+eTPP9IrtYCll/zYOb
	Yvqo0cRmzssxuP3o/d/b4D3JYdzLrsEj1aBInkOLA/Nmt/807a1zL4ZiJHcSyMOZx8K1yOxv6Wo
	Xgf7lpl1Bg5UKDEbZv1P3nBO7KAjfVHEQ6VXIPkZuTYXjGK9gePbBveTUyv/CgBeB
X-Gm-Gg: AZFdTZeaxgsbozwSpYsytFqvtoaSFRiYgA7tVRfOFyqpXqsXgU+XTLepmaJ/x7cWUF9
	42B9XVmXlQX6QbL36J/FtzQnI/e0KhLUGzBDju7/BsrkoVGIsgzIpYLdyK1Yzcza+Zy9n4zbTT8
	ZXTRZjBumxC+kdRvPSbFXP6x86yVUzcwlE+00i/M5hr58JNF9yWI2NKmIfcvKQvQDwXicAL3EO2
	Al1J5F79stVk8ZXkd1CSbB+XhRd9sr6AVDmy7If5hWyVEtjTqvqwP9P8F1Jb5WuB+hCwzV/ragO
	UXUXB26EEH/qzOloAMnDjdu3/d2yeUCKwNbwxvmtLBnqiWkMfRPuL6txF1bZBfyuf6xPEUSGaZJ
	ug1T2gAOvRU4xKVkRPbL8GTNMyv/izDs43+uczYkw12UTFunZGVVAfgXPvrzYfNbus3kjFmzSJ4
	MUn4nmuqR/VagakYbvJkNHyP7yW75mu/HuE5Sg1bPeJ/DZsVPbSuIzkrU=
X-Received: by 2002:a17:903:19cb:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f03f1c007dmr446404385ad.37.1796221013527;
        Wed, 02 Dec 2026 06:16:53 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f03f1c007dmr446404175ad.37.1796221013040;
        Wed, 02 Dec 2026 06:16:53 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm54505545ad.61.2026.12.02.06.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
Date: Wed,  2 Dec 2026 19:46:42 +0530
Message-ID: <c4cf2f1fa386fb5ad4d58ecd87882579b336ecff.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 4mWEvCEUK5ipQOIo-8pr_Jxhgx72QATU
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b102856 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=RS--hHaVoNrYE_hnkMsA:9 a=uG9DUKGECoFWVXl0Dc02:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXynwps/7Kg0Qi
 dzcs0d8nImQXyI41EE5HxgvSw/BSX35ovJpCCMNVTdCxGKRbOgkWNO5JVHGH7Bnyfp9A36Kw7Wc
 704ZgRk27y3UMfZedzio7FgTZEU8zaL7Glu7x2mBAvyUJmdqtLtdBOGLgj9b/aIwjye2d6umIZn
 bxMr5MblhOOesMINXmkChrgyPcK/DOcSjIzzsn0/vMe9/FKztoWrhW6tIa7UQlAiycZVdyNLr68
 dU7assWhA+82Xpimpu9OOM/xMmbUAJgd3IzKgn2koh190LrfwLyTP63XOlXyplNvwsaDWtsR3Y9
 bR/6Sh9YGiDjqYIe4xmZkb+698ewMbxcKn9w0RaEwjCvOZTZrTnQrFTF5+ogeeIjLtDFfoC9bHb
 A+ii1y6mcMqfMjU28drIQrX1cIAFpjvOV1KiJc5NrrEI07reCB17bMt9DmZsCMN4DVEuyFIrMx8
 jtq/fjCdMJeLWeiiehA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX+KJrpBrdylkw
 fQ7XaLLhyBRbojaOXDZ0UMOtFD6p/FjAzpvBuLTrZF637PACcR5Q6cF2fvaqXt74/JvTpCqt4v+
 NTvHdPIPdO4Ux338layb8FTyaI+LeIo=
X-Proofpoint-GUID: 4mWEvCEUK5ipQOIo-8pr_Jxhgx72QATU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Add device tree bindings for TLMM pin controller found in Qualcomm
Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 .../bindings/pinctrl/qcom,seca-tlmm.yaml      | 135 ++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
new file mode 100644
index 000000000000..be683e31332b
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
@@ -0,0 +1,135 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/qcom,seca-tlmm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. Seca TLMM block
+
+maintainers:
+  - Yadu M G <yadu.mg@oss.qualcomm.com>
+
+description:
+  Top Level Mode Multiplexer pin controller in Qualcomm Seca SoC.
+
+allOf:
+  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
+
+properties:
+  compatible:
+    const: qcom,seca-tlmm
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  gpio-reserved-ranges:
+    minItems: 1
+    maxItems: 90
+
+  gpio-line-names:
+    maxItems: 181
+
+patternProperties:
+  "-state$":
+    oneOf:
+      - $ref: "#/$defs/qcom-seca-tlmm-state"
+      - patternProperties:
+          "-pins$":
+            $ref: "#/$defs/qcom-seca-tlmm-state"
+        additionalProperties: false
+
+$defs:
+  qcom-seca-tlmm-state:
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
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-7][0-9]|180)$"
+            - enum: [ ufs_reset ]
+        minItems: 1
+        maxItems: 16
+
+      function:
+        description:
+          Specify the alternative function to be configured for the specified
+          pins.
+
+        enum: [ gpio, aoss_cti, atest_char, atest_usb20, atest_usb21,
+                aud_intfc0_clk, aud_intfc0_data, aud_intfc0_ws, aud_intfc10_clk,
+                aud_intfc10_data, aud_intfc10_ws, aud_intfc1_clk,
+                aud_intfc1_data, aud_intfc1_ws, aud_intfc2_clk, aud_intfc2_data,
+                aud_intfc2_ws, aud_intfc3_clk, aud_intfc3_data, aud_intfc3_ws,
+                aud_intfc4_clk, aud_intfc4_data, aud_intfc4_ws, aud_intfc5_clk,
+                aud_intfc5_data, aud_intfc5_ws, aud_intfc6_clk, aud_intfc6_data,
+                aud_intfc6_ws, aud_intfc7_clk, aud_intfc7_data, aud_intfc7_ws,
+                aud_intfc8_clk, aud_intfc8_data, aud_intfc8_ws, aud_intfc9_clk,
+                aud_intfc9_data, aud_intfc9_ws, aud_mclk0_mira, aud_mclk0_mirb,
+                aud_mclk1_mira, aud_mclk1_mirb, aud_mclk2_mira, aud_mclk2_mirb,
+                aud_refclk0, aud_refclk1, bist_done, ccu_async_in, ccu_i2c_scl,
+                ccu_i2c_sda, ccu_timer, dbg_out, dbg_out_clk, ddr_bist_complete,
+                ddr_bist_fail, ddr_bist_start, ddr_bist_stop, ddr_pxi, dp_rx0,
+                dp_rx00, dp_rx01, dp_rx0_mute, edp0_hot, edp0_lcd, edp1_hot,
+                edp1_lcd, edp2_hot, edp2_lcd, emac0_mcg, emac0_mdc, emac0_mdio,
+                emac0_ptp, emac1_mcg, emac1_mdc, emac1_mdio, emac1_ptp,
+                gcc_gp1_clk, gcc_gp2_clk, gcc_gp3_clk, gcc_gp4_clk, gcc_gp5_clk,
+                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, jitter_bist, lbist_pass,
+                mbist_pass, mdp0_vsync_out, mdp1_vsync_out, mdp_vsync_e,
+                mdp_vsync_p, mdp_vsync_s, pcie0_clk_req_n, pcie1_clk_req_n,
+                pcie2_clk_req_n, pcie3_clk_req_n, phase_flag, pll_bist_sync,
+                pll_clk_aux, prng_rosc0, prng_rosc1, pwrbrk_i_n, qdss, qdss_cti,
+                qspi, qup0_se0, qup0_se1, qup0_se2, qup0_se3, qup0_se4,
+                qup0_se5, qup1_se0, qup1_se1, qup1_se2_01, qup1_se2_23,
+                qup1_se3_01, qup1_se3_23, qup1_se4, qup1_se5, qup1_se6,
+                qup2_se0, qup2_se1, qup2_se2, qup2_se3, qup2_se4, qup2_se5,
+                qup2_se6, qup3_se0_mira, qup3_se0_mirb, sailss_ospi, sdc4,
+                sdc4_clk, sdc4_cmd, smb_alert, smb_alert_n, smb_clk, smb_dat,
+                tb_trig_sdc4, tmess_prng0, tmess_prng1, tsc_timer, tsense_clm,
+                tsense_pwm, usb0_hs, usb0_phy_ps, usb1_hs, usb1_phy_ps, usb2_hs,
+                usxgmii0_phy, usxgmii1_phy, vsense_trigger_mirnat, wcn_sw,
+                wcn_sw_ctrl ]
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
+
+    tlmm: pinctrl@f100000 {
+        compatible = "qcom,seca-tlmm";
+        reg = <0x0f100000 0xc0000>;
+        interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
+        gpio-controller;
+        #gpio-cells = <2>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+        gpio-ranges = <&tlmm 0 0 181>;
+        wakeup-parent = <&pdc>;
+
+        qup_uart15_default: qup-uart15-default-state {
+            pins = "gpio147", "gpio148";
+            function = "qup2_se2";
+            drive-strength = <2>;
+            bias-disable;
+        };
+    };
+...
-- 
2.43.0

