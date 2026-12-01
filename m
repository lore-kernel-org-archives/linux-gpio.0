Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140081;
	b=auuHdSxlnzIrtiDNi0xG081HIozgHIXycuaohFNcIoQ1GKHMnCVwoKIbf0sr5LtscqO3
	 5VPkMENUDv0HyWk8Mw/ft1ZdoL8G5+Iq3wj3fPDv1mmt0QFZiFYMskO0yEMyTagd0YUjX
	 MX92OzGdYMFHkXdQKVA60NfidM95cCx60oyW1btaCQ3LbiiFyX0hsBgSKYMJIXm138mAn
	 ypaCdYfk+QnHEwOlEAR5B6vbmsY3Jdp7uHlV2Ppaj7/iu2Xn/Y4Pf6jmxS+Bgx85nMvS+
	 5SnlxoWsK4WjadtPXfdw9v3xWNcOiGvfgHHk4qw5hTggkfj5NfHyRVFHuR5U6r68pJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RtPajDa/48eJX6MxKuUWK6LgzwhTtAowlKmFByqDX4c=;
	b=ukwG3aF8liLl7QxugsRjuGlUgPy7x0AY7OAlPZ1BQ9jMwCflih4kFBBJW9aDAiK3YQlA
	 vzSLFRCai9Le8PsoskUaixunzj+ayAl7n/CeidnWiemmXddQTeyTETqqRfA/Le8I0KxK/
	 O/ufw3wD3VABLCXAjNd4w8QlBp8CkrbrrXWPgFjfxZ8jJCKJPiaflfDHHvtuCTxFATNqN
	 qXNsueQt3kYSa0tLhnHNvFde74vMJUhNCO5Z+cMJsIQLxzkkQLi0HDYX58wMvdeKwedWC
	 06H/vjNb7lkVifZL5QsOsZCvtL2QU1omNVeYRGiOKZVsPYWV+e/L5J2RLG7k9pNhjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iINAE1rq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AchcpWxB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8A8606A32F
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iINAE1rq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AchcpWxB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lTL1996731
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:48:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RtPajDa/48eJX6MxKuUWK6LgzwhTtAowlKmFByqDX4c=; b=iINAE1rqks0QhesU
	BqrezIUxosDuVJoLjHrh/lHcqFVz96OgYn0HMfJucDIWpAlev3iLrOOOW/jeuQpR
	vYiIuYeW0pbdH6xM78vdVcgw/TdD1yU0E1x3glrbLNymQCSVFVzjKUITNA45gWI2
	lhi7C1hm8HQ00NpqilnVQRicf7QBg8iSWBuMNthm0KLKZdx3CA3XofgSIM0sRV5G
	tb85op1wkbIbhDwTF1hqAO5MDj/XykCTFGD/ivkxs57VqAe/ALnqA1rVB+KWTAJP
	N4za6hD/H5QMxxG2g3SHQcOOOCFyPbKtL4uWphZy4lulOjFXQQaiG2n7GGA0a5Ut
	BUwlLg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm2gh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:48:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f6f4fe531so1806935885a.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140079; x=1796744879; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RtPajDa/48eJX6MxKuUWK6LgzwhTtAowlKmFByqDX4c=;
        b=AchcpWxB8LYklzPKx/9Q0/82mI++XQ+wezToFKJqRmGhbAMWEi8mlnrmf9tkdTX/2E
         Fj+c0K1nAbTNZtUHb0Obot81JGFIkC901os0D/fehmNEqytrmUJgT4zwq54HTAiSFW9J
         6zCEJBsdjtNIUH4OpSTE4rABXVZh4jA0sH3O5B3idXX56TGYJcqTWEKI52dRT1bTKPTR
         S+48Bc43JV76UhZzxNG0XPu+PSUUHKPF56Qwoq/w7JN45AoY71uRjD/jj17kFlP+fJ7+
         kDJugfUKT/I+wnqoG62X1O30EBnDbVCofCpHsunwlW1i8ABZLgWy5wps7PIoeT28duKJ
         VdPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140079; x=1796744879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RtPajDa/48eJX6MxKuUWK6LgzwhTtAowlKmFByqDX4c=;
        b=ZKrH3WCFpvSpZXVlSbvS6mmrUzneLs0nUlmUFcCu3J2yQSwWapeli9QiD35dCc4TFS
         UUxJG7ko9VM7872ZTSOcXWAmgLkINckCUT5R/ERlXnPxfAMuJks2RfQ+zcw+y87GtZeH
         Y8s+GR+Ic6lPWNhgPOQruDr0J3bHsm0BciK4wAxwYf0lt61+Y/KYpftY1UkU6uM8OmtN
         x4nvsT7EyBXUHepP+BfXaYYR89/uT6cahTlVp+orPOHdigmhcrZP+7CG4tlN1zae6nDp
         UTzvhUMQP2dc29FNj2p/w0P8C4c3K3R/pDu3pJyWlUzK5N6jYaD7IQiftv+eV6LWBYY1
         KJDQ==
X-Forwarded-Encrypted: i=1; AL+hErH/FDn03PkLbPlTMie+Yonz4L9Z4CQg2I/gj8DnDZENYPp6vSKrz1h1Ov56Ds1MxSrddsH32jFPcIqM@vger.kernel.org
X-Gm-Message-State: APuU4Z+nLCSpH4n7xDDx5VQ8/Z56tXhaTfGs3RwV9JPmEd6GKNAgYVhv
	0fe5KV9KbPf7NIvYmrvbQJV2xUxKlkfQZ7+4eEAbsQ4R+PUrP4HrB+f+c8QFF2xPU2HLMqRUknm
	7mqcZb/HRCcQabJebJCCWpM5uEeYbMJ2tze876L67E7H2/d1W5lNIvK2ZZb5rf8us
X-Gm-Gg: AZFdTZcgMlBl4U6BKsuBIlv1TgA0E1UaISa8MakvFTHFW6GfmuJ9t+p2oV5g6d/226o
	0ckbrZqW2LOOPpcTAJBUUaXmxnUdg+lQr4z/wv8Cp+SHCFo5jIGFBWXpN3h/ukO81j56JNTDhvV
	Qb1j0oKGigFKKUovvrx/UkZ91Gatkkph/qeTmySv+xZhT+Lu72H2/aesjtU46B9HkCTTxPPqrvu
	OJkfQ2y1aFRjr3xOpEh7QF08iscyjLDl49z3CPU74dVnXa1YOu6pDt2a2MWzIA96QLZqNi62/+n
	8dGU213KMY2yAwK5i4Pxqwbhzmc84OA2Dz922eEjN6SqS1pUf2HmQS28km4wsF00ZBkeZug+Nok
	FdMPVxTQPrCTyq/v4JcoYc2St9IfneICwZc4QKJi78yQ2YwFaS/+coCZGjKVMsZaXmSqZqNZcDv
	4jLBuXB67iB4mkeqPNjAv/4uEydaaazzgi2HIqnD7z30ghMUDgkp7CKQjRo6r3p60=
X-Received: by 2002:a05:620a:2702:b0:949:6fd6:d05c with SMTP id af79cd13be357-949ba9acb3fmr6642361085a.42.1796140079361;
        Tue, 01 Dec 2026 07:47:59 -0800 (PST)
X-Received: by 2002:a05:620a:2702:b0:949:6fd6:d05c with SMTP id af79cd13be357-949ba9acb3fmr6642354685a.42.1796140078684;
        Tue, 01 Dec 2026 07:47:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:47:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:51 +0100
Subject: [PATCH 1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop
 nonexistent gpio167 from pins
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1167;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ErG7oYNBHoHunDwMPZx3+swZoFzPlP3rOaXAr4y7I60=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwpnHesq7Xzxtzc2doVWoOsNu+T5px9mV4Ni
 VtmHocd/EGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKQAKCRAFnS7L/zaE
 w/IcD/93/LExW9GmhESdz3S69Kw8bObEDcj2RfhnbwxAb2XSYEffpk32ppNog6nxrANA1wzVQPV
 Ole0nhdSaCPbSq8cjjpl/kuz4ogm3EHOskN8T5BZw2hNQY+YsbjFM7uodwL5LaFdGObCSuKqyAS
 e0barlJDR/282LzMgdbaVBKkN3scxXWT+6dGTmZ+CzK4o/GsUTo1BRNBqtvlJ3hB88FtC0pX8bK
 sNgTCX+az4VZssCjjlsoLsGBhcdEdhhcEnzq4eQ2mW6AaTrMlLLOGY+tfFMI8MTtHxfrX0Zlsnk
 W5AX2t6DpF4zxPKwQ0C+zNpXPb/elUyQdwfRkC4toVq5i+TAa7uGH2s0mYlLlx6iGhc1YreO8h0
 iM2heBySsLI1xNZAwbMZZtGRT62silK6JTD67cyU2EzxwfZDdaRtqt1Tn1BbF7hDjLb87tGgQnd
 xtHKr2X/+vHcSnhqILYJ3nReOZ6+OuiFBwmP5/PUr+v7x6Vp4rSIHsBt6jszrKDsg9jXB9WLyXC
 1pxd9dw7LAiGBSB5maav3cluBTCWkTIyKT1QH1gyTW4u+0z7oULV+foXblTHUUqeCni+D1gzcXw
 8/rIWyoN/DHnai95o9cPkdR7rux60GxD3gMV6rKIiVFmuXVl0+ReJ215ZFWz16i3QyuUQxC68j+
 zEvLia0HrUgrZ6g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eec30 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=MjtH3Fcr-H4V1zm_iXIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXzqfXrzoNbkQf
 a5dpwbM59gPMBTGWwHxQJnsPUa7xRYPBHkcLk+MtAi1ZhGaRcKgkVLXcJzI7V47NmGvdL3XmGU7
 F2kzDAu1s/iEfM4CrcJ148/u4l1+YIs=
X-Proofpoint-GUID: q-S42kZcsZnMeLGzDOlF4gIttZmNVx9m
X-Proofpoint-ORIG-GUID: q-S42kZcsZnMeLGzDOlF4gIttZmNVx9m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX7xbMBXHP73Ng
 eoFrhj21HPhFBRBvokwCRuq36y50p1xLQfa21UR5Epv7Okuw6gCiQk7hck/OhOct8KcKhOG4Gbc
 Nx1I3Sdc9iTgBccVms2DhT/4Pwr368kijdLqWYcR/xJrmJ8zL5ECazGJ7bOcz3RMv3vw/R3IJtV
 PWmm22fFIqEOtqzUR3eW++tp5dqHcW3iRFKes7L268I5emy5VBXsr1c/KqH7Xep+JYSMa6+o9VA
 99HTQb4EAyT7CykWOE26E1IuVC7g9WaayDUCdx+doXMVpz+nF/u1V4H3JjiBuRRbrmA8YGFRCy5
 KHFKssmTVxfPswraMbCXYvwSswN3KTED16HZMT6Z5HFbcGoD21zsf+6SMAO/aoO15FhMy8tZoYa
 umEfMmxMfaeNheD7HyMar18P9G3xfl3jKR6jB9gAqZryAfKFAFfYUvejH0ZTB3Poif4QBrQj2vd
 ATsbNEOI/f0esQ3E5Vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

The Milos TLMM has 167 GPIOs (0 to 166), pin 167 is UFS_RESET. The pins
pattern wrongly accepts gpio167. Limit the pattern to gpio166.

Fixes: fd7dac34fda4 ("dt-bindings: pinctrl: document the Milos Top Level Mode Multiplexer")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
index 0091204df20a0eca7d0d0e766afcb8d08042b015..f14cb48edfbbf0690df167721c18279d347bc5de 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
@@ -57,7 +57,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-7])$"
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-6])$"
             - enum: [ ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data ]
         minItems: 1
         maxItems: 36

-- 
2.47.3

