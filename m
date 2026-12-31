Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711883;
	b=HcFC7qQ2HHl9QmdHEhYDk81YrrsCTGPuLsT5Z+WHBgfkX+1Y0HE8xWhfPC2cCf0Zioai
	 ftV3xTKraZgS7JjvQJ0JqZ1KfEdW9lmzKNi+QvQySjzQPkwHBqwhD+NGYmrPsxkNieae0
	 59uLFssVDD2yLZssKiYQ92FFDj8VBTCg/yRrsIBu0KEVfG4D27g28f/Sqpvc1e+J6WEIo
	 Gu17d/XJrh5gKThA2MElFY1bNuEFQtlWOGvSjFhbyKVIx2PXIOGUFTQD4ybFNBgM+T+Fg
	 s9MzI+3uyjkLO+MiDlpdw9L6gPHq1PM24CD+vz9DVfA1hR3AcNldrOym6soXU/gg1VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
	b=a2LR+TC8MfNW5SuVNe/gf7bZ34vvJisKhiucVy9YY39NF8KBhDgGl+ctGXXlXIXO0ZFF
	 GfaqRfwO9qFUQh/LEj8I5wzxx3U2GWtdTM6YtmRrFEqM4JI5mZKl7HopekL1RpOqUot9i
	 O8rXdgs9hDUZoSDYWYiRbm5w/Ln7mmftoCNXxDx09xUsI7f8Q5/LOzm2M8K4+d+2tTwBU
	 +Zj4Dtzdn9h3bOTXmuO2wNG8HwG3+/znz1MGOGTZI4lVKlq//bf2J8rdD1avNVoNMKPNk
	 EUCbWxS/xOjVzuYxQw+yZgsoW7FrOGLM8Am1IQVwf6wn0i/Q0GtVpf90ZvDhI7IPB+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXOc5PE9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ4aU0Cl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8081B606A684
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8081B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXOc5PE9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ4aU0Cl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VakU1358083
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=; b=eXOc5PE9crM24ZHw
	pyd/q18A8x/wDmG+Qizh67BjCfFoh26lIYLmwpLSNdfhFO0IXCOLZJFPfPYXHM7g
	aRPsxwaqO2QCIEgzjebTpZ8lYM1mi5I8DCR/kornOkl3W0Erqo1E3T2HtvPPwU8a
	9RSm/t5tRxP2qyDAa62mIAT6jWjNpqiP9R5NaJdcAcp5ShZPsS+GYDCMP13bM5Bb
	hj4VP0mWJKRPusHG4ip5pwy4fBO4gA0jQsuH3nhRmADkIY2K3H4McQEzVuBVpgvz
	vgFIkGTbQCftOLJxN1pnTc8b43oQV+GayZNiHpD9YkzuzT8VfTd/r60isbCFij69
	3rcLog==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kkmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:21 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so7649441a12.0
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 02:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711880; x=1799316680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
        b=HQ4aU0ClIGywoSZqwUOkDVumRJ3ZXCyaCHu91XrNPIfnTxHnMMYcOApqoKH39wrtF/
         8ic7jEoNbAeGVka+3gVkgZXKcQq526V5gEZNGECllUQ7K9wDpL9fZIQPQKrut9/Dpxr8
         BQBIKaR0iwAlTM2gjOcq7t1jg50JYwzCfZxAQLd3YvTdsPueDfaa2dBe6nF7JJGO+Igw
         hZP92PJnCoh58sxky5/7DqJBNaDEDKlkdWzKUrXj+kkaUhFhq8K6cJxrVcpL5YsgTZyP
         oU0mZWjzXnzhO4zCZTGrXYRXmkaciJmAGFdAWaZ21fDA8jhcoSdka9hf0eihgwK6vQYY
         Q56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711880; x=1799316680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
        b=IWuOjkztaqR7JYZ670oRUaj4GuIp/3FeoI9q0MhEyKqYPmqswBXIvZUfOzssLdsFP4
         pXiEeUqlaeD4dAqEFROMMLbybr3EFKwbPm3/hr45UTHQomGrUv5GgGL7vgE+diCO1Mhe
         2QVrjsYqvCLd/LY9FDPbxUAZsWCx88WiriLP8/ZHAhEqSrTZ4WRW5sXR2L10t8cbFR4O
         OJz0F0DlWBK1vAk1tVPP2quUd9icCcVPzCGmZGZma7X1vWNaKLeO7fXx4uhDjU6fZ/cJ
         niho+VhNqm19NqmBTDZiJ9JrCngezBjJnb+6bfFjvjjDWcAQXRw/ft6Rl5tjkYA2VhkC
         Gwow==
X-Forwarded-Encrypted: i=1; AL+hErE6qJQUUbI5zX4M4UQjgnFODq8GG2WpFnAlsK2mrguAAf759coW4oYPy40ujGQ07zE+yUk+do8UARXR@vger.kernel.org
X-Gm-Message-State: AB4q+uFXGfjQ96ah9SwDRjC+NL/1+F/K7FQ2d3Tx60+Yf1KiAoOyV+QL
	wU+xFxzL80ny5q91cWvrXFv7hCElccRq1W0+MWirjFaHqLN+6zcKuiDSzbYktT0hFHYK5/v47Gv
	dQFSWp6TMGwKKyQAQ6IzvJHV2a8o5dVugxsPagkBUNrUdFcri9MBj/JBPUjWeq6ib
X-Gm-Gg: AZFdTZcZvCmCJ5WiFr7hHizAP/hIon31cIXxo+gSQYb+htuHM9PC5MQqFiotWJG8CSD
	V6+iD6jxAPgJSKVEqK7yGzQO30OjBs68a3a5g6i5o5PInAnd1sobp5tj+eAuKuNHWsM1ZaV4a33
	mTo0Fpcewf9RyriyN93tnubNJrHxP9lVjXZMHNe8Ra7Ier26fkyadnpXESrD+2Ro0WMssvrPZiH
	PHLFIPY/Argk5W0J2oCtLhcTK647P4cNOT127MVFoV8ncm45i9/qQ/JQrBAbc/R88d9MRm3tRdZ
	nyVt8R1LjxqKIU2tX5gK/G0RjNgTfFBDd1rnemVibznL5pe0vHkqjRmxGzhmi2BisJxXR/In8dU
	wuw4lbj6Xsbjjf+li5ljyrPhYEznlmX34Jv2AUjad/TQHw7cTXzTBOgN2omqdflaXZ4BtxxFuTX
	alLbbJ4HAi+XuNNADqgNP8/tYKE+5PlTg7Io5cFPS3yQ1VzZcjLQIz4W1UfdAfuhRDscf1wb+tO
	9gMsgQ=
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr30097607637.41.1798711880387;
        Thu, 31 Dec 2026 02:11:20 -0800 (PST)
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr30097583637.41.1798711879921;
        Thu, 31 Dec 2026 02:11:19 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:19 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:39:13 +0530
Subject: [PATCH 1/2] dt-bindings: pinctrl: qcom: seca: add gp_mn function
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
Message-Id: <20261231-seca_gp_mn-v1-1-f180b71d9bf8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=1324;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=jEKFwYkKlrdunqOm1cs+qxtG8vO+5xfmF/sPL6WidIo=;
 b=pQxAzFgKK82cv/VE19ItJOCN0fVbzFQo1nHlZG9wvIqn/RrRSfeQnjrq2/FTVg49kdvKYXDpN
 qzgFwT4uxAjAJmPQO0H6xdASN8EgP8EBD75t9ZIb2U+M0QbhjHWqvS5
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-GUID: FWV_cI9bs4oC1OCDgUi-NEmIkrf5uEiK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX9aYGMMs/nfmX
 O4U7lNJHYAY4IM4Z63Lf8wqLt0BYim7yM4m2djvE+jmUVF+iYPscXqa48TDp3x49PL/qA+w/Aap
 CS7cK+0g/MX9ZojQFnz29Y03q3Gt7qY=
X-Proofpoint-ORIG-GUID: FWV_cI9bs4oC1OCDgUi-NEmIkrf5uEiK
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b362a49 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=e_FUYpkFfCrmwemJbGUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX6c1tLrU1a7vr
 tJGpZp+7NwVZyWcHOyKL3r/9GJ/c3Bx0rxC0ER+Ekmnof0rjIWt0XhlNgKnNseL+e9MQr0D+IF7
 T4ZA9lgbb1/89QD+Y5W/BlxbB3f2998mJjY/guWALLx9KUfcAC5KY8T47W1VUtlUcNt7feBfj8i
 CgAmRLjpOquTmfvNvVj92mNuTYy4nyv02B+x8oEXkwzidxIIP58B0tBskvQTmTSepbzZqJCv8HF
 oqpW9N2i9G6c0j1c5pa/o5crPGTZcyIHx+CdiUDmSPscIGe/uSMR7gaxptS5yFo/aEhZLA45c4h
 RGIgaAylEYIano8sI/ee8wRdaCZaFgWoNM/33ZTmDjflygviNRCiyaeQQdQQ/PV38AF/BqNBmSU
 sKfPbGCIbaiK8mHyXwIx6wMdIHKKIN+UqIGDyapUBj4yjqiIYK9dIvTNiziVFkHaY4ge5Yb6sDV
 Yv+kBxktu1JiNmOSwyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1011 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310040

Add the gp_mn pin mux function to the Seca TLMM function enum. This
exposes the GP M/N divider clock output and is used on gpio35.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
index be683e31332b..59ea561c915a 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
@@ -85,7 +85,7 @@ $defs:
                 edp1_lcd, edp2_hot, edp2_lcd, emac0_mcg, emac0_mdc, emac0_mdio,
                 emac0_ptp, emac1_mcg, emac1_mdc, emac1_mdio, emac1_ptp,
                 gcc_gp1_clk, gcc_gp2_clk, gcc_gp3_clk, gcc_gp4_clk, gcc_gp5_clk,
-                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, jitter_bist, lbist_pass,
+                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, gp_mn, jitter_bist, lbist_pass,
                 mbist_pass, mdp0_vsync_out, mdp1_vsync_out, mdp_vsync_e,
                 mdp_vsync_p, mdp_vsync_s, pcie0_clk_req_n, pcie1_clk_req_n,
                 pcie2_clk_req_n, pcie3_clk_req_n, phase_flag, pll_bist_sync,

-- 
2.34.1

