Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145867;
	b=mKbpg4a1c//Z93OLC1dpcvgWpeEKM98Ks7312TL3D5c30hMRmgg/bD6bV4hs4w7kNR8p
	 zK2jJi9qXOPfArQMAVIUMLFETltGBKXDjzXFdE+wB8xCUphRTuFvq98lrMN9vcABgw8FW
	 rV91GXnKYqdxpOM5S3OF4YonVGU7ZCg+8ee/laU160djUfgAOE/WIAvBtTk2Fv0a/AsU2
	 sm1Z3KW22nzw1w8uImIjbaQFUrz1Wq/89fmC0XwUHRurfep+btC22RBhOGABD5XtigozK
	 yUM7XqaH9YHYCm/TO+zyPKyCm6Pc1oFk2VYbD9HlegHvBhpID02HOgAzntvUHjqFnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
	b=kWQ/bNdMQyogOopqLyucVrgJOndABVKuofew0Y15DXbm5821YQmeyx9Ruo2O37h7/hBn
	 7sy4tijiuLBwVnMt6GCL9oNlBA2gJU2PS8fD0EUgsfBqRExFsSZAxw2RZ1zvsyxnrrvdp
	 oDb6Nbi8UF6QWo+RDX5mhnaftHIlV3ElN16H6TPq+Y4X6rySsiR5XpyJIdBKH08T82P+v
	 GMlstkTpwce9qYeVol6hvcAC+fR9dbhYDY4d6bmWazeuw7nOUXDVwWzqSMpwqLbRNEIWv
	 jNFYS+faWGotzhqCXMg9EKkj0ty/7zsm5AYvAwlxAWJzpY5hkKTQcNeN107zzHWJdsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq3pMhCF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPS3m7uj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D483606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D483606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq3pMhCF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPS3m7uj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7EuE2931590
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:24:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=; b=fq3pMhCFirApSrOT
	0DZz6DCNfbv+ZpDu/60kKoZgFB6irKDFHShPKYkA1qsVhxHmhNZWmxmjwEw/TABP
	5pMW+BFDo1lxV2R7qALSpjrVjehe4ddHwIXDCjoeJK+Oafi6DAZVnN4jtB339upg
	DBpNGyBxJu0F4hGjYxNcSiUyXGuUuGt0WNthdN42nv8bT3r7Zp0KHYBcm/ArgV03
	stlFH7RYKyd26gLCy+8yrUwTWtue5uPYg3etFWnbBM/PtBevJbVWqV0ROPICjEKr
	3Imv9wv3TzRrSKbdtHCKOUGMIevhRwxPP5VtgWmiyHx1usiNM4s8oSHNvkvGOYCf
	QfcRrQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb63kvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:24:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so13330577eec.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145865; x=1796750665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
        b=QPS3m7ujV5BVH1g6FVsX3b/xLgfbyHvUMIJXqAESEy8UmRfjNpvoOK/IPErbT39Q6O
         L1fEGCsvaSis8XUIyJtu4dZaLkk+eSa7mjCQkVqH/aXXxg6WjuDISGzGC7e/jKR71OHz
         pLokyPxaoM4rBCRR04IKmHtHJra+KY0pxQyV366G1yfRvG7p00PLViCFA1zPFriJcPjj
         68l05vL2rakFd25MOJV1599TYJPVU7S8v9Bz7R9WUJVO+YP59q9eJg10wT+SQr18C/td
         zyB32ad92jZM4gmkvRsnjN1Vh0+v9inZLjEAMwUDz3y2rLnU/s1POCj9XtshIIEY2IzM
         sk1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145865; x=1796750665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
        b=k+fS6KBV1HBvQpYaSieE9x2kIJxOZm0TOjxI9QgsfjCIHnEqRSL2H/jUyR65Q5iRx7
         KsEjch83qvzp9wmiuRNZeFgxFvq9XVGywpbd8IkIMAEmZ5Fr9gGTrlPGxYg1QE1dZIKM
         EAdHtdYbKiyLXu/T1MCbcMeMxquGu3QsWNyRAYmF43CXsgkI7Kj8huV1JyMPGNb0ISPD
         wecBBbT8UYLPuNTD8IebTncLZNk9kFHxzqQdi4iHaYDPqqR7a/SuDYCVsUBQcsrendAQ
         xxBPvie+ZjCcm3vUlqWfJf228C80cSDJiZZfUSWT4Pt6cqiG1XYe9xGaWIb0wx3WC4wA
         NmXw==
X-Forwarded-Encrypted: i=1; AL+hErFaAardaJjNnhbZB6mot1tjOohpTGCXKimppJwQVKpP4CedkZU7mto9q1qW9XJ0X2iXvC7HVxU52Xy0@vger.kernel.org
X-Gm-Message-State: APuU4Z/flg7HXvM73CWkQE5UQEs9ibaa6SYgppk3/wyqm/35YMuutbRj
	Szvm7ymCAW9BijEZ3kSQEw9qrqO2lfI0GmLFCP6Gjr/Pr0YF7hDexwf9UK8JWedzdVeZ904Lv0x
	eH473xUB79a9QfCtYegrhucUsIFtPlGAon3ua+SkXubZyK+UeUUhJXbkPTUk79j38
X-Gm-Gg: AZFdTZcCkpZKoeYjpq4h6lxX6JKFAY5lkN/rRGhZL3WYzkqTPS8rCPsbEcoIR1SzGtX
	Olo2i1UaGp6SqqmJDAKrANrG2bKJVJ9NZtihaeulfrRlOx+NwjDt/zm8/PIDrleuUSIaWrBdeew
	S8PtsNlY1z3xryUJv4edtk1OHJ69jDAW1lM2NhbI8mfD/tCzi873gRin78gtpgQ39/5KvmNYKtK
	s80ssL7XhIRj1OeG4CkdiFTszPR1E0DaIdswTQP9DmlsZoIoOX53/4D6O5I9laPGDXxg1G1AwIt
	GDLwuD+2BkLaDsv+u1smd/8CIY22dymMs5EA8QUabbePpbyBvFrbtvnOYtSTMpDubJX0fp4L87m
	GGKp4aTO3ujNq8r8bgmjCo4J1ySQoeGGblhHKUsHKclmnC4s2HIyg3x5IJn2A8T1v9WV7or65rQ
	==
X-Received: by 2002:a05:693c:600c:b0:36a:1bac:6bf4 with SMTP id 5a478bee46e88-38570451dbemr41709320eec.18.1796145864506;
        Tue, 01 Dec 2026 09:24:24 -0800 (PST)
X-Received: by 2002:a05:693c:600c:b0:36a:1bac:6bf4 with SMTP id 5a478bee46e88-38570451dbemr41709287eec.18.1796145863857;
        Tue, 01 Dec 2026 09:24:23 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:23 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:28 +0530
Subject: [PATCH 8/8] pinctrl: qcom: eliza: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX3Fj6YPcHMQ3z
 Sa1TfowKwaQthz6STbIM3CT6jig+too1ngxWsWpzGbvs1L61iQ5NK2gR+rth5zLZDuJZQ1vv/Bv
 NjCocXoj7LS7H02UQZc3GssKUyoONxI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX6Jj4Zk6ytayM
 RzOkCNms4iHKwfyMYYWWABGysgnMH8QdmjD4lJoLzZ5KI/qUpY7xmF7GFs67fl6UOt2YYK1MDWG
 4N4PwX+wAkM7bW4tKyRESW5xrW2EvnSa9ouCIPyPerOh6/8jMVc6Du7cWEYZOnrDWggLUOqA/Gy
 j8kOHmdoLFjOiuzHykNzrtk3xxCSta4E+TEzE9IK3nXmoWNH2cBLx4+ykwW5+8GwzO7dMgw9qRk
 crpbGABBJhfkX0Vp3dp2BmwLEvFTVeUQWjXsmKpKlrUB1OGhcrL0J/8Abt2UMIlPZeALHNhPqvO
 vJaYyTnIu9HbSe5hEy4OwjHE6ESiUidkIrGG/gAMqrRdMAqzlmPYzTYqzKlHoOULPB10iASmDE3
 l4BYxkAmr1aFsSeBGFBspkOuVgm+fcE5fRk2EZQnzWEpSfa2BipkiprcIEYYDjaBu031kYu48ci
 qIGwi9hQsEHQOIu7CpA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0f02c9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=G9FeCTx9c07n9kJhWoAA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: GgKsBXj-sj_YJbjeTjnj0vMZsp_iusYl
X-Proofpoint-GUID: GgKsBXj-sj_YJbjeTjnj0vMZsp_iusYl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio18 (mux selector 4) on the Qualcomm Eliza SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-eliza.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-eliza.c b/drivers/pinctrl/qcom/pinctrl-eliza.c
index 8e1f67864872996786613de5d42d5b6ef308b2e7..51e93b7b9534061836f947c7dec7364d28d9e1b1 100644
--- a/drivers/pinctrl/qcom/pinctrl-eliza.c
+++ b/drivers/pinctrl/qcom/pinctrl-eliza.c
@@ -487,6 +487,7 @@ enum eliza_functions {
 	msm_mux_gcc_gp3,
 	msm_mux_gnss_adc0,
 	msm_mux_gnss_adc1,
+	msm_mux_gp_mn,
 	msm_mux_hdmi_ddc_scl,
 	msm_mux_hdmi_ddc_sda,
 	msm_mux_hdmi_dtest0,
@@ -754,6 +755,10 @@ static const char *const gnss_adc1_groups[] = {
 	"gpio40", "gpio54",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio18",
+};
+
 static const char *const hdmi_ddc_scl_groups[] = {
 	"gpio6",
 };
@@ -1245,6 +1250,7 @@ static const struct pinfunction eliza_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp3),
 	MSM_PIN_FUNCTION(gnss_adc0),
 	MSM_PIN_FUNCTION(gnss_adc1),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(hdmi_ddc_scl),
 	MSM_PIN_FUNCTION(hdmi_ddc_sda),
 	MSM_PIN_FUNCTION(hdmi_dtest0),
@@ -1382,7 +1388,7 @@ static const struct msm_pingroup eliza_groups[] = {
 	[15] = PINGROUP(15, _, _, _, _, _, _, _, _, _, _, _),
 	[16] = PINGROUP(16, qup2_se5, qup2_se2, mdp_vsync, mdp_vsync2_out, mdp_vsync3_out, _, _, _, _, _, _),
 	[17] = PINGROUP(17, qup2_se5, qup2_se2, mdp_vsync, mdp_vsync0_out, mdp_vsync1_out, _, _, _, _, _, _),
-	[18] = PINGROUP(18, qup2_se5, qup2_se2, hdmi_pixel_clk, _, qdss_cti, _, _, _, _, _, _),
+	[18] = PINGROUP(18, qup2_se5, qup2_se2, hdmi_pixel_clk, gp_mn, qdss_cti, _, _, _, _, _, _),
 	[19] = PINGROUP(19, qup2_se5, hdmi_rcv_det, _, qdss_cti, _, _, _, _, _, _, _),
 	[20] = PINGROUP(20, qup2_se6, _, _, _, _, _, _, _, _, _, _),
 	[21] = PINGROUP(21, qup2_se6, _, _, _, _, _, _, _, _, _, _),

-- 
2.34.1

