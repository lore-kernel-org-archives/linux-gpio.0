Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730446;
	b=zSjb+y96v4eMqgk8sRDSjXuAK9ugsQ6+sn1ruB1P/pyqLhmmaSkHC6pPzz1yGdfC58YT
	 aiLuPuCh/PswCbW3vVRZU7ImaoMYIqcx3vAXwEswQP1BZIoLgKYVNOdcP8mKr+qhUsoAC
	 wPLT7CHf4BRuCutkKI035m84CdGmjQSgnlDTpoYekysASlKKjoia17Tok++31gB6W1oEM
	 YK88cJ00FtZ8NGD56CfsCZx+q3Cw9A0UklNqGIr94a1gXZpAicHR0NDG6t8BJgaDzItwv
	 G8yzuFH16xanh3HKgBKIAjUimDFYRNOzKL2hrKTQqB6lrinRelmlDEjeHIMaAGFc5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
	b=YGaO2RYQwaT42xR2l+W0ARu5ZsAQNBqGr+2VsSOd9CCNnFoXXKKw+BiQOGeGCJ1SoQi/
	 zDwhV8ms+UMeLtvqTISfK/kGeOuYLTT+0tTI7CBixI1jqSK2yfRM19ngV32ttTaJkBa7S
	 mwH4z3FiLu0kdlR9pNlGxDiMVK9FRjQsfqdUpMo9bDtauJc3z1HNZaI+V/tBVDv28Aecx
	 vAOSTgjlvNRLSNqAXRc8RDqYl7w6OD8X3TXcu18d7a9Z2t+13NTAczdo1oHbihAAAxedf
	 cWjljNoxKY1kpLJsjkAD0X1wO2avo20/0YEqTEJ+Jw579FEY4v9xewdwAFomgAEvIPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btCn3Exh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF80606A699
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF80606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btCn3Exh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCff9S046168
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=; b=hZhGweNidg1LOBCH
	MvsP9BHI56wJG9pW6ZOfE3XE6zUpFrA2/8/6egvO7rP1YkPG/nSjKpCiuoaBGw20
	WRxPJa0Zjieg2rJ/WhmKaDsdf6SvV1mj5CBWH0JJ+K5JaOcf5vhuix+oBkV4CGhq
	phtPx/5TWbxhjjmDP0cEt68KCTgTx/i+GDSWSiIEtr+VMMfx9bYVmYrQjW/4ny4x
	SNVT9yzYqW0+x4XM7GJHs8v6zWE+hluU02jZDmMMeqQkbQuPPOenDiN/v9dv2++h
	0jZHAdQ7/iC0XykydlNamc4P9Brezzf9hjebXfkdlmZBVM3XSB3Ne7c6aghACo8s
	3kazbw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu41p7y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso1604667885a.1
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730444; x=1799335244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=btCn3ExhqE+FDxbDUwuPzPcn+qEkgKWOR+/HuelZnckN1IxzSdb0i3xBunXIPMXpl5
         G2km9IRNAFDjJ43pJVhcBj7kSkHojR0LAn5jOO5Qq/Y/h7rpnaI1ILvV1qaBNS9q0fFT
         MSeFZZpYMKD/u4trL6rp/W/Jk9NAF8PLt/1UhlS42CJj4NOfsE1Yyqh4yrSv6h0U9Z0P
         1sLZ/S0Wfd4h/nnZgfZutc5PVmXuAuKhgXZ+HmYriSQekETAd57/3j5XZKy8xjCUCKt6
         HZ/eBC6Ruk1v0+I9w0/SA05J2Oq5awHYZ+ZaRIGIROeFWC6bbFHBdUgNVBLZl/wCmWhi
         F7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730444; x=1799335244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=mq9sCfNICdGUhkK0NhknCsWnfWl+yBuQ8U6SirSiyrj0PAR0gQ/7Z/OnjSErhy59nL
         J8J8+yBHQyCzranytS2pk94FRF+4nmYMXJeeInevJpdlVW+Ez3acqF4bpZ/tI657GSO5
         MLWxpXClDqzak8aw4jNpRC/rh4SMFhkQnJtBgZJodSC3b8E3AyzHTbv4BMzeQRk5uJU8
         kcaeueKaIPN74wtxqnJqCCMFVgDqbrIUOjgZZN8TMuKUxJe4lpalZXN9E1rPFtu4Dgpt
         ncMDGwG8pPxK+1AsnGsZqjukXbd818dD8ATmxahlnsRqimIlWQO3U0K55zt9f2tAsPZk
         cbVw==
X-Forwarded-Encrypted: i=1; AL+hErH6IqOTqQ7oiu1ZfpubShwXIwnoyABnw9m/D65I767ZNC0+/BLt9AX8kCXBDopDwYrkhrSuIViN209t@vger.kernel.org
X-Gm-Message-State: AB4q+uE+MekkBx7ZC+hTq4xdhw1eTKFlrN5ZZnOdkncLxUTGm796L4rY
	RXozJ9dv9bXojZwqFc9nQXh8SP4KORPzZsM01KMNp8zyoZJIbMCHkBkN1n11E/hVJjWlM4P6ihH
	PFbQMrcQutMWvJaNmTF8eprublOz795v7cJjVX3Bw1YdgqCnFvxmBw8Bn+JnzkwA7
X-Gm-Gg: AZFdTZcXBx8P8f10PBvOyUQ9AIwPMnS/tfPEXYYXAa4g6pH1YSL6HB0vLriY68z4Wi9
	lBykkIqpHiKgOLxpbipzyMAdWT1qeCn0G1FgHXIvnzOJ03DP0nTOUKkaK8onc31YNH2VH9tJFv3
	hM/6DbSUyq7Nckb3Qytzpss4cFuYhFOe0e7kYhksAOH8Er+MUymyQh7XaJ+tyCsv8YSyVTg3yKn
	Z+uHgAoM2RtsCH5k/aZNVrFBx02wGuvtq1jxkFTqhEh/1VmkPz8asTHuG9KW5/Yq+qMiTQPI+lP
	01VZM64dXdRkZUcmTTw6uJr/tnNEOU+50lyO83++dEfN7q3DPjIV4bSO/15F6+gB7JrDqwG2cFo
	WYlUzIerIRFYsVYQmHHyz33IA4WxVRk0mZ1+9Xx6ylXxxH8iAX1NGJYMt85xbKKIr7ykv9nS4MJ
	4mxR3HVu+8j035OGqIQw+1f+Z4Ty15iNWsR469s9dJE5a9NIOtGxPZHnF4ZOzvNnaiztk6Gj35
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664405485a.59.1798730444177;
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664400485a.59.1798730443570;
        Thu, 31 Dec 2026 07:20:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:18 +0200
Subject: [PATCH v3 5/7] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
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
Message-Id: <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gq5qJwIu5LefEpH9l1fcEyGbtG4u4S2ksd9vc+owGTM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK86XbFgDvZEKTYxDKCXeQfWyw/KyKQYNZYU
 ai6IygJYyGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvAAKCRCLPIo+Aiko
 1ac1B/9u0dtFM92p/GxYbuxv5GL9LQwZsc3X82a2GuKOmFReNsIG1YJduFuuk2Ej9Gh9zYNcFl/
 82wqJqkxueHikBGLO9dafkCALaPPjKOuB67iOdQcz+ZUIKnsasPewQmijYIs7HPvX5K0zdljUqb
 s3MRIFHwYpngvNPj7ZWnMSaijeIAwgnJLZWs49al6ibTSR9AclOghkxdT8O6GYUj0fnpFXs1Z8w
 UEMFhq80aus75yiTGfhrd9i4aOHJJvVQPi1uRdC2xIddTDVgbraWgoTbycIsBPG7s8bA3VptDT3
 jnKwvyztuW7utm5kubVos7RAgMknfZcuHYSx2SRQoqJsEUZG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX4SBbOO+hZ5dl
 NLKvwc6+ICyqPrrmDnET9mZ7aY5+QVy3lGqC+hYTe64KyA1jVtCObZCPp2ziBf+CvoNeuamSNON
 8u1kyOmz2cf6WR4H+QNQKVHVoyiApgU=
X-Proofpoint-GUID: 8T-plAD1IQC5Q2nxhGDjJVzRvCxguYn6
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3672cd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX35lcqdl9kn5G
 Fgpaj1Mudkw2sr276+Z36yLYj3SCwAUnE0KscHzu/USRrDGI9HHsysO6XVklhf3nZZduodF5Len
 z6ifAGNxO23ReSq+ulmI2VnT/AStEUjgUsHhVN0yZfniJ9w6J9TGe7ReaFOgcfsL9ta5MBAPMzH
 S3xY1Otv7JsCGSgERD/XDuTuK6lJ4SJy85OZPzfi5D8wwD+7sDCmBBZLOjafbCvnKzUEZP95z9I
 7liMBEkjD8gHyjFu1N6+eoqBmxdaZeMQKDU3N4LKVnK6LkrGjhsOZ55dPxCmfym9PEBtHvHD2Ym
 H5XqKzfINAwxC1/2VQASkXAP90fZC8l3YTDNvkxPewCuWytolOt9ECPCPSOXyuWqP2oJngKd7FA
 ZqRsj6bLRxLMOSyUnvoPaDiC8rHJttwDZrM0EzxiiJ8mQ2Ahs/ov4tTGFwgfuic/SYIhUTn4CVN
 EDlvqwiK0DLFS4vSzyg==
X-Proofpoint-ORIG-GUID: 8T-plAD1IQC5Q2nxhGDjJVzRvCxguYn6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 75ef02f2a675..c7854ae0f2f9 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1201,6 +1201,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

