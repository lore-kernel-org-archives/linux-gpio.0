Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833796;
	b=BcRcWz4U66u9LdljV3p9CsgjhUufDygxDHtwBraNiiIfskfDUIhhozVmvlhs9twmTvJb
	 iwaKF8RPSIKKIT6Ma2qZg6lB0PblE2vxo2nHmHEPZWYQGcYQTCSLtfmSBQ0W9FKjNsWgm
	 Ofv9sen+bvErijEdIY0SNeZsXISChYI1LRn3raSfrhmq36rVb3bRo4ghh5YZrsKqY7WQp
	 Xyt2P03N+ogmfnf/JV8rZ2XmQ6cVi9V0kWY/ZqP2196frjTcU+Lsu3RIH+0n0o58VnHkF
	 ObwQqqw0fzzv6QlFQELr61ABFk6otC4fP+c0cHpKee858tOfqc71tlU8VGbpAsUYOxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
	b=x5MmU1sWdteIpazblGpHo8NasNaU005LzIp+7re9/mkG2vDuAvVKxQ6XdO7n9j24kM9f
	 K65L4tZmw3USzEsOtWlJeKugROGpQ2P4JuiDmHc7u6jGZtmPC+cyceUl68pSa3OJzwdQz
	 iavYZm4EqrPrO/5EisZyV8aahR0soNaDZ4E/26RMurPN3Ky0j71LnxBLF6Py6wBfypK/7
	 iHFjFbaVWyPQLrVmHzqfWBdl1zGWXxZQvddNgB/1fAxJ2x3WVdxI8TuonFsW//9z3R2C1
	 JJ4lMdFN6uUorZLF+4RpXP5oMNAMrJS2U7c3v3PfyMnSt8EFrXsD12aZwpaBr79YsdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01298606A337
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01298606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VcQmSQxC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oU8q08
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ar0w2525283
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=; b=VcQmSQxCqkd4Z5Kd
	WS7FR/k3DnNxz+6deUqC3OWNJKtlNUkSsxpwLT7mX2Z1oOZwoNi/OMqUVVCa/coq
	kxBBzZ2sXL6XCtGhPPxZu7kCHFH8R8Q7uenINANEJkFMOuf51JYReIH4O0AfITgg
	eQb55kR7ysk9s1bj43p8nkOznEeIplD3EQg5MiJ8u7CK/XQ3xnwqo4AoPVjs33eH
	4GCAJmXpcrc7uFPKAPMwFULt80aIwrpHp0VfAjEv/RAVMG0AGJ0uc2HvSTA55A1K
	apX1AL3QG7wJ444+RzzjocFN8F6e12ULHlmJEIQN+G5laxTwoWH9yMSefVoNLXsM
	mj0TuQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvygj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f712ccdbd2so6786445ad.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833794; x=1798438594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=H9oU8q08AzKaTScjwjG7so41r+sEVJ9hJ9oyhPE0ECHE59TMVQhs1HavooHri5V087
         h30XBIpoy0AgK7WqxZxnFPBLhf15a/sMxXoUnTS3c2BIdbKr5iIOq9dyBX4znCAYpcet
         M0yFamzWDiv+YX7abto/xrYW0xVf1HPkSCA2N4mhXtEGuotVNumpPQvvXyUdkNLBF4Z9
         DtGM5/CSobpUo3y9l853JmRJWKUt9QwamKhbqEYq5J2z1T4SXctWVFB5zbPGP8gfJPX2
         n7d8Al1HxSdZrhs2WPs4g4jJLQjbce6qOVrnYRkRnB06BSxTxyI6T0n4iR39+7WSOUmC
         7n1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833794; x=1798438594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdK2wAheGfcuJqLlzTSAS32QAwCeZiG6m8Jxt+gIafg=;
        b=1H5DDzxQSw32gtRNW1yJK8kwV4Gv7yGYxX+UqPyfknBwTxxhISIQF6l+TwV6n7LV36
         Imo9ozRcnopJxDvvMLldwrlmVGrjbpMsWahFIEau29OnCsxC1NnKeqIZnysveAaAL7BX
         LxGokv0IGvVzywmRjPKfUzf0Nhyg755NK1ciC4xYOfJRm8JDHuczvb62PPCiPPbbud3U
         jheVYVKLxH7ov2HwlCc6EujU2NnrIeEMpjGPWT5qbWZbLiTy7qt1e9JwrwxJ8DId2xv5
         Djxt3rF6N9M2gr67fIYsKxMbtCymCNJV6Dof9CfR7QVWq7XGqs03GrjbJD58Qwy1Yjvm
         evDw==
X-Forwarded-Encrypted: i=1; AL+hErGyRylkyEKAORk9V9OmK+6DxmEso4Kwzw5vQQHz7cOK/RyNGc67DYdknHRMQ1Gb+ZkQJY5G2p33EfhY@vger.kernel.org
X-Gm-Message-State: AB4q+uE+xM00yBLwz7Pe/4NOY/5N5U/m23Z8CBqoANZEwiNCbYEH0ml1
	WhKEIU3NOhhQ5Lc57Gm1sBX+t4Z0q5P7ttNKBI4LcoRjweUQaDqwmL8wZl1ekZ8EWFJnoy7K0EY
	22xtWEDf26laadi4bCgzdmXuhvDPBuQ+LzDLYRhC8aHPCGxUme2pMLN7cL/mXnbem
X-Gm-Gg: AZFdTZcJXedtY66h+cgZ4stoohzMmzyJbUq6u89+Lym9UKSN+JdA5KGuYutNx7wUc/Y
	WX8/HJjqqXc5MKnSN88Ur5h5QFVcDdAilmY8HgEkAlH6lPyVpRickbTgxOtb05xsKmGYOi5jPkf
	gu3I9Pwz8n6Ro2mmMoF+Uiw0mMQaP2dUgTAGC3MuJ39uMFSFltHsBSy9Jq1GpLqXy+kiaV//GEV
	4f7MurDNtzeQsBzrjVb7GIHnaJ6KLIvIJUV2DWf7+k2KPQoNFrbddw9UQH/RIphXbD8FJdnUYLu
	UvEGqCajxUc1M1L7/7l0SHY8kYv+0hCsRXeH+TWOgCsTVTrefcvzA958PiGFoGbOnnmhPG2fSE+
	yaujzeK1BwSKJA9sRZhIZaBah+eSiNrTaZnpIwD+p2+t5vGefOUKxJk9eUPddgmjRX2Xau+psYj
	UR9WPLB1Im
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082265ad.60.1797833793807;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f5:a183:fab4 with SMTP id d9443c01a7336-2f5a183fbbbmr45082095ad.60.1797833793354;
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:33 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:11 +0530
Subject: [PATCH v4 13/14] arm64: dts: qcom: glymur: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-13-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-GUID: -yiCaUUk8xYX2Oljj9HR56Pk8-C1Hmvx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4NwARVi6/rx7
 vdwhxn+Tvb0raBxzmx8e4eUsolyrY1DsfoGaNdZCOuczVV1fZxxcxgb6svWhJEMJfezLnOV75rE
 N4kmGVPi867Jv3Wjnry44d43V7dFLlM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/dHEtvWDac3f
 /yNXCxHxTrrroKY+5tdU8Y41XM+wfLPFcKidSnE6Amoi/EsQDc+ddW6S7rwvBPdb8SVDI0wjcFX
 5Ozf1bfe8nPvXwSBt65gnJTBqG9/02PfSxU/++0LLrR+76sMZNi1+C5tII5EjyUF6RN0YPBlxnB
 wUuQ6EO9nyBqhjX1PtK/8LnjKw50yw39N0r0kj4ooTjrZex8c8DmyR9qdiwBoYDra1tmtTz3Pdu
 qX1TSXmj37o0zbsnQnOoGf/GloKc/C7W+XvRg0x/4rtb47HAfrI6Ksmk1suUCue1crQvo4QBU+n
 IBXxeRg3oyV+/YhaCH+edsuYM4z16Piem2ixN6owWYE8y4ezWkAfEhLtmX4bmLjmXHjMuehmrjx
 CvK/w8L9pvG9ZE7euLcf81bRrS0LSKTCHkrU2CYt8MV/FTlKaLUUBfy8BM1YwXx1s0qO+oZok5X
 XRVeS5gbq0GvTS6HbLw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28c442 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: -yiCaUUk8xYX2Oljj9HR56Pk8-C1Hmvx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Glymur.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f4326912f89fc24dfb151675aab07e8..bd12b98eb0a7445a33c043adf982da0df882c7e2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -5077,6 +5077,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,glymur-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		usb_2_hsphy: phy@88e0000 {
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -6418,6 +6432,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
 				bias-pull-up = <2200>;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

