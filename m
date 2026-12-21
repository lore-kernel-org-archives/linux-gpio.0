Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833712;
	b=yxVIe3yLi8890tXECtk3EPfPEaqeIJDTyM8P9Xkw3hc2gc9f0RnigyRfc1iZJC1zwWcB
	 GS/H3C2F7edin1OS8BTN4aUpUkbawZ9+OLquHr4+FLuzb89ci40KhppeFXGPk5F4h4+Ss
	 w521gG2b1QS0wxJG1wDC8h7po7awaAHguK7Bt7OozTQtA1OGodkX/sxKq78Kh5DFCUPBV
	 3DpoHjQxQ7Nm9vRLGONbI8xlomf8PVhPSNAMS/Xf/d4Gpq+IXx3evviyG8zXkSewwI/ah
	 k1DqEjIVbdmsAFh7xf0M6MXDlAnRHf+Qq88AOQ8hYeRifu9yAnD3X+JY1ypNo9YphLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
	b=OuRWR0N846FmOuCZ+BqoyGkDqZA9AOo+y1ChEqAzrsgmZ1gb/jfC9Rd+XIawhcd/5fGj
	 G7UQq43yhXkPwIFzqtfA6PC3EfZJS0V6IoEz9Bwe2SojtFv2DTMqtpTJgxuFfdH0b4bVx
	 8AO01XYPXHJYuNt9fW1QSlOXjr9Ap4r1e5rpE5QoSGX8INhIowoIcsKkr5xY37OxZWnFx
	 udhxYMj5RVGUW4cPXEUV8wp2FN26OGm+c95SYGI8b84/V1qA+1EXa1pOYrPlJy3dU0PLK
	 0eWzav8DGExGwpLMkgx4AIBw/e0wQMw55IrbQoBce3QyScWZ4a6XoUXId1J+D1+5PhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B04606A33E
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B04606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aidL3351464
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UIQ56ppQbmujSjsVet1JFM
	T6BtlhbN1pztc7PVxbfSE=; b=VD0z+FYn/6P4n0TI1TgEz70tJTdVP0jTyBbFPv
	5T/DsMkSqT41PwOEiqBcSYwBPWD3cWPJ/293HjRPNyT3VnshCAFBxsQ5ItZivhKE
	p7ueFuf5Ocga1SHFmujL8t8fM9VKOhGZSmwPnOf5g8wc9v1vBbebCHCswjUE6LIP
	Ne6Zi+hzoE0wiIU4R8VogSjLl9I2yJQRFIJfPnVdUx2+XmxkvlODeq+THCrHAJGV
	CDCnjUTA/TlfdwxORXnBdGjITW94c4P8X6OvJql3YpFb/lS4+eHKah0BiC731yNL
	3eXZZxETtTaiwJlecbzixaaLluMz3cm8Z+lb/6NAIlspFwyg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umwcs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f731a544d6so7342565ad.2
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833709; x=1798438509; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=P5oyU2C4nDpU8LcVRA5Ztqq8aOqAkvmdN2M45KEm23HlTNDJJzIEKENcq9Qa78ehTJ
         f42OvxMmFn0LKFBj70p09IV3CFNcI9PmtssoS0siydieWDH6dnkf8zlAcn7TiklOV8pn
         NETnpg+0ucKrMf+P7GS6y3/LyetY9NYQcoNg1wJAXdVTA1MXQXyIBtGSO1GDA7inNmbb
         /dQWOoq3WhshAfD6w8hNZzJy+UCsoxVIbLgKA2F/kalkt3hbZJLlNHNDNeFd1zibMeqk
         B16W07SlkTO7pK38LBmAstom10aXwhrefcrZo9OLxMvBxKy+iYHS/qlFrH7m4sitFvCe
         65dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833709; x=1798438509;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=WJjBCITUc0mes5GnuYf7N8A/FvR+uORNRi5/e9A1d6BYafptRiA6937zsJAhIgkaUx
         H/WTgJWdLVwarISb1tjhvlxkTuYrmzZ8jMTAbh+xQMdmx9arm5fUVxKAEOYbJ3dh6Hz1
         hovm0q5wva1SROuH1bBWq18jzTTRF54tAaXP6EDaPVuw988gk3eLRtKjD1Mhmu6lvEG1
         /egfADAkBHrg1Uv68hqffhg2fWxnvcQObZDScDofP3lo29H6+zCN5KJ+OardaNaaYRkG
         VcIGk3C7IfahXr9Nmy1wGO9IC2pmfokJHRvOl5Ii7Oyr59eVZJVougyCYWAwkW3a/tQ8
         OvKA==
X-Forwarded-Encrypted: i=1; AL+hErGMwT3FRaFtj3uI+R3HB6I3gSCd5ukePXpgeaBFX02wvefu58SHTw9NamxroZVOthGMGI7iAv/bjJpK@vger.kernel.org
X-Gm-Message-State: AB4q+uGH7b+1PxUUZWUs5fccjBpoxQpCpzMvsqAVaDSeW/J2EgnuYIvo
	BBncqWgPTqf0248WnSrr1vPPGiRg3Xke+Ikaf8I3wQTjFYzCVCxbCyEBs7dXvKUwBrUQ8Xk4Jro
	0UaqnBj34DhGhssxm7OjmzxFC0+onY1tXAsdvFJAjUMljxcw8LKw5ZZwWahmvSOf1
X-Gm-Gg: AZFdTZeOJqG0guLVZadjKyllIfoJ9ATllb7KM3Mx6yyoGos+0uDLLAH/irTrsFyEg4s
	L+PGxnYZTv/LtuspqXeGOwwuZ9CSxcn1oxVBfR9iG/sU28oYx8UpOhBfDjxQXN6bYWNvh2DY3oC
	SkmkR70+5PzjPNRot6Ov3+2CQ+/mjFikjO6v4rVSKWjFMrHPrxAYfLaiR+itkQOGc4t4kcZuXG5
	zbzUnr1Ugfr4PYsS/J12wC44+uZrSoca6lu+VkvPjb4dHvUJ7jE+jz9OglNQ1x9YtOpvrOTXrNk
	9nVD7PnGz4abP0CijbXt8ds3h5KKs54pWGrfd9IJqf6GnE2f1WiXUqO6O0XQpXgND7MrsucDpKg
	5PFebSbLoZjHlEjYFmHiSW8Ga1zS7awUUbVJUvJ5ksikZptHlFZ2MbbeXBsGSDA7pLsHEQ0B6LD
	8rMiFk3r/X
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529955ad.37.1797833708935;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529545ad.37.1797833708418;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH v4 00/14] clk: qcom: Add PDM GP_MN fractional clock divider
 driver and DT support
Date: Mon, 21 Dec 2026 11:44:58 +0530
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOLDKGsC/3XN3wqDIBQG8FcZXs8wLbNd7T3GCPNPyTKbbrIRv
 fssBrtpcDjwfXB+ZwZBeaMCOB1m4FU0wbgxheJ4AKLnY6egkSkDjDDNUU5gW8BJ2kYMt6abGjv
 KJmJY14TUVAsquADpdPJKm9fGXq4p9yY8nH9vXyJe2y+I6T6YBkGtmSpawWRJq7MLIbs/+SCct
 VlaYHUj+Vk5Lv5YJFk1ky2mnFUlQjvWsiwfK8mXuQsBAAA=
X-Change-ID: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX2XZwmDiUrxnL
 KxNAITHCCWqtsl78QloFNSfoJO7IJj2fKNl9xATLxOh2ILOispR9kDHyQhlldggtEXR2x7gj5f+
 1DO893XAbpibkwOY6ahf0YktQ9TEaXZMzFP4O39sEZN42BhRrusQJGJ76p6HjaSTE0CtrctgrkX
 Rv4v+MNkppI3P6YoX2KFonVjAzl7vyfFRT2NzF4DertV6MFBriiQvEQh6dIW30q7pPY4M/n5NSo
 XWBPGJNiTeTPr8A2TOX73O4DryRlRIlg4N4urY+NIMlQS6vBNQodKLb19GG8aVDGiYNlvUXBi0k
 LYm8/93pgVz3JIYNQOxkq1kVihAT0OsR4dmZ+HBa/f2cCZygQVUhWin6biTVAdRtbsYsLw8ZrQM
 ngwuK4MlU+j2C1PgYyiv5hpO/8F45v8HwbJhNHBomWe+sLcjo/QKENZFJ9mU2HpqEmmT3yI2GFs
 MXx39DTxYx8d7thtPYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4hEPNdnGDYFY
 9WwRYhE6RnrZSpKmNa/BUK1BJgMbLAsfgaIltYEPgRNDPXwt2TVe8IjnmgwGCW0mgIibluS+87n
 DCk33IpItC5PYyQYw1xD/xPck/krVno=
X-Proofpoint-ORIG-GUID: vecHdF7S_aCApgw4R4o0hVL03Mj21E4h
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28c3ee cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kmYumeYFIKbBFPdrpAMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: vecHdF7S_aCApgw4R4o0hVL03Mj21E4h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210017

The Peripheral Web PDM block on several Qualcomm SoCs contains a GP_MN
fractional divider that generates a clock output from the PDM XO4 clock.
The output can be routed to a dedicated GPIO pin for use as an external
reference clock.

This series adds the binding, a runtime PM-aware GP_MN divider driver,
and GCC and DT support for QCS615, QCS8300, SA8775P, SC7280, SM8750,
Shikra, Hawi, Kaanapali, Glymur, and Hamoa (X1E80100). DT assigns a
4.8 MHz PDM XO4 input through CCF. The GP_MN driver programs only the
fractional output ratio and duty cycle; it does not retune the input.
GP_MN controller nodes remain disabled until boards opt in to the output.

The required gp_mn TLMM pinmux support is already present in the
next-20261218 base, so the separate pinctrl series is no longer an
external dependency for this revision:

  https://lore.kernel.org/all/20261118-gp_mn_tlmm_support-v1-0-703f7badd194@oss.qualcomm.com/

Changes in v4:
- Remove the probe-time 19.2 MHz parent-rate override. Keep the DT
  assignment at 4.8 MHz and let GP_MN use that rate without setting
  CLK_SET_RATE_PARENT on the GP_MN clock. [#Abel Vesa, #Konrad Dybcio]
- Replace the runtime PM wrappers with PM_RUNTIME_ACQUIRE_IF_ENABLED(),
  use FIELD_PREP()/FIELD_GET(), and use the device name for the clock.
  Retain CLK_GET_RATE_NOCACHE so a later rate query retries register
  readback after a transient resume or read failure. [#Konrad Dybcio]
- Use two-bit PDM XO4 divider fields on Shikra and Talos (QCS615).
  [#Konrad Dybcio]
- Add bindings, GCC divider clocks and IDs, and GP_MN DT nodes for
  Hawi, Kaanapali, Glymur, and Hamoa (X1E80100).
- Rebase onto next-20261218, which already includes the pinmux support.
- Link to v3: https://lore.kernel.org/r/20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com

Changes in v3:
- Add configurable PDM XO4 divider clock, its public clock ID, and a
  GP_MN controller DT node for SM8750 and Shikra.
- Set the GP_MN assigned-clock-rate to 4.8 MHz (TCXO4 divided by 4) on
  all targets.
- Drop the per-SoC gp_mn pinmux patches; the gp_mn pin control function
  is now added by the separate pin control series linked above, which
  this series depends on.
- Rename the binding to qcom,sc7280-gp-mnd.yaml and its $id to match the
  fallback compatible. [#Krzysztof Kozlowski]
- Drop the redundant _clk suffix from clock-names (pdm/ahb).
  [#Krzysztof Kozlowski]
- Drop assigned-clocks/assigned-clock-rates from the binding; they
  describe the parent clock and are out of scope. Document the supported
  XO4 input rates (19.2 MHz down to 1.2 MHz) on the clocks description
  instead. [#Krzysztof Kozlowski, #Konrad Dybcio]
- Sort the fallback-compatible enum and drop the unused label from the
  binding example. [#sashiko-bot]
- Treat an unconfigured (power-on M = 0) divider as rate 0 in
  recalc_rate() so a bogus N is no longer decoded and the default 50%
  duty cycle stays valid. [#sashiko-bot]
- Use 64-bit division in set_duty_cycle() to fix the 32-bit build.
  [#kernel test robot]
- Order pinctrl-0 before pinctrl-names in the GP_MN DT nodes. [#Abel Vesa]
- Link to v2: https://lore.kernel.org/r/20261026-b4-pdm_clk_gp_mnd_v2-v2-0-ff8e4bc8d567@oss.qualcomm.com

Changes in v2:
- Add SoC-specific compatible strings with a qcom,sc7280-gp-mnd
  fallback, map the 0x1000-byte register region, and document the PDM
  source rates. [#Konrad Dybcio]
- Use runtime PM and pm_clk for AHB register-access clock management,
  rely on the pinctrl core's default-state selection, and generate the
  output-clock name. [#Dmitry Baryshkov]
- Enforce valid GP_MN duty-cycle constraints and report high-phase duty
  cycles through the common clock framework.
- Add and register configurable PDM XO4 divider clocks and their public
  IDs for all supported SoCs, allowing the source rate to be configured.
- Split the pinctrl changes by SoC, retain Reviewed-by tags, and combine
  each SoC's pin state and controller node into one DTS patch.
  [#Konrad Dybcio]
- Correct the SC7280 output to gpio60 and disable every GP_MN controller
  node by default. Add QCS615 support as well. [#Luca Weiss]
- Link[v1]: https://lore.kernel.org/lkml/20260602-pdm_clk_gp_mnd_v1-v1-0-1522662b6c53@oss.qualcomm.com/

The series is organized as follows:

  1. DT binding for the PDM GP_MN divider
  2. GCC PDM XO4 divider clock IDs
  3. PDM GP_MN divider driver
  4. GCC PDM XO4 divider clocks
  5-14. GP_MN DT support for QCS8300, SA8775P, SC7280, QCS615, SM8750,
        Shikra, Hawi, Kaanapali, Glymur, and Hamoa

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (14):
      dt-bindings: clock: qcom: Add PDM GP_MN clock divider
      dt-bindings: clock: qcom: Add PDM XO4 divider clock IDs
      clk: qcom: Add a driver for PDM GP_MN fractional clock divider
      clk: qcom: gcc: Add configurable PDM XO4 div clocks across targets
      arm64: dts: qcom: qcs8300: Add GP M/N clock controller
      arm64: dts: qcom: sa8775p: Add GP M/N clock controller
      arm64: dts: qcom: sc7280: Add GP M/N clock controller
      arm64: dts: qcom: qcs615: Add GP M/N clock controller
      arm64: dts: qcom: sm8750: Add GP M/N clock controller
      arm64: dts: qcom: shikra: Add GP M/N clock controller
      arm64: dts: qcom: hawi: Add GP M/N clock controller
      arm64: dts: qcom: kaanapali: Add GP M/N clock controller
      arm64: dts: qcom: glymur: Add GP M/N clock controller
      arm64: dts: qcom: hamoa: Add GP M/N clock controller

 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         |  96 +++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  21 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |  21 ++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |  21 ++
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |  21 ++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/talos.dtsi                |  21 ++
 drivers/clk/qcom/Kconfig                           |  16 ++
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/clk-gp-mnd.c                      | 312 +++++++++++++++++++++
 drivers/clk/qcom/gcc-glymur.c                      |  20 ++
 drivers/clk/qcom/gcc-hawi.c                        |  20 ++
 drivers/clk/qcom/gcc-kaanapali.c                   |  20 ++
 drivers/clk/qcom/gcc-qcs615.c                      |  20 ++
 drivers/clk/qcom/gcc-qcs8300.c                     |  20 ++
 drivers/clk/qcom/gcc-sa8775p.c                     |  20 ++
 drivers/clk/qcom/gcc-sc7280.c                      |  20 ++
 drivers/clk/qcom/gcc-shikra.c                      |  20 ++
 drivers/clk/qcom/gcc-sm8750.c                      |  20 ++
 drivers/clk/qcom/gcc-x1e80100.c                    |  20 ++
 include/dt-bindings/clock/qcom,gcc-sc7280.h        |   1 +
 include/dt-bindings/clock/qcom,glymur-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,hawi-gcc.h          |   1 +
 include/dt-bindings/clock/qcom,kaanapali-gcc.h     |   1 +
 include/dt-bindings/clock/qcom,qcs615-gcc.h        |   2 +
 include/dt-bindings/clock/qcom,qcs8300-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,sa8775p-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,shikra-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,sm8750-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,x1e80100-gcc.h      |   1 +
 34 files changed, 846 insertions(+)
---
base-commit: 85a2a01031e0f24a4e3254e34b22c30213a5fea5
change-id: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

