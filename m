Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833757;
	b=fhGajYBnCbMeVNP33wiDuda2fsCFucO47Q6gh3Ka/f914npRtqxCboqxf4jb3Zk9tcJH
	 mpCDpUreLD/jQG2vyG8VbSDBk738OGS0+qo2P9wSvrBfKReAh75uFhCjO+9XZvCO22kMr
	 8F0LaunPbed0XL0q5Rxsske4GrvjiCNDJz65aGhVcRwAKntUHMRz/QPvlsB/EgyIyVRu7
	 I4Fgukt+voi0d6Ye0oFTcMfzOxbFNGEYd5K1DZr+Sd8stltneJLfrPK7B2v+YcZSVXX4G
	 LNbKOICsDZzddshpePdMt3BjV2QrjLigQNZfxrM38uf87vJTM7qXArm1ohWoCZhnTrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
	b=WVeO80LAS1pI5ozrWtPckKsnQ3K7N+9D9clJaIEprutb2lhCERlzdalBQgdmaU2VtkY2
	 3064vOicNTI/R+IFtQoNa43Cr1sxI9Zkf/+mYlsBi4UYxKh0xnczNJ6KkTMiMK/tKW3F8
	 cQwTMGxZCr6ORulvfrjwTIC52FYVfKcjcO2b1MSkkIFMTso/8mjeZvB3Oi/y0Lv0hH03J
	 bJN4XINSvd1rr9KjCTHeIyVzmbLQwrgiHUxIgYuWy7004XZPeI+G/s2Q7cnfRJM2c0GtR
	 BdaHnznmWaM+OCwENPkZdTKnESVUW6Uuo26EWPuoxHGWIxjVo+gk4s9ESALbejXmUWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59265606A334
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59265606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aeaJ350945
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=; b=GqDM7BPZ6JnH7/UW
	MJ7BGZT3CAhskJjP8EIOv28bM/p17pi7ml8jWzq9+1YY4KxnnA4xdk87Cp6gyhpy
	PceeE5BIRbjGySt6mi4v+LB1OXRFF/JmCDZxAdmbSqdr2GQQBsmU0aS20beV2OeH
	PjE0wX+itfOxT1MWxa7TLbem7zRj2GNbIFaflYxyc+RWDDRk8c+FmxbFzfEoZ9x5
	rSIwTp8LMFaphs4WacmprKPBDyDqAd+EY2y52rrCCq9Mt4GUOSL6ztx97H200iLh
	72esRrxvH6zFkJuSOFFU0zi5KeMuQEjIf+xPVpnDIFNESn0/voJrhxdPVIBc5xTf
	WhptYg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so15411905ad.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833755; x=1798438555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=CEioJrMmlBjX09HAO69WrvVxgIFTIhd1CEGjxBkNPzfnYAxmk05Y8UgTiEzDF2K1bP
         4NK06jySm2tPxXhXYmsymIt/x1F0fwErmvt3S5nys7OLy4TzU8vQWZuGHK+VnTv53hw8
         VrgwHkqvH4LV4htf60pnTDRMD4cn8jyvMS8QSF3kEGpbmda6RLYakCb7UF61yTJ+uy6K
         ErcBRq/Q6GBbxV1Bfs0e0+WPKHU46aGoISplEXIuDACUdvHfQuVth/30fDaIUpSFxfoV
         ivPKRXdHdt9h29gVGujZZty7pzbeHGnCqdMGRTZXVhpRRPTWFAQXVK6fA+ZMi4jVYgzt
         9CRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833755; x=1798438555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=GNWoG+3g+KS0thXUq+o37v1aanfni9gFs/vDxojXD4TMa6yQhNGeIk8d2HZ0T4a8Gr
         J7mcXa89XspgAZ9AFsvXMt/IWTlUChNV01pF+BpXeomxIWNAQJ629rQMI9FkZCnG0MgQ
         NALgQnrifpmoFgM64vlTNsrxj3SEaVCc5vEkGrKhjyBqFpbtKMszZ3cZdeDG82rKmXWI
         nZQFRoNy3gSVpcgQ02EzpAKSvAl03PInDPfisLJg2j2yHZLLPl77uFbTqph/7WqmuRAu
         JDDO5jIh8pTJCUtyQ0n/4o7BiYgjwvOQ5zX63uQ20PuNeCAT9yPJ+0oko1rImlvKAsMD
         zGYg==
X-Forwarded-Encrypted: i=1; AL+hErFvuhgITwfqKrXyBK36vHz/WXNBdEvOuk0YkhiMhyrMh8Ip33ALEqsa0FKrjIsTUwA7PeFLE+YnjIVZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEykcJ2wcaa4ILtm4kmEQQoY1sP5vhehASOke+4FUTQjwtk4XKF
	iT0yLn3bcYmBWlvMpo74KLPzjr3ZCWhzuQPAewKvSB3E4JUo2oUOSR6p6GxLv2pAHCrnsPQ6STP
	i3h5+o/Bxetp8oDi2G1lxCOp4LMskEIePfcCq9KxXy8nJu0xAPfWFy2UUQMRu7tBR
X-Gm-Gg: AZFdTZcRfQeyGzQVOjBL2s4DC0T+5ofFo5FLXX2gdkR9bgOrpArIXSGfgXmuBXX9jtm
	nXDk+48AGkaU6KLrBxI/NZ2zxszxre1LHquWF3wLhPEunRw8OR50kAAuHtEZ29crEOEuk3pKgyW
	JvAVkZNy1l53YLgRLo3nYEJs7ahFf1SOinqi1+iNynzKYh9JuvOo682/M/C9Gmbu+v2qkANthDm
	wp05gxb2Kv7s3Tp28Hve4LF8ui7NBFSrEQ+2u+MAfKkcsODc9rn8WkNYflVNLfa7bSkG6G6E4vW
	B6vt3Ru7oKs4MIIrfLEV+B6SIqfDndiFON9An/5oEtx8BVvd9EY3SNE63HIS88VhXp4qt28l7W9
	gf7U865NEI1Wy+whmCfnEZGW1EBsYnWJPdWKefm35KQkLYjLnRYRfxE79fBNnWJCehhzXyWUb0v
	qJWeS7YuDZ
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566365ad.34.1797833755089;
        Sun, 20 Dec 2026 22:15:55 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566095ad.34.1797833754664;
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:05 +0530
Subject: [PATCH v4 07/14] arm64: dts: qcom: sc7280: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-7-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX2SyfOQ/H0qU+
 px7mTQ+k0Aa4eUbdzWZL9n5M09RH1sOjX9GJRsSLJQat/xzpcjqwQ3UUSXFx3Jd2Y9NTssmpGYr
 PU7UUjekUA9LfFRJc/8jxapVoC+3kdY=
X-Proofpoint-GUID: NtFl5_wUlH4xgMxuuRgnrNt0p3VT7b_7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX+gMSzUXxZh5K
 WS4fPFCkoxlNVgO80zOXUlR4G7oQfh03FO9NtKNXZ+h4zIdeqJGPPpBSF7flVRFBEU8339GtLRu
 ZLisWoRrk/CY9SPUoFAsm4pH/uHz+Xmnchaa/NGhcSsQGTsT2iTuOhEbUWEmUAsuA7NqwuQL67q
 r2rkPhX35Tlc7uLfdb3Y8o+kATWIBkxzVFwrrmI5sjD10g+DVfbDEHuIS2+6GqS4aGhdjuQWZWs
 VEnZlWVwyhjm9r8tpAOd22VRkf3pmmW1rV3EoT3Jxvh0cXFcyBY7vyZaY6KIZwybhcUTrKDpQwS
 AFNtIh/r+AEG7F5W0yP9CxB4yXIDqGEJXrHTr+YAmDRf2A9gHbJEYAujY6rKWIxGAtQbuJR1QBQ
 ryu87i1CWgMI9Y1kiBkDuSgZlOow68Ij0ncQ0eXcMRkaB34aMQDRnIfG0n6A7zou9aVDRv7fbsY
 SjyLXRT9zIuzijAmJ+A==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c41b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=55rzOMT110cgr2862UkA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: NtFl5_wUlH4xgMxuuRgnrNt0p3VT7b_7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SC7280.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio60.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e8e036f5a57b25deb9555d6a3be32..dfb838a0239f296a73ece2503811a09470229110 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4459,6 +4459,20 @@ usb2_role_switch: endpoint {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88dc000 {
 			compatible = "qcom,sc7280-qspi", "qcom,qspi-v1";
 			reg = <0 0x088dc000 0 0x1000>;
@@ -6689,6 +6703,13 @@ mi2s0_ws: mi2s0-ws-state {
 				function = "mi2s0_ws";
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio60";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			mi2s1_sclk: mi2s1-sclk-state {
 				pins = "gpio106";
 				function = "mi2s1_sck";

-- 
2.34.1

