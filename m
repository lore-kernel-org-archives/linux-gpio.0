Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833725;
	b=zjVeXMKuEAgM1IiIltQ/DqTSpRozygI2bb70H4It5EuAaO80UpwMkWBeFDB6LVKehOmw
	 4lY1c7WMiwwgl7znIVouofRYF1MivwUIYZx42MpyEYCK0+QVYJkVQojtQ22kSlG++kfJo
	 eH9JR1cN+Dl+1GjMqQA3P6gJr6KrIhC4EamOYsasH4hE7i2nksHPf9mTLiilfoNl6rDfb
	 7mkBiNFthbq4lt+Xm5PnGm5BZnOewYRiPq4nuISPu2rL+tDJ4Q1w58uE4uE1VCqcN+7H3
	 CZuOkEV9rc6je+HVOOxZmqQcLLhKRY7h7//RLOukgqEwPUGUVHOsJINIn9q6MaCevrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=;
	b=PRwLNYK7SCp+e48WVl2jqzIcuEqLfpRdNflt2UaZc+0QEqJgLR5pNToI/lvkw4evpNoe
	 fXLei8MRLGa+wjiWYPbLfx4axi+rAFV+iegZYP8FCB5JDwyxaqlcZnPKP2tBEqvHtZ1ry
	 VyVvRarPvSJJupGNT3zaJbAlo1VGRI/KuGUBK7CugF6QcxuD7GgD8mO2cXWPJrq63bBKV
	 PiHj6xV2NYf2GFT6MnoO2Bht0UUipt/MfdPIRGLflXu6b3ly4gngKoLyzv8xGo6babL8v
	 fBKV33z/pLoBe03CrTiYZksXya3p18SBdc0csEqiXxhKYE93cQ5mzI5fHAOmAYjw9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOSQcdqK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBK+QH6y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F741606A336
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F741606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOSQcdqK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBK+QH6y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aafs2355073
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=; b=VOSQcdqKuMN7SRww
	FycOmxDsc5HwxkPvctow9/s1ikvR7lX6GiQx3JEOpXmnFNb/TsN7sgmkM1VgqNME
	UdjoZyaKsHIrYH1vBqHeiMYlvMioqrUsz/33DDypqPwzoOfm3ABh/vuBn9e070iD
	2tx1m4WGNW8gHrXNb8jnBJFi9PvTcV/eQk1Tb1zxoJaWT51hF6tkbe0+z+NPd8rg
	BDLMgwawfXiPrNbbRAzxuZJdBhIosYEm+G09i5HyN5s5ET9Ohj2PzxP00mD4KpZY
	nJrGbYfmAlE32uHstBQ8DhoAukwzsz6QOTP7tWUs03KfmMF4RlAKS/G3Um1PNkwO
	n1dVeg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6n0s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:23 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso2014970b3a.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833722; x=1798438522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=;
        b=jBK+QH6ycSP0O2N1FdMn5VlXNk8GjsMkDQuROxKWbdbyvs0F8+mZCdXyP7x3zHfWrK
         60qHUCW5x9xb0fayW0BD/fjCbtZlLGRir7tqHBKb78GjRcBHmrXAzVgMf4Am0SMtfJbC
         QXW9oLz2WDeM+xFmGbD9DpbJu1XSVCyPVom7jxqTkIVlsCw2HVpwdNHRYwNESN0IZPfx
         ok/53BjV80AAJUZy0gw8FIfHC4kguuQsOjtk5AEbHdnrFgxsexmQySk5hFrHq9OIz1ZJ
         IvLrdR5cvofVtsz++fE74AN1jgmjWCf/mXPJeL708PzbwIckAcVGlM69t8vSpI3sSqvC
         zSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833722; x=1798438522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=;
        b=fcZ9sv9BW/O7v/RgPP0VDWt2mCOUPKM8XnGZF9PfYUThcP+zPhfRsaA1y67Es/7PXV
         Li8RF/TfEcU3GTwUuHFNC8s9KqLU9ohvjCI7KkYS/HUeZ70TMBJDM8VA1GuNpNEPNpuv
         i6aWyxu8dG9VNybU7GxCBRYmx72Tk6NxJT+d8nh8r+AHfcX7cvW3UnCRZvX0pnKWXgSk
         f+iDyXJz7U/npa2VMomYPrlxEUcqtSKX+vmwQs66hIiKsNuvVEbZaiLRXnR70C6gYDtp
         2FxUTaClECIV4X4OixPJsTXFvMHuePn2xGPkJT4Z4yl3Xmk1ENGlEwBXTv4Sgkp8Q76p
         R1Fw==
X-Forwarded-Encrypted: i=1; AL+hErHxFL+lCh6X5sxzndPpXJeEHsaRDF2BRzH9RrvhGygCGQ5+q8QQgziVgAomVqGgdyrZ6KrXdAP8px/g@vger.kernel.org
X-Gm-Message-State: AB4q+uF4DM+XsFIMwJobTU+KG4LWiF+h3cBsQI0TX3fDOdMlITUYe6vG
	JF4S/UswSERaRw00+F3p9p2oCtlELUjbMgjmmlYE0ORmWI0vm4udQFqseLhdVSkmfRkPsn9Czye
	/ep5sHiY7OiJhV3MkYigKjl/wZX1Kpkv2PjXEjGZaJcZxNI6QAIhv8AKeg3p+0GHV
X-Gm-Gg: AZFdTZfIOpqJvLQ8uCoCrP0pyggLX+hCulF/FtO5q1JOROry/MRUvXOxaxFwil97KwJ
	Ys5L4tmpL3afaes5l8sa9EVGTuhMevfpaGZss5/yLpQxZpF4yNZLcJ9zaijYFF9wbrjjNgSoCA4
	1N8Fc228zPuGuQ+N08urgFw9PdNwSWOxFBdAim2DJ7oD4tHl4YaIevDSIlE+8zWeu4/KXsIxMGo
	MTwX81FDtelvG+INFzUHLrak2GK5wAilWBc6mfrkJjakZDnOTPn1FXjcCd8XGC2qs1TELuHS2Gq
	GUD7z4Ei3pU5UlgOxnZEVLcelsB7gi5pLoOWlJrj4aC6x386l5Jf/o6uLqIssUZxXf5Ghrzl4zL
	WYnIlUpbcvehnXR5C73Do/9J1cL7y0dbk4CQRZS/Sa1VwXj0YfFGGTkHcmU7N2QPRZOGqHqZdb/
	EWIMfCRhyd
X-Received: by 2002:a17:903:2cf:b0:2f1:3c0f:bafc with SMTP id d9443c01a7336-2f58089195cmr41054385ad.18.1797833722091;
        Sun, 20 Dec 2026 22:15:22 -0800 (PST)
X-Received: by 2002:a17:903:2cf:b0:2f1:3c0f:bafc with SMTP id d9443c01a7336-2f58089195cmr41054115ad.18.1797833721597;
        Sun, 20 Dec 2026 22:15:21 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:21 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:00 +0530
Subject: [PATCH v4 02/14] dt-bindings: clock: qcom: Add PDM XO4 divider
 clock IDs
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-2-48b583f54dd6@oss.qualcomm.com>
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+njx58FUm+xQ
 KznH3Iz+29H+OtCAl+icV9BVC9gcKbX2FnjNCEPfgJCMb76kilCrRDXDohxLXP/4EuvBINYNIQj
 3fXRtK3vMwbtUDFzmpLlbppoE8mfApmGmviSw5ZbgUfGkV6rJ2usKyIx5WS/4iPuRfNtrFSAi07
 ll3LdFB4xsmG3fSL4AroYBjIe94UcPeTBhEanrRd2Nkt4I+1+dh52GX5TMCC+nb5Se/Oe7rka5R
 6ZhIyI6+jtYOM6+cH9bTuk/Le0jXBekjzP9upCzApPY3jCa0S31lzn9/li7kTB3PeWACUba9dss
 6JxmBjEvoZs33KwQvqABmgBsT5HaXKNGVnhdZ2iIq7DfKfkB3WyU9igkMoOydRcfTYiZp2hqPzJ
 gJhBhzfZeqdRuk+K/ULNgW1Zl7p9fVB0W2geTFnNygLADeJJOjh/orleShw5JA0H4G3lTFfHOgE
 YfWHpCafTc5uYB0kBPg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28c3fb cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=thhEltCaV4iCnVXgZfcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: q-Xgh-im6somb7MLwRGQCgPxeaCONB6B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+Ij1355u97Dx
 1g4xC+tojlwMZPQP2mnw3SsDAzmj1Y5dcU2sfLfbmZWp8UUriyaLvETi8PC4x2KFEo1FNtreZ30
 MYj00zEueVZrLjIdTP+4yX2a2jU013Q=
X-Proofpoint-ORIG-GUID: q-Xgh-im6somb7MLwRGQCgPxeaCONB6B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add clock IDs for the PDM XO4 divider sources on QCS615, QCS8300,
SA8775P, SC7280, SM8750, Glymur, Hawi, Kaanapali, Hamoa and Shikra.
The corresponding GCC drivers use these IDs to register the divider
clocks.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 include/dt-bindings/clock/qcom,gcc-sc7280.h    | 1 +
 include/dt-bindings/clock/qcom,glymur-gcc.h    | 1 +
 include/dt-bindings/clock/qcom,hawi-gcc.h      | 1 +
 include/dt-bindings/clock/qcom,kaanapali-gcc.h | 1 +
 include/dt-bindings/clock/qcom,qcs615-gcc.h    | 2 ++
 include/dt-bindings/clock/qcom,qcs8300-gcc.h   | 1 +
 include/dt-bindings/clock/qcom,sa8775p-gcc.h   | 1 +
 include/dt-bindings/clock/qcom,shikra-gcc.h    | 1 +
 include/dt-bindings/clock/qcom,sm8750-gcc.h    | 1 +
 include/dt-bindings/clock/qcom,x1e80100-gcc.h  | 1 +
 10 files changed, 11 insertions(+)

diff --git a/include/dt-bindings/clock/qcom,gcc-sc7280.h b/include/dt-bindings/clock/qcom,gcc-sc7280.h
index 3d5724b79bff18a858bdbb5c1654c5174e8cb23b..68dfd6616ce4b1c1e41f11603be639685301129f 100644
--- a/include/dt-bindings/clock/qcom,gcc-sc7280.h
+++ b/include/dt-bindings/clock/qcom,gcc-sc7280.h
@@ -192,6 +192,7 @@
 #define GCC_WPSS_RSCP_CLK				182
 #define GCC_EDP_CLKREF_EN				183
 #define GCC_SEC_CTRL_CLK_SRC				184
+#define GCC_PDM_XO4_DIV_CLK_SRC				185
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC					0
diff --git a/include/dt-bindings/clock/qcom,glymur-gcc.h b/include/dt-bindings/clock/qcom,glymur-gcc.h
index 79ab3e35342375f418c8ff9d3c4a7f84f0db97a2..be6572aa71d383fe5f5c3a94aae32d884fc7e356 100644
--- a/include/dt-bindings/clock/qcom,glymur-gcc.h
+++ b/include/dt-bindings/clock/qcom,glymur-gcc.h
@@ -451,6 +451,7 @@
 #define GCC_VIDEO_AXI0C_CLK					441
 #define GCC_VIDEO_AXI1_CLK					442
 #define GCC_VIDEO_XO_CLK					443
+#define GCC_PDM_XO4_DIV_CLK_SRC					444
 
 /* GCC power domains */
 #define GCC_PCIE_0_TUNNEL_GDSC					0
diff --git a/include/dt-bindings/clock/qcom,hawi-gcc.h b/include/dt-bindings/clock/qcom,hawi-gcc.h
index 6cd7fa0884f535efce90b60997662ca90cfb9b7e..e98032596bd62968ac47b3663682982f251c8835 100644
--- a/include/dt-bindings/clock/qcom,hawi-gcc.h
+++ b/include/dt-bindings/clock/qcom,hawi-gcc.h
@@ -195,6 +195,7 @@
 #define GCC_VIDEO_AXI0_CLK					185
 #define GCC_VIDEO_AXI0C_CLK					186
 #define GCC_VIDEO_XO_CLK					187
+#define GCC_PDM_XO4_DIV_CLK_SRC					188
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,kaanapali-gcc.h b/include/dt-bindings/clock/qcom,kaanapali-gcc.h
index 890e48709f09f7b5ff898ffc05264dc80385763b..1b52b83eeb5a7577aad749a6fd66cc9e14c9fd90 100644
--- a/include/dt-bindings/clock/qcom,kaanapali-gcc.h
+++ b/include/dt-bindings/clock/qcom,kaanapali-gcc.h
@@ -190,6 +190,7 @@
 #define GCC_QMIP_VIDEO_CVP_AHB_CLK				180
 #define GCC_QMIP_VIDEO_V_CPU_AHB_CLK				181
 #define GCC_DISP_AHB_CLK					182
+#define GCC_PDM_XO4_DIV_CLK_SRC					183
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,qcs615-gcc.h b/include/dt-bindings/clock/qcom,qcs615-gcc.h
index 9704091636b87108a2a8c5ccc4a6b293829d8272..cddf21466a96a2990f1aaaf7c655fa6a4369ccbd 100644
--- a/include/dt-bindings/clock/qcom,qcs615-gcc.h
+++ b/include/dt-bindings/clock/qcom,qcs615-gcc.h
@@ -175,6 +175,8 @@
 #define GCC_UFS_PHY_PHY_AUX_HW_CTL_CLK				165
 #define GCC_UFS_PHY_UNIPRO_CORE_HW_CTL_CLK			166
 
+#define GCC_PDM_XO4_DIV_CLK_SRC					167
+
 /* GCC Resets */
 #define GCC_EMAC_BCR                                            0
 #define GCC_QUSB2PHY_PRIM_BCR                                   1
diff --git a/include/dt-bindings/clock/qcom,qcs8300-gcc.h b/include/dt-bindings/clock/qcom,qcs8300-gcc.h
index 3c674c7baaba91815b13450e647b41053bd7330d..cee26f50092044f4a0b4cead6f669f0ccf7343c0 100644
--- a/include/dt-bindings/clock/qcom,qcs8300-gcc.h
+++ b/include/dt-bindings/clock/qcom,qcs8300-gcc.h
@@ -196,6 +196,7 @@
 #define GCC_TSCSS_CNTR_CLK_SRC					186
 #define GCC_TSCSS_ETU_CLK					187
 #define GCC_TSCSS_GLOBAL_CNTR_CLK				188
+#define GCC_PDM_XO4_DIV_CLK_SRC				189
 
 /* GCC power domains */
 #define GCC_EMAC0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,sa8775p-gcc.h b/include/dt-bindings/clock/qcom,sa8775p-gcc.h
index 01f54234963d6a531926103f8658307d4e0662f2..e101c9b565d650495e63f5f97b3458375d0e85ec 100644
--- a/include/dt-bindings/clock/qcom,sa8775p-gcc.h
+++ b/include/dt-bindings/clock/qcom,sa8775p-gcc.h
@@ -257,6 +257,7 @@
 #define GCC_UFS_PHY_ICE_CORE_HW_CTL_CLK			246
 #define GCC_UFS_PHY_PHY_AUX_HW_CTL_CLK			247
 #define GCC_UFS_PHY_UNIPRO_CORE_HW_CTL_CLK		248
+#define GCC_PDM_XO4_DIV_CLK_SRC				249
 
 /* GCC resets */
 #define GCC_CAMERA_BCR					0
diff --git a/include/dt-bindings/clock/qcom,shikra-gcc.h b/include/dt-bindings/clock/qcom,shikra-gcc.h
index b86f122e7a9ba0d10c84aac954626eb9caaf0788..be04ac3099e22e240430db3703733f39664cd8ad 100644
--- a/include/dt-bindings/clock/qcom,shikra-gcc.h
+++ b/include/dt-bindings/clock/qcom,shikra-gcc.h
@@ -223,6 +223,7 @@
 #define GCC_VIDEO_VENUS_CTL_CLK					213
 #define GCC_VIDEO_XO_CLK					214
 #define GCC_PWM0_XO512_CLK_SRC					215
+#define GCC_PDM_XO4_DIV_CLK_SRC					216
 
 /* GCC power domains */
 #define GCC_CAMSS_TOP_GDSC					0
diff --git a/include/dt-bindings/clock/qcom,sm8750-gcc.h b/include/dt-bindings/clock/qcom,sm8750-gcc.h
index e234595d7f42d60291d60d7dcae6c6c8cb9b9925..cb2f40a704cf82d668577836b2a8d5756c1e7642 100644
--- a/include/dt-bindings/clock/qcom,sm8750-gcc.h
+++ b/include/dt-bindings/clock/qcom,sm8750-gcc.h
@@ -178,6 +178,7 @@
 #define GCC_VIDEO_AXI0_CLK					168
 #define GCC_VIDEO_AXI1_CLK					169
 #define GCC_VIDEO_XO_CLK					170
+#define GCC_PDM_XO4_DIV_CLK_SRC					171
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,x1e80100-gcc.h b/include/dt-bindings/clock/qcom,x1e80100-gcc.h
index d905804e64654dc8d01ab20eb1106cebf6e54b0e..015fbf083429b32a1a408d9c42bbbde6f436415b 100644
--- a/include/dt-bindings/clock/qcom,x1e80100-gcc.h
+++ b/include/dt-bindings/clock/qcom,x1e80100-gcc.h
@@ -390,6 +390,7 @@
 #define GCC_UFS_PHY_RX_SYMBOL_0_CLK_SRC				380
 #define GCC_UFS_PHY_RX_SYMBOL_1_CLK_SRC				381
 #define GCC_UFS_PHY_TX_SYMBOL_0_CLK_SRC				382
+#define GCC_PDM_XO4_DIV_CLK_SRC					383
 
 /* GCC power domains */
 #define GCC_PCIE_0_TUNNEL_GDSC					0

-- 
2.34.1

