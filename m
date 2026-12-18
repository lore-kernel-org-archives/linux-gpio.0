Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590213;
	b=uuYx2YoBeRQmp5/whqRGjFBtEUzz975sCkUzduT8N0dHwAwF7ooZQ0mpPmXoyR4ho5X1
	 fROqdv6l50ciroTjBE7oLwXYyCJsee5RGL8tDPe/e4qe6T90rsQKVSc/NdjHQ7ciM0V23
	 QY5p3pszRNunmeDjzIqHBM20OhgEv3uGbxTXFE0GUm0iAtMIy3HBYpm3QHVp6YpKqDZj8
	 p3zGkULzxdQAwLJAabyHAEW0hyUD9AhJzrA0C+Xh8GQCwLJg7o5iVNcDoy872revBDz7T
	 BRW+Fsl3w8L/JgCgSZ4jZLcM/LLuhzRBzB7RRfiFiS83VMwFIGK8OpygYHBhDSlqlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
	b=vtY9IwnmoYHBiFslVlAr8V3L/TR1tDOqX5jfSMmkbg2GReHDG59gW+kFUrJ74GUoU1A6
	 bmquf5Q9uSjTQWntxg/mnbdcNjqfj5bkQJ0M42ihCaGEfeued5krH/wNHBFxu8O1BN8lO
	 q2XVaaQc/W1+AhiwY2ZeSxKW0f8q5I1YBInQtIjel53NsT3pCb7irk6jbWZu/hEz1ScfE
	 d16CNV36H+3AAzUpa7pK0VcLEWSDWvs7EBQPVVJU+23tGJZYbhnIBBm79D0qEK+ryAlnD
	 Z3QI9c8yx+8CbmRtF3MD46EI6L6BiF1Hir6AUNqxg2RCOMyyh6m0xjhXoRUSzDKItag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxBPNeGf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D51606A32F
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxBPNeGf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFsb2853766
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=; b=gL6ii1Wrjvpa1uJ1
	42ZufLphdJ6YUoik71NUMHTOcCyNaAYdbNFhhktL/uaougB5I+IyiQnaAAOlHEGd
	J83fzLGNutPwoz4F+K2DKAGkfZdl/aQZgIkXZOffnJ9vts6JdOmtJyxEW5zby4wE
	KZFTq+EXqygg7zXjiZq07DB8hEyytEFtg480Aon3ZfyM/vr758tsY4VuUmbaiGat
	pFUNVn0Go9SsmjIqwabiWQc7zieN6MfWYNnWsG2eqhYW+4aL2zSXQkVt9G8+60+q
	Y3xgrEN2dPqLIIXInPw+PUAJrdyskfnpd7kZBImzs5lK3Bf6rLr4Qh9JJMnvIVOP
	AP1sGA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb90my-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so3661951cf.2
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 02:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590211; x=1798195011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=SxBPNeGfy866pM3DQGv0RXquNieO4cGHTvQFcTlaakvA4ETglfxj/9rxkbqPHme6yd
         p1omY0GhzDpq7FfJw3UMQNAvMAnfZE+yb0vGAt4ZBsPWEs4TfWgnfCDxV1geCZFWuJaU
         kDlKC6blTp7zIFo+jMVsji5naWrfL82kHYERQOyDnT8wVVqjoohPY5VDxjFfSleYxokX
         aCdHkOazG+4UkfIo8mivFJEaeXq0ZGyYx8+ykkio9XIuPDe+UaEt98cRtRtw7zs9Zq2B
         NTV8hs9DNyGlRbo2VPnmZHeNjWS3BkwWB73sPObY1eR6Gvp4nPKwfYmgQlFOxpy1FgxS
         9MYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590211; x=1798195011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=0bMVmPWkoSE8V+HD79zkzCAlIdJaqv/irEh54uGn6qJjjzGyh4saOd7AeyBZQdCPwG
         80EkugMbFAh4vXLuqXNLT8qViDSAsbDsKJdqVgkSUdxAyt+ZuZv1uf609LlcxRubGIO1
         TMKKw3cqFo/w/0L5raDRnZkTIg+bQhhD9WjK0IcV7CNYBsGzfa4nMQ/Ryu3Y0rb63W9Z
         KTFiw4VfhO9c4MY//mb0iu8Q+qZu174Tg/airBNLxT2Gt10SJxX9fq/qH+nkS+5tRv1m
         hMvlsST4fT/i7QAlhIlZXql2/5IDIEc17OvP6uFfMi82eFs0KyqsMBLkC0weCMYVeD/J
         4lCw==
X-Forwarded-Encrypted: i=1; AL+hErFGX9nQ/yf9JPtJyTd996e210LhMMLyHmPaQgoKIFm9KbCyT1oXod/KSHOpGr0cmEbaeOouRYVA7P4a@vger.kernel.org
X-Gm-Message-State: AB4q+uE5PGhM+H5+fk+fP7DULkZsnN9aCKBmj0Oz9A4zsFY/z5h9W0D0
	9pSC0f/PGz08E+ViFrjKX5EHEQ5crWWEA3KZh91hBukEXVJYNV6JSgicd9rnSjj1r6bbTwOkJ8O
	r09FDHsxthJ275CbB3/MIHVthF6XGPlQYzoVkit/XP6/KkMaj6E1o9TUEombY1/dF
X-Gm-Gg: AZFdTZd/UYbGJ0E/WpBo1dDPUnMKo+h2weJWtm91pnbRMF7vcBrJv82/le060iSzl54
	DfiOeGmDB0GWOc8tf2x4mMbCWUekYB0L36Jks9HMBUIxCVoZmoFARIWepcaL73o0dGJETeUgBLJ
	ZbyF5JCj5EFjPr6F+h8blLwzUhvMXRRVrJ/gugG1i7kTbCmLRF7Nt2vaKIIsmGejrjX1C4nlx/u
	8QScca6QXSWrCqyWrssHE7/N21mDj/rBuR2PSQglvlqfTdK8w9kLSA11arhdCSANbQoaHeHtOlc
	wAeThS/RNkk8l5JpSjcL+w0QTAzw0mSF94DxDJTXeAeZJXr9ssnTOMl7vmsZrGmmqnc+VqfRVUV
	SyYEvKyQGgPuy72R1GpeYA7NNllSrRolIzIFqVjmVdyn5tjdRQ2wFUOLfoqyNu4ltplfi0MYxeN
	GBJ3a1X1qZzhtn3cS8gA==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76403041cf.2.1797590210608;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76402741cf.2.1797590210163;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm259616766b.18.2026.12.18.02.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:36:49 -0800 (PST)
Message-ID: <2d891a52-5092-464f-8edc-d32e3ccd2228@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:36:47 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe>
 <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7DwbSOv3HtuErM5lGpLeO3uEa0G6E0Vv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX2NWqSOCKVnhE
 Co5eOBOva3XU8xzl1mJZ3EHEfRPpAYq3P0WoLskssmPqxOvEA2SGIMbpXf7dygU6AS1gHS+EgVu
 x1VvMtMiGRD62FogyjidOUsENyVdeeg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfXzSsFdSU6I2eh
 prECOhdrU49NzNLrdMzLT77FD1dfIOUGqblRtRj8A7gVeosvdEZyHAcIdwdj1OZJYuAvpb9S1M2
 TYeWz5RvK12Z93nsT8luUOuwlQiWK/gbOp2jwo0jIf0Rq7E6/iiyaVSHCc79z70ucVc42ueAlxd
 IvoVFE9nYUNGle3TDw8TXTV7B0lrGgfK76fJ/6yutgSGyzmg2Ypy6LHUwwUy9I81aIlQDDdv86V
 6O2ADDjayK+pIvWK6mw7YnMGdG25nZF5DsCseLxgKx0icWN1uO+2aGc2qdzq69r3dqEybnQbNcr
 Bbu4B33AvB+dfaoFP/SZ7YJsRwQkI/JRp/pcd9dd03PtZrqSzcB+IJB2WAMJlQiIPWePfR4R+QB
 O8vlfvBvF2FJ6Ms5HB27psKCbTlB1+DgtXLvgUM6yooSHSa1DFP1cLb8+7/7lGpEC5dLAJM9m+q
 Jw+gf4/j2z1S+x3FX9w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250cc4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=1w543XZNT9zSpPk5rH8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 7DwbSOv3HtuErM5lGpLeO3uEa0G6E0Vv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042



On 18-Dec-26 10:23, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

[...]


> +	[44] = PINGROUP(44, cci, cci_async_in0, _, phase_flag, cri_trng,
> +			qdss_gpio, _, _, _, _, _),
> +	[45] = PINGROUP(45, cci, _, gcc_gp1_clk, cri_trng, qdss_gpio, _,
> +			_, _, _, _, _),
> +	[46] = PINGROUP(46, cci, dbg_out_clk, cri_trng, qdss_gpio, _, _, _,
> +			_, _, _, _),
> +	[47] = PINGROUP(47, cci, _, phase_flag, atest_char, _, _, _, _, _,
> +			_, _),

These should be "cci_timer"

Konrad
