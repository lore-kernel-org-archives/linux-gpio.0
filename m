Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833769;
	b=Uw5rUfUN8kfvyMqCQ/bI9dDWer+tnLW0/kYmSH65JTMsqc89DyrarmLAHDk9t/bBzdY4
	 WPUQzEo51kq5yv8D1GD9tUdowuY1wEt1ANHf9yXFygmnRwgCnWpVlX4hn57Cd0b+eHlQr
	 HLxqVVGiEOX1y3sYfG3R1qBaqnV/xWSgeVMj0E6fu2uvYYFgaiHwP4TV+ZZYIcn39V8VM
	 ivPVFDrYwBpvqzbwJAE7YqE/jOj8ak7iYqC7Z9Hcjngo1LCPymtA1ixCO+zZyeuHmo7ix
	 QAY4DRX77UKJbT3pRQzZTVWZV6HRoHMichQXTOCjuExSRCiJ4V98r9UVnQxL/Jr5S4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
	b=KWeYQBakHqte9XfgaPSRfD1U65mXyeDUtAA925XAfsrFdqWXuXXuVI7MLXhKC9kVb1pO
	 QMLsuHy7mh4HqLvXNI5QNI5Ch1UcYTltmLQAm8S1QykxLFIlQgNtOfwhOZWL8F6OfcOhr
	 k1Qd3Qapfh/yv1F5l7d2CGjnnF/rUVEk9yA3cXnC0XSUxSWjG8kTrAi7LjCBE0OPsefG/
	 E3tA091tNYEDJcR9HrB598xe3Dwz04YxnppMQqId62gIdAbGbtFhesVLX81nLkIWuoB8q
	 xEissLoAkDeq39+nRxINiWzfi/rthIJmPUhfjS3ZW+vxtBnpNllXnnEnFXltQrtxKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F030606A33C
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F030606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afV8350980
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=; b=KrGltxQwSUdItAuF
	rJHHvUfCbylWBjBRxTMmKX1a+84E/iVA65CsNtOuQ0BQSulKyZ+RDKJmRxT9aFML
	9XD6XLPF2dCOeTD0W72QFNsNiE4yn4FVvump/6wiXNBKFJa3zBND+Q2YW1JwTO8x
	xDN51xvz/VCT6QIRKcjocR0N2oagjmmwkTY6Wz23QvssvUht9+JkfDqOh0VZkIRX
	a+zV9dYLtAy7Ob3XPbRKi+txEFHfOp5V+MFBDWVFHtMJoHH6ctgh39ZqulkVN+RZ
	lFXik7AUwpMPsBqUVLEfpLhXQI4lWMdyeTMhVCSSEZESwDMh4JZSJf8SlVL+IUJv
	jr8pBQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f731a544d6so7354275ad.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833768; x=1798438568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=CAy+AOOY6BZ2uCScmXO/d2+CmtJpM0GYt8HYbxU93K/XERQB1qWarjcXiShgSVAD3P
         ReD/L3/wmWTBtD/h7QZBMWw+NWQJ64qG1aYwPJt06eKBTTiKxDYH+Pcq5q8x6Zp/6F5A
         pbQM7cyiPrLBnx5oE4qBWoQu9tn9lOOP7b8KsuACntnvneHsB/YOSBDQZ/PugETgLOfE
         7i47QkPnN8scW52E2eR9YhAaTfx+dnBnnxi3imaPe8DtTKwGBzDMZYMis6iaD/WKTEZn
         F0WGmH/9XXZwICllXA0kK0kkOc1Oub44HA9tpBH01n0JBRgaFkimzc2ogK6h8pSSrrAI
         EP0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833768; x=1798438568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=c6vUALITheC2iR+hHailoTdazmvLM6/WXEA7+k/cjX3Uo6CtG+xbNQmtI1nrDCAFUi
         lbZ3r5/55pKjqXF3lTqvbH07rm5rjMTh33gaXzTMs1zMCb61Ydnut3XomgvxOpaSOTQ6
         gBLwcAE2sZzBERRigxg54ab3CGZSI2zUTuGN0ocqd+EwC3ru7lQLeIelByUH+aDdYkdk
         qvxAKcFKXvZ9xifgASm+uxWac6oqxYz6vUlbK85ky0Fu29YAeCp0JtKoFmJBtugUg0XQ
         aUZnZKdcil5txb7WZb9yCMKet+H1OG8RqEUx4hp0pYNvioWddc9Ap54Chwm36GclhzPp
         ttxQ==
X-Forwarded-Encrypted: i=1; AL+hErFvBGoY0b8YTXowr21fU3LPG3ulejuyYlbDJ03t/dpQ8Z+2z8MU3aujTkx8ol3zhDuQsUPesx+sHqnY@vger.kernel.org
X-Gm-Message-State: AB4q+uFZzWnly5CFfoTrZYB/eN76HZqlxcEyXvwM6ruGx3VyKMN50trb
	54Tridt/A8JUaOVVo2fxhRRlonRg66I9qm7j5EHZPXR6A9y/Yl+8zZPSeazKe33Hmae284qyd2x
	by6Qe9hZiZyHu7HI31pQgqa/9uST/0ssY8UFo+OYoMrt+JcrkMKrE68/DK5PEoJ69
X-Gm-Gg: AZFdTZfMZpcuEowz94BaQ24cM0zpxtlvebjC2ldwFxneIYbDqnJTUqymR8NR6mqX4vL
	0ww7kNWM6D2LDmKu12uqtiS9a3dCqtAhpVVcvhAS9BvPRLLMd9THzFLz4lZJzE3PloEtdEl/493
	jj6Ilk10TRDU9w7wn3sdTmYKYmJvvxhPZguwa6bCbZk4r0HDfZBn3oL6FXth75OG5KHM5XKf7gm
	92iKsPYDe7NaVAJrzimmx36LrhhRSl40OndAzgH04IXYDYhkN6y2gXlUAb8JOruFTq8aY1b+7/A
	9TP5jEorxzhLT2x8d+Yg5MBg5WB8P8x6igIrurYrGXbgJiUUUsB1HpNf6nrWEJpk+QHfXYELAn3
	pSIrrdcp4lu1iYSReSu0AnEiEWEY6fxhcSZkqe4KR9X8y/d4CWYYKxyDSadzNJW/20sRdd9zgfQ
	xIsQ+xEsuo
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971595ad.22.1797833768062;
        Sun, 20 Dec 2026 22:16:08 -0800 (PST)
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971225ad.22.1797833767576;
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:07 +0530
Subject: [PATCH v4 09/14] arm64: dts: qcom: sm8750: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-9-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX7iHFwpu/fe53
 3JWgfoEVNWRgHQVgtCpCwa9dyiPO2y0CSaUFcVwPi8Bhp0ZPGx321iL++9142bGH/EjVy5QiXIY
 OxxHJfBjedBKptka5E/VYHexNT6Hgkg=
X-Proofpoint-GUID: uXZ8qqOrsAMFKfhxYAh7dI4Jxye2dFqq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1r+4EpiFNmhG
 Z8Wir9XTet7GKwjrzoQ6zHbPPBvnoVcwVEwKmbt5R1iqSs8VhIZjFfRu3P3iZxNTbpav5QAijex
 +xAKWkdo6FpWSM67yLz+noPcpTeQGhfjnvrHARRWAwfocNLW+TuYfYIH/YgYTgeb7UuJP//o+8C
 aZk5ULDyn6MWKFFvxqslXpuEXE9v6Nv/ucCU6JhMNOgSQ5ZQj1LqNySQ/VXjNxUpY8Qn5xhazjl
 om1jzG5tp+4b79t73e31ElSllORlXb79LMrah304NKSOgUdZ5Pr0xxTaOBkK8rG3NhOkc5mV0Ra
 xHvrGAVVS/8WhsDkw1RE8Az61xIYr4cKZHTe7upcNLKo22GKHQNse5HmZ4MK+4wL5j74IE3TyYR
 07qHr220uXaDDGgW/UONFIPNv7cDGcXPLNXOmoqW+YEiHUvh2gQyccnU0jxFFUrHNDWzh6AMTVF
 ysYAVqK3lrZIryxRCbA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c428 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=HUH64fiotF6NkaGqlAwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: uXZ8qqOrsAMFKfhxYAh7dI4Jxye2dFqq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SM8750.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf4ec7e7932e11e4fb823b418c9abc..2745a95b739a23de7a11b04f3cef4a55a5972194 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3268,6 +3268,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sm8750-gp-mnd", "qcom,sc7280-gp-mnd";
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
 			compatible = "qcom,sm8750-m31-eusb2-phy";
 			reg = <0x0 0x88e3000 0x0 0x29c>;
@@ -4127,6 +4141,13 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1

