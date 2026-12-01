Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145854;
	b=of1CUlRDI8CTF4yuSbKqrJQUfibA5JcWvZVSp3Ti3J1brpnUTX0sAlvjN4e780xnKg7f
	 czkA3iMHVWadNCkozNRF9wf8tFlhMERpm/mTHqjRoHB/uMKSd//laOPslFdqTwnukKA50
	 lTlXQvD7mQu5lE9OIYeKtgfQrIEb7fKN9lvtE93Rs0TxD7cdXgiSBmJ2PfH8KlwCWeku1
	 y4NunMoIwVz5aVNfJiDQD+CtW9iFDe+fUe6lT7LFd7XN07vRyARF5jU3N2ko2EhPq8Y9J
	 ytLepsB9/gxl7+mFajmQ7h77p1Vvqpk7h2jVGpRGgNG35U/L9w7AHLkK+LJJnsc/eMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=;
	b=XqPRB+Fqx3rndEH5W3CWlVdIQ2D6JZfNFnZrp/G80nJIEFQhCYRomRXpCu+sqbTGHVst
	 Sh9LbMP0ciaibTpgq7BnR9fM5501zBJQ4dzY1xXa3mrclNL+HA/uSn3cWxY10a4Gb4Unl
	 KelxIevx7EPr+Xwj13PyoXuXGe+MZg48pWFRRgFnQEut1G/xTr5zB/BTHuAb7hBkq/d7l
	 xroIbXqNm+33yBONAttnO2NHI3rpzt3ALhLU6AhxS5/X/N+cDXf5iyjAi/v5q47Z3m3u2
	 ONI6K+KURSONqfW+uCWq2rSNwONnLH3fpwl5nlqLKMnFVz1Rl+VYDSURSysuEn1z0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ixC1J8/A";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qg+5zYf1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32A1606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixC1J8/A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qg+5zYf1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ib82347393
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:24:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=; b=ixC1J8/AXxVND9+b
	89IFZqCmdzBa+glkVky8HRG8T/kZDA83znMipE9Wi2Bi0fPabWEJ6ht7ZObXOmZv
	lMYW8Eu8cSFSZ/lAsQd08UTQUXbGcDSbrufC+9Nr0FcdNcZMBtgIMsDXwQVrc0kh
	JXImOlUqrQMPxXCPBbMxwDrrWmNkXGXCLNGL0xE1BXmvOIOgs3rGARJE1QhZNjsM
	RrIw0Wq2Num9ha0NjislfCAJSNeHDvAQsWNgVa/+oA8sr8XQ9KT16Gc2kiSXZ2i1
	mQbuC5y5XUyNqeJG9nEfhPEc1ZyiN0hyCSbtqWnnBH2XtCb5mTeHta0oWFy5dqep
	M+x26w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjpxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:24:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11856743eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145852; x=1796750652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=;
        b=Qg+5zYf1NaXZC5GgNdvxSLqzfWEkgkIalEDqnblfYgjTq/jjDEkesRNO5YYiudhPFs
         oUcAz58udNfRinC1NIxlyGutLKpDXVfg8CiQG0gnomrxJ1G2PKC/1JaPBoc/o24+x+3g
         e7dzriGkTscRdHF9rRyO6vD3ocyTzWcU4t39QyZKMfCiT9yUSp6jUl8pIWLLydCDeBGj
         JRAFrq/UdKgJdNgSo4cdZ/rwySJPVd2o2qK2VXro4OxScHD2Ye6fHioYIggIImsHIV++
         O+Z1TQ6qxr6IdeI1gJLZ4OifjhCJn3hGKmatm6QFX2L+/6frXYbgVxoe808POa1kk3ec
         3sOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145852; x=1796750652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=;
        b=VFGRpWuXvAr2T+pS6wSG0k5JBMoQlxb4nVrpMgsrwoyr2QEMmtgN6zY09QgZjWAb/S
         aJLw5hTWyoLTUFoAplZVt/GYFQOQHVA6uWcxzAePyBat36Acl4j4m3C04Rf1/9uQ2HiE
         FG4aj9uG75xEWkLTzYAdB8DyhFjjkzkQImAcLtMEqtSLGRRPI1JbLfjxF+4D2rWuwI2y
         lhd3yNL/Ot4YJZzRUdsqc1JDUliv7AekOReuoB6VUi1RWg6sLNgnXiYViPWQzY5604b2
         L81d9EntTrDydBiieagzOkQfcXqOQViu6t1rFKFZ8B0ikTu/IOfccf2F6XTidia1vpMS
         9P5Q==
X-Forwarded-Encrypted: i=1; AL+hErF4LKpE6pz7rSFH8Ai3b4iw4M19uM/5CqAPbGUmLA+lpDymfDk3mXKvN/L3aZFH8AhxImKUDz07VX+M@vger.kernel.org
X-Gm-Message-State: APuU4Z+VwIkkTYkJZ/hhgQW3P4Q55wtwHBu9g1v8zzr5mf8ycyHqusHY
	umSFqiOF6jDFUws16JzYEhbeKofndpOv5Tu+PESTwFAT9I/LP5XEl1KLA4ISuffvK3pSyQ9i7Pi
	8sNOaTxdn/CbtmFYMmVd1rIhCfd7wP7GvJ00Cr5uZqvbMqLcRpacqAr85Dtx/tV12
X-Gm-Gg: AZFdTZfSq3ebj/Vbdf/3oB7lqnOp1K8xrsTW18waEPJ7A7ecMyGo6bdPwr6ZYPPGL54
	SLJE3nowLTROvUCvYvg5XQKfUU+KUyAyFiwEBJWEZ++bTtAINkDbaaQXN3J2b3ltYZOJqp+Cigr
	1F25cDFrZS4jPDyCYA1iGsm1yGNQ8OxqjFxUpv49kDOIYjgQrY1uVnY1S5WlIPUlqhIFlH76ekN
	QeTljasyuArJwDCtjxA/I2afyvZhnSkltWI98aKac/gl+iQMLNnulv1zyJmCsnY0dsjbt8HJLZ/
	0py9eN3SaRGjFmsi5tgWZkgPzyDhqpuYp089fmvBI4iHA/u2C5EBcSeoWPuGCgLxHx112cnhcdH
	aW3NcNwAdF2Jc5bKkpETDbE9WEKSORlDzwnU8W8u05aisZPUwN66XZRR4chf8dyhPPEpK5CpWmw
	==
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr38055709eec.35.1796145852249;
        Tue, 01 Dec 2026 09:24:12 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr38055670eec.35.1796145851676;
        Tue, 01 Dec 2026 09:24:11 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:11 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:26 +0530
Subject: [PATCH 6/8] pinctrl: qcom: maili: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-GUID: iGMLd_r44a92lXEDp5Lw8yotpD4wznKW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX1r9U1Z7UGLQK
 U76ZTMlhE0B4SqkIWbki2zoMktf1tPWN9xQ19QQxDrIwQeCF5kjtNW7vRTTxky1neshefblTMDU
 ZNW28JqiD51nT4fT0jLvB7ROOtDuxJfnMp5VwuysEsJM8hiZPdOLxdGpMYwG0qH8OaipLjB5Fjx
 nz3fkchuMXuXP0YFC5rW7HehlVQ3G5r+f3ZPXjavxJ0Mb1T5A4+fGsk2FpgUbJWuAvAlPzZMPbY
 XmljzPRwOhSQEJfh/1a0jW2fW7aXLizSljhgJEZ6mLtHjtmKazza10Gvhs3jzBWyrhzhlah4Uxu
 chIlicfyXZHh0b5Fo7Ss41q1URI80w7CWm+BoAO2uzIobJ7wjJNFXpMBR093EgUJBMOWrYZ7IJ2
 Ym74eT+ty/tuxgVu0wALBvladskTJHLlK9ENfc5B6BTP38sGd7ZWAGnwb3BJ7Iv1m0QEuHOZL5y
 CCMI6n+eUSUzqAGJ07w==
X-Proofpoint-ORIG-GUID: iGMLd_r44a92lXEDp5Lw8yotpD4wznKW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/WDtuhfusvhP
 9zP4SJO1595wg3gIr7IGQH6zIvRE7DEazPatX7RfHAx4tKoXYolTMkfJcWx0Bj9VMTvuLjfk6b7
 2KZoL9sv4XyBgrxPn+5GRjjNTsLIRbE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f02bc cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=0A59xiSIWD2Tb-QQX2EA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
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
to gpio53 (mux selector 2) on the Qualcomm Maili SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-maili.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-maili.c b/drivers/pinctrl/qcom/pinctrl-maili.c
index 5b75994134238a263856ea2c0337ac196867b767..ac9ec1a57ee7862b99679c4c3eaa1360e176b48d 100644
--- a/drivers/pinctrl/qcom/pinctrl-maili.c
+++ b/drivers/pinctrl/qcom/pinctrl-maili.c
@@ -594,6 +594,7 @@ enum maili_functions {
 	msm_mux_egpio,
 	msm_mux_gcc_gp,
 	msm_mux_gnss_adc,
+	msm_mux_gp_mn,
 	msm_mux_host2wlan_sol,
 	msm_mux_host_rst,
 	msm_mux_i2chub0_se0,
@@ -828,6 +829,10 @@ static const char *const gnss_adc_groups[] = {
 	"gpio18", "gpio19", "gpio20", "gpio23",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio53",
+};
+
 static const char *const host2wlan_sol_groups[] = {
 	"gpio204",
 };
@@ -1229,6 +1234,7 @@ static const struct pinfunction maili_functions[] = {
 	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp),
 	MSM_PIN_FUNCTION(gnss_adc),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(host2wlan_sol),
 	MSM_PIN_FUNCTION(host_rst),
 	MSM_PIN_FUNCTION(i2chub0_se0),
@@ -1376,7 +1382,7 @@ static const struct msm_pingroup maili_groups[] = {
 	[50] = PINGROUP(50, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[51] = PINGROUP(51, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[52] = PINGROUP(52, qup1_se5, _, _, _, _, _, _, _, _, _, _),
-	[53] = PINGROUP(53, qup1_se5, _, _, _, _, _, _, _, _, _, _),
+	[53] = PINGROUP(53, qup1_se5, gp_mn, _, _, _, _, _, _, _, _, _),
 	[54] = PINGROUP(54, qup1_se5, uim1, sdc2_rclk, _, _, _, _, _, _, _, _),
 	[55] = PINGROUP(55, qup1_se5, uim1, _, _, _, _, _, _, _, _, _),
 	[56] = PINGROUP(56, qup1_se6, uim1, sdc2_clk, _, _, _, _, _, _, _, _),

-- 
2.34.1

