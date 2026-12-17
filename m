Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528655;
	b=MNoo7cuR5yv43uRaxzPEjFyBoNEJSXK3W6tDf/JQcldct7RaYeB4H3UOyMaKEAD4K3r3
	 6ybDYGBACq07qmNtr1QP/ucVaYbMiuRA0v9ugBnAfQmyX+cdNIeoG+SDgp8DIPEtcWrfL
	 RpDFt72NlG2cUgmc/MXFKsCRz55JkmgyCxpZ38USvv63TsrRXpVg1lM/Clj3Ax1m7UDd9
	 kHwMh8zhl7X1PuK21zyls06C/IuPErXeDkczIpRpBlfU9XldkO494QK8AJRdnNbAsYvYy
	 6zxtEE07BucNgUvaog/+QCuo96YcfG1jbzX6+Bq9X9g6RaraPSE83uH/Di1FlBhFxXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
	b=rEEuDSSPWrvgsw2xVV5nvSf3L2likT+qdzThOMZEp8OHQg4PD+t95LVNh69pwls7oO3z
	 6GVvH8ZgbTY3jDlw/hz6oVNNiwZw8aRlAt96qOxd8TuLpyyUGXW37eiYksu4Wc9fFMyac
	 fH4kGpwhc/Fl7h6BW/px8XdXJDG3qnmVjaFoVsA3EkNJXvxD0OM4hnOesXMWV3YuG8M3x
	 jTKLcWVOejwjX6v2R5cgw7jCcLIFMKbXw2nO2OHQO76AdUkwLGpYrcmPvtebkQo/R/Quh
	 W5xqFq/cR7wCHOfNwM+oxFpT2T1iSl96Z8c+ENPiuhGsFyAFQi9JzUF12h03coWApXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VTtSzSi/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBwMg19B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAB2606A6B3
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAB2606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTtSzSi/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBwMg19B
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8mWn1169705
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=; b=VTtSzSi/bvfSiem+
	EsNUdm/CoEeKnIwmTd3TC3lNLQL8OChAf9GvVpWh8iBKuYfvaoKbnKDqoLNENHMq
	R8eWspDOSX3KIuMxOBTbTMsAuX+Not7q8AmoVrY1RCefhnuyyWpYuKfLHX8wU9kW
	Yful/2vaBbpPZBpS1uFZEGNbyfrBGK9gsN2/Ig5XnsPd3QdiQPJ1OW5UZAb72Pl/
	wXXfyDX4cSddGWwTu/UuNKqc+GXZ8vETIPDPZ6lGuqwGm6ABR9q0ApbqBKnmg66X
	mL6XOMMz/XgStaapcgQM0DRmUTDjIQR15bEQ+iHTJ8R8V8+ix2pJrWDa3+5xVYF6
	AdtWdg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunspw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso227758185a.1
        for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 09:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528653; x=1798133453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=CBwMg19BO3GfhIqWfDvzccjXekA82a7XOI+MC9CbJXbaK3X8J5Rr4tgOMM7jWH4E3Z
         kWQj53/bH9S7r7V1Qb3RUoiNCoEJ2bMwUumroshcNw9YZbEYpcTHFC0TeP/M9Zdp0aiQ
         dwOEeDJtfhHN2Eg5frHx+bOPUuFxk/UF9uxqqCdINQbKEv/6fZrNgR40eUlf4q7Kk5oO
         FTAahDq+ywffGhW+WYYo5ANJxC92m1VNDRpPIzxXE7xYlda1I4XPCHGS8RAxElk1h3Si
         e6iaUE4TYMncfkurc5sabYnE04KXPr2vURC11s7FS122aivXqfa912ab6uli26YN5ZKY
         3ykA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528653; x=1798133453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=vHpzO9hRe6wsgIgY5Ecnq79dqv5D0m4lvyAk2KP6IEn6vIsSmnnxo0PlnunEr68FlZ
         3eaBEoDvNw+IxJ5n81dZtHAx02dWkarM5P3wBzG2wCKi64sSYwMCoO25ZV6BpTr/ul+0
         tGUCRGqY10/qfycEtBKKWjas22hatLBg027qLZrur2PY3z4SqiB8dnG0IsMMFQPBolAF
         J8cj4qB+JK1Ls9Wfsh1V20Thu3gH7lww9eDgrCuzppim+TT6eqzDS7nce481W2E4ghU/
         41m2LqzQ3Rk1Wj/bnZ2RjbTovyNcCc/B8PxnJ8HcIx360zitt030FYr0Uw8OkXlc9N0e
         iqYw==
X-Forwarded-Encrypted: i=1; AL+hErHTWhXJ6l8kMUFYWYBXFrzDBw2F5ThTd2u0JjIdnqmebQq8P5p57eV/5KIuxQ6nEFVjS9Xm2Uiee9Kt@vger.kernel.org
X-Gm-Message-State: AB4q+uF46xdUyI+JBt0LKFZt31TS68q2LWAKdTst3hOyTMB/fTbHak6+
	KIo1VjPHGKu3Aad3VH2tIC0zqwLI2O3+iEjiGDatV12Pe4X/Y4cErhQYW1PHluAGCF8s2yAc632
	Tamkv1hI1Rn65nAXEa8KbC2q4TGb3PBd9G299nzWyNS8fdmi138uvu/TnKeycEPs07QiGfqll
X-Gm-Gg: AZFdTZfn2clM2NZhc1thHOoqoXUxos7ynk9j5cSykTMS5ITLK4m10ZuGGDbBTVJGSlk
	Rv3v0t9GNSI610x3DEcj4WQvLC5RKPxMbyHpag8rAmSboj71wYSx+4rfRsk8oJMcaurlFCgi2cc
	cYGZm0VW8UEskTTW02lLIeaV6nDNHaYegAIr60s4CfdpiQs9spvP1xb+d06yWSF/kilFMuc6jkf
	H3RSZFMVn4VqPMJO2C5cjBlkmGpFIssRxvZBA1eO0mTtvQQw7C4ahCy9QyilJDQwNhVmnRCN/gp
	iV949F6ebb2jxHlouvJMXnfc8RsaHkx2cqjDbXIsja4ip0gMnXsMXZAo3MMKxsrUcuuAZtmuK1W
	sgHK+hVGyuR0Au+hh6YIoSF9taoj5f6n1gmpsLInJzKq1z5FAweLVOnaAfymw6Zr/m/2zPUVHNi
	ebkrWORlXzIHtVZKpnKsyGwy2xLCLArvNV6cz6MS+EWqmCX+3Fd/I1J7UcJSuyUHhDZmXw6R1v
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341467285a.45.1797528653442;
        Thu, 17 Dec 2026 09:30:53 -0800 (PST)
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341460285a.45.1797528652818;
        Thu, 17 Dec 2026 09:30:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:13 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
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
Message-Id: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I0cz36hWXZV8k6n+yzI/Ra7v72qj7cO2Xc1EjH34KOA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw/uIyUlAp7bejA5rJFjtHJ9y0reVlqVXXF+
 kzdu4ZFGFSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPwAKCRCLPIo+Aiko
 1a8UB/95eLRgytE0apVVUAeot5jjhm4mfJaw8Y533SOaTBv/98kRWHHxfZKz6czfj/oANiG4Nh8
 +V7MzSrSo1FI1c/PHZ/2fdWSBP5LbWL+0TdujExmLe9x8TIf+cs3s6rRkTZpOr8eV6Weq7xEJq3
 EP9ukjmGnXLpnMPD9OnzjNEJYPDGXtI1jp10nf8DyrcMH4PlO4QrsfduOkLjGQJ2fSomAbVPGm6
 HRzkN8WAq6VUUF/HaFAKpaPwlFMEdYJn+jEUqUmzhmeTmg8ukk5OY6SYMhuaf97bP4wvfPLQK4o
 vy56nE85SUj4MH8JoAb3Y7t7pmGmKfgcE2wAyM/dma/j2GrN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX4iUmJ2IbLoKh
 f9LLuzw/82ieJ2BvHndIT1Kd+8afSh8ixgo+R1lg+LtCh4c+2b4sI9fVFcaDsnjVjE+plZa+K5d
 IY7ujTdxJf2+eV2V9ioKYI2qdhwlcVk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX6MGjiDEvovfw
 3UwHrURx4+ZmyBRP8njAACGFn4g6kbUhQZUgAIoeYgRee9DG5p5V9GmTIZQMe8F+3IxgtYOz9ap
 lZ2LTfKMUMw6uPeKPuSrwFXMz8OTVilSgPYEdKhXBTW8wPDGGPZkWEzq/krj6/4gp5IJt9zjwHu
 AgNA1msM63jxW+N9+/U0AEtJEeKMt/swME0Iyh/MR21MEdWWxiylj8vUQX1JBNLmjTPvhvpTCTS
 gJHgl18aHq5YuD5FVlM2XTukD0N6Di4JVzodUlL2g8hUZED7kQKLvRTvqaPjmXnfCuECgKqTfqh
 Ebe6mc5DZeudrH8oyluNny7sWNF46x0ZHHxRc9OdpjgN8RLfqyZpgGO5JDCYkwOYKJ5ohMBjfjc
 sEx5uHIn0oo+LnCW6c1uHWhO3XPI6gLE/5Aa4c3q+YamPGfUOUr/lNdJAVUvWtPLSm5ht/8YzmJ
 iX/Bw3hNis701QTqa/A==
X-Proofpoint-GUID: kYdAt2WEwbDHmFIzyAEJuy2t3ZpK6pRI
X-Proofpoint-ORIG-GUID: kYdAt2WEwbDHmFIzyAEJuy2t3ZpK6pRI
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b241c4e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Je-HSj1cPlR2RAhmBNEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
fire continuously whenever it is enabled, waking the port as soon as it
is runtime suspended.

Trigger it on the falling edge of the start bit, like all other Qualcomm
platforms using the GENI UART wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 96bde9296bdb..c301581faa7c 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1731,7 +1731,7 @@ uart2: serial@4a88000 {
 				reg = <0x0 0x04a88000 0x0 0x4000>;
 
 				interrupts-extended = <&intc GIC_SPI 529 IRQ_TYPE_LEVEL_HIGH 0>,
-						      <&tlmm 9 IRQ_TYPE_LEVEL_HIGH>;
+						      <&tlmm 9 IRQ_TYPE_EDGE_FALLING>;
 
 				clocks = <&gcc GCC_QUPV3_WRAP0_S2_CLK>;
 				clock-names = "se";

-- 
2.47.3

