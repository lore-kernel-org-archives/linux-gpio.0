Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241736;
	b=vSuqs53PDvoyLoN4Yke1D1Iw3s8uzvow3q3ELUKvrAc9igTC8mydbtbNWAt8dIiRNluK
	 zYLa0w0YL1KhONqkFqdwkIxdBOhOLupHlQZHzsd3KF9bT1bxwbqKaERgblueZ44m0byZa
	 ABhyPWyNQFrtaMNdzaOVgMK8FUzbdOSehj+su7wPTpELwgcGgs/zpWA6XhYBFEGnjB7Ft
	 t9Dyl4P7TMEUuIQDad/Y9YtQi1UiTfNuodUYJ51arpuFd25xT94K57msxBxO3fCY0ffg9
	 J7DReLOowx43QxjnfT74DooZWUxYAH+U5Dnx/cY5fB5XV5N0q6hFtAa33MQi7/IJ9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
	b=sHIWr/x5Pe/Ry0mT+RAXbjjLuRzwDlNrqOLsowVYIS3SkXM7hwUWWhF0caxZMF2bWQSF
	 yrlXdiOxmprpFHNCpLYmDmKfiHObdqIhq1nkRIWd287ABrjDBsu8U9RS+eyLZcOAWpnr9
	 /ND6PqMvLV2YsgK4ywVrTjI1QRpBioqF/UCy2q3EOXd+fYZuheY792QzvV+wRyBS8TFoA
	 LAC/Nq9jg50wknK0aXB1u4U6L78bCg+mzTjHSkNDett4mYDnr+/Dun7HE5tzE+wrwvAcT
	 epH5R9g006dpxFHmvv+0CKBpQoPfYg36N7pVw+5F7vHLRPIARdNSak7alIcDIKe3hVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B011606A33B
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B011606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oL8j3893113
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=; b=T4Q9AEFtbyJlAzgq
	s4JuRqZedzH8ZIXcoDT3oCkJYsZ99HmNZX1xJaOP9eSq8vXe89wP/Dyp6tY1rY+x
	mcqrc7CN99o6Z2rSu5ma4ca9z2yGHCQ9kw84bdidn9/TxJgBERRt39LIdIVI9I2S
	1IKYxYjUI3AZhXE4KhadN0Z+87kntBPDVDr/c4fLD7o6uBymrJYdJhI4sHzzkLrl
	qR1jTt0hSHRtM88+kNGBIwqtpFPk0ZoZZjRbxh8/1dQEb1jKWezriwgIXV7GAX6F
	6npF0k0b0md9TF6dvcpmOPf1e94VA7p78pom5dq54f/nh2HEBy6EvKuhwRgKaxN/
	jyKq+Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g810-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso4967321cf.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 01:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241734; x=1797846534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=iKt3OgQLl5dJiV/i0uDtGl1m9utM8WQaz4ECWlUHDOphN0mxCgomBNFFDKtrifuCSK
         WLY+mQlBYzqBt7yM492PJpGSEnxzY1/J6nvzKzqMromqBYfNC9/hwNTg4Ac6wAYee0qT
         gzuLEJcck0wdLfd5ola7NVTEkXMMIKBxW+EdClik1iNFj+VpFuHxSaXGjnDoc/oxgmHD
         2G/RMUILWcRYFcrthdkK6el1KPT4Z5OUX+sRY3zfNtXqm28D48ih3i4g7EXBCYsMFUkb
         ssIimz5+FphjV3y6vsI+1CpYIEeku1kIo9nvl7WEFDx4DlimJIryIcHNygx3zu/TDUGi
         IHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241734; x=1797846534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=YTrf4EE26Stdn+4bSu64m1OJ6yj9Nb9SLoWDVMz82/4nymy+6mV3+oAL/qDPJ6i+/Z
         G3ucvm41mAGf6xBJ7DOFZWTwT83xmjqNXm9aRWJIUwtgBx+vWyyjd3npPh8KU5QNdDWI
         vMKnWVocFuuqP6mjJSx1jfn5qHZ/Ak4f13imLd3pO4BepQBIHO+U3eNEaC3oBdGpNuL4
         ezqvzZ+zvkggycatkiSsDsT3QpR3ZkzED1STqyuuJ/5v1WmYAycQqUP3STotXwLEo/sz
         9DmMyhNQLCvCbaiyVtOrPIj1sLsMAFppZR5jf4YngmIrY/6W12XV8XrimLQRdxCAHpLy
         VoRA==
X-Forwarded-Encrypted: i=1; AL+hErHBR938U0+u1ZrI4o8bMtv3rObZHLB6OKHk8s8e+dvLQMCT4637ZknsFXEO9d7MuCIH+vPQWw/xDwWy@vger.kernel.org
X-Gm-Message-State: APuU4Z/t8BdtFu7TArL06vbRTJ2u/cE/IjNEnyBmwTrKnt+RlPILuvPL
	SPRhlCEFWmC5Ktbej64V/Od3b/nUssF/JxEzOIu+XlOgFYGYXYMwd+B3z3zimdUp+x3Nt1nSIpJ
	KBykyqhCxFKLhkS/ZJjhMhG4Hg1CUaaEhaOrV1oCf1gXfO4sv4T9hzMD8EehOJebG
X-Gm-Gg: AZFdTZeryHlorja/Rmnj3Ffh2CV+EPU6sJzAjx64ewj/mhPP5HXFugSVA4IgCeLuVcF
	4hyrUxZVGs+WORe33KCbfW7VM3togBIxwwElb63Az7Z4uIryHO8BLYg/m7HCApelIPQP4jS0epg
	/cDfjljeFvRuhn0rgx9j9CLGWUspPHymdtSYnWt8TGYlkC6Inpk26tnwp0MTwsdaRE7GewiLDY/
	aqXncJuUTCSIjioh9glBG/MzVozLiLW/D5kHzowGj507xblGArRhGPtdhFHFrFF4Q6FilLJwVZH
	cyxEzLHtljPWZhbxxHlqRsQN8Mq3jQQPcyl6vFp6SOlRH45OlI5IerpWZrvxMrnx2zoQFrtD6cF
	mXyqSx5b8TUtnbW9ML2SIbHLJBLlSlWV0uplIZryprT2jwko1Wcop23l4/CH2IOnjWW3dzpHFEM
	a/swSfVCw=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210551cf.1.1797241734218;
        Mon, 14 Dec 2026 01:48:54 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210281cf.1.1797241733757;
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b681esm153475066b.53.2026.12.14.01.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Message-ID: <57f4ac2b-fbf3-4288-adb1-4950470956f0@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:48:51 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in>
 <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbb87 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=YIRO4eJe_6PGzu_dSmoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: mTudtpPg-v5bntSpvm7_AFwS2VjT4tdu
X-Proofpoint-GUID: mTudtpPg-v5bntSpvm7_AFwS2VjT4tdu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXzp/ODb6IcUYA
 n2MJlZAWfMr3mX+h6ibkFZc+lczhjU+EwC/gvdb+rfVYVJENHPVVeNc+flt8rME8+7rXoFkdmOm
 nu6CxXPXme4ma6NGPre+2My7Qcx0DX2tsIQuoubPWlEhfzUkLISxujuPwtXZMcigHOboH/MOBi9
 rjTv9nfQhvLcjq6hXlitedudKbvK+ALrTWXt0oUKl24HbrE1leZE73XKD00aC/qXuSa7+55t3xe
 ql6n0UQSxRlFHngiGskHqfr1lRnGg/6Uz1nHuRgiT+ov946B1oiZL4wpVjrJypePygPxyCeKlW2
 aPPmp4H1osnTKLKeERRz75wsIjI3ysnj9Gpt1lFDzN3xg9GtI+KX+ddB8Zr3v2SWvFUhlAGwrJ0
 aHp1izPy9xnvahSHmSW9dzqcQorpfsL815skVs5+bBN2vlcAISDzhPQkElD+iMgAJlafSUAp1e+
 rMIBUMZsdfj8zLrImEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX0oOXGHqrUO3Y
 TgC9kdNNwghGwEfdDLsP3TLtb0dIfQjcAl+Ev9Qr28OaYwXiRqGVfsDbNLwuE0xn3vJmweQK9gs
 yGuM9w/BYliFoEkZeceGxxEHJBFmkhE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140038



On 14-Dec-26 08:06, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Feedback from my doc-reading LLM regarding missing funcs:

+-------------+--------------------------+---------------+
| Function    | GPIO route               | Mux slot      |
+-------------+--------------------------+---------------+
| rffe        | 101-110 (rffe0-4 pairs)  | 1             |
| grfc        | 100:grfc12; 101-112:     | 2 for 100-112 |
|             | grfc0-11; 113:grfc0_mira | 1 for 113     |
| gp_pdm_mira | 19, 20, 21               | 5, 3, 3       |
| gp_pdm_mirb | 43, 44, 45               | 3, 2, 2       |
| gp_mn       | 22                       | 3             |
+-------------+--------------------------+---------------+

Konrad
