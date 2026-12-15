Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322998;
	b=HLezJvyRX/NT0Mv8ZIWSm7AOxJlS7d09P3sLYJrEMcWnyHa/6iQxHQpCreYSiKo04ZCN
	 GaMj2SYz0AuRmq3Uddxh2gQwoI7KYIgpyRN5ChjAq9rglvr3517o0Z6TjQ2oXYQFSXHfH
	 jVfEihw06Lje/UKRqBzk6SEjCDbI2VIE5IrBrMiP9Lo+Z+9MiXw+P4Jo7FjziZ/sxAZuc
	 a8APzwFen2p/MdfrTLrpB8gZkggJjJsl7R1eUJfAwpY4E4ptNmDhIKBDi1FndvL4tSB9B
	 1JMaJ8C+6EnyvyFWOsRUZ8SuPDevFFqbF48N6e1PBIECCNyyMQCXawQiWHbXNG23hjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
	b=teGEEvWVWGfQgI3v1AnrGZpB0+2Uuz+h551pW/UuVo+MSXfJTeKem5bNhEsjFA93yuOC
	 G9BrGbLHDxWIVWmxxFz0RzD/uNlVNRP34eSFrDC1nvVKoHJ1UNHq0l2Hhldui07S2b4jR
	 iztJ1JJpiuDgzYNYo652cf6361ND/mN+lJFBzu1xUbSrVQhdygth0pBhAnGq5FWhsOTyB
	 6iYN01CZ8ixg5Iyj1qUzJirvWvXxA2m1zBckNDqdmy4h7GECWPolexD2VV9OVLuNZWIZM
	 ZLp5X4LQMwJdoAWrdA3aDF9BmnYFqO3nrTBnnuk+0qLxu58BhWW0uMx12icD8eIG4oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/dctEeY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051B6606A32D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/dctEeY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y5Zc4029736
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=; b=M/dctEeYRbOXJCz0
	d52J/3uc5sKNzt5OGa+TofUHV8UhfKh3INxZXya2Mi2qqH+s3Togx5KniD8eurjL
	4xzF/altf3/3GHN2ynlZsp1spiTYaZfg8T0+7JNS/KpseRq6/fcF6d7NbeEnPpmG
	+plynlr8hsbtvvhHs8DjdO8xjIZCgwEZ7xVYnF7vLSHBsE+0cJoFAnbrYQ/JP2d2
	7c2n9Ir09EfyoalUDddwBdbKS4w7lafOcDz6ZQPoGbIgMwVzdMexBPsmDRjly5Vq
	23mbtVtOcAtzFHLjLCH6oLrPTi9LI0EOXKMlHrl3QmXMtKgTf6xb0LGFQP10dlSy
	EYnupQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08mfd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac84f7b7so1185121cf.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 00:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322996; x=1797927796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=BRqYLxb4B58eqpoeFODQmZdxb3azSqLBG0V6qMMx3Us4QIyTDFTJlDxccFpzgQau+S
         LuewaPvRGdR3A3S+FU/Zywpy33DK42dmuo6KDH/Tnj9Agk6l/QI71Ik051aQ8v8Y86CY
         9XFVOS7UDhrKHZ6Oaf5hSqNh91d9rObqVz7Y91DHntLQDmjpShgTGWyquLnTvJr1fCA2
         B232NK50S2bFinX5sdutFidCIPzb2EIszBdoH01yp3vyYQsU1ZWBoryYonp7BP46njIG
         CNYmt1q1hGIV3di2aZzUy++Wj7em104wlHaGS/dRh4VV/IiYqrSeSaOQQ8tjfTANTY9H
         oSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322996; x=1797927796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=ff13GaQwRlqBYMhW2h7VBisswNu+1kYe8oexQacTsTBQrSgLquofpMp/ZJ8Rh78KqW
         adR02ZdglEJIup2SPsaiLYopKHBHmebgg5joKCjeRNg9C4X1s1gOa6pNPuvxHiBVXQRk
         Vf5NMAWILj3OfcEgJBZ3t+rv1Gi/3C4k3VvRxSRnTRcD3aFmPhSE2viZWxh28xP5gPw4
         rHxGg2ehsIwgP8mFUNLqdbOuCzTp6dQ6pKba1afyFyOpVC5nvXi7mZCVXaknKFP09q9L
         5uqT3myLPNusQ0vvi9giBsM7pX5zHmpGjndiZIbgNa3ef2lWCFN6DxnKIZhNhMp96VHH
         7/bw==
X-Forwarded-Encrypted: i=1; AL+hErE0cd5dmoPkp21G+aK6Zi0x2swCE9mr1KsUfO3XOCJz/zgjcvRI/4it/JpBAWkFlYfWO/cLnSITMY0K@vger.kernel.org
X-Gm-Message-State: APuU4Z9WZ/8wXdbUlL77euC03+hBbnsLvvOe4Y8slfFODqSf5HNe/6W7
	uNs/7hG3iP/gIFNkT8Yhdxn8jucMVXJOoDgxvEYG/qqfjlhLu3bAJzf5Bf1Ix2G6qFnkptQyal5
	6AKSdgKS0f9LoJKe9mzpA+8dFZNGLcqfkL2tPKPuuRyTKCSamicEI6wL0Dv76kn6K
X-Gm-Gg: AZFdTZeQ3IS90sWm+nkIY6SeNWIybZnzPs70+jbHtAGiBVHUg2uYqoUKOrExynXG1IY
	/JYhGY1jsH1Riz6sYs7lKh439fgpNS+Z6bUH1EP4JPxfVn90vUSOwUEFA5OxYjGtPZZ4h5DQUzW
	TbyV9wfYIiEaCFWCEfHq3FXHD65MV+gGhLLDFnMQhK3XXvgAgVq+DCYOeMRQJDrzJtXgDXXLVF5
	1idbT+vTdx92qO0dM9gn35aQJi+1mX0ViDaSGk1ufsLNWq8TRDu2TWuMMXJpfRcavpJkW33gNMH
	AhLk6uXK3CEDYdeqdJwWKMwLgUBm/rP1EM128XaXwANVaPc2tJcG+AhY85gnD5hkdCAu1kx+aWW
	oACmnu/5tgRZ3QOoQS0xRx/V7qp0Mn3ulsiyeZhnYAKHhHZoY3F6ds+GgrO0DR6zdyh7q0QE=
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37677181cf.0.1797322996153;
        Tue, 15 Dec 2026 00:23:16 -0800 (PST)
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37676601cf.0.1797322995523;
        Tue, 15 Dec 2026 00:23:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm31127066b.49.2026.12.15.00.23.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:23:14 -0800 (PST)
Message-ID: <77553c45-25fa-466a-8e06-ac8c8c2955d1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:23:12 +0100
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
Subject: Re: [PATCH v2 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
 <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX6Ib23xGjGDHT
 XGs/qZLNZrHvOxKd4bs6/1Buk4+DIRYAFbEuChDqGNA1/knsszwmDkQZWzoxnEf9JbhP2a9TFQ2
 Kno5a7KSXQyA0aLqowjzhvQJzjaQ06OemnJ/uSPbx36kP6A91M0AFC6zWNK12PVkmwlHITRE4cp
 MPw2O9oyL7iaPm8dwnZO1RQVbTnuG1/O+4GQp955VtdQA2SEJ9/vfB+Yu9yxPq4aEhd7imjmP1D
 osISmoBDcYq/RXlKX5tvmG+HOf6++ButPLxB7WozCAgpQd64egYU3bL/ywg3+hNp00u4KRdYSRz
 xgmI2F+QgX/P1o6O5BHzvn1xrdNFJjY1oZlOvLscW/ksoDiPF6eQ/Brw1NlpMIA4nPXpvyG8cNN
 bN9eqDr34E9lb127g/fyzY5n/IA6E/XEe38/kkqStEr+UN0QYNVtwfSe918t0+vBrAzFfNrtUnO
 PsqNoQf2XMzWJjlBpbQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f8f5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX+taGU+MUPInO
 4gN2X/rbSdXxE5wy+Oqw2UCM41OGuKdJR6L6ykCLQ+Pg+4hYocHB458XLN0f/dwBZj4jNrg8DvX
 moJ3X42MH6aEAf9W1vuJF7LOwvCmKQY=
X-Proofpoint-ORIG-GUID: ntgwCn9NCrU_gZaCGkJJt5MLcPvXw_03
X-Proofpoint-GUID: ntgwCn9NCrU_gZaCGkJJt5MLcPvXw_03
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On 12/14/26 5:08 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
