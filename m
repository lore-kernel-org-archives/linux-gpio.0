Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145818;
	b=DnTtUcWBxCXem4IRaSu5yZ/MxJzmntncrJbeHs/afJVGf7un8LSE4i/CiErS0skkyUkj
	 uZWCLOM0R14XSUODWaAIrhlYJJM9L9bi9LOL5lx6s5Vr4ILjCvA3kvQFha9QjAaieF5Ks
	 IVjWq1dSy4G5dEolVNCM6zxTFJRl9uPRmqOpfB85fWFFpndFSBZJpwLWFB77K2IqEs+g+
	 rau4WQEFErjnEkcbbJcaiveyR9+vQvJJiKBZEHLhHOrUdNCIVDYf6Qinan8ibt0um/rP7
	 aL9ou18MFIntAb82WfjJGDq+leRAX5QAhREVoCWCAjOg1trJ4W0CEn1AZ7NAVqBuP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tav0mB+f9RjqxN8Tfvm14HqUXQYof/w1LxFZD4YVdR8=;
	b=Thv6BL464nJ22jIUtkmRs+flvtIcMpDPqI9eYqDbQYmrD7reAe5hnXAvf0p2degJHuD/
	 8ofNvNae64Xa7aihAV1RRC1xlIfGW+w5heLQHlbGAkFRoBqDEL25aB9NwsL5iueh+72DF
	 RByhRaWJjtGOavSmKaM4mjedr22KwctsEKSAAGpQrJPj7WSf7yQLEQUwAyOTgV39Q2/tr
	 lY0aD/DBncEH0Rx4GYYSQIAT8Y000FcVj9jHlhNsVC5HcrvcRIAvMXFpxhQmv/WuxGYsh
	 7jfvN09rgZU4P9pX3dMd28sDXpFUozkU14HUALdBfin0AoI9yG/mG3AHk0FGmYXUkeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am2WObD7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="R/tQ4qM6";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038CD606A686
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 17:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038CD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am2WObD7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R/tQ4qM6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78jR2749451
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 17:23:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Tav0mB+f9RjqxN8Tfvm14H
	qUXQYof/w1LxFZD4YVdR8=; b=am2WObD763OgaCVh7eXUOCALpArQSp2OLIwqkR
	H3I/6xhj0CN/tr+ZLv8lwcCTzJcH7VJNnXD0KIFfzge2cabpZ8W8eU6wO1JN3J5v
	WzmD/xD56GvMDbSe7I3S64DNpDv41a0kHLKu4YbPfP6m3fcrDKB86tZUhj0WbYZJ
	CgHioJupFS6YGyUNnXVPNvatork+SkdfSf727C1LmKjSJ9SPrBufQIeofLNm4nok
	wC9Of/mHb72S4NmUPULFfu8juLxUEqqxPHLgrKps2CscQjUIAcJSmyRBneirIPsk
	dNMeYNDo+BmgTGDkjWte0of5dDT9njOPbtn4nkPx8rsZO8Pg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke340uc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 17:23:36 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b597143a81so2557040c88.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 09:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145816; x=1796750616; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tav0mB+f9RjqxN8Tfvm14HqUXQYof/w1LxFZD4YVdR8=;
        b=R/tQ4qM6Iv7wVOccaGfP/CapDEYGO36xOBNGTELgk+ND8BzQ+ZhBV011swUiyUQR+J
         cZ2WM4cNiR7Nrv7FKMScq2mJ/1StRZi1sv0fFVQEE6T2ltz5NumoNmqa906wdSQAzvel
         rPp63m3mx75dd3TNMPynf+KhxzQoAqU7WwhufnPEfh+gv0bgf6MH+O25yiAlnvJ3aeJp
         7bTQ7TkKutq7xMnxzk4+3nWaI69dYFebx8174bzCJU6zLK/5RYpvQlmda+sqlzpQb6Kx
         JWLEHJR7By7FoPv3FKsytkYHu5O9Z1RJIUB79VTUw9qzIGtr6krwxa0/Ley5m0Z+2VnT
         Ipvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145816; x=1796750616;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tav0mB+f9RjqxN8Tfvm14HqUXQYof/w1LxFZD4YVdR8=;
        b=mkn7QAlWW8rxFoJWqOS5JpgszHy1RcJSpk78SXNY83qwix3OJEsYo6Zu9JxQiMlATa
         uguoCpRlPGoMzZHrDzlZs5p6gHnZNOFOhBGwqUqq0uBbpsA7J3Ac4bS0z7jx3i9nPxlh
         QpWB8NGG2Qh2aSpA3bDYFyFd7cH2p2Y7uvLC2yqdzDWNbD47x3UrkIbOtkZ2+r2UsLJV
         IDJL4meNKV6RzaOSZTkzpgCLfqOhzQ8MX1tRiVt/VNd7UCCODGQOtIuFcpR8dv5ABDAB
         P2lNP0rQnqEyDB/0lyhiWTXAAw0NnkRrXU3n7/vEeBU+jtJnh1pB3vVnXWR/g19fP+YR
         1qQA==
X-Forwarded-Encrypted: i=1; AL+hErHmdivZSbFDd5Urf1ej8wXsMsW9/ilL4xOWhh6gqETpauAQz4vJLH445IkA9eInqj08pIEDylQlZd7T@vger.kernel.org
X-Gm-Message-State: APuU4Z+BYUCY82vqC/axnd7AAkIPiqkC8MFHoftr3VRbnvPCyfoq8f+e
	xLGLzvzCVBy46uSZzQ2K3OK5SwUvQ7A4yp5TA1pcpy7f8xEMxEiGWksOHLWXX3aJV0/QKJ0eXz0
	iXKg7bU6igh+pnktcYDS2Wvt04I7WV5epNUNVEdhBZ1PN+mlMPm192zPtWPFZnGr8
X-Gm-Gg: AZFdTZfghYnF+merXUSeO6zkHNBNTCrnOnQz7xA78XbjTWaxMUUPQ0+otPakweIhTLd
	HGBt71Ptkt9lVM0OSm/5oZfvELi9ZZPrhPcfntcW9DaC/vpvQelG4R3T1MxEG328/ZAUo1xPCie
	jtFgoO4F+XGjy2kh4B+/VXSQ2wTy1KjsyvfEJ/m6NZDDASxCPop6mFEJ7UuiTtEuWqq9oZlTgXS
	gK5k+uiY4viVb2w1lLJtixGHJWn4SoWxX+oM483Ohv9jAlSChN19xEVW233WWI7aWvIXiGana+R
	622eR5xYI2p/yU4+pAj013vh0aMQtCzJ9jLXVnrBztmYxKmYPiguNlZ+wLyazHs0Q8iRm5cNOzx
	0pv48pn7/RC9ZzMFoClbVT6XfU/Wu075PrQR50r2CmeO67ylG/bAGXS3nSR1fKoHQav8ygMOr0g
	==
X-Received: by 2002:a05:7022:f8c:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b55689eab5mr46312919c88.6.1796145815824;
        Tue, 01 Dec 2026 09:23:35 -0800 (PST)
X-Received: by 2002:a05:7022:f8c:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b55689eab5mr46312876c88.6.1796145815187;
        Tue, 01 Dec 2026 09:23:35 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:34 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH 0/8] pinctrl: qcom: Add gp_mn pin function for X1E80100,
 Hawi, Maili and Eliza
Date: Tue, 01 Dec 2026 22:53:20 +0530
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIgCD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3fSC+Ny8+JKc3Nz4CsNUCwNDAwPd1KSUtBRTsyTLJCMjJaDOgqL
 UtMwKsKnRsbW1AFfC+EtlAAAA
X-Change-ID: 20261201-gp_mn_tlmm_x1e80100-ebdfd56b9b22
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
X-Proofpoint-ORIG-GUID: ia9GNF2LI44aftEIZX3RDueCOZ0PFCuw
X-Proofpoint-GUID: ia9GNF2LI44aftEIZX3RDueCOZ0PFCuw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX8as5wGTRVlQQ
 EHptoM3KmThG7rEKx9lM9XKD8/yU6PPUvO2wG4T7pYcHFq/skfNlBkJZY0J+V/u0xSMLSTGn5de
 rbr/GQ78fzG3qQO5Uzn0H2fuEXwq6KARnyBRC5lhM4szvD/RDsX2iZjC7kEW4rC5VlwWTST81L2
 n+z6Ry2OchlowQIS7mkrw9VgeHi0yZ0pwj/KxTHLU4+7HzKOi0cZL3hDiQnp02XPKIUt5DRFb8D
 OR6q33JSE/5zbmzWp9E/rOtbSPIxBawPpG/gnD0pRZhRcB5Rxsu91P3gZM3wSabcUFDzPAmMzi7
 NpLoeqcSBWKwfjwbbX1LI2UvIF0kte4jVZWLW470+X1U5y2qyroPiFtqhwdkBObetuTw1ZnK3OQ
 mJNJrY50phK2QYQwSKNnZS1S+mC65pHQdgzjFxGzwCOf8wn38/DXfvbn8GdYm6cJ3Ls9vFwsvgT
 v1gHx+TZg7+5Lgj0f+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX4KAJALeArAT+
 tyyesV9d99vMPTXa8Q17HGK+CfrfDl3ixlIsNxBS4kT6gF4U+aAGB4FsBHmXa4h7qPoCzj3TnlS
 6cOv/Bur43UVSSBmX2ApZTGMNKOL6k8=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0f0298 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=aJ9CNv23WI8WlRNXfx4A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

The TLMM on these Qualcomm SoCs can route the GP M/N clock generator
output to a GPIO through one of the pin's alternate mux functions. The
function was not described, so the clock output could not be muxed out
from device tree.

Add the gp_mn mux function to the TLMM driver and to the binding's list
of valid functions for each SoC:

  - X1E80100: gpio53, mux selector 3
  - Hawi:     gpio53, mux selector 2
  - Maili:    gpio53, mux selector 2
  - Eliza:    gpio18, mux selector 4

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (8):
      dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn function
      pinctrl: qcom: x1e80100: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
      pinctrl: qcom: hawi: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: maili: Add gp_mn function
      pinctrl: qcom: maili: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
      pinctrl: qcom: eliza: Add gp_mn pin function

 Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml    | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml     | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml    | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml | 3 ++-
 drivers/pinctrl/qcom/pinctrl-eliza.c                              | 8 +++++++-
 drivers/pinctrl/qcom/pinctrl-hawi.c                               | 8 +++++++-
 drivers/pinctrl/qcom/pinctrl-maili.c                              | 8 +++++++-
 drivers/pinctrl/qcom/pinctrl-x1e80100.c                           | 8 +++++++-
 8 files changed, 33 insertions(+), 8 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-gp_mn_tlmm_x1e80100-ebdfd56b9b22

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

