Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833790;
	b=HlB+uLqbuczOiedIN6hfIfWrh9k/C2jPpyYJ6iOzRczuRbon3Dz/6qQHQunHpkKCbqoo
	 LbujyYr5Hnz+60oCPdiV8yxbtj+tDxYWTJfo8BIBOPccXrkxT8kZ94gpldj//rVJUT6k6
	 0oqZcDEP2o2CQuHhvS54ep9WYWOVxaBhG3s/kYOHcfrdoS1GLnpFG9FyXKY1IL/sFBcpi
	 i+17WieF5tGNY0+MzaXFWsDOax8wT97U7DY+WC5GS0KB/pL5Vzn4PlLBpMbfT529jeHLq
	 ZD3UY0bbXrhEj8yFfJSd9dm0c6vnXxrTTpFzQWJzM5ZoskH83s6GM/nRKSv/geenV4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
	b=yhWPyfaE/qLQtn7AMoPlDDyRScx0qF3wbZCZikL6OG4sWD1NEdQdePhinMQxmVtz8u3Z
	 BTEVvqRTf3GiJ/5uK6qfVkzibDYrxHrX46fCGyGGWgz5c7B12IhnV6B7jLm3B8XGQ4Nnt
	 oE3Ow19qjxdGZ/Y4z9hz4v+gB5xLSxHwXmUK27aa+lEnFOp2+6CvrHSg5LVn6YvqdkPOg
	 DHS+4Iktv+cUPS5BVnyvH62/hBmnv23SWKDmVPAPaTkwjpVrd5Z97BDMtbg0nETgS8vB7
	 jCXWJxc3KIfVmXS3tRK0o/QtdR9oG4F3lUbcSpD415tWzSnGjC55LEyiS4VD85kYgrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9666B606A33C
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9666B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6284p3319094
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=; b=DqicViHNU1C4KbgU
	wOkPDlF+Mi4MExTlBNXKmkq87r9vREw4MKQkfM/KZNhFJY85Z1kwCbz5m3LtdKrf
	wm2qcwXI4wLsbqhD0ad6QZse+JXaqcYxEB2WdDi6JfqE0H5AkP2zLgmPHo0iO4Vx
	JBQbEumJB5eWboPrwKNSOduqJlLwXw6tAQqB5s2kc0t1WWq3TGYiLXeXIfAjvnah
	OL/gKRU4inDQSfpTTKtlPv1QHvZUZpJqs2o9RtA06s8p4OESXA+xGX+AejmxRZiD
	gt8S7ajaQbQRmw+dMWgewSHDVW7ZqOyWmF8D8vS7Ogz8T1X8H4Nbps45yifKbP5S
	psnl0A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r1m5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so36967655ad.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833787; x=1798438587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=ZDogwpEfOOdBGOP06Eec/xcHZUtPLxgfKiIrdJ7XRuNHyOOLDT15exlSrmZz0CNjfv
         8rXoiaBT54POBbL+hyvhV4cGSoUeae5FFvnQ4yKpk/wA+UUsR2ZnJbcri69fkzgfQI1t
         EAbfoOzWSsNjbZ5CL/mP2bnSOOEOaQjVOSsVBUufHehQmsbvQY1uoiyRYzjqZyX+4j5V
         5ALaAXnfpgx2nMMUDPRV/rqkP5mYXUZho/xNQ1fu0ccCwAr0GC2feezSwOITRzTJvSRi
         3Q70T3ZOV7wYnwiHTKQYIsJ0mS8e4KYjtR/u8vaKlu4PZSxXpQW12dPrLMy7/afaR0Rl
         94Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833787; x=1798438587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=HAxbWMfCLfGjZSA3d+TMWvvdVd4Y50OzRYZk0A+IksiNIeMSCgnoVThzjuN5cZSf/E
         mPLZpKTQbSp4CpiuCJOejOXEhKz6A/RGZnGefTRupWCzDqAsPIb6pbCiQIdvLrAz9qGT
         UgabiK/9ZlLQcau87CZQJ7u1YyUZjxPTtiXosw8gttY4iveZytk47Dxu7FMeKwu23RhF
         82IR0OPkBW3aOb0i8i/w3QfGSHgO3CvOZlyE7JqKjMMIHrmF7A0jM04XVmr955GT/lLl
         CvnYEIE/U2ue4IZZqyWM998rI40Tw3YK6wnWdItpjO+lK8/02fjKsmOzA2Eq5zSIpZxa
         AAKg==
X-Forwarded-Encrypted: i=1; AL+hErHLD8ibrohzWrnThkCoXZNC3v2XPZBB+6GZqQlHP8MBk4Etx/lLtHQpK6Ztg2tGsCPjINbIaTAEdHei@vger.kernel.org
X-Gm-Message-State: AB4q+uFYBiYnmuhGYUrtQzr8P+tVN2mnHJV/gwLuq+LClaiBUlAn8ZxZ
	bCXnHAJYRb1CwpcDahto7mGPkxYX7RcgnIaLMBR7ecw4BhfWK1wPreGQq/7Vk2bux0ZPT0lNreB
	Jq16QapuPGLwZ4z1bBlV/u8uTP5g/H8kuw6KmyHzheSTyC+PsP3j1vTejmnVa1mtH
X-Gm-Gg: AZFdTZeil1o43xd+qsvjYtE37HNWQNbSHBd97Ud4uxROtWd4g6RJmsnCCPJ1ChUzrxu
	kYkb4svW3zTKNREMfl1lTlAhgRWmlaWmkrCZhShYGBuTBK4cgfm4zgAONrCo4/qkk7ov7YJA0rJ
	5PuRRmNjbREDPwcJOmdjt4gu8v7nViI+Ea6SL/YZWtgF4dWCggTicGtI2bagGTYuhHE4aIaUVJF
	2SZRCsug7xV0B8fov87/i8gO8OtVVVIx/4wd1u7VRI6Wpfh8L9XwRSbnlARaz++cSu7wXRIV5CB
	BRVxM1xl+LwbQIyxAZrEU8bvV1Gqx8K1vix+53Q5kviMnmMP9rH/xlHX/7jYqKiy1XgD911JKXA
	vm+fH305SvuX9jvaov8USynuhoOGAEOrdYTgGaelb8Gd/ZNjn/ui1cVJr9KjMYB/uc5VYeLgr+c
	pNL0tlzfMO
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197395ad.73.1797833787342;
        Sun, 20 Dec 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197205ad.73.1797833786880;
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:10 +0530
Subject: [PATCH v4 12/14] arm64: dts: qcom: kaanapali: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-12-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwd5/9TTOTZuS
 VnC48AtwyEkhdstLI3Jm/WW01GUA5XG0sTiaGBSiyiLVSBzmPeSUYKgVq8OKTRrKuu5CBqOsTWg
 CmvzawjIOYtIjueySfjXproFNDo/xmQ=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28c43c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: W7MgrOTN6EtBiH8IX4v8E9mLTOcGGOJQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8+AwUzX1q5SX
 YL1FZnPMsMhFL2n4dIwtu490D0UtWohoFg05vW0YDMx0aOupx19LZy+Y30BMd3PYUa6+9Ny808a
 1p24kl1BMBraUvZCNnkjspPMVyENg75mw2/DVpRbEGByT6wxd4k4rUkZHkpGfxhlzLZmHrX5VuP
 VPbfn+YehMXWMfeRKlToTlDlIjHvNCiEXrIOPJ291a3Sx+M9w7YSz2f7yqMC1DwS9FYhVo9anYU
 xrgy6ga9laRcZWNweFCN7aaQ1jKHuoZjSDIV5hhMZEHukE3wIFuA8y+ncw6h3k+o63RXEYoZt4P
 gb8fWCFE/welQqHMZam2VvT9RHlrSDvt1c7SJl6lHKxxxjITa6L2tUn+Ecf/Ijo/b2o0noWJX2j
 0AgdmO/7nolQrhNzf730nzY8IgVhL04UbY051Az9NpwjimpfmIKsdcjwXn9pjC8lQGlVz6K+c5H
 dGz9kDQoRAPm8RudUPQ==
X-Proofpoint-GUID: W7MgrOTN6EtBiH8IX4v8E9mLTOcGGOJQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Kaanapali.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..9c90ef409ed4cc64fbad8e4d84c6e48f31698c1f 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3549,6 +3549,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,kaanapali-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,kaanapali-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -4998,6 +5012,13 @@ qup_i2c4_data_clk: qup-i2c4-data-clk-state {
 				bias-pull-up;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c5_data_clk: qup-i2c5-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

