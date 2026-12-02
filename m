Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204905;
	b=ER0zZ6eYZCGgWfLNyFBOfTXNHhuBRpYc+Ficm5qKjqtRf6UYVE5XoNfcX4PgBPd0gIsL
	 hlZAWB1F+n8VOZ7N9yfXaPeChKSB8I1CMH5d0jbNWONN/HLnxrqtRO6hAzRYseAcFm69v
	 Ya/cl+z6l9o44QYwQU7KIHZK05OQuv4BcmTzT3SwZPc0ItGZX6P3TvS2Y9c4mmNwMQJKV
	 9HKHNA6ZHWuP0te2/hZY+6E7hPI9sqrIKyBOrbOjl3Td+3YX3qK18psyuWfXhonwBGkhg
	 Iq6KuVfmd3uisvIXnUKIZAQu03z3CMAX3eA3BuezyDUKCoaJo/VmslulWd6/4hBKI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
	b=uyhJkBPxdN3Fmri3rJZvinV8kxK134aTeN0LzgRx4bLmdWxFKp6TDg3PX8TXc5I1QIYr
	 iVZ0cd47lwYO5zjos8SfJTm8Nojotd3O2HvDU8xG6S6ZhAiDhf2qBMQB5KT67hNHziNim
	 PgqY302pLATLOF13t4yKWaqYmmpsG8ATFx344mii9ZFqfb0MB1sKP+SAfh+airBUbF32O
	 /n/79UEWKBnmZltile0tWD7G1d9ab5wRgVn6q1tJWa6lVFJuNignhA9pMjqjft2dEk9rI
	 3g1jDyBJXNq+AC8CaEk0zWOiLQBMBwjY59T1/XSwME2kM0Nkq8/WNlgvNAn5WVMVFog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLMD5ebQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ENdZQHV3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FCA606A323
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 09:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FCA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLMD5ebQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ENdZQHV3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAoB854845
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 09:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=; b=iLMD5ebQZUF2ePTE
	U0tN2ZQrxm0GGhzuyvtPD5VFVNDLbj5xN63FlKt6yt8Wpr6DYjQylewPAkTaLkY5
	AoMIhwpFuYBUPm5Wqs2xm2p7wLu9OvRcVggVg07FRWNwYgkfGZssGr0KQcDZtmWm
	nTosst7/CwmjUGk+wmBj9PbFIZtcL+6QTatxNeiXHksiCTyZDvnnzG7NPw2igmLE
	Vbb8KbDyPGes68yzGGGDh+X+F3AVt1TL2/EC6gOx6N59eswnpbahhYVDgz9CMK3g
	QmequQs4LvgOU/cSmDwmcbtWZeN7c/L0MGkvrViaIXbn3rykRbuion3tfABRbd9w
	riKIYg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyayvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 09:48:24 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92110774491so12915886d6.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 01:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204903; x=1796809703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
        b=ENdZQHV3eWeTUathDlMZ6wYB92PGNu9K+vioY0AUYkgwtnZfmzkqQ41+u/ajm/QLc9
         xwYmoQbh9rAd0P94QEYqIUVNlVnZWmdiBROSmwnuhcD1/k6ZHMpJF2DsdkMKC0SKhuCM
         5+3Uuysqa+13T6CI58Fm7HYqT0yTjvLncbeHmv6kcfr0b6pAuMOKSePlMr9MR0n279Ha
         nE6Gj7Ufzh4roTG0/x/IXLDlUzwN7Q1Sq1nR1ez+kGuGky5lcqStvimwiS6OUVqD51F5
         sfzaYbDRFGof+Mpjzmqyg7/T8gGvlnJErDTE1tYmiljuC75s/tJF+dklHuzPjsKNUm59
         ZNGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204903; x=1796809703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
        b=za6z2FIxCvSx4Pvq64DlyRRFfSL3HVodTz8bW/NjSfm1hwVPQXwbb1Ed4MXwagSiRr
         QT2EHAys5lTMGWFlOB7sA2lsCoHT1HahRZbRM0PKYXq0TB18A0y2TbPYHSjr/emoc+yu
         MftJ1JiN05Jqzl7b63RXykiXkxG4oy07vzHN1hlycH9i4Asd948TcB+Grd2U0vhByKhX
         JAbHewD6lPi1Q8ryHuACvVVRSWt9clCb3Ied4p6HnbOYEgd3cRy0pcsACsceh9Bn20zA
         8ovJk5ZiHyLRy1sj15YrJo+Bg9Xk1OE461yhy60Fo2BYrY7xR3axsdyD2ZMwJG6lDoQP
         JlVQ==
X-Forwarded-Encrypted: i=1; AL+hErH3/q4QTEVEDDJ7DCmGboFXmlkxYx55ymfjgO3r1J/xEHID6QbCkojLVWpOA414/V9rXGpcoycBrt53@vger.kernel.org
X-Gm-Message-State: APuU4Z/RZyE28+q7PHnD4U4UVXcWGjuKcOYvaYEQuMlD2Mcdv+fTTFvQ
	6Ux3ITZro2Xr7xgLWCmTvL50hVJhVabG13qFvc3jLPl5slz80tlL5z09WGqTcDQ9OW0gHd0Jsw/
	ewfwElUhjRV6dPFzScH0UdimzuI2NFrlUdo25MU9bUvsJpw6SKQfPEaWNl+5X5PcO
X-Gm-Gg: AZFdTZdDqZBbwdVTKL2h/PBGnGFPASnhjupTRuYyzLPhZYAvUKVFgHRmhrpzL+zzOCz
	H4wEF6boaCtfVT8KctEnqBqKh26m6Ijctb2K94tUUGMmXg1hEWOCkxoddgR4uFekrs/XyP4B2rG
	wvfHtxbJc6KBB1PM0FpK10pgrbQsgODsNqPgaSQqKgpH6YCOrtpc2yR+uLdQZMDr+vvSlqzgoRB
	0O+zEmqAXGlQGldGr1wDpoo9X/tp0zzTpRlIezwLgk81O/CnfLruvbRqHNvyBTInrFTPqG+DWbe
	233SnDsf+HrsF7RiQNTv/j4o8wAU6zfdGO7NBPna1uLhqueUzHpMqaE+zuP+vo5gsygbZOifYCF
	Lk4CJqHn8Wo7zuDiLBYg3nFCcIX6Yfucj/KoZYIQGPpahmSaaH/gHAfMtjJ1lWwgJR+f56g==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589312696d6.1.1796204903256;
        Wed, 02 Dec 2026 01:48:23 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589312176d6.1.1796204902764;
        Wed, 02 Dec 2026 01:48:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:22 -0800 (PST)
Message-ID: <bfd2592f-e52b-4480-a6f5-938f8980be4c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:19 +0100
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
Subject: Re: [PATCH 8/8] pinctrl: qcom: eliza: Add gp_mn pin function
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
 <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fe968 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RLq5PtnDn8t8wfp7-wMA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXwBKw1em1NcqG
 sFrD0+DGB1lTNfjM2mrOqkYdcL73b78id3altorQKujaIyfrn9Ivw4Y3Uw+oeI/ZmH4cj1Iemf2
 GDZIAZ6B6n6PgBdp7Vhdt86Er/CtiiU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX8ip93E0u6Y5c
 z6eUFS7ajBqdaHYyh+gotAoigiP4v+X266mQ9vMLXXnEGzZambuOE5fvvoxRUwCuTanUegDbyEO
 jO7nmFkc3xiQ5KHXg7KybijKkVqqvVaSHz205IklFV8CnVxiFFVW6szVRl5KJTC0D7p1gBVkMFY
 Csdj4JoGCCO7yNaDC42YHdPonGG3uS93wYsnoaKriAOVfL9ZU866EcUZqH2RFzmRBmz46CzegQB
 gDifdJT19wFz2WztJ98opp4/IyaclOL9nw9yHEjWq6OtgrNJgtn3PCAU7ZzmhsDG5iRsV9RJlF4
 pvyT2iZ7IT6kfx/SsXV4APpdiFZTuD6YVRYrRqFo4ZC6m56p5yGJuXyZZ1Qxl32tOKCqBS9WnAW
 XhrBfVkcvwZoFHfSfllJALapIme+3je52AVp6x15bbJvG4jZTlo6UHqy9YuXZ0yUQd+WsyBasAi
 tBsaj5ZfU04mkCOhWAw==
X-Proofpoint-ORIG-GUID: _815uGMhdHaipirTtn1kHhQ2jX6i5fEh
X-Proofpoint-GUID: _815uGMhdHaipirTtn1kHhQ2jX6i5fEh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio18 (mux selector 4) on the Qualcomm Eliza SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
