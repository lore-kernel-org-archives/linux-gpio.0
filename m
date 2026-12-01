Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140091;
	b=UxbLw/5fTEmAXPbvqFgq//d3ahxHeRad2SkMnO5+qaX47OJvn2OQrMHhsaEMO1OEML5g
	 7rnXMrX9Ez6coaZ68FCd+qE59E88Hpo9lEK7vfNHwvwpWs8RYu1sXdWh+nQBNYwUxMyRm
	 gJyhcwV4Zwy905rvOt2lyaK3nHvaSgqdTMG4z2rsqGhG7JKaSA2ucpwmOYf+niM2wVZNZ
	 /wmzLWQrfGmM2z7G4KHXxSr/JgO3bQh86Ci5JPMqdFDuiHJsGeGq121143N/kS1nzIroW
	 5Ir1TqJ+bKb4aTmdAHKqMCxJDeTFtWNS9kfzdLRfSCvw3Qgc9crU09P30yfkkqL3szA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
	b=S5XE2oO1MksJVcXY4CuCDGCleYX2HKzCK4utkgbroAgLrmvwAdzJgdiXWfOQSTTYMHaP
	 mwHApKxt9ub26CqJbD5IRNNNUN4rkORE/qU0Q3z/SqAtkuk40Od2z4lm7f9/+VhHg3ox1
	 A9KxoH7JxKy/oWXw/YU8DLf+l4Rxs0Mm8WWcGS6oqzkmngAZTwVfqnQDJ5QOsWY0NERDD
	 nXu8/0Ub8Ndow8a7X2+oVvyG3Ty2N18uZe0PimWJ6vvzaXR9W6vcH0S/aN4MtJqmwZw4/
	 2gLkkC1yJ39h7C7q65/n/ZYfAp7ul+mZUO995LMD6Ns2L+exr9y7Q5AMYeXiDyaLIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyKU0axm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B305goIs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7A3606A322
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyKU0axm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B305goIs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Oxt1719900
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:48:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=; b=QyKU0axm/izqkqn8
	ywux8aqDzf+DJcMxLlXt24W9Rr+St5PwlRM2+7XTOFhNAVhdq6FX66L/w4hHshGs
	zmX+iCjw0l2WrvpvK/3eHCZmL0eCWDXog+wwujjORqIdxK50N5l57ZlBNaGMWWee
	ytjuraWHLZntob/vUTouJrepCTysSI+cRuW/qZ9U2Ot8LHdUe3jFzFSLwlpyF4Yo
	2dCH3kkgmICfjKsYrLy22L/vbLaID4NyjV0JzJgvfrPSsw5ccoZIVz8cOr9YRKP3
	Hk64mGM9/Qt0apUVvZdL2b03IUpiz/MG7jegcBMtf8bjCNnXaclgcAdm/nplCDxt
	I+mlbA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9qyq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:48:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so2043764285a.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140090; x=1796744890; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
        b=B305goIspqxjMr2pHSIA37E8gCo0i6SWLJAlxi+luEPl7QjMErm53Gsoxn3IxdkJCY
         MhwxZPk5RjKx6gOFDsjOhsynU00JTAE+phAi8nBfms9HaRhav5MAuPM2LXrS79CDSJfH
         LNXTUMM/IFZxiMIePR1Dq0DRO8MLpXPig0gX5gMnk63wrUfcX5cWXHWvhs8cK/aFYxt7
         kgtDDiS7d8gOuE4QmXqv5syjcjatPVjiDdwZECrOG3v+I/QVfn4tYzQwK1PI6wQa5rdK
         epcQncfcWj0c2u9qCcgPkVYW07DZKYoVZmnbYBOmeo39gZZcpoLPB17J8V3GMtiEztmA
         oMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140090; x=1796744890;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
        b=ilY+QhTFeA+nnGItpnw89WrVOie6ehOU1oHjJxgDxFDp/XHHooSYkeNLnU8xGv3j63
         hg97D91TGPSVCwuOV+eFwn37CtBecPO+7Z0xKLxtZNCvyWqcjXALCNHll0n2vRh9IbQ7
         otgJB3umsnQIDSGdLbmbsrbMkohDozU2FJuuSuSr+x1fon7ziovoB61Pz4tPfQhx9OvL
         jadE99uX8bpYBdOAiPykQuM4HWkdhSlW9s/yAkXjIaUMGGATVdAXUtRPYr29+DIpDMwd
         XuKPBd7YSSYYUzEAAGDrXLeO9GH2UxOjxoxggmwwmxTSbZKGlovRGZuTta3yPfVB7xQV
         AtCQ==
X-Forwarded-Encrypted: i=1; AL+hErEr34lq+lKaANlAFdJZpvUZAOmJ0vLG/BMoBNtFBmEozNHXIoH6oeS3d6kQcbaJn5oh+kHydqkzV4uN@vger.kernel.org
X-Gm-Message-State: APuU4Z/l9zKCf56K8daE2DLaozGgzYwn0D4ynoZC8+m64Kzdu4G1Ijk7
	N/kFmKhCHdMXq0D3e8IoNF9p6WE9o0AHrT9/YNUnY5ClTxIE9KAs7GT1n4RErMKd28zO1U2brED
	TZUpvJ/Eny0Imzcxa731gzC/h1BjTnDw1iShrWwHgxkq2aCyxRwoEjVWxnswizWOa
X-Gm-Gg: AZFdTZdf5UZp8CAiaO3b0vg5feDy6Dv7+SCWeCbIFhKD0HMLi17wFGIH4+rfVH9MpmS
	PAB/29ntchLMTSUWJRjElputjYZbrDVPcDo4CL7OdEO7pLJ5yzoQzUu1c6voONcGmsqk1rLUY8f
	Rpr5HFjbRhHsjophTEAd8r3KO5d/BNViNochN2dDzLGXmxqDaYJtD9Lmt5TAby8tjb8aQoZ1ErC
	eAWEq/tDdkIgRaln0B8Tmiw08o5ADaCgtuOemG71AgU7rJjElG91ucjYA8ti64bRMXXMbH1zlQE
	8sJTpidKS2Fi53yu4taMZnLo+WrPIaCNukbPx3n6BHf+GSPB8Y0mn5AqHhR4u1bxna19i04ANcg
	51OhBzENXENxNJ8eOvwgUoxntRskR3Tk9kv+C3hRadm531b1PYylPIrfvN7/qhUWT7SM007BJuD
	QsTfc0UIZn6F7Jg7dKuQ8DwROOxXoDcS2QHTKtbstp/+HYJawQo8saLKMSMPs8e0k=
X-Received: by 2002:a05:620a:4551:b0:93c:2c0e:7ac with SMTP id af79cd13be357-949bab3e8demr6533791885a.53.1796140089794;
        Tue, 01 Dec 2026 07:48:09 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:93c:2c0e:7ac with SMTP id af79cd13be357-949bab3e8demr6533783085a.53.1796140089157;
        Tue, 01 Dec 2026 07:48:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:56 +0100
Subject: [PATCH 6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the
 pins pattern range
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=McARMgPn+CMdqjfGnsd1SxM20iwgMetAGR3f1sMYjlQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqCM1x/pqMIkcePUFC61EKRTNuNo0+9HEQT
 9/8+XVpoCiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 wxsQEACoxfd5nDaxnsrxUoCxfRZxfblYKi5T/NoJXFavqRRMEu45HhiPvJ3kt1p3MiEa4/lE3eq
 t1KgkPZNK3u4WZTVEKIMpeRaECuk4AzPZQrVh1G5dzbwXEaAup+EFRyG7w0yDmZMd7dWIUgbhMV
 LcoOQb3oALcHlDOfitpOcdS3bbZNKwJTf/sivjy+OpwXfCF2Vbf7UiuSuiHsTvnQX/ZYdBETk7C
 HizrLktMHkBxfB+mqMdWahRS54GylmzBxwZZESFOB0f01fpRvS8loacUCfnK1+ZP3l9tB35eqgK
 xOSCglY9DoYYmF7Y/w22SFf/ZZ0xKRzp2WuxK+c0vX6kIE5wd5dJ+X4kIH31SL+tY3JDFo1ihRh
 xrVqkt6M+QMOCbj1xZwkBNOWkBR9BlcXJUANGO10t9/xXXetPxxMntahNbpfSevggRROJvVig/f
 w6nE7ZdueSfRc4e+/o7T7E7qqYMKF3dUgwizVvOG9F9H9TU3RirfIm1y27FhsHcWh7WZF5A+SM+
 cW176lpkFmdQx4g1BNI87ViTrl+DQcQsm4S5irwQVn6tOoz3aAcrGB4QKqidNXDhzFEe8hmRYQE
 8ghAj/zzT943cTqBX4RiGuMJoEtDpd+Id+i+x+qWTis0lI+g3noAzqtX93vBk8QjTbCQpz/LP/A
 rxhKUeVEbHm7SUA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: -aJFeu-UrNoIwH0EUDw-RC8qtZJk_HYL
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0eec3a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=PSwo8QXYT7NYMRtLNokA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXzLEmKxBUgNmQ
 mJFnq4EqnT7yCkxJLqKUPgIAfl5Tm9/t22rGH2zWY1r549v6FMYpEAGm512EalFHhGEsPqUNHBC
 JUYyaDjzxuWG5YUb+1igE6tOZ68FLnTPYT3NlOkzg/hYl+tsIwCL7Aw3xpt4RglcTQregKZFrPn
 crynXJGVVIAulydJu0tqZOfrnkGrVZpM0PwgCnECx56sOOwosQQ4t6OQrTMFk6931ZgCzyBhl4a
 aPNzjOju8qLidUl7DjKi22e+K3nuq9MT2IyPJzreza2xdQfcZ7r+4bRQQeWqdy0+wtTwZuuA5i+
 5v154DFrAbZuZIsPL8bwvIPCzhQl4vt0ZwrJ8KARXrTqSpXfopAuzntJCgdG30cUDlq7Mu9NCyP
 3Y26UZt1GJOShBHjE2AGPnCJhY6En1u4vmA+nUYdUbW9pGjkUY6qBuY6XrWMQsaSljI5UQWpl4u
 KImJ76tU4BuN3R9nTcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX/ztAKzpaI83i
 rjBAZuBNGx8lCnId6m8eJXU7Ju8w6cH8XjiLaK6tKKg0ZbONdcEhzcnGZKwUdTRvkVoJ9SCD+5n
 BuCBCxce0QmRuNclU+dbVdLU5OtocVA=
X-Proofpoint-GUID: -aJFeu-UrNoIwH0EUDw-RC8qtZJk_HYL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The SM8350 LPASS LPI has 15 GPIOs but the pins pattern accepts gpio0 to
gpio22. Limit the pattern to gpio14.

Fixes: 2b4e7a87276e ("dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: add SM8350 LPASS TLMM")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
index 46aec0713775e8132c7bc8f3a5003ef927cd35e9..3795d966c5b2d7888910475ac9f5f91204ce17f8 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
@@ -57,7 +57,7 @@ $defs:
           List of gpio pins affected by the properties specified in this
           subnode.
         items:
-          pattern: "^gpio([0-9]|1[0-9]|2[0-2])$"
+          pattern: "^gpio([0-9]|1[0-4])$"
 
       function:
         enum: [ dmic1_clk, dmic1_data, dmic2_clk, dmic2_data, dmic3_clk,

-- 
2.47.3

