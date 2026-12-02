Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204893;
	b=viAe9DxG33xwe0PUXgzUXNQnFiws58AVawIschsetr0Vl32al3BX3lA/hkM3ASDYKyAZ
	 ePj+O1geZPlpmV3JjGSIaj5A5A2hJq6ri6leFtwUs+jHCpGBO2XynSrM5ZmeHAxzEmDQ+
	 hS1A0hpMi0Ayo6mWko3UaA0sQcwOsBj8kWb3d8SieyLI47gwvk4tfhkvGdNWTyw1jBdxS
	 BUxlnLCZ1bFC8S2x/hE8mm1l1OPRRYkXgm3+xJptIzy6L175cMkhiR3uXsrwqy7yTnj0f
	 06cHjv5F6OBRDnpiOy2ll7EmXZQh+Teuq+3WjN6pchvBekEKFbTGyNEnzeRvT7P9vMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
	b=tbK5qQOSuLLwML49cpEtSKOZwPYBl8t7o8CGIM8K1r2RgDCbiUtakx+9iYs88BZMtX3L
	 NA22Oy98EGVFHR+KlcaPwCjXtdgNymADgwwYLiHKD8Mws5JlT7luPN7B6mLTHf63f/yfw
	 gXx4tFGm/29RnsILXEcHR5CsWbfR3wMBVVOLEUIFuVnfhNYDTAr2F222acOQo6+jb4UgJ
	 /Tchcai+mDsPfLZ1AQRzGdpzB7OzMraQdsi0OSE0CctbWyZS5gC7Yf7+smfmXVZQHO/+i
	 otkjV9N2pVKHxB92+D4cfme7UOgGmFkAPDmUPq7Alb+4UMdABRtKSUAepU513YtPDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7x5zgDI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNYuT7f1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297B2606A329
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 09:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297B2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7x5zgDI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNYuT7f1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3bt3576175
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 09:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=; b=d7x5zgDIZBBufYuc
	OwnEIlwQAdEiZrCr0JIa1LbRkhzw1AoF6FzfZWplluG9vFAgi3fr9wvhAPNS1GJQ
	NDlc50iH42C6TndvxQFlY3dzlBDDhVXnbgvZ8QKwvHqC1Dk4Nn5+5RfhstnUfKE5
	DdPU7moLeJ9CePVv4bpPh9nuL3zfOSrVVaOD5GPZtcmI5Go4pV2XtKA217ghZdM/
	5Q1eWkGZLChy3prFVw4xaIjCxWWetYSTOh4ADzfUWnf5BGG4/AmbExHgzpJTVJqe
	i3Rvhc5v5tnUonck4Y7GldWZiyO/9NvaqbGMNbQhfZ0c4jcHvgn/eQRTLrR8R2nY
	h4eZKQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj391g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 09:48:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so29311701cf.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 01:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204891; x=1796809691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
        b=XNYuT7f1PjIoALOZnj2g4cfnzLEL/RERy+WoDhOyn6iTmJldRu6VtlOlApXT009sQB
         JxWhYysolvWAtwAputyJKUe8WP2WXvtk2JZ/cjBLeyKoqQ/IIvwOA2f/sgMAVc0uhzOB
         3gGZTGI30tcLRNeXpsPsZ4vyFbmy2+yHxGRpQNKE52dZu5iSabWvibBTMKU4tMqW32Q3
         g6UWVdQtYWFSy5WbXtLolzqeL8tM3vKRFGt9JGIDfUzKbv3bQh3+8ncWcBNk1JahSIAQ
         AKdyQeFEJ05+UbnWddnfHf1HySbT5CxbCRzSGqDRN0GFXF7NqiMzITx5ilj7oNWGUyFk
         t/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204891; x=1796809691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
        b=vn6X45oG722t+YF9y6KpLwYlIwdbdu3aDCXeeALgVqUdMT655ATdau/mWqN1JzcLJ+
         vMJ91m1KTAxTF0gbbM5qXLUEoRQOSiLkfV3E5IR950QWWRaLSL3kvbIA5a4w4AvrsD4w
         gDmkuvxq92KUymNuJXJ7EGCOHA2mp0pr+GdBKJEzeNvTVV3BfkbRMT4EcFzqL6z51BIl
         CXlbPm4MQsV5bzdRP0iMiY6qYR4VXNnJCocFrqyjJDggF7kCsZniOnGYeGA4THMmku2u
         z4IMcQaFfi+02LizuxOoNqA05ZVO7XlVVF4PN8mR2RJ7bmgL7vaUFOVW8e28cURDN6X3
         HCmw==
X-Forwarded-Encrypted: i=1; AL+hErH/G93u65HvqmNeiBeDVGuYTKvg1bRB6OVifAbaDMY07ErfcTnVZ6wfLcQlSZdAIae5bt+PGnZXsRyQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/bnrB6n6zwWBIJgafBpJZ9010ei94pxgH/aaIf8tO6lAom2ger
	RH0E2KwFq6IZgqiKywda68xoOPvjsRD7LdwHAzYiZwn5QZddSh1YNTE3EO9bDsT/j8dFP/vZHbv
	VO6HLNu5i0SShAHgiUtnIgsfzZL2MLFbRtO1XFulEY9rttGBq995qQeOc8LRBuOoZ
X-Gm-Gg: AZFdTZfSRWZUkWuAgfcl+DWuq11Yn+o3NUvb7YFsr+bVWqqD9apbXUMST5FsO7x5XAi
	oN6r8vrIFUYGXW6SYf+40rCu2xSLL1uQV2ZK1f485y//snvMFXCYdHFgP0vcovtny8qsb9elKTx
	I4yJSNLOC9GYM9Ec9yRdn7ssUsKWwI8/ap9AKm2CrpWs6tGRVjFDk8m+M7p7FdwnwTwxGi1ev0e
	wdb3yPOTRbD2uN0T5AW69+gYVpVwAuvqYUku9wiDQ+Q2RmHNnK21d7Z4YxapRCEEJHY3/T9dQyR
	+hbtR9VMa5xXSo30CBRPRaf4M0YNouOviyRWJsPuemnPrvptLD1zonk2ORPQVoZhOcKlqwWCdSq
	1eKKV2OEgr0118GivhAO8HfMF08VVkyRWqPUjXlh2PWeBkOnOPQI5dTGtjEuSKL4jHLNKuA==
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr702927351cf.5.1796204891494;
        Wed, 02 Dec 2026 01:48:11 -0800 (PST)
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr702927011cf.5.1796204890989;
        Wed, 02 Dec 2026 01:48:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:10 -0800 (PST)
Message-ID: <db2e6a18-fd18-4ada-836b-31fb5f318a62@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:08 +0100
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
Subject: Re: [PATCH 4/8] pinctrl: qcom: hawi: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fe95c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xDbrD9B8qli-8xHKDEMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: IF7Rk93aka3g8EyYsRvmAgV2z58WXewo
X-Proofpoint-ORIG-GUID: IF7Rk93aka3g8EyYsRvmAgV2z58WXewo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX8SGvXuIfM7xY
 6B+El2uVyirXWM9vPWQpz7+dTSa8kM8uH9lf90XZg42Yiytt3JE0EwNFjFNpQvQjcAO1D/DcMEl
 fENYtHfMIPTLvLFMJ/FleqCfeyjylgQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX3izVcMwlFgZR
 P7txUViuUBTvpsjdP6WN2FYTvHXaUxoUZRGCsEuO+X3GU1hFAXpGQNKr93knVwYSJwT2v1wtySF
 KQuy1bS1QvUoJPSf02mwsn55cdufK1peJ1cVcOW8fypyosVogpysty99ZSgGlvTLLHs++tTY5v7
 CCdbE1O7CND7MZdq2Kfu2AxpB7SQYBDn4aGuSSCSUvZotBHZHoH4Tvvh6exFoh/JEwoFbn/0/LV
 bQ1SawKzbUibtx85vlBJ0BU72xMpOUZUGCG3PT+WWq6+9v8dI9XR/kDQatPwusViZEkRPHJfy/u
 cAp0N47LI1aiNE+xK7Bn8MTBVuxUBRzjR8yZd4UXz0JWkngxkLQQOe2d2qY5o+cNLC+KPinBEBY
 s6Z96zSgoq+8zK2sVY5+xkMrPvoW7VbRGCnQ8160M8aEXceziUlkUCp7VwK5yPArIiW7buA/aea
 Wz9Pj41d1CL6B5Ht5wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 2) on the Qualcomm Hawi SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
