Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204899;
	b=fObv5NMlsJAiOn+Sdy46W6B6rWmv5OwTb/q8wLJKxMIk+SHv9o7nyEx8gLfYIQqc/wYy
	 f+relc9xXBjnnVbRXRKxAd60JWzOmt5ydBnrwzGIBwI09guDz3BSxtsO+xMarU4PL7OIG
	 oh9df+rTzsnCzfRp1KcAmrkblndET1O0agDIK3D8Hqa/XgTyHmJZTjzQfAscS0CEvrO2V
	 W+a45qMtHfOvvDQvSQZIAPiPRm6a1l/8EuB6q2aqqcTR7nSDfsmMFWJH1Pe7f/4oAukBO
	 m+n6fldNDggF81EN75nOapMeQlBi9A0zjAnAOXktRQpDEGrYzE1+znhzB3z5brymwGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
	b=M5FfToz59RFgPjRmDN5zDM8UNmHrBGCnWxcxmNk9/tXY70kSSwo4DVpQPSBrpxe45lFS
	 Jpwvg++K6o0rMpJN1KGk7HuO9GSLJqC72PPxR4tob54Scq5G08IXsIiNL7I6VZdGtscUT
	 OqCqfxxHFYHHjUVhpajDVdipRLHsj3CTLEb1OK782Z3MQz8Yt3klPx4R3/ICF6d+PMcrW
	 7PSwOTsSlO69E57C7cGButO+hdozeg2pxCfvJ99gSX/PlIfs+sjCEJbNhs2U2SaI550CV
	 iuUhJWb7iIe6m13E7rNr3xi1KCgVzsVW44GdEUa4VHig/3yNfJa8b0lfWin++lo+IAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afo42ush;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZt0RG2P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E1A606A329
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 09:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E1A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afo42ush;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZt0RG2P
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGC63829944
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 09:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=; b=afo42ushPpYBgUta
	pgbSfu4zKqiKJGPirdY67F9dT6DTSGJii5QUMA7jzultoQNxjMq0WjS1HjjCkRHr
	uIbWB4xcZwh5S9ItnB8iCm9PIQE5AGZy/devTnmXb6M14C2qA4WBSlwJVdMQ3eGy
	zWFmTtKOR5zCf6PKs27+tj8qPzFy1FqMkju+h6MZGnTcs75Lp7M+LmFWbNSfafqS
	yddpfJvQJrsOb80Sd/bHMNg3s8kfKC/pPeaMAPnih3WJDPD0cXrXQKG6lLUZZp1V
	6uobLBBVjntlUyBWLmx8NIRM+br1TIJzEw/+V6BdCrYeZLTY4HIdSkdVtR2zBBGl
	7+R6XQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jv8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 09:48:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc6fc65ebso15576171cf.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 01:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204897; x=1796809697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
        b=dZt0RG2PRYuM+zQM4X55Dt5u2LnsFt2/HTCGyXQr9JjiPX7jACstS6gtPwmA2TX0MR
         ij27BF+kyBdl++Lu6FWIDf1bDYFSjtvrP1h3rQNAMOyqHl6IlZceNrxb5Ddmv3mVnCs/
         kbRPEskTr1pG5ua2UL5/p4vE+mYu4oASLM1mwtmQOE+gxyb8VCTSocR0OL90qnz7R6Do
         k9v0sQnHgCa2vUeTPEMGolEhfmsdJP7UPEQtGWDso32OXG+TSNpedalEB9GRKo8cKX/y
         nx9nAGr1wfZUqys0fWpjCRK5qvqjUz+3EIGSKOI7A9TH4BOmtmA3QYg+DDFKlm6YcG58
         sXHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204897; x=1796809697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
        b=cskO1mvMKmPEDKfeDWQlz8b8i3i71+GJkF9QuUX+9nE8b/msBEaf7mXKDHR2he+zHg
         X14ik5h4u//Q79euzhkshxaZG4td7hps6DSlo8lhfYxyyOECt4PJ7WzhN31rHsvBpkX8
         L+X/haxW1PYgA5PzMosmybtcguWaigpHRk7SCfUPOutAYK6qJ8yRJcG6rAbCwtWftkRd
         /IIkUQLlqIR2FTXGazqxzVlr8f41q/543ikcYpJtQQx/VKq09izdP170bZwPyv6TEH/N
         FhtjPlRgpuK1v27E1VZkCgpnRWymzmE5hL5Qq4JSvTUK4gVhbwfdTz3bYJaPdkRXvV1f
         SAgg==
X-Forwarded-Encrypted: i=1; AL+hErEUW7zs9fPbA/gcG1isYQoIKo7X6bizLmsqyQKQS2Mzkt+aZRztG/bC8+UC3m7StyLJ59wCTSP7TmRv@vger.kernel.org
X-Gm-Message-State: APuU4Z/KFl5ntzlonSZ6joHXjG6iiqOpIYwvGiFXb9Dvw5QX5+7J8SEK
	SIh/qYhOVL9/H+IzN1DD6cnGKpM64fuoOYqyu/5ZZW06seNuuWADXNuyWCIhXTjb+WKnnhcnUE3
	TC/r4GSn3v1OslExrucpRM1lFDuyHNtkyfqHj1D6smGDakOPwGvfmpgwPGrUtCVig
X-Gm-Gg: AZFdTZcrM7nSeLuyTmL2wxX0m/wQvtManLse06NKFnQnzW4Wz79ZfF+FD/wcO5M4a6E
	M1mSzlKRnn+VF8pT6RbG9V7+bIGDuXbwMk+8iBqMzOSEYk3DXuCZ2sgUt7X9kEhaj/LFLlDNjwd
	jUuO17wOQ3NV0hwmNKf4bkxktCnbShEawvpgzPz3TojYl2o5c7AK7BG+7QHDfBJIJcCOyDdwoR7
	V85Pd9TDVZUMHDywqpKXgoJwF13IJUeusa3pyayS2/ixGVmf9mLoqUpcoa5otLYfhCW+yF3Ovf9
	jFscOUARO3ENEMymNuTdjfqZMcrkwMVhDJvUelg+eSO+frTqgDNLhU0EvN2s5ojMrVmqPblIady
	RKiZUpMdJfFkJ70SJvepOQNfIhWuR5EH3pwiQv9SWXUXjfsANSOZpXFSBRMBW+sOQyzVENA==
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr977248726d6.2.1796204897522;
        Wed, 02 Dec 2026 01:48:17 -0800 (PST)
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr977248186d6.2.1796204897067;
        Wed, 02 Dec 2026 01:48:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:16 -0800 (PST)
Message-ID: <dd7dd6c4-7989-42df-ba45-59e5ad966ee3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:14 +0100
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
Subject: Re: [PATCH 6/8] pinctrl: qcom: maili: Add gp_mn pin function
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
 <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JsAkXQBPnXBS7gi4y-GW2shNqeS2d3RA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX8/3VPh5WOb5V
 +4ZNoHTz5i9mRQK/YKAjQ/9vzQv61GLUpWCgd59C3bzKkY97mI12yTEqHXRwdJi3H5mgHN/BH94
 C7965P1WXtf8ugeGnZj46KqoxEeW77c=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fe962 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=slVYLcRlSQjKEEHK1cQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: JsAkXQBPnXBS7gi4y-GW2shNqeS2d3RA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX0eWQVIJLmnuz
 k/5xnyVxPLEapgKN1GxPR5YaKcN+9FY1WPuaJvbIxIhzgy2bxTcPW3DN56WXxeUrGZ2KuihdSb/
 rghP439rAkzsdF3QqRWX/WYkHdBtoUlGGUeYQxXmyk4XeJfblYnBXUPkEB4TUBW8IXWuvxpiwfH
 ZhrAaJQ4z/dYgYJg3eYNOCiKeulGo8MVHCgPImACZuYHLoEEa+Yn4Ie2Ow+sYVFHH/1SHWmYrmA
 Z28W9OUlmQr0V1oTb/zHOcrC/6lZESS8ZvYT9nRCwWVq2eS8FVm9BtQbECiihijvbjXOC1erKjk
 8bhNAKfoF3yYGGzXeFpEZTCUESlaZCJ5mRx6cRwL2jdG8tNirbo32EJBV8bMb+/JYfl4YD88bUY
 zlV6OttNAkYAgDcOrHJW7UPKi3EgpaAmBpkVQtcaEtXlhbK1A0GR41HTWueJUQUkqQa1XYYSoyn
 eoj5tC+6gdZWKu61R0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 2) on the Qualcomm Maili SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
