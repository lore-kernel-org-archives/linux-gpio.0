Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704346;
	b=adx2iVAQDGGw/7Q9hYDGqPTs8blJK1DJx+n6TQYzFEaAHVlpIVn+1P6eInvaY+gwEh4I
	 o4/Fn4xvQOWcbOZjVYIWULUDf3qZWKuSeURwyKN1uaLkvDYtMgHuw3WHkn8eAypyRYYI3
	 Iwb9OOwd42kzr05GmrThc7HfZMUQb9i3VeOpduprHJ0FDP76HG9MGGx/9SuTSWZwd07Qt
	 ZgA6vE+l5onpzGxvNRJKr+r8nm2Dv2J6Sro6IPFjAjAS30fN15ETmBNovPf0rhVa5Tx/l
	 j7QO47DzJBV9kteKH1MnV49MqZs3Exh6SmQ1bUMijj0s2xbp1MwCVPXVCi/E5p/9CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
	b=RZ9+OUXgc4jYYLUzEoQFq88KdYNB2sngasj0W7eGmWVtMxGSFOIvsco4PYNN/r5XifBw
	 0m0lJSERSH1Z7gPAdnszAhhvgymV4j+O2fmfNxIwHJknL75+qf7e3Y+m2vCbFlH9BB3j7
	 Ix+6BbEp1NyNVOMhsj2CsZGVbGEnHCSWU9TuaHYDTkwjSXtscoTdlknYl6ul3PruOmxAN
	 rUxtHEnl3fBVYWv4J4wuo1okSrNnzwNONwi3IoHoNJ35q+YCc3RjTOZXJkNZPy7MHt0kU
	 qQn7+6nV3/xxj6Y2BIvRznsoOInMqj/kSHxCEeIJQo9ZNeQlzEvChtGNhcQdk/Tv/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36DC606A683
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uQ121296242
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kBhY4zCjHF9
	JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=; b=RptnWPUPnEddwOsoG3uZGJ/RMSS
	N2aM25zghRX4k/sge1KgqCPTsvBa4U0SN2iXSa8pS/rmIcMZM/cAOXxbN3E8Zyln
	z6gzgidUi06fQYYpxRU+6BAnIqJUu8zqVgEpUTmBz35+2SoGFry7/M6NYvhcsUNP
	fR0g+VVP6pS2KXxRJbKIMuKrc/58SghBJxbP5Hplk3lCS6ZYxV2iI86OWLVxFNp6
	54HI/k7eDk2Ec9voRtZobQBnjoNq3Tfl7usy+WfVyeeUnbBvRIfQx8xO9lTBF80d
	QSnKkVohXTFGAIjMjnJ3mI8bztTDpRvlcuTQEQCWQjWYiBvSDPxSuj+7ggQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfgwne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:44 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso5920658b3a.1
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 00:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704344; x=1799309144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=TurjG8eH7Suolj2NTF+j4RYfvPYaho06pghaBTbQuQzgxkvqPpR+VA7phISTexu68S
         PpmLu6AyXwjOAW/QFvuGRIbdSNREO+XAi4IVGpw10J5e6vvl27XsqF3ldnzHhDKrgnTX
         AllI8t4AY1q2E5eEm5VsA0BwfjSk0Be3dNzrzFrxCarwmMfdnduFIY+Wu9DvmqUVPbbs
         MQ4oJjLraUjSBq0Gbwn0V9LqGtZ331OxSG0neXM+mOWgu3kDlfDKYoD3CYWcp7Pm7MCd
         vK6p82GlUZO1PPaUbay0ntSAYoTXEcehtT9pEX+O1rvqbUPDk4FvB04Lzd9yey2lL2sA
         qxyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704344; x=1799309144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=HG8FnSrJ/vuKTSR6ueqO07XBxOvH4On3N7FfeX/YFC+WziAdznciMYWkNVR50U4jmZ
         UqSeUWkOl6tO0tltEo0r078PnMeOhShKpPk6z6WwYlFYmhii05WH5EX2rGsr3aGNl7zV
         XCQuCll2sJYRCSnEbz+7rxNLghwOBIRhKKY4cVN+0pFf4KfRM/2Oj1tyaicdHwCZLlDx
         ytGUwy2Sfcp6No+e0AXxLTgAj/AAOj/FsAh64A+xbvxiMEDtxFsrYKgJeoN0ANXrXel1
         0SDQDR3xShxDMdeOIVZx9pmG7hyNZ8Mp22TvnXlKdBUZHI8AYnaB00pUwgrPZD/MT1PJ
         bnpg==
X-Forwarded-Encrypted: i=1; AL+hErG08oHz3A2lRbnV/ambh1AJKLZxmHyZ1ON6ecSTn5rvf4nDuaA4zu15RU0aXtCNziYiqs1wGqh/m13l@vger.kernel.org
X-Gm-Message-State: AB4q+uEfqp2HZXb9TH/jG+PPhlA+59legeG4I/tyEkbh1KGYtv7tdOV5
	rR6j6i456kHlJylwKFO+T3yjaJHM3tVYzjToBCR2YbxCjmDpTlYqAvBQXjkR2gCFrAkkYs5hAdm
	cIxKkbViPL49BVZDb7B823mveil28FHsCsMAKtaOV8vQbtBbPg4MLoR8+zoFUlY2y
X-Gm-Gg: AZFdTZdTqxIFe5CRB59YItC4bbLQLt8SLKPzejjlru8T0bJ4582MZd0FhVGl+cL7hIx
	8wClEpt4WkQ85/RIPKLDUGXj/FmzCKM6HAunzbrqJjoMOAdMO2W7qZEMec9BAIKPIUUduhJrtvX
	bH0ZU4qf303VLvr7x8csAsVwOb07vcp6DJg5m/fTSiFSE7Sf9P7FItaeQuHW0qD8avZT59lahzP
	6n5THHoBnLWL/YPngPCWfvD2wLcndhOlicwa0OT7NQkkhFVLdkP1/LsKdohJ/WX0ryHuey9RGqN
	h3Cq7e4SKiKruCXLnGgyzTEVlXpBDOa8+CgIZ93UgJs1GbeBK+5PVFHltILCqa3takY0ZA5+MGk
	eV9+ZUFztk8qy6Ax33xctppCwMYW1EjKAhAbDe4lWGAegzM32AKyupCcZhYXZr9D4RRJ5FcWYJ1
	2MMnaGp0tMcvTTJmkuGus=
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500046b3a.28.1798704344006;
        Thu, 31 Dec 2026 00:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500033b3a.28.1798704343511;
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 2/3] pinctrl: qcom: lpass-lpi: Don't mix up pin numbers and group indices
Date: Thu, 31 Dec 2026 16:05:19 +0800
Message-ID: <20261231080520.2256719-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
References: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: 64exHK3pMhg8EopdH4fr_VOQSbuaGmeb
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b360cd8 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GX1ubD9WeORT7HqlTqoA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX5hf8SlcBEMh0
 7RkELGGkKZF0O9CgLum7TGk8c75aw5Bg1MI9kKa4Bw9bBCj6EpxAlajD9o79cXYmnuQNAzE1zEr
 3W7cElE56sOqUUkzZen6NVx+EoQHP6M=
X-Proofpoint-ORIG-GUID: 64exHK3pMhg8EopdH4fr_VOQSbuaGmeb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX0a0A1oeqUQTe
 0DhF5HYCrMzNTdmD6PvGmUnTQX29dbvrcKsJZNQlFycrZSS7ek5XIlFGVMppqUfZT6tejVf115C
 nV//dqBwKq7wGXGv5EkMgQvQdgpQ+8R9JtikH/HGIvmYGFA6Pvw2alF0ZnDNSkTZMRP761qJK3N
 kuWx2CHF7oWWsitBlz2Px5ykMgsH9GN3RQScU29PvlJ22RocAzYGSbKTl00oSTViIpTz/0K9uLr
 u5bSKflyIGkdNQKTvtZgOl5WpPfdCBU/g1G6pUuqNKtLV53uOhAGXZpdkMaGGWW1XJM3+of0x62
 mc4tMysVVmWX8Uv8k/PcMlwbYw9OBfoAXxu4zJnZwt8kS09eGhGQHU65YZztsifL5bBcqZtwCHG
 L2P8Pn9ZJYVB/Cdx3CDrm5oDahUUS+vuJgDlmrYn4c6ZBZqPfMzeLPEqRApBsWiSY4xj8Vp0mDy
 +PzRCqQakt4o5Fd1hrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310031

The driver assumes in two places that a pin's group has the same index
as the pin, which isn't the case on SM4250: it has no group for gpio24,
so its groups 24 and 25 are gpio25 and gpio26.

 - lpi_gpio_set_mux() addresses the configuration register of the pin by
   its pin number, but the value register by the index of its group.
   Muxing gpio25 or gpio26 to GPIO as an output for the first time then
   reads the input level of the previous pin and may write it to that
   pin's output, instead of keeping the current level of the pin being
   muxed.

 - lpi_config_set() looks up the slew rate settings of a pin, which come
   from its group, by indexing the groups with the pin number. For
   gpio25 it uses those of gpio26, and for gpio26 it reads past the end
   of the groups.

Use the pin number for the value register, and look up the group of a
pin by its pin number. A pin without a group, like gpio24 on SM4250, has
no slew rate control either.

This was found by review and hasn't been observed on hardware.

Fixes: c2e5a25e8d88 ("pinctrl: qcom: Introduce SM4250 LPI pinctrl driver")
Cc: stable@vger.kernel.org # 6.11.x
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-273074@kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 34 +++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index e68c37913616..f4237cc357a5 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -110,6 +110,26 @@ static const char *lpi_gpio_get_function_name(struct pinctrl_dev *pctldev,
 	return pctrl->data->functions[function].name;
 }
 
+/*
+ * The group of a pin, or NULL if it has none. Pin numbers and group indices
+ * differ on variants that have no group for some pins, e.g. SM4250.
+ */
+static const struct lpi_pingroup *lpi_pin_group(struct lpi_pinctrl *pctrl,
+						unsigned int pin)
+{
+	const struct lpi_pinctrl_variant_data *data = pctrl->data;
+	unsigned int i;
+
+	if (pin < data->ngroups && data->groups[pin].pin == pin)
+		return &data->groups[pin];
+
+	for (i = 0; i < data->ngroups; i++)
+		if (data->groups[i].pin == pin)
+			return &data->groups[i];
+
+	return NULL;
+}
+
 static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 					unsigned int function,
 					const char *const **groups,
@@ -178,16 +198,16 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	 */
 	if (i == GPIO_FUNC && (val & LPI_GPIO_OE_MASK) &&
 	    !test_and_set_bit(group, pctrl->ever_gpio)) {
-		lpi_gpio_read_reg(pctrl, group, LPI_GPIO_VALUE_REG, &io_val);
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
 
 		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
 			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val | LPI_GPIO_VALUE_OUT_MASK);
 		} else {
 			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
 		}
@@ -284,9 +304,10 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 		return -EINVAL;
 	}
 
-	slew_offset = g->slew_offset;
-	if (slew_offset == LPI_NO_SLEW)
+	/* A pin without a group has no slew rate control either */
+	if (!g || g->slew_offset == LPI_NO_SLEW)
 		return 0;
+	slew_offset = g->slew_offset;
 
 	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG)
 		reg = pctrl->tlmm_base + LPI_TLMM_REG_OFFSET * group + LPI_GPIO_CFG_REG;
@@ -323,7 +344,8 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32 val;
 	int i, ret;
 
-	g = &pctrl->data->groups[group];
+	/* The pin configuration groups are the pins */
+	g = lpi_pin_group(pctrl, group);
 	for (i = 0; i < nconfs; i++) {
 		param = pinconf_to_config_param(configs[i]);
 		arg = pinconf_to_config_argument(configs[i]);
-- 
2.47.3

