Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833718;
	b=Plx9BYOnnEC5XI+ZmDwYrPM7aDONsGzNcw5+sjGJaXvdVy7OHydNGB5Qa0dWBTY8x+OA
	 JIeQ8H6Dg9rQ+rTwAi8vmEICW0pJVuR4Rx4o92LVnJNtgERFhslJt9wcmp94EfSRlNJyE
	 69dutEn69pSrNR4mXUy/UWu74KZ6IkREmBfUUwmfxfg7ct8Lw9smpoqy2g68FAvt4ufSu
	 KI6BAcHo58a8N4wjlnWWBFTbQ2KMmcXQJOpMUS71PRRb78JbFS7KeNgtmneDid3L5ZtS4
	 fzPpH+DMs15BZGNbPWmwcke75EVUkr9WlQk1tTZZs3TwTVhnsgynRe6Wk2efDgMyYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
	b=nQSAbJvray752JP4SPhqM5CsNGf92GRlSysRKylL8HhPeSOicfTYZSGwjMoG7gOKXctJ
	 aIh91mkwc6EmS0NSW5sXgiKStMdBub2J+/3EzzZUgBcYU0dG1fmX93htsdTSSig1k4QXh
	 FQUbmR0mKsYBPcbjk6O0ndmUNbZ/OVsVQAHikmQj2DwqqoUySo/OwS3a3m7yFkxDsra7n
	 B2zIvHjzTtnlBlTft58il8A9rqb1M11iSuZUBhdIrTHv/5LJId3+SvnIluESzs0hiyZNI
	 OkTBS3Dc810yLWqpgcFo42kgOpGM6v8YGEYjpkovMuhO4IZHqa5bFT91quD4CiwZlqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA1D606A334
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA1D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aYbS951298
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=; b=F0a9c1Hslh0IEkg2
	m1RLr6mR/UoC+aKY7Chuz4lWUVq5fPHQinrRcGPdO+llvNkbil2lil6ZRsHj8DXx
	+cQWb72gimOTNx2lJ8ZgJs4D5OrqhozK0OgBXFm1jHCC4vnEaIS/LINcBEWLGBfi
	VLwt7/ZCO/FQhIJVksD9bZakSGFRtaa8WY+vB/+Re87906gSNKPkCtfGRgMRfBmF
	IQdMkWvOqhVCBzr/Vlaiv7b5nbQo+mRUaZkI28/healvLAQAzIhM/1H2fO3sZP5b
	Pho+YHfkRSFRxymY8QivjN4PbhuuvLaaVxTlwon8tjx05feZFpSUmdL4OmfGz5Kv
	ZuZr0Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8msh4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:16 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f59742e5d1so13841915ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833715; x=1798438515; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=ewalbqKRow/s2frpXCWrczOUOBvbaUxqzE4TPOjjM2A6Qhy1AgxlxQeaMPJHIJnQRl
         nIcOhQjTdo7zAyk9mue5N3HMfby9FFSyi0OaVTlW82gv5txlOLLmWTPCiw+FzwGLg1G5
         F2OUb2eB3JinHeKbnXiDJrPOAhQqxyMo0nhtqD/i9G3WkK2WW9Qg6HOtpSWTTjgsYOd/
         z794xbWESwwzLulQvaQ7IXkx2hQIIJYxRdaxbDGO90neaAoa6oN1ZBDB7Kg+6nvwyKUa
         4qJ+nrSeDgxSbGnxLbjCRj7aEb2dOaqWapyUBaenZQoWBKaqlGMoErKfBt+OnRvmCwAt
         wZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833715; x=1798438515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=r4pvmDZ6jxJ1elMBcahyu6B5ik0SeqMwQuIBo/SWNtLWvLwBKotMVfaNFzEh76VFeN
         ivxUxDqi0I+LriZpWRB1piBrCI31ZCJn2oZHsZNbJa0mvm8B7rfHgsDhnGGzMiP1YU1d
         bpl0Kq9KLDJ+dliosOObKig9BzdIcXdFxIlVzQsQidSIgnmD34f78mX20KukN5/b1WBN
         815Uis42905ZsXhgYvSin0eS7jcTyEmIw+Z/KT/CgbARNa8wxJOkvl3Qv+qvfRrbIfMV
         JiCylVHgsYIZcTwRUhONuRluewsMuP/sJbq2PqzUW4fF91sAkEomBP7k2KYQO/FditfZ
         gRJg==
X-Forwarded-Encrypted: i=1; AL+hErFvm+nGWQOcXlYQlUxXQIj/qH6V+DRQjEElLzozkMfmYDHmdUzm3OBSUOX2UpbcZphkKX/fdZEbbuUO@vger.kernel.org
X-Gm-Message-State: AB4q+uGNNmj+fdQ7AMuikC7+dEKfdxhJcdQx5tQvZ1X2Di3ClJ5a6pGO
	f1QmOfnDTNUXj5AAnI/xX9ZY+2elzSchbUDg9suBbnxyqbmPq3HsXauQhKQ/jn0Nut7yJvQa/ox
	789YPRGOc4YjdAS5ZrmLFhQOUIHNV9EolRD9LFxic/5y/hl0N3Y0Imbofesq12OAZ
X-Gm-Gg: AZFdTZfCb+dzQgD84Hrm5DscyNTaQM0DAZPU0nmZO010CSD1jGf5F+cs6jf3ssh7lUO
	JLXOlVexD0MTg6go3Y3fv4zXtUIQrjQkfzkbU9FAM26PleJuZkv2bKctirIOYdtcQ3kSsr81xto
	ZR6hwsizLBnWUbbG9hb7n+esonKE7C6voxMrAMYqF3yvt2cvcApWpCNHZpw5ha0nrqbMFNPYrnv
	TwAzJoBG5VkCKP1B5xPZ1fOgQ53ujO0AE4OUWGtVWXKIEFB4p6/GIyq+HyJHlFQ9sI6ABioAEwZ
	LA7iCgi3H4N/umuBzG91VLEDcKvvDv+WI8LLVki7AHf3z9cG76TB9zMc8PKILGw4ySKOx4cUxxK
	8y9g3I4oQB6J+3Ja/N7EA0y09Edzgtuv6q6ptB5nWuYIHzDjS2yiC+QQ11m34RSxtElWium08Se
	QrMx59nI3Q
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092745ad.36.1797833715337;
        Sun, 20 Dec 2026 22:15:15 -0800 (PST)
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092475ad.36.1797833714841;
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:44:59 +0530
Subject: [PATCH v4 01/14] dt-bindings: clock: qcom: Add PDM GP_MN clock
 divider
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: 3nOaYAo8wQD6XwAaiZIoe-dzTQBzoIb5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXx9gr/EZBWHWX
 BiAf4H/3HYdL0DKQmViksRVHlgv4ziuzuSVXiW7kA3mTLdtIGT1j/t4E86BgxaAeGgzf5H4Z1qo
 CrEhI3IHohAa4GeRZZV8i/37vIgH2WM=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28c3f4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=nhq6iwPr6d6TsRTX7tUA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: 3nOaYAo8wQD6XwAaiZIoe-dzTQBzoIb5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXzhDm+wM55klv
 QaLJjfdZDPSFPy8VlpSFG5mQiL+bLZVBTKqMBtfO8+i9QVp0qdOgd0GAZX1i/Q1H7FUq/Tb8s4Q
 dWUtQpldhx8C3vdW47dmoZbchE7vcajTluEkdKhFIOEsf2rVbCa4c2m03PbDdxL5iYSLu7oIY+3
 qLJmkbDTUZ1XhxNZcmeKYeAF2KRRvatsunZ/a1h2jWN1OUATxlRjahh5juHJjAtDZepqKnavmcE
 OA6YKtuS43ph0Vyg8vYdBHCVFQmOUjiqarW/UmB+dkyz42RslWhZareEPgYZ9aWHqeCWoz2hNpA
 HLqiGdF/57YCLF3FxHTOG8mmYAIcZoXmAYjuom9TKzV6hMm4PzoFKAvcHJc47fEj9zi/IpTNcJz
 lZUWwbg1xTLnEh5QfIX9ciV1w98coaVfU0skXohQwSmK+zJ7oCNTqzshgiyyMbFG5cEC0YpPUBD
 3VNBltiSWJJJ2AzuXFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add device tree bindings for the Qualcomm Peripheral Web's PDM GP_MN
clock divider. The hardware generates a fractional output frequency
from a fixed input clock (typically TCXO4) using the relation
Fout = Fin * (M / N), with duty cycle controlled by a separate D
register. The clock output is routed over a gpio controlled pin.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         | 96 ++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..500be1f6609b529ed79c94cdc8c576bedb37dd24
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,sc7280-gp-mnd.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Peripheral Web's PDM GP_MN Clock Divider
+
+maintainers:
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  The Peripheral Web's PDM GP_MN clock divider receives an input clock
+  (TCXO4) with frequency Fin and generates an output clock with
+  frequency Fout = Fin * (M / N) and a duty cycle controlled by D
+  and routed over a gpio pin.
+
+  The divider is configured using three registers:
+
+  - GP_MN_CLK_MDIV: holds the M value.
+  - GP_MN_CLK_NDIV: holds the ones complement of (N - M).
+  - GP_MN_CLK_DUTY: holds the D value.
+
+  For every N input clock cycles the GP_MN produces M output clock
+  cycles. D is the number of native clock cycles in which the GP_MN
+  output is low, counted over 2^13 native clock cycles.
+
+  Hardware constraints:
+
+    M <= 511
+    N <= 8191
+    N > 2 * M
+    M < D < (N - M)
+    M and N must be coprime (no common divisor)
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,sc7280-gp-mnd
+      - items:
+          - enum:
+              - qcom,glymur-gp-mnd
+              - qcom,hawi-gp-mnd
+              - qcom,kaanapali-gp-mnd
+              - qcom,qcs615-gp-mnd
+              - qcom,qcs8300-gp-mnd
+              - qcom,sa8775p-gp-mnd
+              - qcom,shikra-gp-mnd
+              - qcom,sm8750-gp-mnd
+              - qcom,x1e80100-gp-mnd
+          - const: qcom,sc7280-gp-mnd
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: |
+          PDM XO4 source clock. It is derived from the 19.2 MHz TCXO by an
+          integer divider of 1 to 16 programmed on the parent clock (for
+          example via assigned-clock-rates), giving supported input rates
+          from 19200000 Hz (divide by 1) down to 1200000 Hz (divide by 16).
+      - description: PDM AHB bus clock for register access
+
+  clock-names:
+    items:
+      - const: pdm
+      - const: ahb
+
+  '#clock-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    clock-controller@88d3000 {
+        compatible = "qcom,sc7280-gp-mnd";
+        reg = <0x88d3000 0x1000>;
+        clocks = <&gcc GCC_PDM_XO4_CLK>,
+                 <&gcc GCC_PDM_AHB_CLK>;
+        clock-names = "pdm", "ahb";
+        pinctrl-0 = <&gp_mn_pin_active>;
+        pinctrl-names = "default";
+        assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+        assigned-clock-rates = <4800000>;
+        #clock-cells = <0>;
+    };

-- 
2.34.1

