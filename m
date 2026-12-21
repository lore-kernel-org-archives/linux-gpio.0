Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833782;
	b=D7YVqCEHXJh/DQ1035NRYk9cLeG0oBOQM65JiMFnbScG7CZ18yXxzWD+oChiGTF0hhdF
	 Rz/FjOZRebSOMzgNnZ1uGwEfX9zyaDGhch6Dytxxq7JW7zmBOH2m4lWvnjv1NfWtc3BrO
	 MpdXkeKj4dZK4xWmfzeKvLbiuCtKeHaKr2Wa37Ksu2IWiFfqP0u/Wznklc3iiOcpm6C+o
	 1twvlhu9+0zo3qOZUgsoPlvTfa7767ni7ag/BT8iY9+CCYnrUoaoXvRXM2HjhtdNapUiI
	 4H8UGNIw1c9VE0vaw4UOPTGW10OSMHKroRHCfi4Qw0PEqcL/+tG4+u0gbLufbDBNEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
	b=4V7BE73dNxN0cJVKlBEszY2StYr122G6WIVRjuO4aBuc/o6oFiAi485hT5mBtaZS3pJN
	 8uraRWr026oCds2eizl2ikuxP7DMQLLVNm/1T+jD+maSAMIJAHDPZ9ymJC0Zs0JFDTIyH
	 739Szgk5Uf7ndblTelGf/+YJIucNMdmRGXAOM+NWeV74iAX+pajJhizM7/ppuRDSLhhZX
	 UueLVVhdW3PYEmNl2u3nEjmVVitigKtzyaSjEF2xhGWjyS1hJ8W+Wedunht6hJTZIFZRo
	 Fy6qdoUKI0dPYMyjupvAVzuQTFtENhGNuG6zX5+T/Ozv7kSno04hgQE9aNA1r/57mGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB4D606A335
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB4D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ae8o3602896
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=; b=UR555cItt2oF/HyJ
	wrxoQleHtaKEsydlHsDbb+Nq6BGT58HfUblb+nYRcARb29hR74Y5tig3l44bkU6O
	N090DFaZhkaiu7IP2+BX9U22kliSRX5yYJryr+nivQ2M2+p2kIVHs/expX2zZyIr
	y5ptm8JKgDRCEJaQmagLSx+IgI9Rdp+5maBmlBzAx3mKLBQWABwFElnJ0dI1hMB1
	tEOC/UKnMiLjZPqWJ/gK73Prs1KQRFRv57VpRxFfFXEwLjZTQRLVgzJX9D1Idlfh
	X4+4uByrb7UonYSabB9DqVKzyKjMM0ekkWe+iV6jWQYFPkru5fm/dnmxbrPGvlca
	PG5h6w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4rwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so34893265ad.3
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833781; x=1798438581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=Or4SHI9PrpJto/PimIFjfnz1WlUoCzkE7dV+OGtANAAlVM/JTpbEP5yP/6mku/v4xQ
         Tlzu70/k3LUSm6mg54GaBXUDTpDt8Jyoxokl9ec5qV6cXhs9W5J8RiSGkmvhnKKumGIE
         E9cH9UzUWHDhMf4HvpFPXVXP1E04bZOfmUuEIrLjkCeaZsJO5qaZHnjisT7cvU+4b8zk
         BLm//wNaSiYnfp8a1jJJHFI4/iGCbSPpoyTErAwis3+FkKOSdnrQAh0d+u+FwdtjsBjJ
         5Mkj1Slwy8/h6IfcXdd+To2Jzz6JHbXm1LZzdcUWu2BcyPO/CwtnnWceGDkfziKLmXM4
         df0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833781; x=1798438581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=H3nf+CVo+F9091Wmw380chQIPHDifqPyDivHYUn4/0zwcWgzbCwvOPLMill+x/vWgw
         WprZXlhiEbp4NyPaGXIvJLdiFzZn/+tA0NQqMQhfAovxcKKiYqNXQoUGxVowF2i1gyxJ
         9X58O3MGQS+uvb13yfzvnrQJ10Z/pOsGkPd5fFqT3s2qX4W1aVpU2lwjOGDMWLZ4kwL8
         PlV89pprFwr+DdMJuccF8c3VcWjO6Q8QQRdWwNyCp7q/u0F3tWGCbSW44OTtkI6pYiLF
         f/YDf3QU2J18DT7DqjJuM6K9S3zDz9/km4cqFjtz3kJEAY3HXsaUtOoZJP5wn8Hx8afF
         m26Q==
X-Forwarded-Encrypted: i=1; AL+hErHM6DfUhmkDje77PfZmXY526/PLmrrZ8JQYH+XcVGRrRqYMCiR7vNSh7If/7YOQwNwVC1cSOrnHsxr8@vger.kernel.org
X-Gm-Message-State: AB4q+uFpHBgUN+yFMFE/yd9meE9M7Fyu5Tib21bl0gUCjUyU7yvbqIM4
	Zkq/zzdrzBTTQmokgonJJgdFXya5/v5mTxPj7F1Pb01Nu2TCYNLGKR6MFDSFNtJj0mRL73xT1Zs
	byf1Yj5OGQmJQn6RTmhlbdy/FOiWXttUixk4iInQIWdP2P6ipNaF4PJAowgtSfCfb
X-Gm-Gg: AZFdTZerwUjsNRSyspdvfGzWYyTKzfoOu6o1NwWn/t04XTx56WX76HJy+kBWO0/j+QA
	PUyx5SxZQo8YiFDNRLsbDnEdJbfk1Yn2Y7zUhlC1sxLCHqFbtAEk3HBfFm7lklw2X2Ny14E7ws5
	koBujshZ4J6T/IXQ0t26XqQmWQBo+yMuTvKW+g+WTf8wIMrnNrDreWNCQq1efcGch+MFNqwpv5L
	/uOxGNsq57s7rsHSitml0z8IiKxOm8voNGLUzhf7eyK7YpG2uW9wwG47o+JNKcRDLeAVryEuBpC
	KihqK6bq0q1dH3uqbLKeiRxPLsbJj75X2geHFSRlFdjd4fiXXrbUMUperNKytb1IghwtR3tO/dp
	Wgc0EqIwyw7eNyQX0LLiAlIBbPYBhUItU/AiW5xwuh4ESz51g6YR1W3KouBY9Uu/KCBXOwQx9SP
	b7ANcGiBtz
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590685ad.20.1797833780911;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590285ad.20.1797833780459;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:09 +0530
Subject: [PATCH v4 11/14] arm64: dts: qcom: hawi: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-11-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/1fH4lsQAMIF
 BzwayPUTIclFU/mMts6CkZwhUmG4smc6C9alIJWrT3j3w/dwNIaGUOPKn2CmFarlBA04WUDh89j
 Oj5PmIT7e9bxkU5xIZ8wUQQLz1UZVis=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c435 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CcgRtDh0wOWpDZ8DwxYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: PNgsPC4X1TQ22TiLrPOGisIDsE5jqq5m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX9GD4niMU9CjE
 76uF7z1QryUT09gbS3/vSbc6W3roVIAxgF0FeDX2iTNaYAW4XjVviFT9y/zxNHt+8sgrU5nmG5u
 DyFRHQECP78Uju/ioqlIjtkHbZHPi6P8tmoryX61bqNrS7mof1fv0yObuhw/OJXUCGXNkkL+zX2
 rzuKbWgRuBZcAGS039iSDSctvrBa/HNm8seqLg3SuVDBoQknuJdPu5k0njBvbj/r0pEqdSL+txI
 96Zg0YQh3kzG4oYkBNJIgU3TD5IyltuUyPD6AvD13PtkXUjWxc9/BMGN+vGaiXbN+HgUqq0z6O2
 IqwtfOd+xHpma/mwq+zhWcJvhid5pmFoib9iKJEXGhi8WhRF1NqlFWc0v0lDznP3EsxrIKQyUpH
 hp1RhN47JsIGNEICz+mbVOPzjPhP6FWKh9vnXd/IbuBxAIb1ejTmcS1M7me6cITE1XBQtyy46Jl
 aXfbER2gClNYpZ7Kdxg==
X-Proofpoint-GUID: PNgsPC4X1TQ22TiLrPOGisIDsE5jqq5m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hawi.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf74a1471a8cd25102f777aeae32000..b0b739a7cd377eaa2a708d6c64cebd2e62d98161 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -2018,6 +2018,20 @@ cambistmclkcc: clock-controller@1760000 {
 			#reset-cells = <1>;
 		};
 
+		gp_mn: clock-controller@176b000 {
+			compatible = "qcom,hawi-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x0176b000 0x0 0x1000>;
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
 		mmss_noc: interconnect@1780000 {
 			compatible = "qcom,hawi-mmss-noc";
 			reg = <0x0 0x01780000 0x0 0x5f800>;
@@ -4657,6 +4671,13 @@ qup_uart5_cts_rts: qup-uart5-cts-rts-state {
 				bias-pull-down;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_uart5_default: qup-uart5-default-state {
 				/* TX, RX */
 				pins = "gpio54", "gpio55";

-- 
2.34.1

