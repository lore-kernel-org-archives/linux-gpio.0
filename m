Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145842;
	b=5pJiTtH/b6WVWB7yzU8pkzQU/c8bwXIf+Rq1thJP9cIBvwST5VgczuL6QledHz8LDXmT
	 RioWiNtpsz6gMzOmFI07jO6Znuz8lOZQuELAP/P0mkjom/XB741lRGggKQ+h2WlBzD9Rf
	 kYtaXJbUcr6KfCHie+Ml3rAJWK3jVWGmCMjJXeIXk7CT2j2DRB6A00KGLMoOooHNIZsTK
	 d64gfrV8+aIFE7OAVHGIZRbndJPE1M6HUm7IqoH+C82aBqKvfpofi/L5ZQHybz9fsy+ne
	 CcSqmz8c53zyMjl9qLhU6TUKLd7movmY3Srga53+B94v+8qIp6+OKjW/uI8As45/+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
	b=BltNQx1YIO8uM7c4bo+xCh0HsfYaLHreyldalqSZGSd1mDK6XsNpubhHD566FPqVccP7
	 hbxhyUpdkvq+8Xzd5BWx489h04zBvb2Ci8Qqs858x6HAUGCR6g6l4nPNU51XWu7zvMeYC
	 X3mRwfMjlzXPPr/Ayj1lhevFURiZE9TgHkrCD3ATLz/YNaoaMnWVkLptB36S8QwGRZOm8
	 xMxIXKxBm9XTVKGZR93+TaLtRhjNa9pf0TDCLNnzLtDQdEQy+6/sPQv5Rp25YsbpDE4Gq
	 pwE6JkTN1KmayR6nY7UsfBLNuKYlGKCHVZcCiyLSm7ZJGtc3Rej+R4woi8zxz6es3iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RXH2c8o7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6to7sEd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F10606A338
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F10606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RXH2c8o7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6to7sEd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6fYC2347371
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:24:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=; b=RXH2c8o7/09o1MCL
	Z6EiHH3DMq7v+P9yOHa3fMWszXGZx6+frC2TMbTzYZAM61zW/8THrPfdaY2zEM4f
	+Wpr+5dEn2BqM18YHFIrycL3uErft/P9sS/ZVZOUildfPhxKcUj/ZugMvm2qz+aJ
	P6thgXYZTEUNs8/JoDD9Axk+eBc9azYKY2vQISGqrwGzBhj7slIrujZAjstuOdEE
	8cJ2qpHNIrnuWI4Car83Mfg/XUL/V9xLHueQ2RbHGZerXBk8v4XaEsdvkur/gBdJ
	KZYZf0F5xgl8KtnhX4i+50OlqCV/aOmZ0i20Qbqc/1rUMRVcCxinjGSVsU1REYnc
	P+RJgA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjpw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:24:01 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so9604554eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145840; x=1796750640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
        b=c6to7sEdZHK5G9essWnljgTsqfB4HVK96X9FMhOyriwriUoMi9CbyF2BAu4DysVPYn
         EPaNqGRGimLyl0SNa9tNrwWNtb635CKvFospvuaZz/NjeSHbchyri+H4+vwV5xWGCNzA
         8x3l9TolYJFHaD5aOul4hSqILNRMFWdfpeOnNGuK4VgsreAjpWqSGPJqhVvygzG8WuB6
         5m8JRcnj3qg7G0vSDNM9YiWQqQbZSNNceGRwLgG174kjLYW0cKbTFNx+yQ2awxr8yElK
         dx81LqJVfk7wTNRBf1h2WwCnJBS1pb+Lny/AR1/IpzS0rYFpEoqT9fAnytqWxNrOsWY4
         XqxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145840; x=1796750640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
        b=qOabaTSyz7H0rO+DPH4gwo3ANzi07TobqQNa/AJNoeSztrqlNassz2QVKLT6mIwAXC
         SqD4AT90BgPF6uWSSbGdN5g+uiTmF3p9PXofSNE2WxLLPkJTM1pc3/Adfbs8SwkSw9LY
         awN76iQmKrnGCxP9eFJpHSjTmy5ztpTtiUNWk/VI+URmATwpKCbasBHqcnumWltR1ZXG
         QO2R5xLrEqybh3YPd7SdjYO8J7V5QqSAOZZ5DTtfZ/HVPXWDoGEs1cmfvf4vlrJvWRmS
         HZi7y7RmBkreMfv6TZOafaRwfyoSKAwyJdHVyJq+TEiAkEsmoTcb5jVdYN/c03LvfXxn
         r0ew==
X-Forwarded-Encrypted: i=1; AL+hErFMMjrf3+w1fXlpk/dt1V+zE50xsQzmN1K4rs/7Qu2OG/Gxdb3y5JbxdlJZvKg/wQzELPEQVy0D6lXK@vger.kernel.org
X-Gm-Message-State: APuU4Z//QUD/vZeAF95KO5r61vY7VU2LUlRDIr4z2PwYwS0rfZS7W1NR
	4UJa7CGJXCUMpwYWLM1lwQAdRsEik0ts3qBmV4zv9fozzPEVNH2soPSyrEL3jr9Ww2kKyK5l7q7
	EcRMsenNqK/8W5rg5EhtOd95dbSVj4Ay5V/QZssHf4fRr1BidQ9Q5Bv4Jk/UYNQer
X-Gm-Gg: AZFdTZeIgG1Eh3mq0oemijKAdS/6QxbOvY/nKraIaCndBT1hEojtjH3fvOLdIThdW6o
	bNM24SJ6Qhv2RvoNYOqdd68nkfIwNG5KscplkVEC59Qo6Gb62LTPYkqtgZ7caFsHKd06bUx41b3
	KkJF+vVYKebYw9MkWZXa3sHt1dcmx67SA9jiHozs3L7ta28OwdBOcUJeUA1pFl5xbLwObQfUMvp
	43t1rski5IQWXNLxVDKHdKComST791EhvyZ78dau6q1Y+Tza2Xmb57p1jKCMZp/Lyyxk6/ql2mG
	8Y7GrOt64nEIvTOnkP5xXeRyExKTL5KsuUo8t9ZgzPi8aO3YRYfiGL8rX/ly9C6AFsoPcoNNpTb
	4WwE9sedT/iPPwVzotNlkE+WO7zHgNHOPGu3LGg/bCE/Ur9tySLZNR7FCK6C8sIhCaMMISnuOsw
	==
X-Received: by 2002:a05:7300:50fa:b0:384:6487:b155 with SMTP id 5a478bee46e88-38570c359d3mr40253438eec.29.1796145840043;
        Tue, 01 Dec 2026 09:24:00 -0800 (PST)
X-Received: by 2002:a05:7300:50fa:b0:384:6487:b155 with SMTP id 5a478bee46e88-38570c359d3mr40253419eec.29.1796145839552;
        Tue, 01 Dec 2026 09:23:59 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:59 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:24 +0530
Subject: [PATCH 4/8] pinctrl: qcom: hawi: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-GUID: fZJn-CsqnfZPNAB_bTtJG4Cmi-HufKPm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX3Ks1o7OkBhdu
 n7XJIbkPik372wdr2/DbLf3Mx9vsfjDQpWqJddXcpaXzYx0qvJC5iz5QlYdlV+w+8WMelfD2xqX
 7DfF4nfm4W5JJn+AiQH0SFkn+bTGmuBeVmIXzsPveOTj47mLcc3/JgR2+GEK+d1e4iHtOeqDFsL
 vLLPocfd7C2p+s1mev6Xrc+wo766Dk4rW2eqcZHcZVjhb7839y9TPFihx7IULeR0FOS7FRZ1+1b
 rfw+JjwNRBtFRSQhvVAWSZle3BNxGopRmo2K7xxnWfPSGVSItIYl3ns+fAUKZ/ioBGlOeyWj5tp
 Uj0nvZunFoec4bibE1WmT9k32Byh6uevxuziYY2GqKFwRqr13FbFMeeWxGWEPtqfcZLyhaoBgzQ
 QKkClv3GG93AjYc6WSult2AmShBvfNao3W/igUli9YkRQ9hso5MrutJpDDrYTXEY/76YdP3QgzB
 t4q/Ly/wuQa5YMBcvig==
X-Proofpoint-ORIG-GUID: fZJn-CsqnfZPNAB_bTtJG4Cmi-HufKPm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX1LAMDTNMcgTX
 vuqM+zDXvjfnarRDcx1hi62lY1UQdDEJo8SDql4baxhJ1kPfQow4ronFiCSUZqPM4i0Z6JKD71E
 P5FSHe88xDzXXagOjTh9iP2GWsh8688=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f02b1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_c2Bm0XkFOVG2cxwqIAA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio53 (mux selector 2) on the Qualcomm Hawi SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-hawi.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-hawi.c b/drivers/pinctrl/qcom/pinctrl-hawi.c
index 6856ace6db1b2253da1bd168a0919e72bb131c5b..91a17a1cc198e340a741216fe43528b34aea79c0 100644
--- a/drivers/pinctrl/qcom/pinctrl-hawi.c
+++ b/drivers/pinctrl/qcom/pinctrl-hawi.c
@@ -598,6 +598,7 @@ enum hawi_functions {
 	msm_mux_egpio,
 	msm_mux_gcc_gp,
 	msm_mux_gnss_adc,
+	msm_mux_gp_mn,
 	msm_mux_host_rst,
 	msm_mux_i2chub0_se0,
 	msm_mux_i2chub0_se1,
@@ -836,6 +837,10 @@ static const char *const gnss_adc_groups[] = {
 	"gpio40", "gpio41", "gpio42", "gpio77",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio53",
+};
+
 static const char *const host_rst_groups[] = {
 	"gpio106",
 };
@@ -1214,6 +1219,7 @@ static const struct pinfunction hawi_functions[] = {
 	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp),
 	MSM_PIN_FUNCTION(gnss_adc),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(host_rst),
 	MSM_PIN_FUNCTION(i2chub0_se0),
 	MSM_PIN_FUNCTION(i2chub0_se1),
@@ -1361,7 +1367,7 @@ static const struct msm_pingroup hawi_groups[] = {
 	[50] = PINGROUP(50, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[51] = PINGROUP(51, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[52] = PINGROUP(52, qup1_se5, ddr_pxi, _, _, _, _, _, _, _, _, _),
-	[53] = PINGROUP(53, qup1_se5, _, ddr_pxi, _, _, _, _, _, _, _, _),
+	[53] = PINGROUP(53, qup1_se5, gp_mn, ddr_pxi, _, _, _, _, _, _, _, _),
 	[54] = PINGROUP(54, qup1_se5, uim1, ddr_pxi, _, _, _, _, _, _, _, _),
 	[55] = PINGROUP(55, qup1_se5, uim1, ddr_pxi, _, _, _, _, _, _, _, _),
 	[56] = PINGROUP(56, qup1_se6, uim1, _, _, _, _, _, _, _, _, _),

-- 
2.34.1

