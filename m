Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145849;
	b=xlVGf+x89NnKjuskHrAg1N83jwO7DnaoJPy1T/KOti9UDg18S/VEON+4VF6fbS5T7N2b
	 O4pD7ID9xxB/xoVwG8Rq+7k735MxQNmHFy7RRkgibG7L7WjTJx9E/iKPvujYSs1EghQl/
	 4akPaHd1wKffSvIHtKyhgAJ+/qzNiGYGd7YOsajaMe3SsxVqMSu7l8P9xTCrVhZLPdPmC
	 muTzjT2X425FHoUq8fIhXLsAwPdSc0gu9UnGvY/e9j7HCQkWWemhVAhpFJTuR1GDzMI6b
	 fz072r/vNpI1diLRT2dSgwWUjaYYKcKKZEo3Knpz5dgdb5MWRm+E/TS9Y7DkJM+i60w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y/LLKTZYQ/jozAtN/qq3wQ2Qr2lISnFiJJ2GDEzdnrY=;
	b=S9GbutHKmA1GY1/mXfnjYlKzteOs7iR6G3evc/8Y0z5ut23P/Lj2a/uMF3OJl1VS3DAL
	 IZaOWsApa5id0YucJ3YqnRTcjVHtYs3dUL0T9+LoNv6NOqhYKH71JSY4NusCnqhmJ6BrI
	 pd1CwNHXmwRwb0luOY2BXkP6Ah3lrFeV8LSb1+2g5HDnKaXulT2dio53YeRFBhgltvLaf
	 7GanqpZGfSMfv7wbpKoVih8pVexo47xkBi2b7bGFPClBf9u16+m3nXf3V2VzrF3howTv0
	 k9iUE5k24pxduKgYJgTPFSsJiMFgP+8S9l+RuiwSFRaUIU3DTVOHkRTu0El8eSBLdYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2UDMTJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jt4LwvVa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E8C606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2UDMTJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jt4LwvVa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7A442749755
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:24:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y/LLKTZYQ/jozAtN/qq3wQ2Qr2lISnFiJJ2GDEzdnrY=; b=aD2UDMTJYB2ZTR9M
	a8jQiJijFuzq5Qv6nChEuhKNpJ39m6ikZJOSoPVtkjhsyO8SaznHh2afcTALOdMm
	WGRUGspCkS8bdtlSfVyHb2aYxee0nzq7D7f8DCJJPolHmg5Ngt6KBVl3sWkEdwFW
	FMUYrE5icfKNYZEBbYuHV1yoUsRx/wZoRVDmeVngUY4wEzB6PTjptgMh26cq15H3
	IF58zwEdKqHQT6c/lnKLbArX1feZYU5EQfx9qXgYfusSruN7hXKKlyOc16KQ26bB
	JE/2WpJMWks1FegV/sqYX8p/H0Ux8u7H9p/yPsjDkCxy7C8rQ0qLYBdkZe74jR0+
	lsQ4jQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke340y6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:24:07 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5b37993ecso5510773c88.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145846; x=1796750646; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/LLKTZYQ/jozAtN/qq3wQ2Qr2lISnFiJJ2GDEzdnrY=;
        b=jt4LwvVaF9JU08aTI6NQUjQBH6Zcc+0N3LB8Fb3zbxxFndg3wH2t5xT9zOGrwuetld
         1eItsKguKpIj/to0+vvyQ28HvMC6iH99SNWy/98Bv0Atn1llQC4OOV1uxlvY4Q3v+WTp
         kvbDcUaTZ/8/UEHIDtIznAyr++7kc+V3ZkRvfhlAPJOvivCTTRjTrD74SKTJKt5Dnl4D
         ZQaDJCn32G6C1+zzcus7/zKth+IvWJ6s6DYDCL5qhwPNV7Q3B50Rcbr+bFRaaXDJE6dl
         9XQSNXddc1HPX2geqMqCu1pI6XPEDzwRhzyJD87E53wHO4xHwI0ojVXkFyMEQvmua2el
         LQlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145846; x=1796750646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/LLKTZYQ/jozAtN/qq3wQ2Qr2lISnFiJJ2GDEzdnrY=;
        b=oWsG0BYND/hrIczzLW0JhynS3H8f7Jdm+kg6uJuxP5XlsmKwap4cgmVqzBgKnFaDf9
         ye6Q3A9kNZPA4cRIRsqq10LNw+5d70Bfm8ggU2jo/O6l4jxk5Zfq+QNyGHh6oXN29wU5
         4an59IGYxhBkwd6zo/MGzVM6esRdAPGl3deECUsHQVbS5E4kTBomBcKbKjwLLwuiHo6D
         070WFOalH5/Bf6GDvDQDUXgCAHPxGzAkFqfGlbtdPGuQx7bqTHbUa5px0VEisAUDfnEv
         gBTZ9FDYOkfOyCZMcdVuwA5hprwo3yLkvQ6LShTblY5cTTsdFrvPfDcEUoMvqAVLBXsu
         leTg==
X-Forwarded-Encrypted: i=1; AL+hErGLFBhSffrwesVjsg2ih/TKObqLfMJwvqXnOHAi3QWPK0siOl62bszsk2WjXo7PRgmA9Ut7nZPJ8QsY@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kl73syS0YJVyuqf0g60I+thonBlaIAjsj7Gxr+fk4OiSySxGO
	j7akoEDEI0Q/LQwo6AObI5QLPmV9/sukYUCu8+OYkeA/IrGKXqiByeq56A6dm1XqEsl4rzqAJ6J
	8aGI6gpyDrenYE5lFBJ+aA7HL+W/NmeO9KW7y5GHH5XoBgrPfl7CuPdL8Vc9/zki9
X-Gm-Gg: AZFdTZd8gcsutJfmHiHDPgui5C/5b0WshtrAX0lLTv/5ysCUNNEczi0uhvxFZ3naq6+
	m9QScT7vJmqfL/d21rI/iYVgLztLaHh/js59YrcJJjYEPC/oCmO47XmO0xsMZ9u3CUsc02xCdhs
	2cYbjrulXtHUIxyA6e/v/BOmVz1CajURBwpUfmm/yJg1q7WsXsWXlmlCiIchuUtlxeZAxTjjaKV
	cHx8QBNk+zRXL/zmAP+h3RIX+STcLstGi9UVQa5nDLfrkq9R4LwVp3WjeSj9rzMG/qya+v9CJWi
	5sEmddXsl2OO0qr1zQ+XRNLmK26Yx83ePL2vd/myAwPwo65Ccfr7Yhy1KwY5du9edf49YwgbTxh
	krH0D14OPwU7/WwUbfAMUClDG5G/UpF8oyEZa+cIxrSLxw5YWA57uJDgYZhLJCMzYoLPdY5tf8g
	==
X-Received: by 2002:a05:701b:4354:b0:17a:e684:b497 with SMTP id a92af1059eb24-1b55682369bmr36258990c88.5.1796145846188;
        Tue, 01 Dec 2026 09:24:06 -0800 (PST)
X-Received: by 2002:a05:701b:4354:b0:17a:e684:b497 with SMTP id a92af1059eb24-1b55682369bmr36258957c88.5.1796145845618;
        Tue, 01 Dec 2026 09:24:05 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:05 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:25 +0530
Subject: [PATCH 5/8] dt-bindings: pinctrl: qcom: maili: Add gp_mn function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-5-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: bf7fMus2lAehgaygf_z0R50-4XezevBu
X-Proofpoint-GUID: bf7fMus2lAehgaygf_z0R50-4XezevBu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXxmCiSTC/W6Gw
 87J3aXADcmFF31sjnteUGREB+5MCwyXb+KkWFIHBGNxZ/VFMVwKJKmbzIc5ME+hDyCF9v3+jK42
 GnUQQz427jg9FQ6LwLlNd4RY3yDg9XkYZOS/C6E/vkuI1Eo6UtaV4OPtgoE8Z6zDB81aSEQhCyI
 RdQW+fYUfgjIats6Hkm98VCfqycUzRI8V/HNknahOn/yek6ipjjR1WMH+j6XIhVBUNuM1oHkYri
 /RrzE5gfebcEMwInh4f9CzPjHL3npu/7mM/+Zk/r+setjTyuz/mMaiJi+k2MsG70I3Zk1u4AUpw
 zly5yfCFqb93MkoTtg3xTWKpd58bHyvoLtZZRvVbnVRaUb2RQTfjLmHqIx/bmU9/XIJiYvyATBV
 6jA84y+Wtc9aVrX27YQO7vGx38PneR+eH14dCIH0Ulf7eOqMNPYId8SWFB5Jua2OeuqQ7RGmfxC
 mgb5MfEOFd9ZoEsY2TQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX+aJgJqA1ToKZ
 +quzBGQ2rKmmrwUoLam2xIV4Lp2oWhCZkqyuECaTEpUNJ0zgJFYeDcpqTP7Ujw/JDyfTzvM0eXh
 bqQoxPu1d9otoBKmD55FfdQtfDm+WcI=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0f02b7 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=cGfxtNXNMR60TvY8eIAA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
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
Maili SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml
index a0b56adb3388aaab88e037b0b21ad4b886b1cd96..b0c29f462ba9d857adf31f232d7edf3f330b1d4b 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml
@@ -70,7 +70,7 @@ $defs:
                 audio_ref_clk, cam_mclk, cci_async_in, cci_i2c0, cci_i2c1,
                 cci_i2c2, cci_i2c3, cci_timer, coex_espmi, coex_uart1_rx,
                 coex_uart1_tx, dbg_out_clk, ddr_bist, ddr_pxi, dp_hot, egpio,
-                gcc_gp, gnss_adc, host2wlan_sol, host_rst, i2chub0_se0,
+                gcc_gp, gnss_adc, gp_mn, host2wlan_sol, host_rst, i2chub0_se0,
                 i2chub0_se1, i2chub0_se2, i2chub0_se3, i2chub0_se4, i2s0, i2s1,
                 ibi_i3c, ibi_i3c_qup5_se0, jitter_bist, mdp_esync0, mdp_esync1,
                 mdp_esync2, mdp_vsync, mdp_vsync_e, mdp_vsync_p, mdp_vsync0_out,

-- 
2.34.1

