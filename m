Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360708;
	b=hU3j8xe6y6KnLrNL7DYuInGT428SbRQFDWVv6QtwVQLygG1THesEyy9eGE7fGLsa3WFd
	 kDdcz/j56aACCPRAT+T9fTAwhMMViVIlzRpo+RtUDbkdAT/LVBmbSR+Ha7c+tUcyyY3SZ
	 Hqb40egoqsht6BT+F9yZU1fBga8EypOHH6M6V5HvJ+kqezAxSMcJlRx0BS3yoQdl1v8PQ
	 YvhCPnF19WIpjbiiQN5ZoB07ppQ3Y7rl1hqwPFO3S02cVupUirhMR4Y5r3VKsOie0GGml
	 puCPi15P5gmzuT/vPF22O3vgfEN0FFzYgle4/lBL0bGsiYU96tWKCIs8v9kW1g6GSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
	b=D/A51HZ7TsmowNpB+Y5YJiv9YF7iUkZlJw2gJWPfxQl4WdPAaGlEVccR+htxwx4cggB7
	 CFi1XeKqy6gWP2s77n1CG8WfX5Wmn5lx7ZQqi/dQ+sd9oJzyhhOK72yd4PKSXSWhJeSv1
	 Nq3WLLk52A+Ug4KwtX9U99futjneAqy0n+EE25dMtilrUi1Q8tso2QPSw6eNaMWKfrikG
	 4c07ofkCn+w6SkYDKDOpMLK+UpPAw9/VnVwuv8j4TApqMnv98WD8CFO8YNcjkLkVPzbzg
	 fOP1czFgCO8SSffVCUvn0L23uFk+DwpIUFOC34OxtGnrmJd7TFndp377e4+31lP8deQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=giIvzvUd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqG2st6X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2925606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2925606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=giIvzvUd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqG2st6X
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxhJs3730820
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ThdUglU7Uc5pbPtt0HmgcG
	aQTqoMuo4FR4b7SN87wtM=; b=giIvzvUdtI4ibBRN+vn1nRy47GxU+wlt8tjLGh
	IQUUksj8zTBopevShUEY4X4P9+YnKTiD828Dm9/U9FfMpwNPAGtqwJ5dZRgLUU60
	ZYMwHAQ+/SUlZ3fHzo2MQRAqzVxobnV6p6TdHj6C/6Rl3oUpK4MJXOwBX+Mbh6vB
	VuoOIW/pDpCzrmBrayDCbEJ2pJNsVRZ0KJWyUqyYLoR8P+A8cjF81TjTKAYEtrwd
	wABNkRXk6Vy5PurWZDvg+r3JwdJBxEEyRjgto3qpROHce6GFdpFYjDcFBvP8eb3Y
	bmLtAk2BODU1ZSocmNrvhjqGF8VdqM5dwN3qIQMyZI9HW0vQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xb7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:51:47 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eae7c48b3so14817221cf.3
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360706; x=1797965506; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
        b=RqG2st6X5KjPTlNgeeCAyXkx1YOa6gUfo5Lo/Uk+dbPHcH7inYamc9T5WkgYRjoyL4
         7LCExYIv90V63iSTZ/tPJn3eMrdfWeHn4ehsCrvGv+sNROB97f3zllc9ZcxAeaBvX1z6
         Ks2mYEEmh78boUteRW/9rJSXBRxIHGJFt5Yp68CCuaAiSWouMXsMBemFVP34ZBQRu/M6
         NKujnzbjbdWV65JiqY3yk8mSOlxUypPghYjBEDW0rRFOzid7pR7tiWrssxUG4gLNfVPG
         qWne14f3S0oXIsqCSzmIzMJgwvtfJ6F7/8ef6F2qTUG1OqUSe4Fsv9cA8x8JsM1M3rGy
         xWYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360706; x=1797965506;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
        b=q5h4vFZUsiyR1dQ+c/Zf4gHRoY5mF9vMLOW1UvVwTzE3XsD68TKqlAv5IshtRww8dR
         jfNvOxPRQIWJ38IsZpyK4ljL0pBLiY3OkhNy2QJQnjwfrHyP1IAi3bZn4UEQZnHH4jbN
         5z4p+Uegd6ByX6tb4LTSogH+fPBcTTTLXB3xnqrixLhz/MCnFQhqShsjdj1rSlJfx1bw
         tK0M9qTP9LN8JSb7k9rA/qYfOC+9C+UNXrqaYAQeqfj9bbLyNUJsWllZ+ybDnUbgX18F
         wc/ArfxVReF3UNkzJP/F5mTsmrE4jG/QMFYK+hQ38BDq/7gokHxgTjlUrD8JFrHOBjb1
         qyAQ==
X-Forwarded-Encrypted: i=1; AL+hErHsluMh3TcIfBfrvQMQO5+4AZ+GeghkFexJy3tgXsueBgbFyLrazKjy//OWQgAqxN/MupgoFwyZRhSV@vger.kernel.org
X-Gm-Message-State: AB4q+uFMel8NvIT/qIl4PEMAynC7dSOwyA1VjE6uYuYmJpXsQZ48tDFJ
	Gx1PxDbJku7qgibd+/Fa1Ce8oyztxrC1ASiRMC6jEMV9tEixR60KDZmWlylh/aHG3O7QdKqlzxn
	sksBrjDoglGzph8858DV2FkzRW1r5nlEm8e2pN9Lui+ty/yw0PdW5EW148j5CDgJz
X-Gm-Gg: AZFdTZfUU7KuC7svQsOhHmI+Px3jRu/cls2F1YYUU4UkI4rDw02I3SOw3R+XCUrQ9Op
	Cj+il4GCLQ08efGOGqJNW3janEImGJDI/1Mt2OxdJRo/wQPSmtBkc1Z7oClBYF5yIDV8uaT1LFO
	mpY8QvKqDvu4mPvruiiTvz4cel9eastOge815rQWBHfvTXRFIkePTm+ZJVNRZSrPtFHkp0jSr6Q
	gLPPZO1vdU2RfWV4j2TmdtmRF/bOd4D3dZ9lMbysa+c0BWNrkdrfoGaKSWTjS6G7tzRCfEOoijD
	7ZCJe+bFSSCHduDV3YpIZn2zarW/7hCXaE+Axm51EIqia+gBW3wHhv9ezriDYQOSyNZUjt6CJmh
	5+bbuZbIWWGaFTh7CRzSKxlcF3YKJdZOsjtHXO85WE7ztEjuuVebsYIRYm8D5l1x5MS5AxfXki6
	QA4Pw0TxS8uNU8XisDF9cMnzS8Yr+KgtOBY9MW+wrBK2E6rYx0NVbDRrZHkt1t4OqdV6X0pgAl
X-Received: by 2002:a05:622b:30b:b0:55e:ac9c:589f with SMTP id d75a77b69052e-5603dcfd29fmr4566471cf.16.1797360705894;
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
X-Received: by 2002:a05:622b:30b:b0:55e:ac9c:589f with SMTP id d75a77b69052e-5603dcfd29fmr4565721cf.16.1797360705306;
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/8] ARM: qcom: msm8974: enable HSIC controller
Date: Tue, 15 Dec 2026 20:51:37 +0200
Message-Id: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADqMIWsC/3WQzW6DMBCEXwX5XKf+iQFz6ntUORizLq5qSLwGJ
 Yp49xiI2h7ay0oj7cx8u3eCED0gaYo7iTB79OOQhXgpiO3N8AHUd1kTwUTJas5owFDr6kgnbGm
 P3lJV8tbqznWVqki2nSM4f90i30+7xqn9BJvWnOdGhMuUu9K+9lOVm/8okrRWmkutas1b3cyC/
 MbbPVxw9e3ZwGzvz74DQ7XhUjGjGcjj09waBGrHEHxqigGu6TUYTBDJStx7TGO8bT+Z+Qb4//k
 zp4yCclqCqUrnzNuIeLhM5muNP+RBTsuyPABvnVW/aQEAAA==
X-Change-ID: 20260810-msm8974-usb-hsic-561bc9dfd757
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3486;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZNYYdLJSd5858T+KAttl8r5PwpndFmVqBRCM7fGvPmo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7GHAc0bE5641Dq6itS75tJGJ50j0NTJv4V
 Pv8+UkzP/CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1Y71B/9dhcuUqe4CIaKA+qQ52Is/5QfPSDtB9mluD3wZPRB+JXV5bhOzBT6bL5TKpLib6hFI0vi
 nABHU6eeo5YaAVOHc3o+SIGzCDK50sp/lK0hf4vc/kaPUAB828EIzFoYg6Fvr6OJOmAJCHSoGHB
 RHyHP94LBrGAkOzvzHuzT7XspTRj8REhBsw7VKM43wo5+4Te9EsiiP3ygbuhnYyXzYx+fXHPy/e
 LQlFqiXhG+SLY1C5nV04Py+yZHC6HEtGoQSIOHyKSvoRtVNo+asTjGrbsjHw5fzCOND1fF8Xa4w
 1JCBzTit1VuzwFiB5qDjJmyqoxJ71+hFY0tKHXnmAfxT4hIJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXx/78T5h+yL7L
 vX26XGHRPJDBVHp1/2rc4dYb/BShe/8nx2B6AalH464hi8e4VE4e1LR4c5y1sEI+W8tPA0J2df+
 ixD9xuaCXUutDDodJZyy36zf32lGVo0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c43 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=hGm28a_5fu51trlJ3j8A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: WDqDTVjID7jtzKHyuf40TbtRWfixwV_U
X-Proofpoint-GUID: WDqDTVjID7jtzKHyuf40TbtRWfixwV_U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX2RxJiUF4H7N4
 VynFJLAABF3vjFtq7W3dL7uQm87laGFvYsy4cNxsjuMbO9Nib/LvyRbiSk08F/uxKHztVHiB1pu
 Lvh6W7R2oBlt2ZoUdkaD+Kol1p2Ya+k2JIMz70krwEWr/NL8RQCAFaJcRMpMK2BWPFcXOXzkUCU
 hzh1OUCZBwSaGRoSmKH8edkZevq5uNVPjZFA0nEcNQFN3zh405MNjOIAcF3/5flz5ztKpAwqP8D
 JBjiVBcxxmffuSs6PlURE5ey1DqFnv8n0+nZ42Yi7PXMAdmx14W5drd+fCYDo/O315S/1GTDgGF
 /JohVWWMddWyIk/xOMp+/Ee6++orVDk2m+AwlHv556VzYikq2goO9KOALjE88rqOB1SsEoQkwfp
 tPcJGhHJY0pynNJvGyZUKXNOEyiEjpJ8GmfJhiuSeAPX0QnRo+0UydgaRXthh7SNJqInjvoJf3J
 /sggfBCNqcgkCQiCxbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

Qualcomm MSM8974 incorporates a special version of the ChipIdea
controller, HSIC. Enabling it requires some quirks, which were not
present in the kernel tree up to now. Wire up the controller on MSM8974
and enable it on APQ8074 Dragonboard.

The ChipIdea changes were split to a separate series, going through the
USB tree.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Rebased on next and on USB3 v2
- Moved the ChipIdea patches to a separate series (Krzysztof):
  https://lore.kernel.org/r/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com
- Dropped the asynchronous wakeup interrupt from the driver changes (Peter, Konrad)
- Dropped the TX FIFO patch, not needed for HSIC (Konrad, Peter)
- Attached the GCC to the CX power domain, added required-opps (Konrad)
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (8):
      dt-bindings: pinctrl: qcom,tlmm-common: allow functions on the HSIC pins
      dt-bindings: clock: qcom,gcc-msm8974: allow a power domain
      clk: qcom: gcc-msm8974: attach the CX power domain
      phy: qcom-usb-hsic: do not run the sleep calibration clock
      phy: qcom-usb-hsic: engage HSIC mode from phy_calibrate()
      ARM: dts: qcom: msm8974: attach the CX power domain to the GCC
      ARM: dts: qcom: msm8974: add the HSIC USB controller
      ARM: dts: qcom: apq8074-dragonboard: enable the HSIC host

 .../bindings/clock/qcom,gcc-msm8974.yaml           |  5 ++
 .../bindings/pinctrl/qcom,msm8974-pinctrl.yaml     |  1 +
 .../bindings/pinctrl/qcom,tlmm-common.yaml         |  2 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 27 ++++++++
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           | 73 ++++++++++++++++++++++
 drivers/clk/qcom/gcc-msm8974.c                     |  1 +
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c           | 50 ++++++++-------
 7 files changed, 136 insertions(+), 23 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb-hsic-561bc9dfd757
prerequisite-change-id: 20260810-msm8974-usb3-8591395891b9:v2
prerequisite-patch-id: 8e31a3323407f373d791f26edccb7a0aa6c51628
prerequisite-patch-id: 1807719c4848d71abb053b86d40a910197275b07
prerequisite-patch-id: 109ff819c0c46ed02dac52641e7b9f4b254d09ed
prerequisite-patch-id: d039e6a5f6db49a6304f29b05879238863f2ec24
prerequisite-patch-id: 752f8e13ec3bd5b0904162e36ccbc1ba8e00a792
prerequisite-patch-id: 41e8b0c9018dd206e07463d9860ab4c4da50d9ba
prerequisite-patch-id: a285ba133088edb9611e52f439c73a615838f887
prerequisite-patch-id: 965d200e08c9d4d6d704fa11ae9f25a833520bdf
prerequisite-patch-id: 616f8448478b447b484001f4ef7397eb76f5069a
prerequisite-patch-id: 512a0579ebc256c5ded8eaa42b936b5ef049619d
prerequisite-patch-id: 6eac8d5e6d66ea0b60f15e7459b8431d60afb906
prerequisite-patch-id: 3a615f05bc12d88af30ef0a4a10c54df3fc64b93
prerequisite-patch-id: ff5c966887dc0934480bb729e2d730d3d57d020b
prerequisite-patch-id: 80439f9121f3cb7d269caa0d2f117f30599611a7
prerequisite-change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34:v2
prerequisite-patch-id: 59a206568e3fd534a3ab6fe170e282a44b3907cd
prerequisite-patch-id: 4fcf5b17fdd3dc62544c00116e959593b4764532
prerequisite-patch-id: 8b1ec789700e345f9e52d9e8c03ec8a3eaf7a11a
prerequisite-patch-id: 86cfc7da1076fce0adb7b80346a684364901269c

Best regards,
--  
With best wishes
Dmitry

