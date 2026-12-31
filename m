Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711887;
	b=cKcnkcfeOqbNXT+lCMP+av0Vv7PeSkLHMX3o21HjZsQXtOp3MqmZ8c2VoFJtde1Xc7UA
	 fTQik3JEoox0nc2HhqZKf80IIo1bRtSYwyTlYNbmGpIalTVM5G0wQ4+Kk0SJrzF1xomE0
	 sP9BR+ArubJRnpOShZT7lymZA7/debXbmb+uih4Q3M8RyS+DnPvnTKr0NyQE3MXbcIFLR
	 XdN8gDxqTCkiRz/bl5M6EqQ4PdjjVKeDCdMh6VAiSJRLBeYBVxmXeL4O+YW6RbxpoL4a/
	 mj03G4oQLo4xO+dhUJzhEqOB91nJfNFcxNtG9EdZ2vL0gNComgrAnVu/JKrBIp5hl3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
	b=U79TAiSXfpf2MCFpTqF00SqtTQnK+Y0KRUszb9FKpGkYc3QBl5aiq3KztlMWYMoBakG2
	 m+b+qms4YyBUz7cgYnOqBfVMTrIY7cco82bPDyIhMK786OGFi/WWHKprh6eacGKmGIUlS
	 4l94cdzqsNU3JmD0QldvrtElgeHGPQU51KpV2/nt0lgXAbhBym+/bKjxQcVePhxFIHWcQ
	 Ovi6+2YFXtPfNrr4XW9GJ7pwyYBQO+lu0R84Ea6d7vh+LggpsdWf2bj0HT6MiW7bwrLMt
	 y1XWMol2puLmEit5FM5E6p3gQFssGwhGKgQIVXofenB/HgiX6xl//JuHyzaX8KKhWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVikTWLO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bb0p88qC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D7C606A684
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D7C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVikTWLO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bb0p88qC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VBZo1833793
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=; b=cVikTWLObvQpeCtv
	Y/KCjN74qXcjKRXfzhx33NsD9Vi3J2BXlGBN1g3zbj3PH3WOlVI/Ds1LjQqBZMss
	nz6FcVIpNtzA/+h1dZqW1G6r34psmV3OJO3C0gRP2Qd0ngVQ2IHoZxwkBNoDekjE
	+sIoNlnlb+XtE4d6V3WVfOIJAk2NOszkaNX9CkStsKijqGiyzw783IGNBdCfOGuW
	tvyBxm8E40mSS72GgFfdqHh/ZC44zChtFwLTEtV29FuuLKShlQAYpjDS6y7sH0IA
	d99jZZ697KmtM+nH+g4XwFiQQnr4nuetw3xoU6XR0+CmnWGwwem/llVlpiGhWn8n
	g7G3rA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1tjvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:25 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so4852345a12.3
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 02:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711885; x=1799316685; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
        b=bb0p88qCoGfMmQ3RtC6VdV3fZGCUxHji0b029tSO7eNbSG3f1/U3XYkPdbVnfV9WF8
         rD6eb3WX8TuZElxcTY3ClpS/W4Pe4l/MqJYynxcZ6tkcl2udN5HQF4tdxTV8lNIW8Rfs
         M7I/Y58s9uud982TL70Q75A/WQ68KMA5wkaIi2Khqg7Nbpvf/F8jqq2J8SJNgCKOysAT
         H/42TOtobVZItUEUZDZ8ZPM1BPC/RSPMoWE0/MzwhNebTthQl2p/wzegUNP6x9y+8Qs3
         xA0OLINj/xC+QItEiillkfGobYS1BDnQLG7HGUUThMjVNFMkx9xQOTxpoCCG0k/UZif6
         BJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711885; x=1799316685;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPZywtXJf+X4DP8K34QVHVEwyUd20Pu0kWtRodCdPzY=;
        b=T/e0ARzLd/+ov+CgCvMInSbXlPdk+pKAsosniBOArSQ6oJtzGbnsuUrAZumHfNiid2
         7mhtL/1mna5ZkqsJRlpB5g84i2gGsFjPk7C9OwxcIRktgqOucNmLtjZlba0DJI3EjB6+
         qCu4OmUU+/U9mxh/s0Gl0cFYJGhZMFqjj7R1uAFKRJig49Qg32kLKf0Z94hNsvKRZyOv
         0maG16LRkeVnhKNGI127l/Aw/ZMAjupqCZtJVOkrJAnCkjarPIin15iQJGhxoWcpw5rA
         YkaPLfGbmoVLJO8g8C/yxnwdTfObdpq68kPdf3agObyR0IesosCYsHtne1gljTKywUky
         eeVQ==
X-Forwarded-Encrypted: i=1; AL+hErFxhTyCZfMhUCf3rjGaRaOjsnBHO/pbKSJOoO9I6bT+KOIKFRcT3Dz8KEVtHdRQzt2yrstEnPNUjvu3@vger.kernel.org
X-Gm-Message-State: AB4q+uF4cOPy1hvEsyHQcoDZPX2l1zfL8jp3l9QLv0qZHD/e9vvmWwD5
	y8GCHs5u7xyA4c28pXJ7vZkc69PMOq+9ujZdqDDZ7jb3QRUIv/+zvTNV8f1Hos7oTTPDzwXf7aS
	mSNJXQRwhBmSG+MCAt4WIjp1X+B/e23ncoLcdUKfN7yP1zmMSR0wz77BV5jt6qvhw
X-Gm-Gg: AZFdTZeVHlsGj7iY3kaj0nm3mX8+ecotasWxyHLdsDtrkg/ciTFr6v+ekqvDuI8K66t
	Z14guck1R2jGKX8U8V+ZjRrMWn1/CTaWPaQ+FDYH0ToEICEDCF9NNeHwQe6ssO1nMSib2ACVFH9
	4aYxxxHmKaBWbw0QxDQQ4eulpjsZj0D+yUjs5OYqKiS5ijQ4NtxiL3wmVHz6p9uh1ljoYEwDYa1
	MmNC6cSfyFsE9CcgH9m8/vFsFOv1A3P4RC+So+PomXAnGiMMpRHArRvVEhdKyrgQgvMsf4KnsSI
	XQbGvIo0HCcdvuqBQgoXjhEfyieOL6m9Mm29R/3Xt45K3ChAe35NZS0l/ggODnkCQM7rFprCEn9
	cRcvEEpZCNFXFVF0ysRrMDdGQTayr7kc0f7ODqiAK2Kgld2r2zLGkOnw4SX6ouG0PlzedzFKxqB
	rLotDGUxdRoy/7aIIQWO8g+VXwoFuc3n44aseSRQSpATjaLsWlXYQfifnKkjrQsh10v59VUOC+o
	9VOXvM=
X-Received: by 2002:a05:6a21:e081:b0:424:d6d0:ba42 with SMTP id adf61e73a8af0-430de6f55e8mr27449579637.68.1798711884688;
        Thu, 31 Dec 2026 02:11:24 -0800 (PST)
X-Received: by 2002:a05:6a21:e081:b0:424:d6d0:ba42 with SMTP id adf61e73a8af0-430de6f55e8mr27449548637.68.1798711883984;
        Thu, 31 Dec 2026 02:11:23 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:23 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:39:14 +0530
Subject: [PATCH 2/2] pinctrl: qcom: seca: Add gp_mn mux function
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
Message-Id: <20261231-seca_gp_mn-v1-2-f180b71d9bf8@oss.qualcomm.com>
References: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
In-Reply-To: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=1959;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=pXl7Yl5Ig11J/Kvdf3Ya9MW4aLsfYgATjRqQsy6Bh8w=;
 b=GwKs2S8ZRDKuyNC7F1NZPO9ZgHmKw9vEGW7JtWfAyFzgR2xqRAiEApjyN3cmYzw0F+nbrleuZ
 R8zOP7qgw6nB/flYeC3eHPOmzUlgoJfbvOZtcCSBSMa+TgpHMyrzEvD
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-GUID: 1aD0t5uNocO6UjRwzzJbj2FXfLPGqvTN
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b362a4d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=lqpqssICSlazahQHq3gA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX7zHvBI7eZa3j
 9r5WgEl/+c+WIGHmQMz/OKpKcD2dujy5OE8kzCE0qek0crctmg700XSBm2VMHIkzQmEwEFi6mGX
 BOOHrQ+WAMKrTJn/RBQPznVHhHGNC93D6ycd/v0XLeOZ0o/5giS12TNzncKZt6nj0lcKVodVZfH
 Szwio36Cnupv3jrhgxYBUbpnFti90UPuMav3bdiF+ej8hk6uRRbjRuZVPROyeDcfVpcodpWYz2r
 dFgk6j4j4oerxcHRw1OvX7fkYK/SScIFLsHBBTywrYu3RBuyS10hSl8cugPQigYyPEyCx8PjMZP
 MYhwwjek+83oyKqYapuPm58EpoWf1CzDSU1WzyJ/gDEWpKk74cyDKQrS+aAMAJBUm2yms71JuJi
 pxlKkm9Crf1UtpQof5Nz4dNK9LoxUjKf1ntW6iydrGw6c/FNCZ2cTNTfWJg7pNnMV4wnhJWKCiK
 35Zck63P+x7imQosVHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX5ZNAN8dD2+4e
 ayDrIoz7RbDu9eOAscDMSogAboG3rNnRzUa1SaMP3h0GUxEJjbQLiOAbDybx4NIKl+Evp4UVosX
 q7Hev+xeiuUHauw9+oUCueyPjRkKQ1E=
X-Proofpoint-ORIG-GUID: 1aD0t5uNocO6UjRwzzJbj2FXfLPGqvTN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310040

Add the gp_mn pin mux function on gpio35 of Seca. This exposes the
GP M/N divider clock output on the dedicated GPIO pin.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-seca.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-seca.c b/drivers/pinctrl/qcom/pinctrl-seca.c
index 4520cb1d9f28..22e54bd9be63 100644
--- a/drivers/pinctrl/qcom/pinctrl-seca.c
+++ b/drivers/pinctrl/qcom/pinctrl-seca.c
@@ -535,6 +535,7 @@ enum seca_functions {
 	msm_mux_gcc_gp6_clk,
 	msm_mux_gcc_gp7_clk,
 	msm_mux_gcc_gp8_clk,
+	msm_mux_gp_mn,
 	msm_mux_jitter_bist,
 	msm_mux_lbist_pass,
 	msm_mux_mbist_pass,
@@ -989,6 +990,10 @@ static const char *const gcc_gp8_clk_groups[] = {
 	"gpio14",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio35",
+};
+
 static const char *const jitter_bist_groups[] = {
 	"gpio123",
 	"gpio138",
@@ -1370,6 +1375,7 @@ static const struct pinfunction seca_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp6_clk),
 	MSM_PIN_FUNCTION(gcc_gp7_clk),
 	MSM_PIN_FUNCTION(gcc_gp8_clk),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(jitter_bist),
 	MSM_PIN_FUNCTION(lbist_pass),
 	MSM_PIN_FUNCTION(mbist_pass),
@@ -1477,7 +1483,7 @@ static const struct msm_pingroup seca_groups[] = {
 	[32] = PINGROUP(32, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
 	[33] = PINGROUP(33, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
 	[34] = PINGROUP(34, ccu_timer, tsc_timer, _, _, _, _, _, _, _, _, _),
-	[35] = PINGROUP(35, dp_rx0_mute, _, _, _, _, _, _, _, _, _, _),
+	[35] = PINGROUP(35, dp_rx0_mute, gp_mn, _, _, _, _, _, _, _, _, _),
 	[36] = PINGROUP(36, ddr_bist_start, tsense_clm, _, _, _, _, _, _, _, _, _),
 	[37] = PINGROUP(37, emac1_ptp, ddr_bist_complete, tsense_clm, _, _, _, _, _, _, _, _),
 	[38] = PINGROUP(38, emac1_ptp, ddr_bist_stop, tsense_clm, _, _, _, _, _, _, _, _),

-- 
2.34.1

