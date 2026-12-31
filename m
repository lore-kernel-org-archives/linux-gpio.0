Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730450;
	b=ewadSjCkh+MNDsNDm9wq6EUTbN8nonxYa788r2brGVrsUOkoa/AyxJtx7lut01nwpt/Z
	 /iv+jXvrK/eKhI5ncq7Y1vsuF3rKAIO4ZmN6l5z+A2HMCU8HGoTXbwYaiUFxHaO+erAYk
	 Bs60tmxbwD2Ark5u/2Q9VYYTNOGEG2JoR0MCIqNNEkPCumaL+A4jYVC8ZfKhd5iUjRS+9
	 OPn/ONIQWRDDkgwaYPVYhXEmBHan1UGGxiPx8+iul+BfEohuXvu6kjyig0YQwPevwbSfG
	 OLPqwrmUp+1Vb3oNznsGRTYThBNUlrZTTBSNzkP/E4yfFYfeASZfONILbXunPf28kiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
	b=qenBEMULAdHM3lx1G0JXFf36Z3lW/4OW9G1GIKFuy99yICRiToG0H9zKieX50h47gH9k
	 DPDceEuJ+Nw0Q7zUkgObs4bErboD8Lpu/aTdpJ9sfmDwKq5F9Lr8rTy3XJamkLC4NSjGl
	 FX+lWZApf68y7+ZlU/oDoLliab0lg1a3syf93JlMY8waYdRnps7ZVGJY4HKlBWbb74xzt
	 /RB1wWLvFsn79jPZ8skSJFheZbEFeWJoxJ8ch2tPvTkZsA/n4D3OtdmjO4Cx6ZKoWzYQR
	 P3kXbeNMzITt04wXGJUkFXeyoyF76KTvt55yq5gEq9sJMaQfvMn9qbiuqkI6hTieaFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXTsAO2D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298DF606A68B
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298DF606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXTsAO2D
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgfwb2174461
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=; b=LHz+xL1uYxah9k1g
	HmWKlCSwwTI9Hkz0IfPMlPIJJU/L6DRsHkl0UyyhnquboR0PCIAMfW/8VJ7zAdik
	TUJ04LlOiF1gMwmfcF1GibM6VOAsWrA0eECl5Y816VNc+dqlN4+UZYa43x+qBcI6
	+uTYCphT1Xi5rDWaUampH4i7qPPVgmbpB1E1t1ow7ONwqiispOsmUAVcx5dqJdQn
	WYh4wpjiJp7ECUR90CNpV9E6foGIauEepOxRLAT0STkKM3cZTqGnPrySbspOv+3V
	WSBtZEcRgPRRlHx06PX9exxjbk9ShehyoEgw6OIpZrJiuaSEzDVOTrVZAP6/Jx0e
	MpTrQA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhujx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95452706a02so1146045585a.2
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730448; x=1799335248; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=LXTsAO2DO9MRTFYOMR6J62/FFW/oztBX5jaZtjYoOgbrwLp7tUEEwCC803PiD3/B6b
         2pn5DA1Syzf0X2XgxM3MzrXq7zeqbXSFBwsCtw/1Aei9O58DOAQBpudLvlT8rb5X2OKC
         C0w4/bMLta2ixihgzIwmAI1acCpVhuV0DY6z/lBlPJ8AWhS5tOHW4/MHQQ0mAIneihm8
         E1FpkEsiMcIyZl/+/55uskvJD61Z17vxizCTa4edslfvsR8IhSv9M/fXWCkbUsKlZ1W2
         sA/2DfMForxdXe17W6o+Qlh5VNTgot5Zko6yrQyRgF49FXVPdt1aWRpaNrERZnSKRIts
         GGzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730448; x=1799335248;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=BS6GLy3Oih55q0Uaf325xc9p0qSVVkd1i6fOhPLJC8lGi3OCrNaOE4MTKlg76JPbk5
         nmhOQH8Js3Hs9xzgHOEK+NYhxAUW8+ngi8IAb+V4qrrTH8V2acGcbBIwq/CJl5d0DDaN
         kG9gsLVfeJBVRQiXvg1QtPc0mFlxfBxnC8spTqXdCSxqiRAQM1Q1f46gCGV3wyhzxDDu
         eSdR9gPkcGL5c+JTIhnN26jeDaYiuIpUPY1lIqtAvWkrxvdnMLhSSTwBsSId7f4uqutH
         ouBoZ0Z9QqvnOMv7SsAQF7vQL3JAycVQB/gRj2PhKOgywLCvSclQ4z3Fvv4DfdhZxs0m
         WfsA==
X-Forwarded-Encrypted: i=1; AL+hErErGbGUFSiJUGDBOTygHnNOndjS9XDgWpP7elLy0cI14kkrOLKBnlaspH9ZfKsU1c+qsA0thttslpmH@vger.kernel.org
X-Gm-Message-State: AB4q+uG90Auf5xv8NKaJUt/ix+Hnj+ImveL9qqsrhi6GC/KxxMuliogo
	tUFno0Sg6CI/Wycbc4coh06598qgqnREFvz1OD2YXfCjzxe0iyr+Jyrc19TBWcbcFSNIVibX4kc
	UeoMtPAjk2DjO5q71ujq9EOL5ClqhasgiyixoLXfSEUxe4zrMJIYWZMpCtIhBJpOh
X-Gm-Gg: AZFdTZfVOyHq7nrE7YJcbu9LQLGdcJbAcO0aNH0HdTdLhJrY2wQin7jZW6PQ+zTLsyL
	AlD8arQ7E4qV5DDgMXLkcZQesglOpl8C/3DLDoRyR5mKfscZ8xkVL3IbPsT5FJSfhu8mO5B0dyr
	0YeJMZZpNVjonHt0sWjaeKuSxlh37YLG/QoT6mh4gcxeULguZr+oQO6i7+/8VFSn6T/1Vf2IUKq
	U027iG7FSfjG5iH+N6DlJT3ormUQyKhp+RAwMFv1d5CfXB9GG/ALHzrTxDlXnpb+jxz6+qe5Dyu
	bTZTiMgJiRB71RtIvz4ScWe7rgH/KFFDNtLCfvl6SggXYvVecWFlXJPx9zDVfs8/2ILPRs2nQOK
	VUCt7RrWSjUjTjbk8SXfaIBkX9OCjtAYih9TrxC7QNkEt9eFjEP2IUnNXT87l1ozwV/1DxVnKQi
	vOMy6iGBr6Ni5p9kKAepb/njY0Xg5GKapPn+b7rQ01UO/NZWCDdSDzVTx+16A/pb7T71/rhMtN
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140930685a.6.1798730448560;
        Thu, 31 Dec 2026 07:20:48 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140926885a.6.1798730447979;
        Thu, 31 Dec 2026 07:20:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:20 +0200
Subject: [PATCH v3 7/7] ARM: dts: qcom: apq8074-dragonboard: enable the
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
Message-Id: <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sRkbT4F1d/1vC+U9g/w0b2nuDYxttY9vzg2u2aa1hV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK+yXEcf4wSKSiF5SSvgImZsWuHmiji/ceI0
 nGGtNotXnmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvgAKCRCLPIo+Aiko
 1S/rB/0T8K+XoSXaP1HrMpR2ReAyOQnt7MTzL3ZUmWd+Q/vpINrXDmu1wd6YZoUbMQlyq/JeJih
 LmxSuYmaqGaRaFGEAFOzpRRe1MHIueojdYjLIZJYcQ47ZRQOOC8L1K0sDCwev5lvnHJozTbQXQl
 nxvDJ/y7d8HHu3Pt5N1NAceRnXo9GdtqsT74J+pjjwaWsUhWOEPXepdGeyWusETDOnHSc06dVE1
 6e2d9uqm1GMmtFedWr0HLpOXxT5lNf0e75hO8BypJISW9eLtDca9RbuYuPH/XAunk0BS+iIwXWv
 D1BR7ZP1jT3gBnEA2tSmUEro9l55eWI4bjBtczXl4xGgOtD9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: -opoBVzsgh4-gGd_5KPvEtkM_0Q4UZMG
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672d1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX2pDaxW7F1wlt
 YZO3LW4c/EUcVDtDc3t1LrLwF2CQFwhzRxA6Ox7IhafUdtstZcCy3B65f5TatlOntKZxe2MVD23
 IO48moecyXfNshKwPN6YUGiJ11DbtBA=
X-Proofpoint-ORIG-GUID: -opoBVzsgh4-gGd_5KPvEtkM_0Q4UZMG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX8qOLkEnqrN8t
 aU5FC5I5Ih7h4cMSbSGFWz0AsK1Gux80XVlJZm6zKE1Vst241K/fiexZZm9sfoeD6sWA1smv0dB
 YL14NtnaMz/T1d9+EUKp2FnlLRouRnZNACVNiCiZzphnyhNwmfo3zeJyvbjWqbYYG1b4pK6KWRH
 iQ4Cp3u8EdRw8zDD9AZ/znX6ks8YcRjZmfaLWuftnJWLxZ+1/ISUUVVIjnaR2Su8711NWuFbDlY
 Fv5fxsErM+uvMeeNuXJXdUs3D5tkBrJV7sbTfMzM1HD935+ZaElGaHinXEBtE2DtcTY5y4UzWPL
 GafAnThdERcV63SvyHG/u4zqa5MlmuftXMGt3o/DlgczcCiDGp8LWX8yGUbJQDjV7HGZmtATuba
 YMjjSQN7tAHFyAspOr3tRq9CsxRpqFXM6P5iRKTJfIMNfY+oQJHw0qLDBxmwX0+ST41vHdMSTvd
 oQtD6y7h/q3HJYGcC4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line and the supplies: VPH_PWR feeds
the main supply (VBAT) and the 1.8 V S3 rail the core regulator.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 96d8f7eb6e86..acf1bca818f6 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -208,6 +208,14 @@ &mdss {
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
@@ -548,6 +556,26 @@ &usb_hs2_phy {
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
+		vdd-supply = <&vreg_vph_pwr>;
+		vddcorereg-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3

