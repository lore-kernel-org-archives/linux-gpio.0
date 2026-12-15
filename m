Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360724;
	b=zKrlNQD59eQCmOg13Cl/lAwdU06SBgyq7RmQIoFUJyNIXhcp+W8fsOH78ElZTox+ECax
	 FWv+9hnUH1/TrZJ5LszDn+WhPsCrsn2Igfy8QNq+U7Hi2NaUHzsaecFHApQdWdNL/qrNd
	 7pjTb+wLvvgp7EzkF0LuoUmm5g3hm7vEuvwUyvTP46zzGiUUG9BHQi8qQMzyKrQ6GvV5O
	 pCYFF9q1b88e4Ss/tAmoJg3+ErgA+bCwtkwldR7N0xe/EFj9oqaQAcRNzB9DNwzz6Pa/E
	 84pP/l61il+AdYgEYHqoHxokMwPsiI72lM3cgo4OoPTD0P1lsO4mMhxHhdBD610nixw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
	b=DWULL8Hv0ol3soOPPgGpexOTw8jTjTRoALg8wiCyOEN48sUAgx+0qk6mCm5T9+ZQlCsK
	 Rnm590O8AUoQHr15nAZP5GZdj1h0Npj7t2LPj6AtIKJOlJWQaRO9y1xdW60WEaGnAAgG5
	 tGIbDmr+Ckv/pFX06e/t/vdTmgxpDvpZ0LgwsWqE7dnZvhyfjbJSCkCqmhssOUxJ9mTHO
	 RLOHk21ScjR8Z0SKPmIxBJ5GwH3gRe5pZqCPtPUwAURb9l8BUFYfRGXUR/c/lTBCMIoX7
	 U6jiE/KRyul+0s+p/HrqUy467fY+xtQZgUfJUSzVelUdNaTaovey3wDTfRiMiueDzPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwyY62jd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yvgrp0e8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48209606A329
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48209606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwyY62jd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yvgrp0e8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdHU3730670
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:52:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=; b=LwyY62jd/bgNP1rp
	SSjUFIt51RxMYop4eVFRP0VeB3SUUDyQ8HQjCfRxx34//ZCxrwDIntc1CaJ4lAw5
	XPNgtsdoJuWXV6J+u3GVZ+bABbFblVYpTDfhczI3I6xMIttFw02jDygEmJDl6X/y
	OZ4qfjWfKwKTeH/QuZXknhEGSmHKIaIpiI66FYZ1jZ5U0YpCYxA4c09cqOiCRe/g
	erj3jPTrZirbqYpza1P4cipiZB4AjwsjYyf5S7sEv4UQFZ/CXpAe7Ro18WPdnULK
	gdoY08jpNA1HHVC0tev2CobCO4S0RZjsCvkIPN5LLcnCkir3dpOvi9+5nnjHOL5y
	o5FFjg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xe3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:52:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602505b32aso11025721cf.3
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360722; x=1797965522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
        b=Yvgrp0e8uW/lyyTjA4iAF34dz0VOXO+bTtYwB8OwxQIpxd2xMfb8X6Xz3fWrF2IynP
         ADCXU4Z2ACS5CXnI4DT5meOEZHpw42sPYHodVrcITAhGDjqe2mlGyAh37XfunFiMpWVC
         XSJu1P2gPpd2F9hkFvWTdcCpTXoCguLqw+PBzwPS55S7YEy4oSg1nvoRhNEhjP/sLvMW
         YacqQkUxmNgBN0Boh7ZHkx04nciP6HaEqwOEgVnP+uDiXnC3yyfeBYrlRLGav/xsppwl
         zcny96Eh1DtOKA8SzS+VXGO5Laa9Ua9i1OBlX7aW1CcymioWzMD1/ZxHozTRxbyxC601
         eRAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360722; x=1797965522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
        b=SgaJ9/6Paclq5TRub3Wi+QI9vRLJQ9znqVRgbZGaRGXcSLDo0EOsPM3VyCftPPCUSz
         H0UZiJD4Ili6nXrLdA1yO+BNDPZnYmTB3n9Ex3HveRSb2UZ2Mzt0NS9juEm2berDGQA9
         xE4wP1Q9vfALCBlmZ7Z3QvrsHL+ex0JoVLV7L81pMDAE2Z4LrRwHpq1ak6/ozG0QLWVo
         7KXHBdz0JOQLvDCPr6lYuAICdnyc4LC41yYi3qM3rvvs1fa8GpK0UvkKWn2kAKicmkeo
         wHaZLZOgNT97Y9JuwmWUZdZw5dxDGC6csmO2NDjqCTS7FuNbaHsj/lmYDbOU35aeGrL4
         acYA==
X-Forwarded-Encrypted: i=1; AL+hErENJjtogh9z6Q6JaWudcYKAfFSKYhUi5qfOKzLuv/6y5RcwCQZ60WTzTr3okUpz/nCNbyNmTuo5SGLW@vger.kernel.org
X-Gm-Message-State: AB4q+uFAKSEIYv6Tp4sUVov0sn3l/UHDz5smKvMELv8PgSGB0w/JEfW6
	46RR4FCiKy6q+9dvvFlEAGaS/tQ7/iy93IbxKfpDfs6Uf4PvTT3w+COkagomzZP8PtHWLb4+qoX
	DyL7MZ5vjm6bWhFsqPGhtyuHkcx9aLaeomKVGi6OwnsshSAT+pmIaCqIDN8J5873e
X-Gm-Gg: AZFdTZc0hdG1RO+nMzJ1Pdb5vfo4dzZOLD8I/xzcyimphWsFk0vGuOtKmXAw9kDule7
	pmNCIT/MT8JFf1+32FXwxPLUj3OzpcHvmlwCI5seWXG9gW1zTFa/+MJtecHVRC+eJANsYdAnh7c
	k3HcOhDmorYhOBrJWCEp/n8BLQ8qZzMW1lGs0Q1NNzjjLFpXwWuo/rtaKiTYXzsU180WzWXMDkF
	e4Xovxhwx1M9faXOLszHhXKyRFYtCNihyiRkk7GQLjeIzODEb76KBSfQVyM689UfyR0IYLm3Q2L
	jjfGPjPSBwM7tjpl8PFo7f1Kw66oo8IquYPN5n9JuPLfgyXsSlJSo2q5JfUNFJ5h5DzkX7Id/n8
	oXsUtrOvz92N3/zliw5JmbB0IW2JqPz+Za5uqRZRy8PrLDmJ2KRwjiOU1yUuIaJF/jvG5TjNDxF
	FvgXCcMVpxcYgHWt1cUFZmFC14dmbylWkM2+EnVDvUjMOkkdAXA4S4yTzhZ13UdJP4nzjveaWc
X-Received: by 2002:a05:622a:5446:b0:55f:5dc8:ba18 with SMTP id d75a77b69052e-5603dc95ad1mr4911141cf.16.1797360721472;
        Tue, 15 Dec 2026 10:52:01 -0800 (PST)
X-Received: by 2002:a05:622a:5446:b0:55f:5dc8:ba18 with SMTP id d75a77b69052e-5603dc95ad1mr4910641cf.16.1797360720834;
        Tue, 15 Dec 2026 10:52:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:45 +0200
Subject: [PATCH v2 8/8] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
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
Message-Id: <20261215-msm8974-usb-hsic-v2-8-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1844;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=D/G7mgspmYbCoZtnPQ3DtBfVhOCXX3B+nx1Xa4IgrCw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zij/35mP7O3Vayt8R+ltctDbEIVP2TGhPTeJApaE+k4
 6TmRxM6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRJg/2fzrL/lxdYqd794Gu
 rfWsQ+e/3XPxfc8Wu29PTUBx7vLYNRmMt+xOvVlhkPQ4eUZM+O8H65tm77u/ySuJ51TWzr7EyOD
 KNKs9dTemzNmc1+019+IOTu4lC7vvPJZZ0SofJH/WZIW6uMh+drcNq5kr53qyLs0snhzfwySy4/
 6lZ9ki6ofjxSNfiD26cdN7rb/59MSKrN72UOMWa/aNLRKlxsVL3u9VU1D6d7tOJMrwxFY3rbRUk
 a62NWntxsKFOeuM/jIXWBcc22/J7Nq5uVHZ0DJn37/XTBkJZm99t3cHdZ9dtM37lEqa88lzhezW
 rvozblZxWMSucrNUysnYLXV9U6u7RKzTJRuzzoodb0oB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX5JUpcZxPRPZS
 nAPIilyp0cknkxCqH3fQAEdCkwZ6oU2nglfjILZkumW+J/HSOlboZyVV4vCNS9OQmj7nedtZV4O
 tT8ec78kWsUZHDw3Mnw+grxLewOVX5s=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c52 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: TwZ1CyEpafDM29bM-ccOZEQBxYlkdSWA
X-Proofpoint-GUID: TwZ1CyEpafDM29bM-ccOZEQBxYlkdSWA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX71kFkePxVHFd
 ZdRYxyg+d/UeXW0r2PXRFnwxzpyEefglqgIiwk4S/t8xB208hwXA0WS1J+nndHIrH7bncFXmBPg
 /T6F9hL7k1vctIJo9TDUNrH9bFB+T3uLKKpDdyFhCdRtgwE9EvN5/+QJdib4Ad5NYJbcMu8VCDw
 K+csJJZqgikUgr00mDb7UZzLl4IwQO5C8rKCro/lYbHRmtF95U9omtNZ7gQQnYSpTFkhhfRK7Cq
 9JWN5wxM3YrsLZ/kA7feJmS+i4K2ZOGhCtpJe3ldIaPfABHwYnb9FWXLU8J5YFwLx1i9h3+JOMg
 Qo6fowtabaeXRLEW+Wms9ViLRjr4pUT30AdiiPds9ClSENRDpB5S4R0/rfpa6XFl4TB1rfbsQny
 33zvSbj3b4VtdVLO2gaPcqbFfckeI15LBJDnzbrB4FYpD79EOc317vkXbE7hJnA8R9hZSUPCF5x
 EDP3Rw+Yyq+IRWv9jcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 083fd8fa0aea..02183b37ddbe 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -158,6 +158,14 @@ &mdss {
 };
 
 &pm8941_gpios {
+	hsic_hub_rst_default: hsic-hub-rst-state {
+		pins = "gpio8";
+		function = "normal";
+		drive-push-pull;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
+
 	msm_keys_default: pm8941-gpio-keys-state {
 		pins = "gpio5", "gpio23";
 		function = "normal";
@@ -487,6 +495,25 @@ &usb_hs2_phy {
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
 
+&usb_hsic {
+	pinctrl-0 = <&hsic_hub_rst_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* SMSC USB4604 hub, standalone mode (SMBus config not usable) */
+	hub@1 {
+		compatible = "usb424,4604";
+		reg = <1>;
+		clocks = <&rpmcc RPM_SMD_CXO_D1>;
+		reset-gpios = <&pm8941_gpios 8 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3

