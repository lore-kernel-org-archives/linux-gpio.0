Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833750;
	b=hpPA697hlMBJq712wo9pSumOYcu3lm+o0Zw59kq6Bv1k2A9REQagIz7KHmAHLU2rYKPj
	 g4IRASIeSyglumRVI2rEbRPlzs0/HTY8SDn1rCBHboIOkkcAyj7eOLBPWYAvByEAfInov
	 VI4ali6DHmArgQAFNA7Xy62hozJgjmGgbRVWGd2dA/tIp1wbFuIvF+D50m5p35ZHk+IJp
	 jYSRgYn5Z1Z36VbzZu6oWlrxsEO7kXhbNJlBzSrnj5gpcidGyooDAotEtAYrH9G47qYwR
	 +RHsmBd9cWFUyd5AnZ79Nm3Ue6n8x/bQNLRoWhNMmiwPUYO3F70NmxGFlzPiCofEhuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
	b=F8RpgcSDVr9QVajDqLkZDh+/nesn99RwPhLa+Xjo5p1O6RpWyEVRyF3C5DSVA/5WFRGX
	 pMAwbBFOosdxPm8EVXGFsk54TF02qD/LEQe7W5TOqa+MbBJti8IYpPZLmfogO0Pdm3X7R
	 Q7S+MvqBqbJctkdjBQO0QJdggDaGi9cuWz8Nf/vUQLvh7CXeFijXqX9dSQnpKOXvC/h1d
	 ckIc0Jl/YMMInetUWSa4dDqQ9EOXhdoQEW+nn+HEwFpV0ApbHE6tnpBiHaltcPt7Ii5Ju
	 iIPh/Xw06nkINeyg1g3EO0Va39d2eCYvp4qf7CNaLZ8CpxFmISaznUf7XeZiglSz+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26744606A335
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26744606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aerp350971
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=; b=dhuU8ai76ediYUuF
	TBPCtdVa0ARgoQfPZZDc1GAGJsVMN2Ddc0natEtRap2l1wFXUuLKzxbp4NTiExR1
	o5+cqikVVUp0Oddk8TKRjuE7n8GP8Wt1h8B2G0W56f3M8sPYTu9mxWbA82oBcQQ4
	HRqResQd72Ew/m+bi1F6vSxEJ8m8OUbwmTOJkATc6xrt9hVipCT9NQixTcPAJGgq
	5Yfayhkhr9WCEKCZMMvwWkgmf0vIHkHwKiRAekAFlLnY060VJ4DeXsv3ZYpSD3Lq
	0O5DnG5fEO2unOkNCBssIOUesJ/9XVLcyDCEUIr8BOm61vdgYFXNHL+jwWY3Edxl
	iv19/w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79vq1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so66225415ad.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833749; x=1798438549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=WVlcBCQUX3uWIwr3GI2tJ5fZ8levFTJiinQ/wVL6BOjoO/ci6XI880J6JAlWJ2o2ot
         FoU+J2RVRUY49/kTg7/BpIYddPyQ3dBU6xwCl3yUY9wkGo63nxUJQsg7aG18T86kHhpe
         YYx9vETKgy/jFvf+PLiDlSQRJrJF3hxs85rhnbIz19ewIEnoiT/ZQN3BoY5vdSzj41NF
         rAGrj/s5vQKWA55j3YOFLTmF6lGGKSaL+ZvZr3TlnXW8HF5U4fogD2KlxdGfz8cwRQAs
         pvnpvBh1o0OQ7hI2Tu0TpHzZr/7n4S07r74fkCKw2hJ9c75u4z9YYsKp2epxLoiQ99Nn
         cptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833749; x=1798438549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=nJY9WbgRKkcaTJAfQKJSwxaH52FdBNTCmsCSzE9d7/pOuCAK6ROzAq+m1uYC+qywBu
         74JiWYKEFrhf+jD2NOAjpX+LILqxtJwgft3wDZL0qnoXGEGYm25ZudgFjiD9q0SgxXn7
         Gb93x8EJA/EulZ0zmVscp7EnVsKJkdxi+nx1nQuMPVZJNxYI7BMjYIy/gRUhCm2CP6kA
         D9mU9mq4EQFfhiqxDXEH3n8gqSNzWuOwQA0IkhSZOeNoNPwjPeDVvbeFBluX1xG+60v3
         HQ9mEieVKXvVmfeL+nJKEjsUjGNl9BMkmrXQBtQKMmkfhXHDwoT9u9EmS2AxAcgxDPbA
         hj0w==
X-Forwarded-Encrypted: i=1; AL+hErGLZphTF3lKP8sSyh7fUm3NBAmlehf75F5i41Am5EC0OqCfq6TUHZ/CFLBeB+nTQmM7nBTq9CR8Ijwt@vger.kernel.org
X-Gm-Message-State: AB4q+uGkhctJlVWJJgV48/yY/oWVviTcHsCMcbcvDvmNkp1nayWg9vG3
	5WCyXwyegFlSidVozwy4GYSrmcGDQN6vrsBVby8S9Ey+9PxqUKqXg3dk/MMEmroZevKXOCi1/cQ
	H483sLlNSaIHlOmMC7f4yCFAEHopiq5LqS9xbs1nHQ1pm3iCkXwk0fyWmhCwOkojf
X-Gm-Gg: AZFdTZe8CTls+THG0uMUigbInm2oxdITVk4GhEOQw/3YG7xfzHMqwvpPH3t7huCR1IW
	/h+wqfsQQEax2jMHd4XeM/sVtaMywTwxsluCrIGKHZ/f00N7wP8F397DTn7rOhKikvO7EVd73h6
	e72zilOJjCIJog0myfSEx4tiq/P8nSEvnGZG+C44vn6+renL44HVOmjGPFi1+E6Evp1f5MCgmHT
	5/BIJNRQzc5BNu76gJ0EidkJnDIIjgIoF9k6jM5PKfR7z95/Fz+T7qBF9VC/uLK6GGSc1phKAGk
	OETw+ZjjqM0G06f5c0gxz3h0p/VdfcJ1vsGgwlH/Q5SKLLFV1lfceHXUjqFW7c6yNDuA5TY8MmZ
	NmVfp2ymAl1yCM5apeJktJeX7MTebrCJrsiHhS7zZGFIIIqvRI0ma3hdnfHeToNklteEdaamUh4
	RPjp/Pr8rR
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217295ad.40.1797833748689;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217025ad.40.1797833748227;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:47 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:04 +0530
Subject: [PATCH v4 06/14] arm64: dts: qcom: sa8775p: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-6-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX62qRj/Na7s+x
 RNzPHoVgVOn+YLteYkWZKd/4zhCfwCzk/5zGXUe8fHUoklVn+QQSxcPz4pZRniiqGmktYB1OZEe
 5eOyXAgtYgebBzTKupJJJS1RGS2+WIs=
X-Proofpoint-GUID: 34piInGgOI1k3iZElYbQb_jq1dhpdDYC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6KJnPk96RSn5
 Aoi0zjs2X1rmVaf4MkNDdbmJRgwjM6evtb0E7ScjdMIBjG5bsuqJEYxXarNz16UkKxm2mi90qAL
 zDXuP8eCvYn4FrZCjaiUVgJbbaOxdNda9h/6uZRO2n1jbwWQwwb7lolIqb7omyGEcegS3aT+ZoB
 bvjGad23m8mtIzWXYls2TmdUggWl1tbYz1K1VwCCK0JjU9X4QPbDnn/PIA0rY/kAgpA9Oj3HhbX
 knu00Rq7+50mcy4bcGesQZI8N6doCfz0Pr8j8CGDS+nsv5sjnBCGvDxwVv87f5MWMmyh0aMqAFy
 LWPVPCSWdHrgyLwYOEgy2H3HMPAg5hdXD+a83iRh6ae7kK2nGUe4fbSyEXVn4k3ABpdUisfjdfE
 fHLNqXl4OQs6cUj0nWHvRcbrAmH29cGpxDWT89RmcMv9eAbcMUf0vbm2fspuX3bGjkm+8YgYBZ8
 /j4r9vr66nxi0dq6TFw==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28c415 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=qaJfFEnBwp12TzHMd1oA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 34piInGgOI1k3iZElYbQb_jq1dhpdDYC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SA8775P.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio35.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e1cdbb7d67a992172861a5a10a05a..4bba23df8a95d306867e22c49981dd8c22d4a6e4 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1849,6 +1849,20 @@ lpass_ag_noc: interconnect@3c40000 {
 		qcom,bcm-voters = <&apps_bcm_voter>;
 	};
 
+	gp_mn: clock-controller@88d3000 {
+		compatible = "qcom,sa8775p-gp-mnd", "qcom,sc7280-gp-mnd";
+		reg = <0x0 0x088d3000 0x0 0x1000>;
+		clocks = <&gcc GCC_PDM_XO4_CLK>,
+			 <&gcc GCC_PDM_AHB_CLK>;
+		clock-names = "pdm", "ahb";
+		#clock-cells = <0>;
+		pinctrl-0 = <&gp_mn_active>;
+		pinctrl-names = "default";
+		assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+		assigned-clock-rates = <4800000>;
+		status = "disabled";
+	};
+
 	usb_0_hsphy: phy@88e4000 {
 		compatible = "qcom,sa8775p-usb-hs-phy",
 			     "qcom,usb-snps-hs-5nm-phy";
@@ -2515,6 +2529,13 @@ dp1_hot_plug_det: dp1-hot-plug-det-state {
 		bias-disable;
 	};
 
+	gp_mn_active: gp-mn-active-state {
+		pins = "gpio35";
+		function = "gp_mn";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	hs0_mi2s_active: hs0-mi2s-active-state {
 		pins = "gpio114", "gpio115", "gpio116", "gpio117";
 		function = "hs0_mi2s";

-- 
2.34.1

