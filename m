Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213738;
	b=isPDUWDCIFkesl3uu2p2xLALpBGkmaRxhAjXOoKLCEZmL56MGMqj/8guFjFOBfukDE4e
	 CBv5Qk1vLLxDtST1DMtUv8jn4a3/5LfPnpQBj1i79gH4EwDBQA1tCNo9fPW/lh6zRHHWx
	 YeqPDZ9KEWpkUWK5oNDP7Nb2b6S/zgFWHv0mXjttZvNgb8quGibA2jqlZ9y5NLfCZtZ5H
	 PcrR7mWyQWgnezpvL+z6BiNhgFCtukKLLT6kgGzIr696+evtjAM3d4+GV5PVuKAGfLs0Q
	 AL/C6bcMEYj7PUp1CSuPT44aAoCByAdTDtVHIjFg0kru7rSCboULMJOa3wB2TuR2puw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
	b=uPmoubsP2cbO0BMljEPtkeQ0FfEIPGpNA3Vb7k6Ux9yQjKP/7cA46FWQ+yRjlgncGM33
	 iVDQlF6uLWojgkKgRxBX+N9q49BBHeogpCyk3+iw+ZmWqhNSU5+kFE4Zbk4bfHwoVOgUH
	 SHrAEqaG1oK9sgW5tY0G4v1D9EqdA7hHN3NtuPupg7eLcyJQwe4NknxUO+o8wlSozty2E
	 zrTkwC2giWNh+M2n+65HtM1c7CuTjwzTppxQmmDoo6Uvkf08Rj5yt6/dcfLKM57kiQewA
	 3X2sDGnmA/lEWc0DCBENUPL5/gDpRoHo/0aMys/24YMVMYhX713uJ2FEmB3mJICdHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F28606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 12:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F28606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmmcO459723
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=; b=Us5G0nWzESAcMilc
	+LbH4zg2p/2T2xyBBBPZg6Sr18x8LvZ2N8MOKRaD6KSr58Nu4Deql2qZo9NGUWnc
	lfOzuDzPkecljmH+CFfz4uOcPDyKxmhd9LL5uIrxEGf4q3s8V1AVmAI4MSpIPPKy
	zbePtnE+s2FxoYI/5Hy5955G6WJ3foQawZhKxMjpYnYb3K96zRgrJs6wq9zASzCY
	qRtbYI8u+az7VZK9kAA7xTxAJMe9nQzDV+5xNcYct38EDnUVpOcUoA0K61W+nlmi
	ikR4EiC8cV2IRnwYyc9HrFNngQDiMWGvPXo7rSjJWba7JJfOzC50DTja00AQIq87
	rTA+Vw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjraf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94964828890so136759885a.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213736; x=1796818536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=L15qFessEfomHV/a2L+H6FfpF3nue7FofOICLrOp+DitayAAlD/ps1q0fudBWwupPW
         LcUD/y17Kyqweb0Exi93DaziKObU3h6/+S+AGD7x7aX9UiVTACcXEqaVDvYv8bhnz4cq
         GBCqHyDMIKtFbTpkORUhdC+ZS0S9+KIOnsebAboKC0aGjgUBHbFILhOwx4D7pTxT+lT4
         srlwpvvUSUuFKPDvhj6cIKTqvXYR887RP207VaMxHvXaOtsg0V0KeqSC5Agx+K2+sWb7
         hdxZYjq6LHCxgd/j57ru8vS7Q+qpyXf6sw+aE/rg4ml72zRaZNOl8lX0QB4a7iHSHQak
         FxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213736; x=1796818536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=NcCD8SIBPNoXIM1L7V42J4/DfNT7R2XAcOU8463Xux4iA41XpeVUp3FK8Reu3LNgaw
         wG14pS/hjgsZjEk+WKRnu90IpDitWznnAPM4puYbOnGC5ci4mu0tONCBirawjGfNi+ro
         h25nJRjjwzyLDqA/3DCiXsjnI8NJi7jCdkEENAer3iu9tkeGE0/k8oNaaJ0Kwmpn1v2C
         /0ctnpFSFsr/wacBXmlsysFoBBZVeO9SCGVAxSYBNlLqIAqdNWuBtBrVlnVIdRRE7hsb
         pJLlhXg+sgm0GMg8Wp6kV3B/d35Iy1Pu65hVUHS97r4PkoCDBRZVl2Uxno62NsqjHsiJ
         WkOA==
X-Forwarded-Encrypted: i=1; AL+hErEvk6uHzpFA9RRF/nRdDBf1o2x+DoPxAZOL/IBz8ltQ5B2gpAVXEfFmBYn0LkHkb5s51j/QiRyeN3bd@vger.kernel.org
X-Gm-Message-State: APuU4Z9b0ZgHId82fmXvItG1QPrQEgL2G7yfnOvWiGn6xtSeLcC10hvW
	P3ZmPpNQseDTAAktUrAOLzPHdxuuOFNA7n4niJXU+cjWWa6OVIEMFnUNTilrQnsXG1gM+QsJihS
	2jXUobiE5s1CVdoENd4tfKvSzDm0wc+nlCV2pfDrnBH9noUB93McsLGvRjNzsiTd9
X-Gm-Gg: AZFdTZdsq+o5jgwRyQ/NvX2Hd94r7iJS5nXzTBU8S2cH9E0P97g2UwBi8fOY5TZQb+Y
	njaNExGUMHT6E8kH0Rq5mlxuPF+dAUhx06hVceHgzBk+RB/dwgNkJWDPVSfwwHbiFNylnDTqS/A
	ALaUejTaPpX0GG4lwaEXxVuEPihnqGa3Ohs2k7Pi5w0Iv/TTfVg6tUKSBA9dBGZ9BbYuYS8Zalc
	TdunINpeydWqWmqimowJBtY72UpvJNxRN4hp2syUquBo+8m3vBiGPqAJD+e5kfO0LP6Akytgxhp
	bkfT4OCD26rJoK7FV7Vs37RIOpYiZKDP4G+sz1lcdXYKtkHcE+SU2MxexUs+5hop9WF0F/bZ+C6
	CjRXRQGk3a6z1PsSLl6iIGrM2og4EBSd4m0rh06AgOH6tGmgOET5pfoXvOHAW8c1J/eoknA==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322642585a.4.1796213735965;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322632485a.4.1796213735416;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342496666b.23.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:34 -0800 (PST)
Message-ID: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:15:32 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jESA6evRutdLCd9dLl1CJYsFrTihhShR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX4/K7A1vpC40y
 1CqGE7RgoUDmqPI53ED6u0ouS8hvTYhj0P9qLC2HkMKva8DPrGEnXmr4itAU6PFjsrpHZAtu6Qk
 LR2baQEzn/MRcBLntVQc5YqYM1fN/3g=
X-Proofpoint-GUID: jESA6evRutdLCd9dLl1CJYsFrTihhShR
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Fd0jXNLfNPL6Mm0AG3wA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX27JvpJ8Ls2rJ
 1pdk7DFooXLv3hFWeZw0cW2qJ6eCIo5QXhfPrurmX16RA4bqQLMZvbQjYZe/P/mawH4tWX5qkd0
 BJu+gH/3p3/QUdGoN6iKFHnHtpJcZBP/1pr3SCHEVdTbc4r09I4YknNi0+Bz9yC1mEXNOv8CJM3
 6eJaML2uhBiO6Fr0y2v2Sf6aU87729r6aFIAfB3lnyqF3dw0MEXO4Dwut5eew20syhd986KFbqs
 QGr5Ulv0+i3GQncYQnXuQcy2ounowlhVfjY3lQlNLpBdX8kV9oLrwQ6UkB1+CmZCL3NPycE1fAb
 gJR8bVNMiMTwiB7RuW5ztRoVK/e7KvJCimLD/wZeHXVvcN7g5TVjbm9nv3jjvh45Rb1/20D7AMv
 RNsn+iX3aTZVLfbu4eXNrJW2K8bsTBwLbNVaeL+B7vfat9QgZz2Ra6v1Y9EnJxkpxsoOIFyqlpg
 2zQAhebYrj0YG9Tzx0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

On 11/23/26 8:51 PM, Taniya Das wrote:
> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
> Shikra. This lets GP_MND select the supported PDM source clock rates.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

[...]

> --- a/drivers/clk/qcom/gcc-shikra.c
> +++ b/drivers/clk/qcom/gcc-shikra.c
> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>  	},
>  };
>  
> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
> +	.reg = 0x20028,
> +	.shift = 0,
> +	.width = 4,

My robot found out that on shikra, the register reference claims the
field is only 2 bits wide

Konrad
