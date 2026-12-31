Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730440;
	b=qUAlmr6S6Le0cXCzSHshNJJYWfUv/c7ZAt5GHqxzW2Yu1ep5aIBRPfnbRjwXmCPP5v6z
	 Ok0iMlAvbHWZjF8Z208QFN4Fnq07ZTCDpS3xldIKNRQ2ci/1SkCA8rmThfei15KggDmBZ
	 nW18WLf1fXPIqnRP0YzMakIiii4MbgaRepR3KS+qcNiEqHRH0ytRIap4HXDU+PWyYoq/h
	 iJqNNzjrekRHMvv4Mkgr/5MZzbfupOfLyaoStu2h4ayzzfzvujUzdGI4ycdxldE4jQ1SL
	 O2MfZcigqVQso0pu0xuyvOS9oJMvMrqPh4SJncnE/JrZa84vlzlJdzon4OTLol7wifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
	b=4lFAebfvldHqz/5p2faaodxxPh7YwDM8xvylIlehz5hFcxsqnBhQoIdR5wYIWxYRz+UU
	 Pc5XNB34yidKpmacftYFzzO7sVIfeABw9PWf4xKZa/wQ9VbJtcrbLiS0Iw+UjhdgAH4uC
	 /EeYZZ6uttLwrQkzmvsY8kmz0UotphpjoMdR41h6ymbD6GpgSNY7jKNU8coSf5ySdwUzn
	 FhAbwEcmAY63MLPUUaT8r0XErUDl6i6k5gtb72voraP75r1Ay1R3QNWAgckvkcH8Grjox
	 glmbWFS5hpAQi1/g857zeVu7353TOwFSuAi+mCbX6hY/OLi4OJN0MSgveDz5C662H/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCDC606A69C
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCDC606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfnR92172802
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=; b=n3pgh4aQbw0ZvqtV
	peDGPN2OsAktqinsMZ5bHurI2KuRMnEV0OTQkF9ySeChz0y/Gp8sYa0wpytooIYK
	NhW11aRDQ7zBhVUnwv794tMbnAr7kr3opmxfoiZcfmsy73sN21wETY8oiVevFHMF
	dQTJ0Q3uJ5caAe4Lrh8S0SweNsqc5M82y7sB39Ffgk0xpA2D1hRwzFIzo7cnatgX
	4cV+OzzM+mEvWbdakBXon7VGc0+CsmdXB+3mxruE4GGkjtbr0J2vqZf0BBZdWULU
	8APIuPqphgnsI59BECvYUZ4ZWBx76ic7HMMy0tTO48/wAKuyKREhmG0gldjuNMCd
	iE8s9Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhuh5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953314b4437so1546007085a.3
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730438; x=1799335238; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=PREPUP7k2jvkqehjI3s/DYw7XBVin7ej/KuYQ4yqw/W9LfYivmXPZx4AkiN8ntaOT6
         3TQEfc/oj7Ih4mEPSigkA+3LqQgz3mKTWA7GAvqsDPNm3fQvsNw34mW/IDaN+cT2BGJz
         AokT1rqm4Ll/mMEw/Y85XHpeFaRgnmYXlCl9/nHT/eqEQwvxSNY1jtTP8XmDWamS3/Hw
         deifuEsxgpSIhXxNTkmqvCFQkbyrgcCWOjg7qIn+YHuiCoDTkgkE1Irz4djtIkUvYhdY
         +kWFmE069NVVesMFAYdocKJFPiRgbgVz+FTHAFrKmaGuhCQCZsGICh0BjHIPUL0gz5Wc
         0JLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730438; x=1799335238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=RMa64oabklYZqVnK1YDSd2ac3k5h0uZFUleDlq3sNPlAK3YWpQoOZUQB7RYkMpHKBh
         B1dqIJsnekKS739594inKhtJPmrg3ujsBBeua56xMRvOrhbT1bRseZSbWa/+zg0FGcy6
         yR+VVzu8sm+WP6WkqescRu+sGE0YYTFkXW+fAlGpU8Zl4e7tgm1GcWE14i55kdI20dcd
         YtNE9dUWpg75WeEVEI4i62XOI6CjEb3hXPW41In6MsjZInNzHfG/r69XXyiCT3Mhxi5M
         Dp+RiJe6rN7b/pJ0DWLj9pEaoDbYtIjGpngfPGljmWW8+1EcPz5sXhwBFyEDfkjCq41k
         rDtQ==
X-Forwarded-Encrypted: i=1; AL+hErFrCfSwU8xU8hhAmPKUf6gfA65/Oi+qvsCHfiCFIfaD6TM05ZyLok58DcZGxnAmH6m3fvc3aiXMZnwd@vger.kernel.org
X-Gm-Message-State: AB4q+uF9+NbKy1bSTqrBgWavFWYXZszIFwIukEWr1CbUa99zwzsW8A3q
	fUKGXMkO+bptyTvlJl2873GmWJ/VRmeTo0OSnGif0n04G+Dm+213GsLRen75tNlRpvu95zRW1wy
	/ZuQIOu92wDR2jN/WE/ZAUcxSKDlVZ4NHS9FKLSMgTnBhZp18fcqcia1V3VVMdQZW
X-Gm-Gg: AZFdTZfruIBD+PjNaGWgsrgprHy4kTsMN9MGDYx+pan8MAJaROJmP3wfvA1GEx/HsZg
	aLSFbvD640KY6HWAjhQ6YcpqxMhhZl8Jt+ujn3ULKNtFuXGW0kDZCqeB36kmCYSy27R6M7sMkAW
	RveSKdbBywY2jXTdQ1CdNAKGNMDi1wI52R8Lpc63T2ane9I+fL8Bcy/dnorjwRlf54JJZRwHvHd
	LeLswF0UdR96e7mfRb+grSCM5o1ymhyzOf9I1ZHq64c9W7OJkbsTmIjcR6uHtuVZthYz58VQrlI
	FZd/aCAPsMdQZDtlVCd26j2IyYsYdXxjYI3bHFlHxn3ViE/6vRXPlVyVzYy63bHUPMN4ij4M/vE
	77v2KOXTJjGmsuuTXEOMj/eX8U9oKmpaimler/VDNrrC3ZHqUjaGXY55m/5IczerbOob5S/4sYH
	dFvbxdMiPAcuk8zrSPT2utx36rdAUhOIloG81KwHuvxUPbrQsPwIT95NH+JdIlCyqqLqj7KT0C
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046722585a.67.1798730437766;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046716285a.67.1798730437172;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:15 +0200
Subject: [PATCH v3 2/7] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261231-msm8974-usb-hsic-v3-2-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHwuoCpoiNuKu00kQDGcJkJEeLjfionfVxsBj8CY7U8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK5JNhk7QsLeKgXoiyiTu/guRhQXNqCbE0Ac
 /qDFK4bHmKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuQAKCRCLPIo+Aiko
 1b/WB/9pFupD4Ri/1vWh3vJU3Cg7o5pbr+pB+yQTKd/wpvpaQ7hQ/dTYcOhxf5z+U6z8LqneIJF
 B9ZRfeyQy/UtpRApI2fJdQy/7NHfGnecXucV6LeTs71JpZxHLULfFqwIRGLi7AS5gAgE8twQ3Rb
 ytvPX1bw4ZCeXY7h+RBWFwTbr3y4PnkzRzlLdQ/bEmhOrpFZNxL0PLWyROVVwic5l76zWFutvUm
 SKG4UHlRf65LVu26KjfqCGxtbIc2l+ffs7YN2Qe+HQpj4fPHosZ8ayFYK+03DoHZfpGNepvl4va
 3N+ZTiDnSXem0pWgK5xN0flj4ltiJZ/xkKNvQJ7/TxXGFoUk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: wFroMk9_PsfKUHO0qchRQsF2AWr0ch43
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672c7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX49AwcuYKTnP/
 uIrzkCkwnj5JPZ4NbfDinqs1ZdJEybXOW/UqdnAPcG43x5MOrwvhE1vPNIMvbbLfR6V5uaq+/sV
 taUTW9NrD7NGRIS7fEmS9mV0zebW9dk=
X-Proofpoint-ORIG-GUID: wFroMk9_PsfKUHO0qchRQsF2AWr0ch43
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfXwNGfru0LH5R7
 rh8Gg7JLD00wfchPc1HpF1d1wU+HIvWhwSa5ZF98Z2y4UXA1zJgYFD/zBIcdaHmXDcbsogVmyx5
 rZX55NtJbWCbFCTUIBP/li9T0zcrIiRPu6QJPvCiCx4IQ1BTWyFTsOz12Y/m8SjY3XcDPSASGZ0
 t5JPF0zMhUHn5/uX6rYR1b2NraPAVu+kfK8OKCSDNm/JG6enUbuOjDW1n1nKeNFX02F5qdy3hhI
 7kKmRZ/rUxpNsYWp4Yk0tYUGwwxqGufgfSN948gtaAMO6srRvP0mIKYTBdBjdR5tUl5es5AN9II
 HnJ0+5MwBnqmwATCCNgXS9uKMW5hnephkk6jN+EWCbLWFLxz/z7vhy0fkX+ymtq/v+0mPALm3Oe
 +DOXdvKz8TYLsvCg5SYxPwG5rnC5UzL/4M5ChE3C/cEeJXRA1EWOcK+rxvgIsJYD4gOQN9eCoRS
 WSIWvK21iM4s70k+3IQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

