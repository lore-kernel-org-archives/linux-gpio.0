Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221012;
	b=BUicbqOsghYRpDs1DDdWTJyAQtZo6TLIGf0pmbmor+SdzcNQMOQlKvLFYsVk0nZQ3ziq
	 cGD/AyzfLK3JqzelRzsoGjqJ09eoO0rFyk33PQz/QKO12BHe5BJc7vMAEb0phaDEazIZr
	 NzioAu7J7oSJCzZojRVB2V/kooWvXH0ljgQA7dCXuEHWIxTQuUW99erIiqs79kXeJmC1/
	 BvS/fhe6cjIcyWA3VLMCQiOVze5qBkQi+6l4XT+GhjexncBUnNwI1U3zi1R/EQ/5JlG1i
	 nwEVQyXDjP6QsLKqlCvI+ObfsLPmfU/FrL1UhYNFPSW0ZN3+lryFgfghtUJpHQq2RXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
	b=RaEJwDYea9VaZvCpCEmIP1284N0cg+mlh8jcqoTAWDkQ971Svoy+SIyeAqO72EYnc0ju
	 YcO6ff7JaLGXpqrvno6gSGsMb/ih7roX2RknHeuQoTxYG/kb8+Q1/usIuyvn77NhkZhVV
	 00Rw2YMRi3eGRci7OhfUj+yfStnzzGfhwO/skj3riDnyIoPuUW5x/WWF9xVn680msTovj
	 /HLvH9ex5gcL+wJvhT+wUmPfTz1/8m1eH1+ToRjYyRyHSIS2GdBGoIWvwalPql4NjVdHM
	 fHX1rPIte/oPCDDklE2POVILnoIs0Zs/pKzWTwFHtPDOmuRsXUnQv3vJmsZEFgZcBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/VMAKfB";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9551B606A336
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 14:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9551B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/VMAKfB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CBbY22201517
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 14:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2f
	vrHi4Wi0=; b=HOxxopKwsfysSq5VrDS/Z2eVuW5YV2EvUkgjMaj4NpXdajWFaIb
	l5aKPOXbuhEidUVNXr5BQ19BJhX5XJ5YVAINerKnCmoU3c4ArwL+lBLPMxagOPKf
	Nlxwd12qtkZ5VtFecq2pAhgi8pBTs4h0cc0Ghbah7jBMpvjfoC1alA0IdNhL0yc5
	VqKfieodeGOKnAYHavuw2AxZ3PAfg5ufVOencghebhW2KoKhZrj2FGNjLKIpzTSY
	Ng/1roQUptR0dOwJr3tlvB/PINqOUmD7O703/s0D/AEBvO6sNYw0azIUe2Vi2PKG
	E5N04CUqrl3CtMSk5AwY5Q3kBWsalUV2j1Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3k6wy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 14:16:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso120051825ad.2
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 06:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221009; x=1796825809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=V/VMAKfB8CsQU4L2VGQJzl8Ltt748pzoD2SRlynUqZNuu96TScZJ6dGLoAH829xJtD
         SAvj/sDSIzgws8CIGsD4PJqHIjIM0ffWFapzPf/EoVkctZp1kMntCZi+JsJ0xQvNzM0k
         lRvzBgZ8FVyJ0foLYdQfln491yVqPYJDLk+yrgC2vlZDkceSxHZd/DaI+0TC8GJ980kJ
         vnI7Sm6nT74ZKawNMOYl8h1byX9nh+NmsEt6Yf+tKX0s1Vd0LQS9HFGzeFYIun0gKGUP
         2LhThkPrjdnnirJ3o0Wc+FAV4CSPoIVYRsQ8864yI9hvOjXLPhlQZ0iu76buyjMu3077
         evrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221009; x=1796825809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=JOcxfrHjLs4Iw6AP73WKOkAXwzkuWwH9UW7PULbOC8kbad4BMXzZj5KxOKR5Xrvl7x
         HwU8hJNeXv0zx40TSaN5a7LrXmCrhLfogQx6JCvBIl4uDQsGnSgnr1yEv8oXhaTHZS2y
         QNv67fSoWMGSzNAyJ61I9hCMjZF6Gnb11VtkFUhSbWeOEShrJYvIF7XquYY0m/qOa6C+
         vo4/8VsnGXW5E3dRj4mO3TyGRjcxcWRbpOPVL2FVz8BRZBClv9iBC/ybHUjo+rUwStdJ
         wH1crwtvVRGUR4zHzvkBtda9zYqG7vi1xa6eYc7E85uBgSgPFxPEmKhBdIZx2HZtwF1M
         zh2w==
X-Forwarded-Encrypted: i=1; AL+hErGWtLi8ZZDsUWBVFOVSyDRJqBefUXxsmGo8bfy7Cw6hqJOec/QwcD+L7S/2BkWebJHXCoAn31GxQXSI@vger.kernel.org
X-Gm-Message-State: APuU4Z/qQoR5LWqwuWDZJD3rsmHy7Y/7cMq5N8j9TIE+Wha7zd2Hhk92
	8PVlNSf9mmLVPIf3jVEiEHs+GvaphjjnnzSvRE6VYhzJmMH2ZZ8nIEZuHC703AbiPtieRR0cjIr
	/tppPcazCB0fxv/NLB7HeEU0KKxsJJ1tKGHUoG/3V5eAuVBAxKWNJ1UWzbdJGd49W
X-Gm-Gg: AZFdTZehHR8tr5rMDFqqqKadmg14a4Q0K+bZMxKVq3BVBsP8Q42+Z5QoWVyMmP/XmSB
	/+4OJIjsTPCZRo4fCOZrEP6UEAxYRDWdxUxjL/GJJ2HJiz3Qqypv2g4hPGPJ980/FzK0RKaiT/N
	OC2R1xhx6gOKfJeRnLf7NcdodTDKi0alNhWh5Q4rMWXOg8pqoAJHfX+q7bkuw0HOWyltsX3zkwz
	Svt/05p7KAdJx6hg7O8gdGfFO67TL7zQX5pebei1czn4bBtQ6Z8wMGac3RNnbPqUEULATzb+7Mf
	g6iEbe7skYE6z+jHDqyXNOTtl1jxo8YURfmOQG/SHha/0xAT6v6wi0gLUcyzHZH2/prMosslvl7
	C3wNmJPJgD1kzCcEax6UzyWsAJ0DtZ9nCDMjIr2mVhkvqijYfAMCN2GYFZdya2Fg8WlPGFwC6ZN
	FkFlpQFHDkDfQq1i3lwyuSoVPqWx1JFO6ym7bIDmECEQ8SPvh+DRFof0A=
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407197295ad.14.1796221009474;
        Wed, 02 Dec 2026 06:16:49 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407196945ad.14.1796221008961;
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm54505545ad.61.2026.12.02.06.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Wed,  2 Dec 2026 19:46:41 +0530
Message-ID: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b102852 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: aZzF89fdgFcghuARFmxGZZcrQhPJNJTN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX/iuxQhptkabU
 Mh7nGnr0Um0qDE71N0EwGBN2wjU6Q6xMwyCOkRdEE0xnEvbse+1jYYu4ucENJOLMDN26wy/TYdI
 K7nMqZlQRdrC+R/FbZ25QZ/33YTtsYg=
X-Proofpoint-ORIG-GUID: aZzF89fdgFcghuARFmxGZZcrQhPJNJTN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX6xYwAnsxBuNK
 lkQtk8uSvficq8N/1wKR8HcOb2HUcfqhl9xqtp7Ck2/DVFBlrqXWC4EI9qi8X/eiVFIregVs5lt
 h6tSazlYVk6VsPGwOHQyQodE60vAPsN42dJsKaBjo/UIftsuswjgtl8Ui3GegYMddNlaTDFUaq8
 /73HYQAULMff76s5H0Elnf8PQMg/TSO8a20BFN6yH+fSUZ1VHHS12mtyaqORpqiZMLKYgsVMA/g
 oW6f9vmoiQNHS+Iru+wyPKlw29NJttsISCEwxVIo9UUoNMQkRMKKyZR+Z407UyEzpw0zVhdvyxM
 etUk6lhkoTp+fJfEm3P0dKf/5EdTtnwfgtOSd+Z+HyRpychhtJ9zppulV0AcqTAJsSG4RsTwl/6
 tTRsxUa8zHjOdx9sBPZJH606fsUxe+xyQR/zoROHy61kkryyiudYCo0hGg7zNeFDqGG49ascclL
 LDYSSNXEMLaOzQczfyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Add the TLMM pin controller binding and driver for Seca.

The Seca SoC device tree will be posted separately, once the
bindings are in place.

Changes in v2:
- Introduce Seca in the cover letter (Mukesh)
- binding: drop the redundant "bindings" from the subject (Sashiko)
- driver: no changes; keep Konrad's Reviewed-by

v1: https://lore.kernel.org/r/cover.1795517583.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: pinctrl: qcom: Add Seca TLMM
  pinctrl: qcom: Add Seca pinctrl driver

 .../bindings/pinctrl/qcom,seca-tlmm.yaml      |  135 ++
 drivers/pinctrl/qcom/Kconfig.msm              |   11 +
 drivers/pinctrl/qcom/Makefile                 |    1 +
 drivers/pinctrl/qcom/pinctrl-seca.c           | 1705 +++++++++++++++++
 4 files changed, 1852 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-seca.c


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

