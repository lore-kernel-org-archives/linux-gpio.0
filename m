Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213900;
	b=n86uY75BXJhv5xOJbc8S7mfughhvHCFDVB6pZy+TbtjYzUvh7qS9NlXGksoWYoVlXGa/
	 m/4a8b06F5sb/qGPVHCFPTI2yVA+BlwE55/hHDMkvAmaiteTfwckQ0VIzRt98GedxfKe2
	 7QSonFRY5q8fPSX4XI7NG00qrSQ6eqltdTIkDugPmBEhexHB/L9T8ss+ncDi5i3J8zFua
	 O0XCit6JgxTnuXzSsMOs2DJzYE9cahKVYiNnsdQcYABcyXWPq4U4Lvi9JZEzY9knQN0/+
	 Cxii4CR5EBdikLz+NBUxwB8to98ltYblMk0D0bqQ4YVAB6vbSEgpFbKfB+tgyLuOczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
	b=oqRviUbpVmjT0Hr48ouHYOl7pR08Xp/IRgnM18orz6qXA8dMDwdl+xMKVlyjAi3rJ6QR
	 uWi3f9nSXAWVvGhEElPCQoXqh7QqDfyePNKju7LhuzwltIucc2d3BE2lShAb9hfRaoKUf
	 Ns38Y6q9lzqH/VFx6y5ChNI46eHMv0jAGnf5Vdt6OgiyyJEaQU24GGNSWCIYod/L9g7WM
	 YGL5Ojg+hPMHf2BmLX8FMRPhIZe9ceCwgSL+k0HH4k8El2JXanzQmDHb/eXDQUVoT4ZiI
	 6W+ii8g2fwBrdzPnr0zZsSLnrrlulTn1zNS9Kp/XxEzmVxy7e+yF4WzO+nhR9k3cTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FBF606A327
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 12:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FBF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BrIsS3684733
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 12:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=; b=afZIfq47ATvGk0KH
	dGsZLVBfSbagyLck7jCEfh3mlTZ43Y9jzL5sTge7UElS0TON9nb+g/vpeW1VDW3q
	mPob/GKC6AWMFmvEiSCQ3gvWaETgMCfH4x2bvjMLCxFYPbtyn/qJAvdp6PZFkJLw
	uZbrSTqcGX/3z3jNbyzk8VvFKYP9dN6BSF2ar7qC/cchHlS5kFRX0Vl2g/e/JSkD
	FDI8bSQVBstK/uvxj4q3GfL7N2TvZJvUA65XrFLdbHC/xKtPt/5qQHW6+rOt3ITk
	SZylLI3NjSgqP7Mv6Ln7y+3syaq9Eyk3wuREqy1k+TqG4yPAMxJOSHljfxHE7vgG
	zz+9JA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bgyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 12:18:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso110223185a.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 04:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213898; x=1796818698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=kJWAsdh71CysEjoG+eIS7jqYntUAVGVmBxXWqTh/xKCsclAtWvcACDw0yOeRmaHzc0
         I7jKVIusIb6fwSxIMRrEncPoZ79eePd830bu6hmdy5sl2QQMOHXlmO+5rkdgLam/6oBA
         qBWJiRndRYas+aD/QW8GwcCQmWGm8cRCTgV7wK10nT6Fi1T3txuzakvohhPqaUGz4TAT
         upxJwfxezuRnJxbbR2b8a6ivlIDlm6tba+0Dsi7rf4s3zbuYvHnhT7etN7tsb4VRmDm/
         ymLG5mGzoeYnexf5tLQGBvZMo8+UYaUZu7fHO/LfcWsekxJq6yE1PiNju+74GpHDjU/+
         K/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213898; x=1796818698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=QREBul4qiFFeXpfmaBJJorFPRdPNtFut9nGK5UrR3u+rm/cTFMPCnCH7CTaUsItT8b
         jNFuwAUm1dOhUraN+VJYtRHvpCbvLG8N/frUopaiF3zUtJxBNwoX8qC/VkyjKslVJMwV
         upaUF8Ac718qt6NN2tVUzYAHL8quLg4dAJBAyDXjnkelEEVJ4Xa0MebbSNuUvPjvz7ku
         mNGUoZiYxn4QiGSEjGrfiTXvVKII0gmIhyrLo5gDj9lppGR+KUqGIJiafkmF+tgcPWkW
         aq1EzP8lGwxXg612O+lpSpX77ljlxQ7D4vl5H8q7PWQVYbE5KwqyjVAJXsCLc1Rskmz/
         iX7Q==
X-Forwarded-Encrypted: i=1; AL+hErE+cjD1urgX7mAmTs4+LvluykKNoLvtjySfaLuJdJsuSYOx/ZPQLtJ/dGsUeJfO6gsYt+OTgHn6/8N+@vger.kernel.org
X-Gm-Message-State: APuU4Z9lR90Vzu7OR4eOEy9/zZbdweojuCyjNdHYH34RBvXunJEyeO47
	Q+Oio06WUzhpm7Si2I0Hv9grIcxnO3IaHeRi0ySxd3R3FCuxpLIYKdX4IiWMkXLUGS/iRpbN8ZZ
	ViE4i+JO6pUIVLpEqSo/N465vBp9JzBnpkd9vZUy9GIz1JN1xmoP13V14XZ3AtTD0
X-Gm-Gg: AZFdTZdLqB9FyI79WLuAeb00lhWTticsT05NpRrVn5RuEd8pqC49iiljSLis6I7NxGe
	I7L9cSLvLvbk0edNjkQYxhcu4/QHdnRSlVpcDVoA0+nDRaf7uENPNN48LalGzwR8KGb80bMHP4c
	9V5gvxGl92Ku6J1RXGZgCNbBsEv05NbmhZq+HSyhceXjn99lJknPrjdvi81PXX2p0JDsjSs5zns
	ojLlt3atZLEJH9mKRNpRKZxdNuH9VD/Z2Hn1qF13j+blZUiEl7UihX2VMbO7g5Z5lU0nxzhVRvj
	9NHVwjj5OM9GlhNp+s91lmrlE73wYrKKnXHbHDoIo6vthQCaFtpqr6zQr+Ky5n7LHbxgQeRfeeV
	Fhmfz0b8P6C9qQiFb269ZaA/IJy2ynJsfCO25MwEycf2OZqpcN2Nx03M8yD11zBO0v5Xr+w==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558736385a.4.1796213898234;
        Wed, 02 Dec 2026 04:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558727485a.4.1796213897681;
        Wed, 02 Dec 2026 04:18:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342699366b.23.2026.12.02.04.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:18:16 -0800 (PST)
Message-ID: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:18:11 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wAHCBN4duKjKtqsQk_lI2AeillOH0G3h
X-Proofpoint-ORIG-GUID: wAHCBN4duKjKtqsQk_lI2AeillOH0G3h
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b100c8a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=rkni7ciD8VbCVJYVBPIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX7xGycOpn1k2o
 2SH9YdYZNo2Pkpy+yNOpxIxTqmDFZBDFbSKnk298Ur+JIGeDS/ykvuTVM4JGRqsfZjE3EEgcZrq
 02cbOqGp+JS5N7RxNCrdL3IoGFHtUefuhZ1/TlvFn+/8ij3Ew9cZJyef29NpyjwEKOepUHtntr1
 BYeiP0FceTSzWiJ+FEXKiMYFfcVEqmZfjDD3c8cvIf6BvMcNWfzlvP+G8dolDNe6j+8dYK4cwhZ
 EWaCNCobv/Kg5d87yPU6u4ccpOPc+z+Hnm2sSBgLF5TMly60WEzBpgT0R313jCcefqri9b6/L1h
 dlwZoqUX+ngKgH7H+X961AIe1l5XG3eVMdLbGbzZHOIe56Q12Ys0x5K06XhAeiLGlsUAQkbNTLN
 R9sXswo05hYkt/O1dqon9zb11ChYJ6zj+mqu4ZDhbE552+NlNujIaGakguH3C76aisK5XZiFZZe
 qPDdlI7+VxA3xa9YB0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX0J7bA5BmnBGy
 3fYtqspVzXUxlZOYas6Hd59RWfKu9fSHR4JcWZ+oMBr1cnX4dwIW1cOacyJmRfphwOI28I4R34R
 1i4WHotmg4iR5Opf2omCrhj2wEKyytE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 12/2/26 1:15 PM, Konrad Dybcio wrote:
> On 11/23/26 8:51 PM, Taniya Das wrote:
>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> --- a/drivers/clk/qcom/gcc-shikra.c
>> +++ b/drivers/clk/qcom/gcc-shikra.c
>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>  	},
>>  };
>>  
>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>> +	.reg = 0x20028,
>> +	.shift = 0,
>> +	.width = 4,
> 
> My robot found out that on shikra, the register reference claims the
> field is only 2 bits wide

And on talos

Konrad
