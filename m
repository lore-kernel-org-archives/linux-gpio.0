Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140490;
	b=r12UPgXYtOFFW5AC42xVHFOdI4FEoXKQFGPtUKWMIEgma2rhR5EshPgDY4Xu+odVSOOf
	 bSu9tgU9UrZybyZWLcg6+ABglML276dIEmYEj5zP4e1VpvguQb0PxF4i62oZp6uUIvHmN
	 3lqQvNt1WcaeHQjDBf/buk5iQPpaGNIOV50wIGeOzdKgpsQVec3rSad8sLB7+sKgSYvvI
	 e0iVi684N7YdUgfkGA0jbYkYB81usagPwfPAbORIAvtVWnRYtIO0HzvuLw4v6BfLwHmFv
	 td9xd5huW8pnoYGUrxcdMiQqiceUZ+A/VFfXPuP/UEgKioH4Otw1A9RgRFbDYWo4CnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
	b=HCPn3MeyvN5SnIGv1lJ2QzE+UppyaRxTWAa6AXSK3amrml+NwtCTrFzsdhEUZVI5m7pa
	 7t7nN9aySG53ySgmIxOhCSIFrQ8ABgu8tAVihzXlI0jX+GRiMhet9bn8uxdr042qFGRyg
	 8cpcROkh7y0GAyu7K5nq44SP4KrZrI8HW3dffUl5Z2uEQiBKC8LVFSz7mqeXPsbOtxNNW
	 LEzefQJZP7tW98sw6X/o4+YP2IJw3qWtyFFX8UnqB0X0GXmCS01uR7QCYrwkJwtabaVN6
	 usgVYxh+1VtCT2sPfbv5LRfe88iNxsvo0EbkEHgw8SWc7wmrpf0zWLUi5tgm9PunWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g5rXfgj8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="J+Ob/Eyj";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41FF606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41FF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g5rXfgj8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+Ob/Eyj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wrA1451515
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:54:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=; b=g5rXfgj86B8uF8ZB
	8EVwBquvGdAuDsFLlL/dmdBHEJQG5zUQT1p/VgURNbKSO6sRiRrbKd/t8MqvkF70
	G8XAgD8tgc7cg+3fBOcbvZCkrMsrOsFXX3Jd26FiVmYeaaf5mBZ3Zsv4W3p95E2Q
	MpVu2W1V7c3ATZD2PT40a3AQV2iZn35afr8lwfEJRFUH0n6z2D2l+4+DnA0Xt3Lr
	J0GZHeKp5iSh6C7eyXJp6kCG3B2WXitmVvR0ei0TfsebhVoNPNNHcc9EzBaO8cYY
	c1LZ8RFOFvs2Hq75dqGGgCGF9pA+Qb0zZnHGoLEpEYNUYgwJmu2kb2+iy16MzEFX
	ACy3Tg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2tg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:54:49 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee002e05f9so483531e0c.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140488; x=1796745288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
        b=J+Ob/EyjnnA8aNuvVk/l/EhNNdP/TG4/5OXjWC9wWBf5W3I+Xhkf1cKRb/wlck3+MG
         JzJwT99o4pa3VcUJsl6toTWSae4hhb8Epd24gIUtni2biAMrgQwSsCT5SKwR1GgB5WGp
         rFDxmu156UN89ku41yM2geF43HwyW++gpKdWgJ8o6596RqmHZmDhsUCmpg1Phq9fUzND
         lHpEWIfrcjSgceOrRvO6LGM01NomdkFHUd6XzapnJl6pIIP/lQviVxgAH8YWZMnb6JGO
         OJC6b+FnxcLOK5/pAI9Gaz4WxMwaWFKpB3uiG+r08VpWLCBgL8P1214O2YK8P1zs4D1d
         FoMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140488; x=1796745288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
        b=RKapNXLDUJvaq//lLMEtr5vfbWh/iF0L/WkG+KSWbORnmLFPZrk68Sj6nn8IKZ96zL
         3rfvjUqoAdztVuvAHBjkfk9iDY5eso5R9/ODbnU6fWFM9B9NFmQ2LLrwOSFma2irEk5O
         BZw1ryjz3sE7qLgc9SfjL/YQfovRlx9rfqJl+qopZXlaOf1itJef7KUaNFzDMlQad6dE
         btINsAEJbEe3ZqZguDDoPAHLHZvs8KcmvmlRklrDME+DksDZbWxDXrZ45bhrDR+AJan6
         gDjzuIjtUvvIlO5kEZWxLBHKFHtdj1cZuEVdgKrtit+gnatg9hzNizfxJ76BSMhRZdcD
         DvMA==
X-Forwarded-Encrypted: i=1; AL+hErFtycbbvIS8YMoQgb7Q06qc9CiGhHGKUffL5uWIBZ2P2nVllgLOeIbt0QMTYaE3rK7NtjcxBJudSK2B@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q2YIuM1cnFxg3FVbSyk7m0/y5KfGxu/ywPz9YKUrwP48SOOoR
	BgOesRKwHmQfIycRpeNUxUCK0IA59Web4Mu2y2q31CzqWZvoJS3T1kUzH0gVOKe5hQ+3/36Ufzj
	CwKF0W0DWUQekw2UlAfSWC2eZRXZQYy+1369BOJctsCWfBNVTtYCK/zT1uGQZXH2e
X-Gm-Gg: AZFdTZdDBYKANN+OFFy3DFMOQKPpwWMiRDeK+BqDDNSBaaqYP8naLaHLjQx5cY6hDT7
	/ZZ/oehztHpUDRVoBgs/t0MnCi7mMSzUIH40a5bwxgqmRFmL81OmRXRau3C04SOokLWsVgTwjtf
	kxw6i4W0UBt4pcb9OB2yFEXKya8uQ29S29Xh+k0uOJoSmRsyVt78whVMvtsJDxC2e51UvWppnRe
	Dsy283pr/ICt6/R9mwD+pUL44bHlXebRhM4Xg1zMRJ4wJ8nCTylzGhQcibPm3NvM6duOALThBlM
	Ct5M9mziiAPzbmO9/VyD7KKj58herNMRw9To9DTnLLFg7d2Nk0KxPvzvSEYJVsQYZLnm32EZUyh
	pWbkLb3hzD5Wd7EIbJm8vszP0nnJWvqjqGMXy7e3oe7K5KZUYLhpl0Hlo+GB2Rbd0AyH/hw==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29334848e0c.1.1796140488162;
        Tue, 01 Dec 2026 07:54:48 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29334809e0c.1.1796140487669;
        Tue, 01 Dec 2026 07:54:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm14935664a12.3.2026.12.01.07.54.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:46 -0800 (PST)
Message-ID: <7a6d9659-1f1f-44ab-956e-f7c61d1a4f79@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:44 +0100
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
Subject: Re: [PATCH 7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an
 off-by-one bug in GPIO count
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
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
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX+VrCyEBQCqQu
 nzgCwAuQupWCDzN5DUVbMtL7C4P0v6QYtnfjuV0pDSAHb6FUGKA9Y8geuXjJigYho2i54WtSgnm
 SPc5gwMLW7/dOMdcPsFzMAEyYNjy722s3bE5uYg4MgzNA13bIkAtfvtLLlxawNLvDDo6CKLqnL2
 xoiodeTV4Y6GtcG0iw+xO9NLk8TKIBU+A2Chw6zGLBS1hJhkluY4ETi5LdkaG77U6E2TM66bFLO
 oBtIxAeg+c2RFfxNguHC8IwneHrFLF1vdMDSMrrRtV5gzIDl+qw1oYnb4NQNbOYqarvB7RSzOSy
 pUlLEv1qXzwYtnuLHQ/xeEc3GeAWGJY77bTWiJ5+ds8/eEV4xmH44Rs8w6tm8g7UQSDhbZsuc5B
 JPlJ92Tzahx/8TQjzOkTh/Zp5OOFkndMYYrs6HM6qzIE0Ez13i5IkKawkTtj7lI+lLSxRABArpe
 iTcPnfXdv83r3e0Ww/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX9Z0MKWUVEEPQ
 yKV5/xT5NjWOR60QmEbkkecduOVpkWEJxf2Vn+ilwh3Rf0RapCJ8mkcWhQz0Y8x2rGcKALEAnhc
 WmWDhjrJCzCIpbwmjwykakFKfY9QigM=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eedc9 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Jpdgf6RZNxHbweXrBr0A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: JeIgnRfUbQ0Ktku1T0I982maQpbMNXXA
X-Proofpoint-GUID: JeIgnRfUbQ0Ktku1T0I982maQpbMNXXA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The SA8775P TLMM has 149 GPIOs (0 to 148) but the binding limits
> gpio-line-names to 148 entries and gpio-reserved-ranges to 74, the pins
> pattern stops at gpio147 and the example uses a 148-pin gpio-ranges
> which doesn't cover the UFS_RESET line exposed by the driver.
> 
> Update the limits to 149 GPIOs, allow gpio148 in the pins pattern and
> extend the example gpio-ranges to 150 lines.
> 
> Fixes: 9a2aaee23c79 ("dt-bindings: pinctrl: describe sa8775p-tlmm")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
