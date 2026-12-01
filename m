Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145825;
	b=ByA9tsy2kGlUcF5WPGBhoNZJDWAG+Yqyif275XNRFkQGwsHCEcqdpwgxmNEUz7/Jig1r
	 8KRx2M1W+Rurrn2hF2JRdmhrmF2hT6f+MfRaTNnngP9V0LAYIoEKZLDhj2T+3QugT6cdz
	 lWqhgVv57GFNiejQnsfdKaVrp5Kx7ELRW7pi7aSk8y0bvbhBlCwe4ecZS7pGw8F05eN9F
	 Ew+U5U0givscz94SWpJJhnkEsPFHPyDT17e9O4ffD2L5xfOGh47noIcelqEZiDPBXMfB0
	 kwVM5KIMBIKeZ/Re+k7tslT6vF5/R8dtVjK23p1bLjxLuCsJBLfNQsenRkEPTlWJRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
	b=O9pEM5WrJ+tIXZ0TOwzXITcvivunB5wwQKqyXyCb2H8Ail09gZDihrJpJ5Er6S/1MFcE
	 1N25T45YxOwIL7ox8bmPJcSkJfhCaaMERrGcBiWksK4gRM6/QuzKfv3WPJC3igo+KWmkD
	 aNEPsB80DKhXRMX4sBgkJoJz8sKzyLAdg/hxdSVsdpKbT4gqpw/TvDNwiQALNHvIRiY9o
	 ul/pEScU1FUvWpr/1MdDf1S17c/gUG01QAT9j6GLFTizv2SXpXQBaTkU75HZvLiIv6V+b
	 Fu1et5vrIVfY99WPYDqIy/OB7N8zNmgf2zc2Oj4Attdw48fncuXCc+P2JZDkUNtyMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ao1zQ8Hl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GE3nW5c/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2CB606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ao1zQ8Hl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GE3nW5c/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7EKa2749872
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:23:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=; b=ao1zQ8HllwWQMAcM
	Lg56TaMSPk0GWzw58gxju9UDHQO8vDkHAWAqGSzLgmI7acJMY/pDird5b3ZALgHH
	VPiZwehTO86JldRthSslApYcRr1xtEbuSh86cGaek4NLe09UztOp87uUw1qn0d1N
	KigfyvS3Gw/etcDk9NYm9gC2looEtdYZRH/iPFN2a9iANYD0y9yUOHkXAQBVLv1V
	ZLZnaPFcu+SA44OzDqxL9bqotg4uI2SEMpWr2nLYr8bBbrEmzfi6ddbce65N7RKX
	u3OcClrJoghKbPCp1SHuuXFQ6A6RRMCcu8jbQ3gipxYdzI+kXprlrn6E+pnnQECM
	SWyryQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke340v1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:23:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so11116461eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145822; x=1796750622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
        b=GE3nW5c/8KY1b7IThs6o0EUDwQCoDxNgbBrhVu0ZUSpcPwYcMIBfkMO4vsyfSe0Wkj
         AbDUiaZ4OMk+E9iikn1nNYijDjPYr+KPpveMwU7W8FqD6BQsW2S+cDAjvm3iZxZBirFi
         l6MfkLFFlN++ksUhN7INIPQkDHBN+mk4KjC9t0zjr40KLXQsZa0Gb44UEdnpKyC0RpVP
         5ecGK9NinY2tDwjTHS/FuTr1YwiOaeYUaPCCAet+KMdK+ZFHgmzael2x8t8vaKzfAj9T
         FJVsvauMreUswSa1SG0O/SZbQYl6OEOIsjCZdhCVy6P0RBWITHfUzCeMgZeLynnSV+3T
         tKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145822; x=1796750622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
        b=npGcksTSYTeQzXKpI1ey9M5XI353vASfmsyUjF+ryx6t3B6zX0BpK8L2uaCoGDLAtr
         McvVwSciX/iWAC/o4Qa72iNML7FAro5/1MRefKf3DmLv5M9ga2ra0lP343fyf315Un+t
         JjaHB+FKOiVRW9EJ/0q25lGL+9mJV7p32Jaa4SxZiKYWstdoGyZs5xL5mqVlkjz7LniA
         nvZ+8avze0ojHgGI69fGvCf/yn4r4pGC6S+cyGkH8zNTl03V6LTXMLk0Pk31ISAfHfae
         1VC6GvTV98FRnCouRiJGNOY1/OhfF3uXFs2mvMU/6Gx8cfo66dGrsjfsHpIG51pmMOq/
         BSaQ==
X-Forwarded-Encrypted: i=1; AL+hErGVgztGFBs9Jqv6ouRFUHYF8gCGH56XkCaWHTuC0Ew2Ybwnfy44Looo9g/C7y/g/UBe0efUNalGyoDh@vger.kernel.org
X-Gm-Message-State: APuU4Z9R1ZuidbVzqwIkd31JDNKm5/3w+5gsYia2HIeg1GsQgOKgT9j0
	+QeeSUIPNqaL/ZZjAG/O74HfQ//X1SbTZ20sO1QWy/vKk2JFgJxMS9IiYejieE2eDQXcjj7mwst
	Exv+pnvgULXWoTe+h0hMi9Opoxydl+qc6CxyMuL467vtfsdH6L/Q+LJDVpYXOC7me
X-Gm-Gg: AZFdTZcDYEkvHMc+XNbTsjfLiX4PSPonEqjQBdhhYq4rEG9vbKlV5fpEmoupVp9bJ68
	h3b2WdwvGuBM/HYMmE/ed5X+cC4Ui0CbCkO/+7RSmhmyVQoHGBWTAMmYpeEMmgWcsZysaw/uQ2b
	GWqsz0G2FHHEo47ddMTNMo1KXFslYKxd6T9gnFitNkhwih+YaK/4PY2GclVKEaICLhTS44V9pKP
	rKXphi1EdjIR4CfpmqMx5myuo1wNUvWTX/N2dnnk6aENDmtmNyRPCQsMiKB7wbrnda+3aoNyCJZ
	kUdwERP+httwiYKpAHxlz6IlYP7ee1gvSB4Fd05m9SqbrwmlU3wAyWZl7q7wB8aOgwj50fauAcg
	L/zNzhd+AH578Upfg1iikrkw5rZZbfTLC6gieINaCZuzK10YeAFYwa3RNUQ/mvao0CXPSRt5iJg
	==
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr41301234eec.22.1796145822004;
        Tue, 01 Dec 2026 09:23:42 -0800 (PST)
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr41301197eec.22.1796145821278;
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:21 +0530
Subject: [PATCH 1/8] dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn
 function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-1-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: EgRsk3C8WPgK3rFFxYGQ4ew2Lc0ps7WI
X-Proofpoint-GUID: EgRsk3C8WPgK3rFFxYGQ4ew2Lc0ps7WI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX8K9Obb23FP1h
 eNjn0hXBeVTePWtz0c73lJUKWfEdMqTGSQM07q2AHeSSC3KPQY3s7wUjeoE05I7bGrxs5ypszGW
 FK8lNkpjVF0bvBakPh3gBwc84bp+1TEw8WhV5SjaHV4FpcL9p+QgrUiv3toq5jhTSpEqHan54Pd
 GWIHgk6YvpIdOR+QfXvKgF3SFRMXQ74+eTT6qgTtyTXFIiVJU9y7i7QQM9eWzPhu9IuZqHEV+K3
 rYSAIAI5AFXe7FX6Ez/bpk+KHLETGhirViUzodvrXrgJbwwcZSjkLDgDC+Le+Y1ynvpdVjRco1d
 eu7zXxQ9e/LqmfTCfEtsbBkJVkJl45KH3Hc8XjjC/snw+SSAzaT3ju5mjQYlK/gBjVCY9EbRLfP
 +nOm+2MxICUdm20Xgq1CE9EjV5oFuLa2Yx7LEP2j2bk8HxhUvhDWBifNWZG4nmQzCAaaL5cwE66
 IYqtmRLaix1p8mtEP/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX4o3ZJvybp969
 +Hhq+F1dBzV6u4Pm9zmQ3QfORmd+9bBxYWftOO2MOv9rxD/NtjtCtnAkf0TXv3OfQpAW7eWRsMx
 dtdEsHAjT11inGXB0CZFjL4pWbOrchw=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0f029f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=UjB9yfaNzMRy8ciR3xkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
X1E80100 SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
index a1333e0743a9c88971cb16dc0a44b5ccb67a9d34..81b3399e70bacbf80e3c21c0af6fa29c06464be2 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
@@ -75,7 +75,8 @@ $defs:
                 ddr_pxi2, ddr_pxi3, ddr_pxi4, ddr_pxi5, ddr_pxi6, ddr_pxi7,
                 edp0_hot, edp0_lcd, edp1_hot, edp1_lcd, eusb0_ac, eusb1_ac,
                 eusb2_ac, eusb3_ac, eusb5_ac, eusb6_ac, gcc_gp1, gcc_gp2,
-                gcc_gp3, gpio, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws, i2s1_data0,
+                gcc_gp3, gp_mn, gpio, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws,
+                i2s1_data0,
                 i2s1_data1, i2s1_sck, i2s1_ws, ibi_i3c, jitter_bist, mdp_vsync0,
                 mdp_vsync1, mdp_vsync2, mdp_vsync3, mdp_vsync4, mdp_vsync5,
                 mdp_vsync6, mdp_vsync7, mdp_vsync8, pcie3_clk, pcie4_clk,

-- 
2.34.1

