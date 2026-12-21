Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833731;
	b=Y8ijUXqBfXrm2ZOl9A1fSlQjbYEHVLHKSEnpgAC9pUkSa4NRPdY+QuMqfAhCttCtDTqm
	 tFBjNZIiuRewhBIMRISry+IV9ba45C035417Aaw1wuEuLrUpwcuOXQWP88QMjTsHfwywD
	 h0SFsQijPBp1beq6Z0yJTjcKfWskWfLeRRGmiBO+RhbRRiDdGkyrV6bWFLAbNGxxyl5+J
	 gsqk6lt8Dx1rGwg8tzUzErZyezB2h6BeukqkElnexqIxzjpAn3S+bWeMGIFANBEyEd2zG
	 xr5BzTpB6ZWJuPhivy/DR9yb/jFVBx/AUK6J4dDOF2bbc1JNA1kIloRsLb7/OMPS9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H5di3KlveVHm6BrD/SufSdNj+xasAKw9ZRL0idQpY5Q=;
	b=kbKpUXuwQeNyE1bg23YnF1Phg/oH3nKCtYj9dM0EW9ttjOtF2RNoEMgioxbVOAjf0i9T
	 IvipjeADCPXg1pFCkKTBsa1kpHcJJo4gEvB8kJZtBVQjHCS3psKLm4CtL2ISnh+6xl8mH
	 bxoaWhCbsY/o54ydAoqtU8blouMzn6eaKmzdnja9hvUI7Yd3tb+BETJFGf7iBqbkQNDcW
	 SSKd1NI0sT/j3LCQla9epq1DHi6kFsagnqC1U3WA6zzarSlllN1SGrg3nxo7AzMgfO/Ib
	 VfvD9Ai5UZwpKqTNbR5rC2dnbT6F1h8x9sYGkAWi6lEtcsmzD/bJNoYS5m8cq4Hvozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQELsQSq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy5ZNub9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDBA606A333
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDBA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQELsQSq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jy5ZNub9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aR0d3666122
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H5di3KlveVHm6BrD/SufSdNj+xasAKw9ZRL0idQpY5Q=; b=TQELsQSqFFiN+h3c
	F107KH0idyoYat09SAAB7GE1J4kgD+c8oFasZkNxg/OFPtruiuI2/kLF33jIUyiY
	uNb/hb4kdwvfhwxCXCKG0adGRQCTUFQiSV6iLmZBVxcJZV6IiJa4MlcHtFe/8aQB
	zP7rJ70EmHTmOMLXrAuECppQAQf1ZA/2A9peNmcOwE3/40YuRqVW/hCpEZ0ZQDYa
	qNIvQk2bK3GJXJ+lzcx4q0pv5zvl4FPLIfl3RRuUrytJO/mWLZQ5RdUqxz4bzb3N
	MNrySFpfzIrajw4QQxQ6ed9jFme4XKeHWZR8tdhfTM2zWxXBgJV7C+wU6xZ7pwVZ
	V5wI7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw8gj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:29 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f400b34631so53958075ad.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833729; x=1798438529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5di3KlveVHm6BrD/SufSdNj+xasAKw9ZRL0idQpY5Q=;
        b=jy5ZNub9o42VZhuxI39YwfGO8NLFLJlP6rKQ5ecTuCnupYZU53erTyTqxjyftIMuhU
         X4Go4HrDiCnf1A8cG0PA5MasQAxmF9x3h1Y5r4smifAhmQOXsPql3KN2QPsX0pDAWUkG
         QHoYO4rwfqc4AIKA5lLTcAsnpwmE+skKlMXeK8LInbPyaMqDTytY8buk+Sm3HLEqHSvX
         IMTyqxg++StNmD7Ff515i0urlBI3DQLJTUPayTVprMbTfG9Rme93Ndb1+JfOYCeZ+cIf
         7RiU376ACzzHIqAwAFKq0KHcVYuA8kJ/7sgcmY8P+FKbYh+d58wisesvHvdBNktEsXuc
         gHWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833729; x=1798438529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H5di3KlveVHm6BrD/SufSdNj+xasAKw9ZRL0idQpY5Q=;
        b=ajRwaBperDv0Py6WqcS+VaLeQjFs+dVfkMLWGWgXogOdhtB++2YVHIGe30xs3I4APH
         GXRHqs2DX4mCxpxCXsdHTmD9R6R/PdW6RY+jpf828E03i6QYxbHjaw7BtYGKvwOJkEYU
         wvKGLoVhzsclvi/b/DvyW5UdarBxcyXdOR7yDRU81afGCGB2d6Hpn+WORK++LVkX5ST/
         GPGKrEgbDiUaLfoDH1vhzgcExaXjQzNGRk35eNpmIbmrNNHpho8SJpAAYAgmNLV6CN9e
         TyZSxlAMUj8aQPr1XKL32XIGI2NPDuaJj/f1N3FPZX7q82t02/ypYcS6U/Cn6aL/nvhf
         NDMw==
X-Forwarded-Encrypted: i=1; AL+hErEv9rbYzZZnpIBHr81GdcP2c2o9CslULY0xjbbLWiC39kNsbUaZRQIweBhX/zD5gHk0wGoTQjXUio6Y@vger.kernel.org
X-Gm-Message-State: AB4q+uE1EItncjV+RaArgwEeSeNFvNRqWLPv/6tuniLxyXBdvzYtsMJS
	oQHvGv/vf5ie8GwBub4LcO9TrQ0uwCm/ZtC0NEYsNF2w9ZHZguWC70ZJLbq5sKPqRVUrZYM7/Az
	r6elPgZyJ5s/HmvdlNX/JRCPydHep3fYKU6z8IJXRVVUTkXXM8aEa8C9BreZJo/c5
X-Gm-Gg: AZFdTZdzIZk/gWHwXSglXgca1nqCr/MDKnaDJUTZzod2GZbnWwEhRzWPMCmD4ZKpfFl
	z1NdbylF9pma67eeeOzpgd0gWYWExBRXe9U8K0kXwKNqa+gw00VMMMUKMM900TSNYiJAj3E6Pi0
	59bZ511sgjWQvXnNM3EbLeksS6NniaUdg95m/ZKBrShiLw3oBqK0+fx6hmZt/Al5BWeS8LrZX6A
	G+l/rFg73tUU0girecWO0n4ueyKNYVoIJw7WlPyJfNWDFhmG1m6uCcBk+zThgqGCQSxi8OkPTW9
	AxtSs2coliyFS7UJRJ6K1tcHzLJT8iLrhdwNsZyjo9gIo1zY9cShuWx+Yptm2AeoFbMZptci6L3
	JK5niiVQWgt4xCwwrqNY3qC1AGQCzpENV/C5wncmtxhpkuulqa63gqbNtc9lGjS5fN3CgyPTULr
	dSIYOqmH/I
X-Received: by 2002:a17:903:1207:b0:2e7:4a2f:68e6 with SMTP id d9443c01a7336-2f58cff95c5mr55005135ad.39.1797833728611;
        Sun, 20 Dec 2026 22:15:28 -0800 (PST)
X-Received: by 2002:a17:903:1207:b0:2e7:4a2f:68e6 with SMTP id d9443c01a7336-2f58cff95c5mr55004665ad.39.1797833728057;
        Sun, 20 Dec 2026 22:15:28 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:27 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:01 +0530
Subject: [PATCH v4 03/14] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-3-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c401 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=knmouaU1qqhetKb48BEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: wSyLheQcwxaYghRerTKBDttFtN6YYMub
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX9QuVRANohMhE
 BbB6rbfVXLwOL5Tz6gc+jQ9E5t/F8J/QsEnocbt4NpHJfhyC6wvukrISQffDWsJf1mCWRysYg4D
 7odH5ZrrL0Xp7exJwXtErUumDu9o31OzqR761CFWMHHalIJAybe2ato06B9z95u68L0UQBBGtZT
 fLKb2NJ9DW8ayoE8/F4bZR/RfKliGZcRXtrHazDBTc4FUw/tI7weuTJ75eg652m5MlW/lqYUbHA
 0NaMp1WdNDu5APXqOiXBJRuQjS+vJUFpzDkzbMozP9uls17/9W3P7VB7uxtQA9knZaO0wMCXy4J
 q4yowFrVTrXenw9rbDSfTiBgtIXHfMp1UJxkbH3Dxi0c9gYRRCXRbGahpfqQwFAPGrs3qO3tgow
 VbQntxO6jOJvCQeftNn6YZj1mokXnTYZEztvKQCR9GoJyeYxMe1Mxt3qeKp2w7elDuebV6JAxhy
 6pLPN+MwhPR7jar4sRg==
X-Proofpoint-ORIG-GUID: wSyLheQcwxaYghRerTKBDttFtN6YYMub
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/npBlrX856Fe
 S/xiVddsDBnsFmPcgsCMqhcbyNrCmBcmywjksqk0jVrKVY0oQPgg5LjQOjMH5gUXexrbZj8wvG1
 OrIQna6k/n2mn4D/pZm9ETFYUpiZ2hw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
contains a GP_MN clock divider that produces a fractional output
frequency from a fixed input clock (typically TCXO4):

  Fout = Fin * (M / N)

The hardware encodes the period in the NDIV register as the 1's
complement of (N - M), and controls the duty cycle via a separate
DUTY register that counts the number of low-phase native clock
cycles over the period N.

Add a standalone platform driver for this block that uses
rational_best_approximation() to find the closest M/N pair within
the 9-bit M and 13-bit N hardware limits. Reject ratios which cannot
support a valid duty cycle, and program the MDIV, NDIV, and DUTY
registers via regmap. Implement determine_rate, set_rate,
recalc_rate, get_duty_cycle, and set_duty_cycle operations. The PDM
AHB bus clock is gated around every register access. Configure the
PDM XO4 parent rate through assigned-clock-rates in DT.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig      |  16 +++
 drivers/clk/qcom/Makefile     |   1 +
 drivers/clk/qcom/clk-gp-mnd.c | 312 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 329 insertions(+)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index 677e0edccda2ba7b1b9f71cb9387152bf3a71ea3..6fd5e165f22a9f028b23883ed252ad6109cd2e18 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -2279,4 +2279,20 @@ config SM_VIDEOCC_8450
 	  SM8450 or SM8475 devices.
 	  Say Y if you want to support video devices and functionality such as
 	  video encode/decode.
+
+config QCOM_CLK_GP_MND
+	tristate "Qualcomm PDM GP_MN clock divider"
+	depends on ARM64 || COMPILE_TEST
+	depends on PM_CLK
+	help
+	  Support for the Qualcomm PDM GP_MN clock divider found in PDM
+	  (Pulse Density Modulation) hardware blocks.
+	  Given an input clock of frequency Fin (TCXO4), the output
+	  frequency is Fout = Fin * (M / N).  For every N input cycles
+	  the divider produces M output cycles.  D controls the duty
+	  cycle: it is the number of native clock cycles in which the
+	  GP_MN output is low, counted over 8192 native clock cycles.
+
+	  Say Y or M if you want to support GP_MN-based frequency and
+	  duty-cycle configuration on Qualcomm SoCs.
 endif
diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
index c20a9817974b2e32fbbb37a7c99ce69b71fc965d..48019a4a6c3543df037e433bba503885a15afae8 100644
--- a/drivers/clk/qcom/Makefile
+++ b/drivers/clk/qcom/Makefile
@@ -238,6 +238,7 @@ obj-$(CONFIG_SM_VIDEOCC_8550) += videocc-sm8550.o
 obj-$(CONFIG_SM_VIDEOCC_8750) += videocc-sm8750.o
 obj-$(CONFIG_SM_VIDEOCC_MILOS) += videocc-milos.o
 obj-$(CONFIG_SPMI_PMIC_CLKDIV) += clk-spmi-pmic-div.o
+obj-$(CONFIG_QCOM_CLK_GP_MND) += clk-gp-mnd.o
 obj-$(CONFIG_KPSS_XCC) += kpss-xcc.o
 obj-$(CONFIG_QCOM_HFPLL) += hfpll.o
 obj-$(CONFIG_KRAITCC) += krait-cc.o
diff --git a/drivers/clk/qcom/clk-gp-mnd.c b/drivers/clk/qcom/clk-gp-mnd.c
new file mode 100644
index 0000000000000000000000000000000000000000..1b12b20348f22c56db8721cec6268f3e151520a8
--- /dev/null
+++ b/drivers/clk/qcom/clk-gp-mnd.c
@@ -0,0 +1,312 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_clock.h>
+#include <linux/pm_runtime.h>
+#include <linux/rational.h>
+#include <linux/regmap.h>
+
+/*
+ * PDM GP_MND clock divider register offsets.
+ *
+ * The hardware computes:
+ *   Fout = Fin * (M / N)
+ *
+ * with duty cycle controlled by D, where M < D < (N - M).
+ *
+ * Register encoding:
+ *   MDIV  = M
+ *   NDIV  = ~(N - M)  [1's complement of (N - M), masked to N_REG_WIDTH bits]
+ *   DUTY  = D
+ */
+#define GP_MND_MDIV_REG		0x0
+#define GP_MND_NDIV_REG		0x4
+#define GP_MND_DUTY_REG		0x8
+
+#define GP_MND_MDIV_MASK		GENMASK(8, 0)
+#define GP_MND_NDIV_MASK		GENMASK(12, 0)
+#define GP_MND_DUTY_MASK		GENMASK(12, 0)
+
+/**
+ * struct clk_gp_mnd - GP_MND fractional clock divider
+ * @dev:		device for runtime PM
+ * @regmap:		register map for the PDM block
+ * @hw:			handle between common and hardware-specific interfaces
+ * @m_val:		M value (numerator)
+ * @n_val:		N value (period)
+ */
+struct clk_gp_mnd {
+	struct device		*dev;
+	struct regmap		*regmap;
+	struct clk_hw		hw;
+	unsigned int		m_val;
+	unsigned int		n_val;
+};
+
+#define to_clk_gp_mnd(_hw) container_of(_hw, struct clk_gp_mnd, hw)
+
+static int gp_mnd_clk_determine_rate(struct clk_hw *hw,
+				     struct clk_rate_request *req)
+{
+	unsigned long m = 0, n = 0;
+
+	/* DT configures the PDM XO4 rate; only adjust the M/N ratio. */
+	rational_best_approximation(req->rate, req->best_parent_rate,
+				    FIELD_MAX(GP_MND_MDIV_MASK),
+				    FIELD_MAX(GP_MND_NDIV_MASK),
+				    &m, &n);
+	if (!m || !n)
+		return -EINVAL;
+
+	if (n <= 2 * m + 1)
+		return -EINVAL;
+
+	req->rate = DIV_ROUND_CLOSEST_ULL((u64)req->best_parent_rate * m, n);
+
+	return 0;
+}
+
+static int gp_mnd_clk_set_rate(struct clk_hw *hw, unsigned long rate,
+			       unsigned long parent_rate)
+{
+	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
+	unsigned long m = 0, n = 0;
+	unsigned int d_val, n_val;
+	int ret;
+
+	rational_best_approximation(rate, parent_rate,
+				    FIELD_MAX(GP_MND_MDIV_MASK),
+				    FIELD_MAX(GP_MND_NDIV_MASK),
+				    &m, &n);
+	if (!m || !n)
+		return -EINVAL;
+
+	if (n <= 2 * m + 1)
+		return -EINVAL;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(gp->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(gp->regmap, GP_MND_MDIV_REG,
+			   FIELD_PREP(GP_MND_MDIV_MASK, m));
+	if (ret)
+		return ret;
+
+	/* N divider holds the 1's complement of (N - M). */
+	n_val = FIELD_PREP(GP_MND_NDIV_MASK, ~(n - m));
+	ret = regmap_write(gp->regmap, GP_MND_NDIV_REG, n_val);
+	if (ret)
+		return ret;
+
+	/* Program the closest-to-50% duty cycle. */
+	d_val = n / 2;
+	ret = regmap_write(gp->regmap, GP_MND_DUTY_REG,
+			   FIELD_PREP(GP_MND_DUTY_MASK, d_val));
+	if (ret)
+		return ret;
+
+	gp->m_val = m;
+	gp->n_val = n;
+
+	return 0;
+}
+
+static unsigned long gp_mnd_clk_recalc_rate(struct clk_hw *hw,
+					    unsigned long parent_rate)
+{
+	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
+	unsigned int m_val, n_val;
+	int ret;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(gp->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return 0;
+
+	ret = regmap_read(gp->regmap, GP_MND_MDIV_REG, &m_val);
+	if (ret)
+		return 0;
+
+	m_val = FIELD_GET(GP_MND_MDIV_MASK, m_val);
+
+	ret = regmap_read(gp->regmap, GP_MND_NDIV_REG, &n_val);
+	if (ret)
+		return 0;
+
+	/* Reverse the 1's complement encoding: N = ~NDIV_REG + M */
+	n_val = (~FIELD_GET(GP_MND_NDIV_MASK, n_val) &
+		 FIELD_MAX(GP_MND_NDIV_MASK)) + m_val;
+
+	/*
+	 * At power-on the divider registers read back as zero (M = 0), which
+	 * the 1's complement encoding would turn into a bogus N = 8191. Treat
+	 * an unconfigured divider as rate 0 and leave the cached M/N cleared so
+	 * the 50% duty-cycle default path in get_duty_cycle() stays valid.
+	 */
+	if (!m_val || !n_val) {
+		gp->m_val = 0;
+		gp->n_val = 0;
+		return 0;
+	}
+
+	gp->m_val = m_val;
+	gp->n_val = n_val;
+
+	return DIV_ROUND_CLOSEST_ULL((u64)parent_rate * m_val, n_val);
+}
+
+static int gp_mnd_clk_get_duty_cycle(struct clk_hw *hw, struct clk_duty *duty)
+{
+	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
+	unsigned int d_val;
+	int ret;
+
+	if (!gp->n_val) {
+		duty->num = 1;
+		duty->den = 2;
+		return 0;
+	}
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(gp->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(gp->regmap, GP_MND_DUTY_REG, &d_val);
+	if (ret)
+		return ret;
+
+	d_val = FIELD_GET(GP_MND_DUTY_MASK, d_val);
+	if (d_val >= gp->n_val)
+		return -EINVAL;
+
+	/* DUTY stores the low-phase count; report the high-phase duty cycle. */
+	duty->num = gp->n_val - d_val;
+	duty->den = gp->n_val;
+
+	return 0;
+}
+
+static int gp_mnd_clk_set_duty_cycle(struct clk_hw *hw, struct clk_duty *duty)
+{
+	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
+	unsigned int d_val;
+	int ret;
+
+	if (!gp->n_val || !gp->m_val || !duty->den || duty->num > duty->den)
+		return -EINVAL;
+
+	/* D = (1 - duty) * N, giving the low-phase count */
+	d_val = DIV_ROUND_UP_ULL((u64)(duty->den - duty->num) * gp->n_val, duty->den);
+
+	/* Hardware constraint: M < D < (N - M) */
+	if (d_val <= gp->m_val || d_val >= (gp->n_val - gp->m_val))
+		return -EINVAL;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(gp->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	return regmap_write(gp->regmap, GP_MND_DUTY_REG,
+			    FIELD_PREP(GP_MND_DUTY_MASK, d_val));
+}
+
+static const struct clk_ops clk_gp_mnd_ops = {
+	.determine_rate	= gp_mnd_clk_determine_rate,
+	.set_rate	= gp_mnd_clk_set_rate,
+	.recalc_rate	= gp_mnd_clk_recalc_rate,
+	.get_duty_cycle	= gp_mnd_clk_get_duty_cycle,
+	.set_duty_cycle	= gp_mnd_clk_set_duty_cycle,
+};
+
+static const struct regmap_config gp_mnd_regmap_config = {
+	.reg_bits	= 32,
+	.reg_stride	= 4,
+	.val_bits	= 32,
+	.fast_io	= true,
+};
+
+static int clk_gp_mnd_probe(struct platform_device *pdev)
+{
+	struct clk_parent_data parent_data = { .index = 0 };
+	struct clk_init_data init = {
+		.ops		= &clk_gp_mnd_ops,
+		.parent_data	= &parent_data,
+		.num_parents	= 1,
+		.flags		= CLK_GET_RATE_NOCACHE,
+	};
+	struct device *dev = &pdev->dev;
+	struct clk_gp_mnd *gp;
+	void __iomem *base;
+	int ret;
+
+	gp = devm_kzalloc(dev, sizeof(*gp), GFP_KERNEL);
+	if (!gp)
+		return -ENOMEM;
+
+	gp->dev = dev;
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_clk_create(dev);
+	if (ret)
+		return ret;
+
+	ret = pm_clk_add(dev, "ahb");
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get ahb clock\n");
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return dev_err_probe(dev, PTR_ERR(base),
+				     "failed to map PDM registers\n");
+
+	gp->regmap = devm_regmap_init_mmio(dev, base, &gp_mnd_regmap_config);
+	if (IS_ERR(gp->regmap))
+		return dev_err_probe(dev, PTR_ERR(gp->regmap),
+				     "failed to init regmap\n");
+
+	init.name = dev_name(dev);
+	gp->hw.init = &init;
+
+	ret = devm_clk_hw_register(dev, &gp->hw);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register gp_mnd clock\n");
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &gp->hw);
+}
+
+static const struct of_device_id clk_gp_mnd_match_table[] = {
+	{ .compatible = "qcom,sc7280-gp-mnd" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, clk_gp_mnd_match_table);
+
+static const struct dev_pm_ops clk_gp_mnd_pm_ops = {
+	SET_RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
+};
+
+static struct platform_driver clk_gp_mnd_driver = {
+	.probe  = clk_gp_mnd_probe,
+	.driver = {
+		.name		= "qcom-clk-gp-mnd",
+		.of_match_table	= clk_gp_mnd_match_table,
+		.pm		= pm_ptr(&clk_gp_mnd_pm_ops),
+	},
+};
+module_platform_driver(clk_gp_mnd_driver);
+
+MODULE_DESCRIPTION("Qualcomm PDM GP_MND clock divider driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

