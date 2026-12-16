Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415348;
	b=tDSIjCSQQWEIE4iIppxI03f3IG5rOzQU5OVWiw68RlkDOQki425xWIgYjisPe3yuci5L
	 WC30qMNcvXtnBU6XcDY5wugpHZSsNai0q/jgYgnIyps1aNDxcY1ACX9GLtY/ZWh75+HIX
	 d6dLl5TLYjhYNAepS5pzq0whuFdewMgFYyV/tR4Pw3KjzmVBSSNhnNDg/4rFh9mXM+Yq+
	 mUKOyTQo6zRQEV0Wp+jSnP4qr2UbMHA8xM0YNuT0mi3Ey+FASZqRhHs0YViiwifWv9QbK
	 kTIpWBdbTzx2xqtYhQO2wlGPUXnVxNjqt4HRlog8rh7jWChWAPZovYvNljOjG82S3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
	b=W0QilbVlaecJhtQAUd/i9a024xoJrbkHY0DFysZL9CEc2eHQeI1LCcQ3tEtpkzDxOnKP
	 iSfaoNSeJVNtA/mpj0LiZ50AJNZG07UdUB/0rrfRL4DuH7R5wIj6jjvG90DPIo4LZAgCe
	 WlvVjdfnAwuZeDXgsTqZ6XmbwI+bqym9WFAxrhU7ZYq14Ct9K9ga+m2OVx/b/m5hMVu2G
	 kNY9J8l9O9+81u0dTuMfGDYKKqh8Chf9Lf2+CekSIwoAl1zGXmYpEWc08GB9zWBQ5YiJj
	 dqCP1p8yC/NmudRwfh7B2xu7oNabc3iSE+3k6RPO4BRU5WuhEzS08ksh3GaHPpFqAaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFD3606A324
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFD3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XQem2646407
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=; b=KAbEcECDGhhgWbnD
	+wSbRAKgXARX1UdNdNa8JR0iJ82V5Lx+pSd1HUKXPGJTp/Kh4J4YtJfZY4UOs0y7
	Tqb+Fd5P4XaoJIB6UPljToGPLwBaEBMVPgN1jXKB+5XqW94g574YarVbP5CAoxJS
	gpc0Cd1awahJCzlRqgmmSVMKtN8KryVP9aHSLFfnjzsC5Tkvo1wl4078k/GRqIbS
	kJpJGNYX3ZpoOoX9mBnEwSeZ7gMtREGEJPpTmmwbt/tfCIcVM5AmupoyTMjyKM2f
	WhgWX80KPuWBtDH4QSw+1IpcmLaZZKNrkWo824Wby7qDij032pFVi+QQ4uq6lZQI
	pqESWQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46g5qa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso10150241.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415346; x=1798020146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=AQeWxnyf1N9YtAyzaHcds1KoYetRGsQ+AA8MR7EHcqRCNeKbt0NJeuhAdOS3qSmc0K
         wgLFn5LwVCKxRGyA1eFWohJ7H5yAof1/CRhnQiWT9HCHRu/v4Sxtj7jVIu6dd1SrDpmn
         YPdwmfOioqWKq0JcdVBQ/OzlasNbaePJGyhvJOGAaLBcmC6OADLjBxh785GXvCzJoLh0
         uTz7dRpUS1MFyE+16pxpnnzDUvhBwRpdZncsSemtSxtAr65G0imBzQaA8xFAsnQgjMfA
         pSByvqFUoOp539EN/GxXjQ3/eXfgNXUjQ1HS55FLndgAkg8BBdaVPJoGVlEspTgIFC8j
         FFvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415346; x=1798020146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=zuhG0ge7qPDqh3AlUJK2221ui4W/ZfhWCXqxfoV1aa/z3YzUTXmtEZn0OgUOzIo+pp
         PlGSaAWhoB9KbVgPJhltBO4odfqyDWfSCEzJdD+ppkaYRfoi+NCQMqgJNk+WkS/Dqsid
         HPzqbKZDtQAgfN2U2CRD37IGUg/SPhzNHrGmo8jkOQbEUJoNaWCwRTj0gqj0BD/vNE2i
         SsWlyRHS68XLs9dr+7Cr7RGFtvJkocidD4jOU7NPXWJPUPnLzigSDp1VApxUHw5q3VYw
         602qlziJ3eqUKKvjEm2Iwa4a7fjIl49wejr8q3ALrfrtll9kpl1o+R+0dklXKdzFrFMX
         HUKg==
X-Forwarded-Encrypted: i=1; AL+hErH4suj41QibNDQwMD9reqfcjDlUdH6c7RHO9oVPVMaFF0tkrVMKZa1+5b/W593r6TJX3tAL9Pl2ykWX@vger.kernel.org
X-Gm-Message-State: AB4q+uHrEdqgrUPesiu9EiC28i42LqIR4rjsfy03daAxPI6hHIaJpTop
	RjMingZlkxr/xWKROQ3R0MLtSoP68oPpOOuFgJY1gUk6yD4aX7W68W8LtnbxFig4pTmDNsOa3cI
	VyKV9vCaLzwcIN2xDKIbULqSawHU2u7qbwuY2NX9dnMlioUIE6xfjrr2c6c4gMeZ3
X-Gm-Gg: AZFdTZe/VYFuOZ1eGFPxS957xlP1evHOcViCGMJi7jvLC8LmNUitqJF29vP2AsCAA8g
	bszCXNpYxFa/poM2Kf3hvBoef60wkzZCf1xMNmTFLsFqq+hb6Aen8LHnpwtAoOdX/eqHpKC3EFG
	+0hAfYVCic0kdS7lIvKwGUxhQ8ZH9BmrhATIbzdYZqIj+Kp/TGVAM3qzouHzN2GkjGgjqy/MB4O
	bomjP+2qeyZWVmss1Jmw60/cXe9oAlGAJUyG2G8RgLnLc89YCN6DRffcm8PFSU8Z6QYEpqjGWrp
	SqsClzNL3kK3FTYl1Jxrt0XymXH5kH1kVgXxFEWqQGsgyieRVOD15YrY+QBEfA/0+zE2+r6GCfD
	uj+/nKJGjdbtRmS3Rp0IHXcLJ8Jg+q2H1HH4VvMHHnBf8Ph8wq/Eb8WiD4Qsh5hG9RS4J5efJm0
	oi83fkNg==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234730e0c.3.1797415345709;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234722e0c.3.1797415345264;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm65203166b.61.2026.12.16.02.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:24 -0800 (PST)
Message-ID: <7b957238-05da-42ba-831f-85abbf09cdf3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:19 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2261b2 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=q-W_fpxK4JZfnsOTfVgA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: BC27_sZ9dH0qdKik4z6907AJdiz47XJW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX1k6/7pj5QG+b
 mw/gI79IKVaMYE6Uv4RnqCuzKC6J5PrFrSA8DMOg+yLH6De6EBkWAR8oh8mNTK8x/51NIahf4vD
 9qmWtCrslmyVQtQMGYmsSwegSqgUcqk=
X-Proofpoint-ORIG-GUID: BC27_sZ9dH0qdKik4z6907AJdiz47XJW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXw4rRTIHII8Q3
 80Fz7mAxxpTBSKR5K5zUfDh7X0Je0Sz3NTaFcbIGwm54hhzRQW8Kup/a0BwRmR6Cg210TBJ0Byh
 Uwot5yQ9kz/g/Wggz52i+NwvOyY5XH7LfzuAxyjVy84lQVz0TsErDF4lJGozuMr5tM2jRG8YDUz
 WV9HmhV7FAbKfMmgmUp1aoFw6SvLQV7bZCh1DogT48IgySjht03P9JXhvdjcCcVA0Mq7gLnoJqq
 BksC3xs1ruNgSu77MYBM8NQ80JEUoXwVNRTHO4R2rfnUvhZtU04jrL4ZF8R2alabkARZ/t1nRcR
 /rI7kJLKaypqCrudybdqBLLC0r7okCHAGtRJBC9qq7y0XxJ3Ri+bORQKyYrrrjPe/voayOpmPpt
 k/Yz2DcgJl0XU6HhVPj72cQxpSfDCSjF2Xg2ii2TTvzS6jwQi0ALX9G1gOWR4XaG2zKO/eWbW9/
 DCA29I+S8WmCl/HFs5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The MSM8974 HSIC USB host - a third Chipidea controller with a
> dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> described, leaving boards with HSIC-attached hubs or modems without
> upstream support.
> 
> Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> inside the ulpi subnode. The controller requires the VDDCX corner at
> nominal or above while operating, as voted by the vendor HSIC host
> driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
> up to the CX rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
