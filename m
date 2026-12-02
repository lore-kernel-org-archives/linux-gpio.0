Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204886;
	b=bbgZIssM5zoSFvR095hjyKXlKjx7eQ8Ea9Lq9dhjxEP46wJ2/WiZDBq/j93hz0/e4N2t
	 IoM+e8tM2IRZ6Rf9fYAATDMhSa4m3w9LBDEdl0Vgq0D8UYP8qL/ECLHwav4mn401XieUY
	 GTrYXy8igPoCSPOq0ToPct6pfKNps/VsFWogWiUKReYJ6WXcBMNYDa9PEItlepeGbb2BM
	 LEiTcR4rebwZuv2B1kAQHBA933Zu3/V8uBWQVNUdqLPR7Ya1qUjh6Dh3xfL8NH4g3IlDz
	 u6g/vg56DlaUCy9buwEiUdfh/IRLfnWGh6gulp/BPteasUR3wlAHanCh07d62TBmesw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
	b=NzYtLYQ7f0LqWQWuiKBKyxq08TAqUislX8CzmPsVUSgDlbOxtCt26bhcf4h8DSoP/6DS
	 sDU0tTXU1WgHzAArj4tQnbQoTiTTG+cFxKMHZuDHyp1+XtxpFPmHSdB7kxrJcdbxLdCw2
	 DoqFBax9K6vUV0qln44w0oDFsRaK9KGAgk+0L/gKG8+LSsx3tNDlJt0YZoU/ylfuYfwaU
	 re8cJA7V09AqF8wzkPVhViIfgzDqTz+0mOA+fcWGFTvoTU7egHeSIV15aSbnxlBgJ4tPK
	 uOvEIv7OKKkBdoTzhfUTwSQnHWsGX3gclJ73MsZVBYTXRmZj+w9IIDHQlNfVBbDQdwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCNPJ5fS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1859ZMv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE93606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 09:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCNPJ5fS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1859ZMv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pFdu019058
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 09:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=; b=QCNPJ5fSlcWxSfq2
	y98UrRmOX72L8V0jmm3Vx5D5/HgerJO0H+4FBMCX/iTUdEk++qPSQ6eJ7/u1l2ye
	bqdQrovmcb6QHTEtZc+moeGKOqc0Ztz7WB4UhnQy8DtpVRVNAehTItOqF+YiRBnI
	ogvCcW0FmJrZYYpF1Q5GfM4kw1snPCJ7FuYtiDPNJQb3nkc3GmabghxBMy4fI8e/
	EWE18BsJsWgLlcUOKvL2WveSbiSk5tY74l1Gd4Cszz1C61015BUur/XbfG1LX7gZ
	ZI3fP1D/TpfUdbLob8/icZaZEmyn6FPuiJa99ZHxmRVbYX77NfszYkXhkYGmBBZ4
	wjvY+g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0av4e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 09:48:04 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so20753351cf.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 01:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204884; x=1796809684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
        b=W1859ZMv6v2eiVelcbNQV+essyu+Kk6eD9o/Of2TDYjhxQ6GioHHqfQuDYOg7YdA9E
         Ujr3qi/TIsTXbbRtajmBMxNk1CKK6TMnuWKiMcsQ+JfIAnxHPn04/58Rc4Fe/7eyI8l3
         KTkOdAKa83t4DLdl2elzec1admpCIwzsqcmf3LgwbtUGjYBAHJLjwVmYr31axho+Igmw
         PO9USnVTU2K0EjGHTtBTuXa0mMhH+IR31CwweDgtGz0gnVqSwulIuXC0OAEneHF6s6JJ
         lVROGvGJe8IZqe33WyOp2yOzbFIkREjd3/gRbJD4QB+pgKvpLgv3J3Z+WMdeNxJj357P
         RenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204884; x=1796809684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
        b=rpuaBRzTkwYy4I9uH9pcW2OPi5siDOf/M3y9wXJOW+/LhFjqMUJxrECFbSYnTG10zV
         RZWGeO2UX21BSARtzfuSVNIHANRJa/fTT3JqHkpuz3vm58jT4+DgyrIb68Q/xLSVS9In
         xBHgPUmyiHQZCjdBRV4ALbOYo+096GAqq9NJ9LMVQXNNvb3Yf5t5hw5p+me5wEoaaGbU
         1wpJQz68HnQmLqrA9VpHtf7O5RaJ2SEDxye6GjZIOxNa0oScM6JCRi4YsWVOpOZGCkiz
         0j1AuedN2OflUKITOlVp2sFPn7JdvcGobRCquNKqTmzqmU1MuNKkTfFfJqzpzlEz4Gpm
         lflg==
X-Forwarded-Encrypted: i=1; AL+hErG3WN+RCU9OVCKeW4Xtva+wRo5uId8zv7KWNb9iojoDlbapuIPlY8TJXscL3+aNfzZqd6tnQ+LHbfpZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+mWdLMjERinUc/OVFrM2fW+CNkFpDmUGM0XHPoJtZWYkmwxg86
	mSe/OlIon4VNgf135Teuz3ChBpuxZM7kyyNkoNiBnSSAdjxwxvYeNB8SwQPjfx0nXMkCNZCXDHv
	OKinvitSVJgysfKmcRSQpiG8M882FPLm7vUTyzYHK8FAi21dy1dGAed95bIeoCf+B
X-Gm-Gg: AZFdTZfVkCiIQRa3l3ugHPSWJUi9Skbfjk4SybMPBMIzI3WycGkwU30xw6blTI6spbZ
	hb2je7vpHsJ/SsGFrs6KHSZBwjgAv2dEbIpnW9QFR97WTS6kcoWgghl1QyTCaQjvn/wg4opQOHB
	DbK8aGonMBafqKRYD4uaWX0+xE4FOIZXIfiAL6IlQXYLFdV0fWRzEzxTm9VGzDorRhGMBn68DYr
	5lJHe9hOigGaxrX0x5yjJkC77bZD/w+0Ck6tsyckg3sF4VVCM2+8RhiAxRT9GF2yNTvwPin8uZz
	rOFedHFLq57sSoV8WcHOpUN92dr2ThU41xmhad1k37RJiTLKBxD27ukTMmGmfzyqwv+zCjvtLik
	67rJ7fTDYjkyPIe8P5d/Utbzp1VegywK/0oguJDsdptX/5GypstBRU/zCTZ2OwotKrwcf3Q==
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr687969101cf.5.1796204884372;
        Wed, 02 Dec 2026 01:48:04 -0800 (PST)
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr687968571cf.5.1796204883801;
        Wed, 02 Dec 2026 01:48:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:03 -0800 (PST)
Message-ID: <55372c06-2ad8-41d2-9973-1f0f7dbfbfbc@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:00 +0100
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
Subject: Re: [PATCH 2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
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
 <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX2vvy6fdih4QC
 /1U+Y1lcbvuKP8vdMnnptBjSLN+4GDx6eczUfaZTbSd3O2kt0FpTstMckhLxuZgsMHVzmctW6ef
 d93Rm+8PV6sv7NNN0zsaaU5fLdr4btWw5YLsFnbjgC+Q+z19kIKRWG0ilcGnvEPILC6Y4DxfzLD
 hA77VpkR/xVcVrA4C+bFLiWKRXJM6R2JvxbwaX35nyVdortRfMupsbtBvcgvnJR3Hzy65qQadWT
 rhI1hRs3JsUftSWYwTq2PyEnqGoQOsBqnoZ4IXZBHEdlS6JePMvSz4lGmenZPB2zXgkDPPBzjrm
 qjWq3MMUSMNfAhD+QKZI82CKj7fN8gZ/LsWiOObZX7o3KNzSXycyl/K4NK8Wm8RFCU7YMBtWP7e
 SvB1KcKfzKtZ2NUf8O5ET9G2qTTnldEFIeMy5YPXq/49NjugHaEohk9+rEVXogwSSuSf1Sn8nCy
 cPf6hSt9mxkU5dC6JqA==
X-Proofpoint-GUID: RlGvIw7hQJHHTEEzdjbv0w9NGGV4NOmm
X-Proofpoint-ORIG-GUID: RlGvIw7hQJHHTEEzdjbv0w9NGGV4NOmm
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fe954 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=zSlStS5uErStvDwK_90A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX9AUqKrABZFyS
 zatFvOcc9kYWI34pQUmJm0LppeES2sic8WWxQqKe4MLhkDG1gmJ2L9RxGdGUlaXJI562YNs+zKN
 2NerQf5o+2HOORn/tJlQSEI5Plr4OZs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 3) on the Qualcomm X1E80100 (Hamoa) SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
