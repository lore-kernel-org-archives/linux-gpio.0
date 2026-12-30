Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613247;
	b=4bcx0b2FrEKmo/oS2lkyE+6iXEFLBQOs5WWPdbM+nN1U0X8Ic2Yt9Sw1XLIuBEcVwZGh
	 3/THX8rWpjAcIFU/XIiAmVMmAvLGmhqlew4Q8mYTY3Dggqew9cuH0yY+PjJ78NVCCRdQR
	 uaTOUj3m2H6xJy6jysgp0s8fRAst3mTZjYBZ24yVu3PUCNjDpJ3B5NXelIi21TMMCe5gs
	 xAKB5PSPKAaFS+0xciMa9HIn+8YlYL3mUYG0og4IB0KTXtx62r09vlWa4A6YNUD9gK8hw
	 cw+/bEC9piRv1WHd1zLYJU12BVKmOc2BO6Hp5L5KfvZecc6PhYMcBR1KuwiukGBlSAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WOEWnhyosqy31XMJ7DHsHieTfu/aAy/5c+vWY//Q9fk=;
	b=x4Xq87hUPSIUiHHGOFXWjSAgc1CBaPMPiNeImFZS7Wm5FjbR+8/KcWslNgA569GunkIr
	 4zlLyVULVFCELSQ0KABOIIjhH9887gmHu3KGtoG+AYJ93daaP5uoM4TR7R058spYvpKoB
	 p5DAYgUnnVSoA3lJFYXHVrB6IuzNjTOPXNTwih/wt16R+mW+e5Van3HuqafnSwXWrgB++
	 Tjo9jgWf+1QMwYSkuuwddO/kG/RM6wazfeQx2RSjGCuHgd3hfSlFced60tPlSf11QtK1z
	 UgpS3jL1Sy6I6JrxcgLrnYNIeoRyHX3xi+wzzRylObB1iGessIxlX+kWAgkgrkgo+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9dVqDIe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78E1606A31F;
	Wed, 30 Dec 2026 06:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9dVqDIe
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aBOX2475485;
	Wed, 30 Dec 2026 06:47:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=WOEWnhyosqy31XMJ7DHsHieTfu/aAy/5c+v
	WY//Q9fk=; b=l9dVqDIeoX1U4icCkGlntVjQrtKoh2XD+5px5zFRQDSQ3Nxmmet
	rQk9adfBgh0/Aqtgn1lOAu7dCWNmNEhFJjPvizORFmxFL0BYT/zRmmbywNm1Se1i
	+8C1yVOgpa40TICJNxJxSDUWJpaCbiGO+DbUnEIBSFv0IEyIC2TRXHa5l5sTVb3p
	QQ3WrEXHqCc1MzYe1+0HIXN6dHw6DKjiL2q/DtsPUVPxr0/BVp5VVl8Qjzai59P9
	Sj6mGz2zl7TQLVyMnGY5ULDnrups4cfXfWqt57iiBQDhP0jI/myx+DZ93NE0lv0G
	CN89l+xi1VmmVYyQZx/CxpP//wjvHjX0HHQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1r57-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:47:24 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6lL6a1579521;
	Wed, 30 Dec 2026 06:47:21 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BU6lLp51579513
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:47:21 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 5478B67E; Wed, 30 Dec 2026 12:17:21 +0530 (+0530)
From: Karthik S <karthik.s@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Karthik S <karthik.s@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] pinctrl: qcom: Add QCS615 LPASS LPI pinctrl support
Date: Wed, 30 Dec 2026 12:17:18 +0530
Message-Id: <20261230064720.2583405-1-karthik.s@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: U2V8Ey2qP_DbwRBDe3kCYfRFXyGm4c1Q
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34a8fc cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=Mw9ciAu2lmQUcE6dV2wA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX8wfbFD/TJKMu
 7CRkvpknuvoVixlL1U2sU14dFxebB9VgY6YfooEzCQ9ii6Bn575/LhFZW4FQVVQJmhgVhqsmwbv
 Sp5g9Fbt0FD3zYUh5Xys++Rkd1zyEiY=
X-Proofpoint-ORIG-GUID: U2V8Ey2qP_DbwRBDe3kCYfRFXyGm4c1Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX4W+UUgy9z94a
 UtKOEvgvpfDe7lCZwQEdhnAEkiK91S4vZVs5SEqjRrLb/Slxhuez62eaFJGPqXWLaj7LJztHVBS
 EBc/85aa24hOqsElhP5F06kUNBg/IsJk7MjNhBwfgXdRNUcS1dEPRrR3tiF6kh8fb5fNVU/Omlz
 zRKPUlSk69lA7rNWwoGkZgygJ8u8WV8TR3LhwLb/smWOf/V7N2NBxM9wGRnZeJ+znOFSRQGWdHm
 ruOIXpaHiNP3F3hrt54v4m6Y/meReWcNp7tbGZX3TjR+AECZkgsN/G60PuEqp8XPxhU9Hu7p1GL
 1XhT+GFxENkOdj5QVBT1DDqGPn2DP4dULvpvekv857Rgw+v4TPfDJKKdRvaaGveVwcRxPx3iwNu
 TAwPNk85kJs4lziVsUTvPpb2OStYrDSLuV8bZhUalZ6K8KEFqWipxuN+tkCvRYpwogoB1RLMynG
 y9ap5qtvYC7Js8IRthQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300026

This series adds LPASS (Low Power Audio SubSystem) LPI (Low Power
Island) pinctrl support for Qualcomm QCS615 SoC.

The LPASS LPI TLMM is a dedicated pin controller for audio pins on
QCS615 which supports 32 GPIOs (gpio0-gpio31) with mux functions for
i2s1, i2s2, dmic1, dmic2 and spkr_i2s_mclk_a.

---
Changes since v2:
  - Dropped defconfig patch.
  - Corrected sorting of PINCTRL_QCS615_LPASS_LPI entry in Kconfig
    and Makefile.
  - Added i2s2_clk, i2s2_ws and i2s2_data mux functions to support
    audio playback over hdmi-bridge.

Link: https://lore.kernel.org/all/20261117075100.272535-1-karthik.s@oss.qualcomm.com/ [v2]

Changes since v1:
  - Retained pinctrl-qcs615-lpass-lpi as a separate driver rather
    than extending sdm670-lpass-lpi, due to register layout and
    function mux deviations between the two SoCs.
  - Added i2s2_clk, i2s2_ws and i2s2_data mux functions on
    GPIO23-28 to support a 4-lane I2S bus.
  - Removed unused gpio*_pins[] arrays that were mistakenly copied
    from the top-level msm pinctrl driver.
  - Split defconfig enablement into a separate patch per subsystem
    convention.

Link: https://lore.kernel.org/all/20260908075854.3015560-1-karthik.s@oss.qualcomm.com/ [v1]

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---

Karthik S (2):
  dt-bindings: pinctrl: qcom: add QCS615 LPASS LPI pin controller
  pinctrl: qcom: add QCS615 LPASS LPI pin controller driver

 .../qcom,qcs615-lpass-lpi-pinctrl.yaml        | 114 ++++++++++
 drivers/pinctrl/qcom/Kconfig                  |  10 +
 drivers/pinctrl/qcom/Makefile                 |   1 +
 .../pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c   | 194 ++++++++++++++++++
 4 files changed, 319 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,qcs615-lpass-lpi-pinctrl.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c

-- 
2.34.1

