Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145861;
	b=1puVbT5wIv3wL3xsZqO49xVo14OcYCljoo177mqfkb4dfvBVFHkAnR7kYZTGqWa88o5a
	 7QmKt6RyUpY9IQd+N9b7XVQoZj31rdtCS1I/xvr4YOlulkjn78U+zMOcaCctY6gPBKCjf
	 2tjGB7Gp81vwi0GirIHkvtetyy0AA6YWv9yPeXBGh1cKWA//yi5ioHWTCUEBxU42iXlSi
	 s+XzohSSj+ggpUOk4z61HCnypUazpAg14Pc7VAhQ31DMCYQDJC4CsFAdbOcZg3PHbJFYG
	 gFtP/jt3JNEpVkOBQqYU1k0CNAVnvjUAxS11dDUIcyr/JFJI4OGcITowaGpjx2kjUwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
	b=ZcVFiPn/NroXRi6vdU5YjEBD6RlOQ7vUJCH4HU8ovKGJtCnHt7Ynb95xtpqRrANGMdjh
	 B+emz7yqrtXvzuDRPsaOd4G4HFBs2+Ad93s5bev1vQndeGtkD+/Q4j2QKWkPTT9ESIYtS
	 sJLDqDkQ2pHoDTHgF1ZgfTQ/CgqH55qGmyjOVszLTkY9Wk4P767FUg07GFdVP55gA71S0
	 m68BqxFPN2z29lSoaQyaCiXuz22b/SuNwi5oZykticaqbAdwS+9mUHcGv+M/s/czZy+Hy
	 iFwBV/eCXjrrDH6azsYYDq/TfSUM8N4OXXQZKdtAzyBlSBX3CWgrOApYrsmRXUamFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mOvmBGSZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXxjPiYT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE9D606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE9D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mOvmBGSZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXxjPiYT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1H2l3x2263240
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:24:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=; b=mOvmBGSZpfU7emed
	NyhJ7qR32jFb23fM0qvmDvgmVON7cXhlK6DVpOp+xTpErce1yc4N7Q0zszSnKb2R
	Cix4PCGgY4wkOSC3LWFzdsuQugg5eU4ytnBVcDCafzBpEsnFrBgovMFL2/ADB/lo
	u3/aVlZV3Ip2LVgOAnS52Bukcz2tlJ6Fi4j1btLi1ftDyNX9vM6BHXgr4b0W+QZt
	7hLvJA4yAJMxgRtXTufbAV3gLV/SolYoVp/vsWivqSmocXz3NvMNRQ/g44tUg0p2
	mMxZiZaS7RafBXyBzc5lRKqA1AquiuGQXpuAtCVVJUNKSai6pnlOeK9b8BxkT3pt
	QTIiRA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vg3mb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:24:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11856815eec.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145859; x=1796750659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
        b=JXxjPiYTvnaCvlGEw3TubJiTlWU/Tiz8qC7oIVTLZQylYupNQ5gDohfZo41nkNeeSC
         BKCGObE654EdpSPfjovARk53YmMc+QsxhAurU0S7rfrvUoyJgbE6NdnFYyVHhyWMKaBQ
         SHAY3iDQbd/d3bHoLUPPnUcGP6XM1PZDbRGAiEPqQdokOPkqX0A1FGmPO1eB6jJ3BRW+
         8QHbDBatEAvM317z4+vMMHHmd3spdJ1eK7PyTdjuHtu7tbUmOcNArjL3ht3RvlrQpPwU
         WDnRln2VWKMObEMNCnKV6Ay2POKm8r0TYN16kmeetT7uJepo04f8KumwI8WjgCem8eOk
         9XQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145859; x=1796750659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
        b=XGZidw3Tbe0ODkla0kPCtWkEDIib4yaTQiZQm9iq0TM1B9hTcKvMjUcDlWy6LY+LUp
         /MT4KlGP4jEhO+JH5ZmekfG/e3xRp+99T7H0pOMSKpDtMYkOFUPgplp0RjIdrNM6ICXF
         riF4RqwbjyK4J9iciBbeEQVnGguC1OT0gDRUYTLYyAHe+dtY250fItg+YcY9QrXTPmty
         OUmj7lt160Lc7ym5rSz2sy0Ja1bwrHU4xpNCn3HEwc7MHTqfzvJuPRtMsIcZn7Mt4Z2w
         oiWqjIgaadV2rXuMpPQEC+wM6Xfoplh1tzX+FwBN3oK1cpmx2XfUweaR4zJpHNYys4JR
         u2MQ==
X-Forwarded-Encrypted: i=1; AL+hErEFvgk7nBulwYtTWH7i1TReq6nqUQiZZ9Xcyx1CxblLNfqpIwur0m6HUOpIxEhZvnfG36J5HbtQT0t7@vger.kernel.org
X-Gm-Message-State: APuU4Z8bzw1hVgJjoSvk66VQjRtahumaMRqOHVDTK3CJjZzi1Xwq8k+O
	ul7FWGhCw3gmxpQaC7OMquduv42QYKWehqJPgR5Aj9COX2dZUCu8pw3cYBB+/b+1VirfkB1IvwF
	ZfUX9agswob6fWUJ/nct7jjSE9BetdtfLx0KRC1VBQcWIzN67T5DECt4W+MskhGeY
X-Gm-Gg: AZFdTZcLAgmu1Fu9JOwxE/ZNzQvXHLDLp9GlVb3ZsaVkj7HlQJ1rMdW6ZajAw47FkOf
	IYbKl9CSYLSUrpra3L60cobrfrysYr548LebMC/GOLHBEqVa+5HX3l2AVv1d/Qn8brcS18zcItY
	jgFLFJxDraSnMgP+xTKWF326YXS3zRAlE/Bp68jkC0med5mQJabW9jtUF80/6G0Bw6PUPmWQykb
	Myqf9X34ZnwF5wMeN1AkPq8DjC3oj7hHrNq2m3bZmaTRvdYkC6/fwKVuz9yoMT9VlxTnNveDowZ
	QGON7fLg/JpLDG3inJOXEU/1I7/YtQIyz8jRJe2k5mbAeeafsFroi8iNd+rQCxXWm1YBALcCCd0
	VvfJEePbDQW69uYRwmtobWZUpipSt8gGUKlqz/0/sLq5Sw9aTMCVBWAobecQpEy12mUUOEoaNLQ
	==
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr27332688eec.16.1796145858445;
        Tue, 01 Dec 2026 09:24:18 -0800 (PST)
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr27332655eec.16.1796145857759;
        Tue, 01 Dec 2026 09:24:17 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:17 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:27 +0530
Subject: [PATCH 7/8] dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-7-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX6idkTXQNeDRC
 w7u4obhOnG5Zaj8+aoMCIvhl2tEseBOff9626SrCJN5TjNWE6N+kOax1rwwb3Z3WEQnKvxaqM/u
 oXAo3kVZSKnr/gIFrpG59Ev+r2myymFVwSXJO1GSDD+vZYe5UX+5edwr0Z+eHxXNfuQjk8TJbuG
 fxgZDMOQOFy+EzPPCOqmCng97BnI17UOXnQSKdY/PILF6r7j/FWntwsLc/yBwEuzydATQSoIdzb
 auj87T/CcS+KhLYRnY1k6duArNmtLJ80dCv1JNWXBWMCwT0ns7/QgMQH1GXnQZK2HdXQCj6E76v
 fxXbnWzJ90IQUAObiZV1GqdBLm1QtfIAzmzmexBloe2xnSyr0zLH/9jfBgOG0oj3EJQR/CvbfpF
 L/nU3yficXMKkNFMIQNFNYkbxSUqOjKv8cElN7OJVjJ1UtyEq7+q+rVSjxlKxo/PDMmYVn6xQqd
 xwaNBjYpN/swGRD/b3w==
X-Proofpoint-ORIG-GUID: bAoYeT94j0awtq0Ktpe_E7M5Un4aWMV2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX7dvwN1NYdUA3
 M/uP661Wtzl55h9tHwqHwNsQ/+g5R47rWrnD0t429Y7P2KaGFN3wOH9FOrwQjPmCybu+u/KVFgB
 X7+2fEY3l+o7KpTm2f5xc+W/LBme+Rw=
X-Proofpoint-GUID: bAoYeT94j0awtq0Ktpe_E7M5Un4aWMV2
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f02c3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=z-oO3ID8Kbhv4MXXY_oA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
Eliza SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
index aaaeca8e7bb7adf5743e2a6cc0c58fce0b81cebf..4c413d082a163aa2e324c9e8f4504c417e32de58 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
@@ -72,7 +72,7 @@ $defs:
                 coex_uart2_rx, coex_uart2_tx, dbg_out_clk,
                 ddr_bist_complete, ddr_bist_fail, ddr_bist_start,
                 ddr_bist_stop, ddr_pxi0, ddr_pxi1, dp0_hot, egpio,
-                gcc_gp1, gcc_gp2, gcc_gp3, gnss_adc0, gnss_adc1,
+                gcc_gp1, gcc_gp2, gcc_gp3, gnss_adc0, gnss_adc1, gp_mn,
                 hdmi_ddc_scl, hdmi_ddc_sda, hdmi_dtest0, hdmi_dtest1,
                 hdmi_hot_plug, hdmi_pixel_clk, hdmi_rcv_det, hdmi_tx_cec,
                 host2wlan_sol, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws,

-- 
2.34.1

