Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833763;
	b=kAro1jqxyTxkFFeBClTW+Zw1UbbfsTmzTdDhMgJPdUO9QswQdjGfMqxXbsEMF4sNQRp3
	 GM+4tqrXSPtDTATAsK6KJ272VrT3o3ZE2OIWAsqwVOUi3bK+xNuRQYe0u2Vf8rdvEdn1R
	 9DjyyQ2+Cxeu4mh2xlo+ZCX0OKo5/fKcU6WyryY4P+btY0SKRFIkB76yq8ZX6zqat2MeT
	 /yKZSnhtjM2hwREcN9SalXq/cP82YaCa5Yre5Qj0cOrJZ2ep6bnyzu3zljflxuWMVgo44
	 saHfjAKXKmMw3bGKIvrN21qfXQ06caWV4izZjpUgGliEYsOOkWwFK0NJHQwgpD509Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
	b=IpdJckDKX23T3qhhoARcv+BCNZy5RDlY/8ontaZT6TWAffPTn8FSv8lV1GH3c1kB+pcq
	 2wVvzQuOuNcZFV8crPxVLGmUgvrcwrVvY8rBYiuJk26J1PfT6CTH5Dz3Gu6HE4e8xT1Ue
	 Y4R9yobIJJxSO5ICmo4qcbsLymGKW259iMWYQJYWIF8cVVjr1otSeEdI0gHEKRiXnmxkc
	 RN96/9ktYzf9IY5q1B8r020W0mTh+x2Rl9NZXFo1paeOKgkvOuA8GnZEto5yIUIUrgMT4
	 a++T44BpjKsJO9n+CR1dhNOAZWUJoRejsi8kKWy+SnzHo2Gi3we0R/JYN5HfOutmGuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB034606A333
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB034606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YB02EmQp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ados3602890
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=; b=TPBrV1BH3vQuBW9o
	lrc9IklS1b48DL03WePkp0bo1jJc2CoEWbW+xdtOjVoUubC/X8gVz8+jcLw0yC43
	d9GYBp3LJdqvax6KcMP3iCiE8md7U7gVswwnE4hX1Xv//73iyu2zV0TeAleA75Xs
	EeWGa5Rq8wSJab/X5kk/d2J0gNe8JWiLrhkYVkmWtj5XRMc9l6/dLM/PzUV2SMQs
	N0lLC9gPKuvow/xE66Qu1XmMxQCAyorrDHhVeCQ5KpXE98rHFtBku3/mEYGvKncX
	ZzX7VC3nvYQSjRkxbYjVYbhPpUddS+Icj+Wv8aw5iHfh+5ctqulV5kA3g78KD/jY
	gRRYCw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4ruy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f731a544d6so7353305ad.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833761; x=1798438561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=YB02EmQpPuHSndhjMMm6SUwBJJYd/UTt1gRscARCDVh6yqpL29URvxYgA93kNs3qQ5
         ltLkHnIuSdWbxlP2tIEJTVb+gBziDXAGVyeBe6KpqkMjio1rn2ppn4aArY8W6ih6x2eF
         ePt38uV2M5A43BoBgPYAwNu6fZZ4QJTHrXIj3E8If/ExAvwqEnFHjr4AROrtmthPVWkf
         lSt+X2VALzvGFJFsGJz8/klyvtUdk8fiEgh2xG6Wv1kWbfH9SC2fQUiCY0MhASANaIbw
         ZjjXMpEfl43m/H1vQtREw8QXE3o+n3rUSH47YZVlQt8tBWbF7xB+FfmcIlRazrc78h87
         BmGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833761; x=1798438561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=wvUm4LtLumbHn/KowXxRNQiNYpEfdZbTTXNGJHbvKWLD0Is9YjxL3dANcjX4r6QA0s
         riJKPlfYI97jhM9wvOsgyT7XAykiQOutF7VTeI2MD8RktFZlN4a+liUxt1tIh08+AvsB
         vLhniCfBTAlbUK5Q0r8AvGBYM4x5UhjwaO+8UzYsKT/2JM+BGWPxCOa8iZR77o9SMo8o
         7FBBcAmwlPFW6MKkAGNvHgM3NwRdmuqo1zJJxtp/jKwzl9n48xcfgouhVJZg91DjFise
         t32zPuX+q5rKCHKKU+GGI5ZyloSxKI+2zSsOeVVe1IO/tsq3z3MMUjaq9NZVovHE4Tu2
         9N4A==
X-Forwarded-Encrypted: i=1; AL+hErFlCKw8I2V5/Q25HUvWfHso3P/qYcI9n6DazNAiKdlYOMaFDU6RQRbPe5xticCdBtthPVAhfbb6gBFG@vger.kernel.org
X-Gm-Message-State: AB4q+uGLuHVB2fEJ2Mm4+pnPYpT4vEJa/m1xHIWGtnYZLT1r/gQ1je85
	AJGnjbNKvBWgThATb9+Fk+rPUlFzOjZPW3Gfk9x94Z4zoHIIibkdbpivrWGLyY3iCxTQBYASq6F
	5r0nzZTTkWiQUW9luRDtEu/l5JrB39T3rmTPb8PRiPKetktWzyNVrqEQF1EQgej1Z
X-Gm-Gg: AZFdTZdZ1HS8HC90jvaYpDz3lIrLKQVFeMrvK+EA4vdtzvgfwUW9okJVA5Q+0Jfy7MG
	ZiSH4pw0UwG9fzm8C5pOZWanKZr2oix90OFfs8v0ZgRq4vyo8s2Hmd8dLFLqwl9ldtilLanovMp
	xktmv/+mmxy0DjqQGC+Vm1S/Ko3cORz36Q9dizt1kl41J0MNZSLxb9fvMH2ZK+zNrxtGzQzL/R8
	bvlmf5HLoYpm4+N9qM0hb0uusQCsbabMaBJcw0GK4Bp7QoXCqZ4XcHeM2WffqS8DNy/oUkhrWxt
	OgfuuqOdIhugIT5AKr77EwHWdwka/PB9qhuBmcZLn9v18LdtGvH8c7PL5qbJ9IMu/el/QsDUfxC
	DRXTqls3pd6N4mOnl24+Slwvedea2aPKrUv4N986fUGRJ67d0G0YHZ/TTpxfjWGXY2NZcMw1A7U
	QzO6AUlb3u
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54330035ad.21.1797833761518;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54329945ad.21.1797833761102;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:00 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:06 +0530
Subject: [PATCH v4 08/14] arm64: dts: qcom: qcs615: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-8-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXx1UDoDhdJ2Cr
 pR6x3MI3irVOMbLa9t8o7Dd+ajEFjy15lt78wKRpCMOVCdwlTHUQ6qd9GGVemZt4euuGF87kj44
 wlTnCW4Cw59JtGvYZ1nDW6OBo9sfWTk=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c422 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: AmBTBLuXiuGVH_BWtXGngj0coYHHI46S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4bMDhDVfRqeq
 6Iyjls6YFrVB9kROlJh6jvxU967zAx2L0EQ8vH66T8PEu4rEwo0EwuJ8e5lpspFgmvAxnjNkA3P
 cxzlPjcvhtIywMsSbDbchIjaCae5fntOW/99lie41JKvH/G9kZ7IrCbY0VNB49jv9HX7G8sICZk
 PxyS1fJXvqm6zlWMY2pOagF15tgdK7xWI79t96Jreo84yUuPx5uB+0kRUOioYH/TCghD5UmBIjh
 zDW+/oJkFSxxPk2obtJ7kIBMY+fO8lUOM0USdVTl0HS+LpMN0ZgjeKlR/2yV4xWIT03utCGO/yl
 4KZzrcXonLo/OpPAltRanZqBZAY1FXait+pG1Nr7tc6qxs78EvPVmpqhJBt4+CE0F1Hw7h90FsC
 WXL01636Tgb5D/NPlod8mZLpQj3DVPCvPLXK3RRfZqH8thyqnKd66QTTrbJ+7lr4kclz5SpxYiF
 kYg7kucjq1BCuEHnXvw==
X-Proofpoint-GUID: AmBTBLuXiuGVH_BWtXGngj0coYHHI46S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS615.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio29.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892e7aa65296850816dc9ebaddbe3af..a6f195509ac2e27a4862e49e82cd9a0fda67d153 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1626,6 +1626,13 @@ cam_mclk3_default: cam-mclk3-default-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio29";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci_i2c0_default: cci-i2c0-default-state {
 				/* SDA, SCL */
 				pins = "gpio32", "gpio33";
@@ -4031,6 +4038,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs615-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88df000 {
 			compatible = "qcom,qcs615-qspi",
 				     "qcom,qspi-v1";

-- 
2.34.1

