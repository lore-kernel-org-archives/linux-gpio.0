Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211561;
	b=2KthZP6VnB0xrhzdLCew8Ay2Deo++UxByGtS4enJ5Fbi+HXNVjrZZeJAMCFtaRnsNRhL
	 7PHcGQxRQPFI4mX2h0qU1sLylykyb2KTxyatL5+9nNnPZGYxEhN/YHqC2TW/+mXgui6nQ
	 V1KytanAXfYHs4Y857ZxpoQakcSZj4SEaMKwZ2jCqTnkjwd62OcNdSslCknynPOjWAZCt
	 Jw1qgumizcUL2GtjvnW1Zx0MDFo0omQtdwNpzfyMuBTp8Al8Ngpo0l4RW+PeRxogorwXe
	 pKYLiWhQxPDpY8Zl6icBXf3xg/21JDbykHrxE1cRrlCADFMeLxgiXrq4S4PAqIIi5LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
	b=RWWFcP80jC/qLBKKQFTy+OL61IvtguBYQxPv5/A9c1njXL9GPlQGZKlp/pUSGTETUdyZ
	 9G8RQ6KgpFRXUp4lSEEvotJFaQieJSNyNnPOJIfVVbHlgPdumPOqn9JhxDneo7ftZCFz4
	 WWjVvN2q8/hNDRjLiNs2wEg/6pNiE5h6dfeX25nA0/1Ipc0hIDVKp9Fic+fOkWpsow7yj
	 1EDpolIZfi0L8POLrnd5hWYjHzAn2VBK6g9nHOzZQTgpszl8hqqul/5jNYDAvJgU0g5qR
	 K9HYt2m0fZqwqVpM7zx7W2FgLFAA/do+3SMYRzvOCbxZvdSz3Db5uk2Qz64c2DrCoOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbpShydG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D182606A32C
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 11:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D182606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbpShydG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8Hi3684741
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 11:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=; b=ZpEjI9sdn/iUUXti
	JiVLug3cHYF3jvq+KBhnjyVsdO3a5oRjSn67CvstP9iGkjzuVyKXMyI/fGvR+GFB
	93IvfxRnwzWBAuiWsaJXdt/lB+WUR2PKdJL7G7q1p6s+ApAvicjJ+x8UhhYmFogJ
	IfiLFYQWkzKSRKGRKypx9h0QT1ul9jtpynw+6dw0ledMpFcANnCDpyNJOIBWQnhT
	60u/I/B0WBKRZXl21UFoom1TD/eNKb+asp5q2PxGX4k5U8rC1CeJ6ZM+0kum3o+k
	bUgS7zlq84ZO5jss/529gKevPt/Rfem4ebTGODNNoSb3fTvTGU1CoMotRDq56ffV
	icjtew==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bchq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 11:39:20 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so37746351cf.2
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 03:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211559; x=1796816359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=QbpShydGASN8WUxfIl6HbJBD/S1fKjLfNVwms2LQ3KBN3yNWzSG4sc3Pc/sx3bt9IG
         mcW3+tPR61KizS76HLZqhSV+9ElONGKQoLY0fpKE6dww5dJ+BrKzgKBEhx/7VPc7/WTU
         gzcSZbykrTcw050e1UXsBHjd5sPHKOyfabY5lF5SRocS0gL/vUWErEEKWEmYQQpA/v/Q
         qM35ADQBIPIdA/rTKzQzLgpOO5g5mrKuwQ1Cie0h1M/5iwTT5QCg715LxnDYJKijrRdK
         d25C/GdOXi8bgIKptHspQfg+Ge6uSz+i341hX8IUiAIueOjQftMdQqJQjz7sz7ipwlxJ
         i27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211559; x=1796816359;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=YFI6czANT8HgN0uK5rAECH/CDJALI4O5LNwTtlRjyUDEAZ2NIeHdAvXws5weuucNSn
         +jf1+5sG/jsj/PYVEauaAdMnGuJO/vWrwmElnEVOWMhXEA7Wt+1jOFVygFSLZ0UFV6wP
         e0CxPwpT+HK/aSxPtvn2hu7zNg3puttFbYN1RjUSswAukWcElLFCX1AXarJZ3vs9kLp4
         dPQ3npXXikAhF0eS27XLLqb+dnk3Z0naTiMf3CqGnJ1Q96Q2pKiS9meeItcplLPK8Ua+
         sZSr6jwdG74K+KajrIWLQWW/PS5LBUONJr/J6847EwGjIiKbBPqFm5T7uB4kztNArT4D
         I4Lg==
X-Forwarded-Encrypted: i=1; AL+hErGMED9puHAHrhvcmpMZSjPP49YKbmoj7c33U4YbwO5PakfIkokHel966x6G/+R4CHXUU9WyuQzpNZ/d@vger.kernel.org
X-Gm-Message-State: APuU4Z/mxdv6TJd85DfAR2lXI6Pq70vLjjgp7H3kFsm8a50Ax44P1u+Q
	N2rvFsb6KfwipRITUP89SXDtOdf+hiY+nRPCAsU6D/I3hjmZCGJ4yDmyWym9zb9nqj3clSHcAyS
	w/QeVNleswZLZlVWTmgmQQEsiK9EQkP3J4Cwr3+BAKDveskHKcv39d/yKw7g0jTUy
X-Gm-Gg: AZFdTZfsGZmZ6vXY90aQEPq2qzk+QZH0MHBnsDiDppzjHo46wLHzSbJhSrLXT3Pl+lH
	LyWC9aCZSTOEykaW9jICQ4M/Yh0rkQYEjLRqj6yrkJlvx1ivRo7J2Gr1QBoDQA5uqCPI6RLWXNP
	J4mi/tzpPO1bWFRcoWrh2b1IOeHgFKcRKRq69JlHUdVjquhjJUz/cCRcyoKgpZP0XpMyguJNa7i
	p3rSSxxLQXePFQxpOVRrbnWcUIcalNNskmhae/IMyG2iW0RkiiuGQPxLqJhiRMiEtHeGZF34Kuo
	dv78Fe5+cy7n0215TPWSQg+7FSbf2+HiEkCOdPOVhh8Zx/6kl8mCToxiIdp2SaUVg3gNrgRaxwO
	Xa7zrItP1bcguHDF45p1KiaIuKyIVM//XZvaKICDloeb98h4HMRYGpaSoM2EMOh90+XxkQA==
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685425391cf.3.1796211559503;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685424871cf.3.1796211559061;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1317105466b.37.2026.12.02.03.39.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:39:18 -0800 (PST)
Message-ID: <6af5da6d-28b5-4cfe-af44-85ff1034bb29@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:39:14 +0100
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
 <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Bnt8pn-orah6rxzAtq1CdD3yzlMv_a_m
X-Proofpoint-ORIG-GUID: Bnt8pn-orah6rxzAtq1CdD3yzlMv_a_m
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b100368 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=DmLa_iL47MCeHTWdcScA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX668184Dv3XNQ
 NUsad9ooTpN7nNBWr2kRKDlC+kZN5aZAZ9m2UOyK7GykdEzXI0mFDYuMwnMLnklhwZtBf970fjb
 7sChBWLObRSceW6KM+UD13m75afPtTdYEArLxHwWT6ILwdRRQKvjZmClaLQrT7Ia5EUb4LWYoJs
 MH+zBvMU4qc1/kqgLTNLIwtu7D6YTvvCQ4EyE+FxaQNRCrD3MHibdP24NnGr+Ye4Av6+hzNUum6
 COTpQcrFkOqkRBFwouaybtscyJa9vlqkNE/COVTFuyRv44zIsf9oTWfKAvDJCvi9X94u67Qna9Q
 zo002RO/WpRqkuFFrcuUR0cII4oK4+4/BGPmxEgdJVP10iIhz2zJAeKquhlQLpKehaX/H/vW9cA
 LO7ln83venygq8o1C1ZGEABtizPpOyh9nqJKgK/xWXyjUAkul98bOOdgy/s+A7P0OeAl42Ysxsc
 pLyd2bcCfIA+LDyyj1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX9ovn8EwMQu/O
 bJcO9rJiWBbYW3TgnpCXW31QuCr4/82pvLEFGJzrxLangdyV7UMqmPKmoLSmCe+7gF9OrN/9JUd
 rTQkhMtrtrX6bp3z7VQbpA8RozNL9oU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

On 11/24/26 6:54 AM, Abel Vesa wrote:
> On 26-11-24 01:21:34, Taniya Das wrote:
>> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
>> contains a GP_MN clock divider that produces a fractional output
>> frequency from a fixed input clock (typically TCXO4):

[...]

>> +	/* Set default rate if not already configured */
>> +	if (!clk_get_rate(clk)) {
>> +		ret = clk_set_rate(clk, 19200000);
>> +		if (ret)
>> +			dev_warn(dev, "failed to set default pdm clock rate\n");
>> +	}
> 
> Why are we setting the parent clock rate from here ?
> 
> And then we just don't do anything with it.
> 
> I think this bypasses CCF clock tree and that's not good.

Right, isn't this just CLK_SET_RATE_PARENT?

Konrad
