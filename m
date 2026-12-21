Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833743;
	b=RSoKy1sT5jSvE9FceHI8ZICGoW4COyOso/4G3AeDT6f82xLAW+NNomKbT91vXpVh53VA
	 iHPUZU/FcSfjGu0Auc5M0r/tCLb3VmW5ZdWjQzbGK1jjUJ7jd/ZlOF5BbC+CQphrdPxkx
	 DLnuqXVqXNwzNFMFMWrpyyx89/u/RPYDoQXJysCe79LKvdq+pRl+V0gJFVPlJ9CITpyUc
	 anmfq3PVlTZl5ZKev0Y9np5xiZRv6we+AGd3Da8r0jlo1oivj3vBtNROyZGidf9+ClVmt
	 BWJxZbsCSz8CLhu+IaUK+K1TOBl811goACuXzxzBGCSmoKsIeDtxDRydBg24KxycEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
	b=m437Oe2/WubmxwU2CeGbNccQhoEDvHd7x+5Tb52WFZTH/zTtXVlE9jWGsH0ESNDmh6L6
	 eCDn0IEPyun4nJ8nqdolc+8wxeUKUfwzc2AJIxHwgtbTvMKi3au0lLu/7QHIlQ3JCcdq8
	 WPVYx9mnuhkoN+Akw8hMiEEMzpoAXS2sIfXrarDhcEYVLUdVYJ2DXiYV3uqeeAPjkQLrM
	 3VCJeRxxMdeAh/E5kH+L65NzfQd4F+QZuPd/YLuS0v2uui+wEdQ0xXBK856pRt38cLtOJ
	 kYTbxd/+cdi1xKus0siMp7rgaAzoJs4rkb3jeme5XutyV5Umqb+NsIs4dOQb66l2ChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661FE606A33A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661FE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4am32095837
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=; b=oFLHViKVzoplXH+q
	q7iz3YGUIAnb46vwUHBkxMit3opJDlgBR7/ZgRUR7AUFVcU4PNous4OpT/A99JSZ
	LkzAJpZeOdCe1LK8XBXKC4glrW8uDcnrELoBJOH4cKDfkNDZXYQxchLIOhbopiVt
	QH+8diEkgoseVX8zxdAnSJSVvP364wVfmu3J+ZBmB/pPF546Qs4eCzNCzNIbOlpm
	kKgbOLf3nG2OWYnx0KgtFVHL6kgFXi2R6UFrLsWBCM31w0UQ9RLh7uSjLYV/5ckP
	GyDE2F1324nKZLZ+goelCTzNNzPzqxsEdi/qsfx3vcNfYm077hIy2ipq2qfYbaLJ
	K7pjEQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfctdx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so36983855ad.3
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833742; x=1798438542; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=UJ4ZRNcd0LOP4v1YC6fVBzE8UqhsFNpPyTyDcNymsBMDwnVZ2w0kFWAZ3w9Fh0iBah
         xvuhjkACwPBCisqRsA96PZ1I6NVq3zPubgv6aGQYRdppiAPBl12JSZs0cjefzrdCbExW
         dAESvqGIWwoJj0JeNECsXdAKGWEpZ9FoksDA9P2zWb8w2SrWg2WWf8AQ2/HNCZl2dpL0
         NJoNEXYhiyGjFmAbfW2WTFE9IgTkfDsF8xQUGzRcnTkJvUawJ9FsoX5W3WxzI+/2PdGH
         oLDdS1OT+Mui1niTKNp97DvWnFz1NAeveIZDZY2C2SVnJpnlfNULRwUqSnIc2iSRHjsN
         54oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833742; x=1798438542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=ImYQAIHofHLJ79M3717rpDo0QBvXjtJs+vvnnLYc1W6Ewsp5qqD1OI0aNDr1uCmspG
         CAXetFeYRbixWAAEMWnygNQhZXPrOPznOQ36b0WRu0suQWy+40OKdwBmyrdhhIUF8Oic
         Aj9OYsSFEoJsRR990OAcnPk4Jmyiz7a3y1jv3A+tAXxBhV2y3wAFq0ogAiWC00xqMHB4
         wyi9+jrDkZGaaRV5X2KQHaDb74Mo2H4x9l8wyMBiNRAxrFPl8yf/qiCpJMOyUutD4SQX
         kzzng/w7G2RqywYlndOiEcX1K0HRtiYem2Ag0zD6SIsy1I8ug4XKPiZPUnBIyJjL740K
         L3xw==
X-Forwarded-Encrypted: i=1; AL+hErFrJ0/+t7mYmplDq8Yf/kcquUsfMvAdOpwrresFsY6pWPSASBA2l7JrYV8tJgyRBF+JU15q99rQrtZa@vger.kernel.org
X-Gm-Message-State: AB4q+uFeI6GGSA44vnUmN6ClX/XyrThM0iOy3H1qn210tmGTPt7lLZWu
	Dgzss786ms3vV4sjVq52CX1YDLGYtYCbf2mal09te6i7I6S52tUuICwFfLJQipdL0ALnwO6dWLd
	vaHgsq8aVHNIxLtjkjxVGE8G+FLV35Q7ocUWFrGD9pVNJDMYPJUT6yLwATEfMILXQ
X-Gm-Gg: AZFdTZfAFIYwGQf7HgJctPLO2+WKCo7pX/PTypDaE+vFSNoqPc0CQeWilCkb11PnCYf
	fukeye7z6iq3d4OoZRSe8rN+wLqJyKjZ+4hSVi9DxvRAFkeEgFCLOuZO9hIfEDatRqnBgnHXMPH
	NdcilpYHeC4y77KwAd2nxyMBsiKls1qzzhs680rlp97MThWtGY1FwK/6ECPXH8uNbS0IDGvvz3I
	1tsKXPAA8KLhHwrg18aGPBnd0sq9Il7zZfmn2p+D2jK0sHJQHXgpN0S/nHhskoooaC1LZrz/GlQ
	gVh7dAXuBL7ZuWP0B8pXm9LLeh5QFy0S/7eebP0M795kj1wBItyMDHFjCDC62bwXgvNuM6TUHfn
	GiqOZ1wNAwIPwMqS6dxgOJAyPtFtwBXrMRfXpipMFoeO/0y0dy0k86hP4d4qfEkiI5mIfvXLUA8
	t42xEVqvzs
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211355ad.39.1797833741751;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211135ad.39.1797833741306;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:03 +0530
Subject: [PATCH v4 05/14] arm64: dts: qcom: qcs8300: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-5-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: wopR0y9lJO16Nu_ji0N_ZnGBcalEMHkW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/JecH5d31I4m
 IAeySCMgds3BMONPSAtvn0dXRxATn7/zTLvAn5oTvEfhzBhP7J117SwwDG3I4lciJPLBGEwQdfy
 rxLgK9gQAvHmT6Zl68YYqeYP5qir7Ro=
X-Proofpoint-GUID: wopR0y9lJO16Nu_ji0N_ZnGBcalEMHkW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6NngrUufLXvX
 BVdJoae5OEbizuTjcThId5gFpdAUsk7rAbJvusMW1hxiYHFfcTIvlMRrsg/hGeNWK2A6RxSX55c
 cYdrr9QxUOQ9OxzFw8Y6LEMGcx6d3YI+HIXI28SW+JI05arGYA8Ct0mwg6KJ4fBLZRMSUo2WA6U
 rsFZxj295kAV8wLCshtF1moIPtzBc/51n95XN2NE5cmMHFFVyX6p1V5zYWdtenUhDW3Anp76Tu1
 D780TXaDXG/Yd+hkL/ouxKXwexL0Ekl3v//7J0go3MhxO0JMkiIfKCwJGzV2dSJQy9D6w99uCs6
 F+aFB2Ddua+JcHg/AjCMIa482qc2KETidfatXV7FCrZMIajIM1ynDS8C4YuHFTqQuRZSgOqz8qE
 fMHTbbxIpIdrI44CRy76pWO5Hu96Zd3peWCOeVs9UTS0jpWkx3UJNGE4lXkUANzpcI5Wls59PIX
 jENUHy6Ub/fT8DJJcXg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28c40e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Ue04sXPMQslyJZwQyKAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS8300.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio32.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..1c903b145a841a283f64f632912ec572257e9627 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4947,6 +4947,20 @@ sdhc_ice: crypto@87c8000 {
 			power-domains = <&rpmhpd RPMHPD_CX>;
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs8300-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		usb_1_hsphy: phy@8904000 {
 			compatible = "qcom,qcs8300-usb-hs-phy",
 				     "qcom,usb-snps-hs-7nm-phy";
@@ -6513,6 +6527,13 @@ dp_hot_plug_det: dp-hot-plug-det-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio32";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hs0_mi2s_active: hs0-mi2s-active-state {
 				pins = "gpio106", "gpio107", "gpio108", "gpio109";
 				function = "hs0_mi2s";

-- 
2.34.1

