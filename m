Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595953;
	b=f0EGkYrpg2uK59jZYhxhx2epfkdPJ5hHFAEtSy7f5wT3ngX/oSN8q9ugMQcU7kp2bRS1
	 mg/pVEg6FS+gNQUq56nYa+iNbnmqZfA/+BVFPxRr5HiX5bLKN9Y6zcnRs0TtoBY7imYei
	 nA7msb5bnpMfXoILF8wsEzEY0n+olMgjpJcQnE6N0ttFfypYQGFTqfLovEh0WKwxCh40y
	 ogi3nhMWcydXauiHAUzwCvZvKekjehabX5DZgV3rW6eOhy6ynH/TXWXR2eDenWMIQDbqc
	 0j3MJoXt59ZsRXwMFXKrxA5btH1630jDn6m1bwKZjj1MQ7uUNqH5alWzDFsaBv8elpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
	b=DMeVNjnsiJXVl3Xj0Z9znC9C/Tx/kJO+/Ba9DVUa/yrboJS/EwHgttWSPTah4Eqentiv
	 bwdYt8+0TXIrOqvNRSSAu5my8PfLyqfBNNjP73j/cM7/ELSLtkyEgBWKevOTcUYRrsmXW
	 qo9QkVe4SuNQYmsEf71F5HJGzde2RId/CKb9Umdsa5StgDoQV0pw7FHN3SXciTUxP/+nP
	 RUX1wqI1fZdedYRqjhWXwbPjZmYv8sZmBN5TlNqVglbQgxkhwV854QnJQjnrSa6QnUIbH
	 sk+b3+G9jIzRvY6H6uqyyGZ8IWLh/05dnXeltXT15VCuoUhqvJXfWc0nrHR+MFS37Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72F2606A32F
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1VP3794830
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=; b=XojyBbPFOk3naXtx
	rTepFGRcigd1pIIhnv2C7zP4wJVm5FtMbq4K27Ra41ERS4eqpQDFGYCVGSe/ujWN
	6FsFEMFNatCa+MJJfisaODNZ4Fx3tKHOctzl3SEPqcFcq/1bsXbZ3uW/GPhEoSyn
	y8H11CjQwJfRJIAGUO4NSJXlDUqn26z5cVM0eYyMDXLxnkKpIuLHKDWYAJXQqHch
	5OqWpOo23q/f6QCtGXuirZrwpdX9KK0+NpWE5GckasvoZV7zWqA/jxzMiFV7ijQY
	SzO9+aaxyhqfC90J/Q/zk4m3M/OnLbHuF/9a4Q6bnJ5g900btrbGG7fAubXWfqDl
	E8lWMQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm31469s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:12:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94cb06009daso33148685a.1
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 04:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595951; x=1798200751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=h1Ngg1XZvMG8MvntgoyCF9WMerhMSmv6LQW/6i4vnaTm/0sWSSvprjYBDBL4uILPih
         XiWWOHCMSGVXJBlFPuR+dFJyUtwI0CQuNic+55Jf5c5y3kKNRY5+ESNYG5IJOhKINyLK
         VB0XQWvRhPGzWKsb+Cwt5jo7/Z/Zp7HnB20IorAy8USCyDXzINzmlnKhzb16SAC+1ssp
         rH3WEiaA1S64ohhSW6buY4lDlZcKZrKaBWo4OExL/odI8AQpqgSNAoAcU+RXYfeOUbwf
         e9WjFTP/1oRdSetctd7EBMOhG//2Dh3RFl+mcvP+ZMtiw6AfO5oGD/j6kNJdFiedUTly
         /+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595951; x=1798200751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=yvEa6IypKHO5OGeIz9eI8paIFp9OQHRO7Qdg8oVgm1M4okLmMUVs+uCzVsxuJKlt9c
         Dr6k1v3rSV4pF0ur7iA3DmovzNFhOYG3GztV2OmbXeiQ+iudUeywCvxVgGKNW/qu6G++
         XObu4xlGhSDlOhJRaw6pR8U1cM2tT+w8hex1bpOTk9J6j0MA4GKZMDhmhw/wlrzXW9qU
         zfIH1qUz79y49Wgxe0+fKyt5c3JLQzIt4jBV1MbJprNpWE/Da4aARGRvBx0LG30c2WQp
         RO2XNGdAiNKzlIU0vdcXqmMtrmqOSqNPoH9GQZAxjH/VycVPkx/1t7RSAEsokbxW/uZh
         F7GQ==
X-Forwarded-Encrypted: i=1; AL+hErG/+6rpyqbRl1A6KrujxUxrGJpW3OziTHxMaPZAiF6U5sMrmnwIlzbA9hRslgyAFAxI3iWUslPvWrAl@vger.kernel.org
X-Gm-Message-State: AB4q+uEhE0b9wzVONMVFRbzcKakFLC6nNPLGlV73rfYHG6R9SsbgZtI3
	Kk15Epc1n7YddOO54JaSICDsJGw4frGTCXLK3NBvvhLhxEoQGLr+geXB34CmCIDrLfUIMgKIJPS
	4rgmuvPI/uc1uz3JW8tu4AVnHDXnbdh09Z1uy+B0uJwT8LE33Z+caK+ONoV13+SRy
X-Gm-Gg: AZFdTZewnZebNwS1vgtgOUZ8qJAYJldmEgox+crAR4WKjpYwwU8lHaWRywnMqrT26oI
	bc5u7BymBh2ugBjCB/vNPj+qlThURbIDDup8lKX9DkSP/+ekALNGTmufX9X7+lGkP6KxAKSqxOi
	a/DYR9mVwlJVjcVjdQZAKXAcUWBABRVGfDpo577ubBSSpkDTI3JlspyAdxuAKg6MtrAA74kU+Ex
	1LKh3kvm915niN9pLQiLh3yVaSK7Vim4KY6EadSw1KlWRUgd+VxNU0/ORwIF7FG+c/wvvFItVaG
	X740VO+Olk8UNv6iuJUSOMY3heRjlX90hNU6fgSSjgygZPZv9fK6Ta+kl14ZTsGFqYL/5XyLTb3
	z1AIjtRiRJ1ox6TZp//jQFPZ22nq7oMpZ5eta7I7K31rERM0jG6jnqUT+Qe83mRi6AX+JUSQEuu
	r7XVl02w==
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885681185a.0.1797595950802;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885677685a.0.1797595950253;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0c13sm259184366b.63.2026.12.18.04.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:12:29 -0800 (PST)
Message-ID: <ee88a3aa-f6b3-41a5-8f8d-8690f7f8a28c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:12:27 +0100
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
Subject: Re: [PATCH v4 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
 <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX0cMqmwdzWvtc
 +FubsvrRX/8H8thD7NqMdzFNBYSEX/xGaYFi6iKv2pl0yxlzxUbXT6bzEqOHRTI74Nt3cPEwtVp
 cnTmKfhvzyE8Hp1dmiuptQsgbYb/oqE=
X-Proofpoint-GUID: be1maC6zrIkSTvd2OZuzytE7Or7hXR8b
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25232f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX7SAMoXclj7/e
 2cKcZO4vCUFUGjyzEm4nSVO7s1emaxbcwuRm1pe0iIzL/4srLNLkLZ+l4jz05Is5sYvqY+UueqK
 QPdfCIwfuwB0UpeDSIP2gU/mhv+JSbvjQO/5JVdQIQ13mD5P6MIK/MnnLXS3QmVyOOqvbQ49YOn
 kukfXK7kqHWJLN8ti2rm+W0/SFv68zM/gFoJfOVNPizaJ4xnphmvTyAnEMKhm4AIQJtZZSOInq7
 qA2am1L3sC5zueMjs+TfA1/3R5NmBa/eoovYx1LICLFathEqEmhxG1B74eb+VtVb2tArjMxwqF/
 zY1CZKDGnZpBSQpLEHblzUTnzvYLYUyMXunYiu22tTikIvGd8j9n5bDvOEJMpM41Rl0Wol5fUHg
 8EDpuVJ5td0wtHjfgDLEO90FxXiW+R06FF+s4qHhszBUD1v0qZ++Zmrug3/PXOo171D76HuMGCl
 mWb8uiokvl0RnH0qRJA==
X-Proofpoint-ORIG-GUID: be1maC6zrIkSTvd2OZuzytE7Or7hXR8b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180048

On 12/18/26 1:01 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
