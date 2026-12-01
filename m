Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145836;
	b=LAtNJgKdSzH9xyG0P6LUvdIP4qJ1esLUVryeUom5ll/2KbJtidfm430PIKKLxMli8PGh
	 blycAAB77waYy4BWrAnYMjrKSiVAGNM3+nE/m7ypGI/3xndyccdVVyu675Xeb+ShOt5cT
	 m3i1x1Ty3bCT0Wl0YPjbUCXxMB1QUAbDcwmtm6zlqCCUmoU6rVPaFPYcPrnKwJmgXJvt7
	 3W7ix97uYPb2jUhm8BIrgWS6X0Hsp6DnMu3EkIL4mnSAxF8Oz1YCqUjcvKSU25BlK9TuI
	 D87J5Fxuu75oSL6+8KzI85fFYpVnlX4wLSpTqzFiu7SP9LM7NFeYekq6nekn98J9sag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
	b=IuwppLSA1HYNUJFIyC/ojBK/7SaYyNEOc6MlSD9naT2w0h+RjtCh7+roMn1Yzq0ExGEj
	 1zoKPRwjfQ5UfL2OH/3++TkDmf4i0N3lNfInT5cwEuO+RdVzTeofdWPZ524ono3+Bm6IE
	 VTUmYclGwaWNVDCrtdOPR+VuNKFs+yyj1VUaM8BsvCDclGDOnAL8G7Lj3ESNhtojfPQ++
	 d/B0BfsI0XgX+nVEvVfWWuN2xjtINyLgBd7tPYvcRhO87pQS2Z0aPGm0l9tNQI8V0sa1L
	 QSSM/ggu5c50atGhyJhG61fl1JQmeXJbf/hukf+3pIEahAHpbL1+Xkc2kDyCxdf7xXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VqUH7zXY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YggRpeKn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468BC606A325
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VqUH7zXY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YggRpeKn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7ZqD1576904
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:23:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=; b=VqUH7zXYoc9MBBvq
	O3RWA4gzw5gdrXEHMKU4gQ1efQYyLH5BsBM8uYrPTnZZwLvtoRqfRu2aShctlNu1
	/6SbtcE24ECpqrh9tEmGvcFCAyquO3r6lDMxeUDmY7TgkSXSOdmE74Ln7tJ7tiLi
	YW3/4x35HNHPOz4oX4QRTOhWNSrXMPBNNXs845/MvIXsGq56UPGwdYhrRMHiaNIv
	ZJAlaxsVTD3jIoBrmH+3DYT5tW9b0+LvGvm1ZJ0w5Sb0+qaX/Az5H5n/VrtRoiHF
	fsUKwXxmHUR2/f+tG1zsPN5p42b064VWXzTe4s5uTQy6Shu6gXdXYQYzKZ+nKefI
	O6oZAg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa22pt4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:23:55 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13992007eec.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145834; x=1796750634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
        b=YggRpeKnauVH5TH21P7ae86dnUSozhrdrQHumodJC1H1h0PdhBlPTHDymD9lLaIIOW
         p1rJlt/v4cB2ROieI30xnKNus2LQ44M53s1G4cTgia4OW65rWrVwPwQ7CuJfV7ig/kbS
         WnlRKmMdFHF4BIPun2i2TvwcG0fwaFPh4sdSxSzrIzacaIXmylTce+F3V12B/Vwhj/NB
         IW+eGv2jh5zEhLJgpo4/ENYooI3fkUK0tqj3uQay/xx/yUP6OssWuNfKKQBdwlf3oUTQ
         +55gpLPyfar8saM3+NPTfpuy2A1LDR5ioiWNdcH8AU04SLmEbWN143jAsyUAm+lxKQku
         9rzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145834; x=1796750634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
        b=ckm8GthAVwWsIGabOqU7yb3eI64yuYHDV3r5tfnqs/Zinp2RpU2xomPqO5GtaCZUpv
         Awo1TNYzvw7hgDZ28SgTYymMFNV3QqYEjVlnm6wqqdkJV3WYSGQ0Yy0K9dk0NKUMa2nf
         t6M8z7WrXFa6vTjGr2QvO32yrxbZt121P2hL2kdFWpSTKC35sDNIx4g8lryyHeRIHE22
         OP6zXXdQs1z4fOYbngvJjoBfPK445KxDBe3L9k1HbEVqL2RGWuCM6eTfp0FRoS/1puMN
         tNlyoBXNVWDd40QY5nvRIvNmByDvwvnOrmvMuVGuIuAp6DWmXTC4HIWDeGAzJVfxRhl6
         SmcQ==
X-Forwarded-Encrypted: i=1; AL+hErFiQROkQymhbGOZHjo5F85gwSkL9tZnFJWKwDCsLkAcaQSz5kvGQr3bkI4pbOKP7dboZUgAlp7Clc7C@vger.kernel.org
X-Gm-Message-State: APuU4Z/flTR8w/7tv2vq1q8vET0w7p4T4+aagh+TxcCkDVyJJ3RJDYT7
	eSfavJLYFJ5y+9jBf0robGw/7TfzLNOK/+cNnUNw8OhyC8w/ihplompx/GLijsNaiRVtLZnvgKO
	3s2Zugp3egsoDxLtBfCQQNm+q/XMXVLDR5MDxImNlufYiPyJVSdk/c6Nrb81Xyt5nM4I4Ifgp
X-Gm-Gg: AZFdTZfXifY/cNS0TGBTe5+V2UKRsr3h8sKcKfhSpIDZP+niZmmeH9zUzI1Vyx5zbU1
	+JD0/FqEcLkm2VXIuHyFqm91oHDjZiGgrSRSUc7GzHz72S3SM7PWLghH/8r7HBI3ydlyg/g2/5h
	MzC42NEDDAu6TRLmxRpjZT+95nsFPeCMcs5b56FMePo0UpT2ffYfHt7YMVuhZKqQk7iEwUlKhrb
	dSGgAxzCeX1tqUAISYG7yqBbwU/Z3f3TBazsLlZ+dsD1c96XAbc6r1e7xCIB6mW5LuYLS80yjCx
	/fP04YIo04VFhszIh/f5o6xWxPScvFZdWr0AzXrp/BUCLCnHpDVTAivB9S7l+E9/DzJMpOV3Xkl
	6HwlNfWOqDU1RkbZ5JTs7zXhsY/Op7YNTZ+RjQv6MxH9RFS6Diy8FIaSKjn/FgYsOUk4lFObGIA
	==
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36400047eec.11.1796145834004;
        Tue, 01 Dec 2026 09:23:54 -0800 (PST)
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36400015eec.11.1796145833483;
        Tue, 01 Dec 2026 09:23:53 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:53 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:23 +0530
Subject: [PATCH 3/8] dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-3-28ff4074e09c@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0f02ab cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pFW6rixb015vM6Qlmr8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: WZfEa-KVdyJP2h56r9HlGrqcsD0b7orp
X-Proofpoint-ORIG-GUID: WZfEa-KVdyJP2h56r9HlGrqcsD0b7orp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXyyhdPQGkLRLS
 sMc1ZVwc5QpvCDdW3/OV3i0uI8Zm42tbyObTRN8k//tIKgyC/cSlnOxGfdX3lR3jT+c5Jn53y67
 9VRbsthlsxpIan6SeOAt/LSLiXz/W2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX4WeISIR8qcEG
 e/GrUDeVq8wJye0b4zf4l/qdXc4U9lk9r4fgRCJVwbyrQMGOsxsv9G3OjI35viXJx/wnICUriX/
 DhAU0vjf1/Yvp9XKi3sVwfrjGKYRZtqnVLr7ZctvMZx+aSAeIljkC/oVYN3XpAfz2iVm3mhaCVz
 uOL3cayV+/Y2GRYTN8gn5d0iyk10HW13lFujgalvO8/zCxklTTKJhN5qMyCRyEjRjc2TTNJ7mI+
 25q+sRz99JB3O2eO9lbQTvFgfVM90eH9WNxRbOVWDqgzM7XLIBliyh72hnQJX7AJ73YMSa+b0Un
 pjnfXI37LurK5pLaAz6/xrtAAKh3EfPkMcJfLo4EYJYmRMHA8R8Y5ti07BqWh2zgoxnEIdy0ehm
 X+lqnDSD7mni8N1hLzg1XmGsA/cdxy0PcsCG4U89OlAS+Z1lo++8zVjn0UHSTTVIdirIwNu8Q6K
 7SVNwAgn8jsGFHwRQDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
Hawi SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
index 2b1354e212e5b0f72b756129372654c309a3f947..2afe4e30b68ae730dbafa22a59bdc5c9a92044ec 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
@@ -70,7 +70,7 @@ $defs:
                 audio_ref_clk, cam_mclk, cci_async_in, cci_i2c0, cci_i2c1,
                 cci_i2c2, cci_i2c3, cci_i2c4, cci_i2c5, cci_timer, coex_espmi,
                 coex_uart1_rx, coex_uart1_tx, dbg_out_clk, ddr_bist, ddr_pxi,
-                dp_hot, egpio, gcc_gp, gnss_adc, host_rst, i2chub0_se0,
+                dp_hot, egpio, gcc_gp, gnss_adc, gp_mn, host_rst, i2chub0_se0,
                 i2chub0_se1, i2chub0_se2, i2chub0_se3, i2chub0_se4, i2s0, i2s1,
                 ibi_i3c, jitter_bist, mdp_esync0, mdp_esync1, mdp_esync2,
                 mdp_vsync, mdp_vsync_e, mdp_vsync_p, mdp_vsync0_out,

-- 
2.34.1

