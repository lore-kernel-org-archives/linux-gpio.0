Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833776;
	b=1Z7vA4AmxVWMKN3OrjkQlOkfLCRH1h1fC5rWHIC9oPx6qhVsZIIUnIuVUReAMxx/OFaL
	 abBSk0VYLsGAqJAaqWjx9WKAUO1cWGRdDHcMXN0nm7MYGdzEpP16sC19b6hZt8N40vQEa
	 KOB+V2zIEGUnWHB+EmddAroPlS1Mf408oRCWIjKOumX/eenLQuadoHQUfyspkq8kjeK+P
	 eJs4iPXJZB0+4qBwDuL+U81OYFVm6y/dAG8qvydMPSq0T25Io+WtMySntOZRj5JYtKk4O
	 wb4IQv2JLBdoV4B0cCB6OCAwwYh+BJdNPY5SouTMHCKChuoWDpW9ei62eMUA9W/92qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
	b=HAKOkmFyQdkaQB49f3h+NGtfnZjvQjFsl2QECnq9ONJNJgpe/Mv7i7y0k4eP7IChBUOa
	 zs3YMsJTthUCv0p4umJO3eq/Oy75O0EmjZJBxr+4D7Nya6ByYb1hFYoqEmxmXMu7sgKPo
	 nheeXNk5ocXL55wcZF5XUl0cGj+QJoa4TbZ0oww79c4yWhmZ3pjWs9+9W0zNWjhsG/C6N
	 gyYoYris2t5mqcnUbNIqNIQ7tyIxpUhD4Mr+QsPLRbfV8DespWvEa1fzucERBOyrLLWp+
	 y3plDCIw/gOyGaxBdUqf13ZVUXU4X3o87v2QR8oVc3Qow02ZH+PxJ/pIFw6TtNaYADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2934606A333
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2934606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aqw1lhKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTU92GGO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aeNU1986252
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=; b=Aqw1lhKwRfBEW6Yo
	Shv7x1C2XAdnvoN3NxiC8naT+ZqwglAvjCIsuhW/s60XvTQbKJ4cf8/cPWuXVZI8
	QVkei03kDPHywGs/pSeVIAQTQzg8EMdlHeYFkxPOGgJVWnGmXaGbXxAM8xEEmy8S
	PTabcb1FDZhSclidkJYGhRPLwzHcbJ6FsVVbAF4KgNhRgtRoCYwOGi3qwCxdrPsW
	xTJ8fhefFs8AqEzqJGjjAzxtV5C1IFEC+QJ1GtDkHoEIEJcziVJaxZD5d8FwvQsT
	nrxhavSDEWxvdl8NhF1yHADybZpmxYH7FwEE+oL5uPGYEWMnrM2oIQ6I0kxSUTVI
	SZv5xA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw3sh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:15 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7316bfdd6so4211585ad.3
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833774; x=1798438574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=bTU92GGO3VCao3SIEcDyCqRdR32zhL0rV+JsPyLJ1OF5FdStQkLU8f2+HQI0Qvj7Bp
         0w0RbEgd/BsvNWvPngzytzZoS4vu1Zv9gmRcKNwuqQSDbQwMgV2Sfa4ROqC02fHIHkzG
         YLA12FahFZzjsbSyxXfYfpvS8ywHtzgrhGYfqV3nIy6oPWV3WSICsSX3GWL3TDNG7Fyn
         JVELlL+wJloWSotZco/aQJx2L3ayCa1k0+JXVuLbL2/TVnwv3OtSNI/6AgzWwok2CRjV
         BsdbRMsnuJAegYclQY0SGPkAAEv1SNepFrnAHouZcc4YAqux2GV982/G8YWS/sBh3o1p
         kSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833774; x=1798438574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViGYy8g8+pl0NrLDw6q3K0ozvnNO9NmmJs8fhO97TN0=;
        b=JwYbObziE+Xk6o9m0+QLGdKakzf1JoPTMZSvcMxQ6VMzlv+gTg1dPrP4HFZTy9NddJ
         EyfAG4gwv67q5AIW8z2xFdWPsXQs1LsjM6eRGwTsNvxQa77nfffP5rekwBHfj1m2XBfk
         Sf1Mi4wYsOh+zZrjAWxpjfy+a3STLyONL8GJBIyqpI46guyVu1A9akr4q1WQeK+zwrC6
         UYbq9p+6y/m+8VvvmhgWiCTenlnBT4DxfnjA2rPJ+ATdXYWJj1VOuDbG+sjp6YclBB1/
         HqCjp+CZyvyTKSj94QDtNQELP2jYHvMGWBDjfn98DqdxoakYyNuEujZ6+satKkB3b/kU
         qhBA==
X-Forwarded-Encrypted: i=1; AL+hErFm0FNh7NfzsKh5uDUoWMlMrGzbDWUBuabGX7jFi1q8S7wD5PuwDear83bWYAS5/8TnjKNREnWyJpRX@vger.kernel.org
X-Gm-Message-State: AB4q+uHQNs/L+eg6JeTMBKozMdEs2O2z2eqUkC0JxMs2pXnYN1QElS/D
	XBuKxUyu381bGaAybxLRiNqTG6I5wHdQAIG1ou51Ut4opnh8qIxSC5A6JZ4qbz98D09QgdHalOn
	e1TCeLSY892aWUsDVtJrUxFcCKwklMmUegYplF0KGSSJQZwrqIjutzE+Ol2NXESDC
X-Gm-Gg: AZFdTZc3Ap66urpsDIfUX8bT7jxiAFNj1Ftp6AaIv1zcHkX/TS5K97441ExuFWREQ+v
	8HcwQuLJW44gxzO5Pdcsgv9FqhtI26KBFZXovkUw8dHKHPHXT8tx0dx7O0LH61yyGNRfzqLFNV7
	OK8q1QH17K1N2L2iTEWbHozsxN4JFVy4Lo+IqILSJe1ClFUCiUMxG3j6caBO4FFSxZ8Q0r0TiD/
	pdcUZeqgu5wzEukwaHcQw67xGBNyxA3U8uGhMvLrNgxo93YiBLg+NpyGMs8y6QVoXpjLa2XT7Fu
	B1sIVbswOvWfMPX31tWKPOMp3b4XyadQnMewP1GJ7emyNQ3KqeIUmsZAPUZTAawOIWmKrVXE5Yj
	RAvOq/kbEI5GAUp895HbbK8YKLqA6aHy6nDRSC++pGNoWXYVxSoawO5yo6K7Em6gFBquqtTadYV
	wgoOEyUHa8
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47106165ad.18.1797833774481;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c5:b0:2f5:961a:4f22 with SMTP id d9443c01a7336-2f5961a526cmr47105905ad.18.1797833774013;
        Sun, 20 Dec 2026 22:16:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:13 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:08 +0530
Subject: [PATCH v4 10/14] arm64: dts: qcom: shikra: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-10-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1FovNa7jY6DD
 qhXKhRFofcqBfNTjqC+h0mfs0XpzPtU1VFtYos7ZPcXtzZRubi2K5hG5kOV3sq9q+2p/vjQeurO
 lmA91/7c8PgNgzDg31CHo6lWdWxCehrn/6KT+/KFUs3hXKV/lo8+qxqaMT08mdoK3CYfNa7eKqb
 pY1KYaPQce6fc24pTIrn9eWaQ+DhMX4Pm2bFA7geAU33qkzm4cHvLcSw4LyrvXqVZ+pjDAdSwh3
 dZE4tSf9H18V+uswHi6/KyklHVB9X+dkrEN9aIV6LmpxVuVPHZ89NB5A3X9xPE3ajxdKxefau+7
 8QMwRdDdxL6Y/G9jRdtdUNKeS1i750neLYzVT0IDv9u/Wuab7XKdfHc5GSM+qVHsEfUVXMF5eyu
 jO/qCQ7m/XKzL5x9FTknvdMhFUqFWVKut0nTVkqx22ZP+3R+XNK0KVUvvMC28ZQ9tSpBJoBU1tZ
 mpDAIXn45fX2aeX5I5A==
X-Proofpoint-GUID: SVFzzg5ftQuIK8Okk3-p3QyzPVeqUlMO
X-Proofpoint-ORIG-GUID: SVFzzg5ftQuIK8Okk3-p3QyzPVeqUlMO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX2qemOdqrO/TC
 3Z1c0wfdJscvaQLQfW4KuFDScd/9S1z+CRKxQLrMvi1lWIGfcMIxv0Mbz6ie3+gFi6fes2BZUMh
 KFdiwlosaX02EuBHFNHyJ1mA/MKkm1s=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c42f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=tsJniCoxF0iYytplHVkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Shikra.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio87. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..ba44059d4073c48d6b73e650c60b44d927317c17 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -993,6 +993,13 @@ sdc2_card_det_n: sd-card-det-n-state {
 				drive-strength = <2>;
 				bias-pull-up;
 			};
+
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio87";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
 		};
 
 		pmu@c91000 {
@@ -1306,6 +1313,20 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		gp_mn: clock-controller@4713000 {
+			compatible = "qcom,shikra-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x04713000 0x0 0x1000>;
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
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

