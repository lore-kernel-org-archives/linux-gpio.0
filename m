Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643768;
	b=eZWFubnBw9AVvYZAxqAVgih4oNsqguBVsyRvOjFwobjGtL5mgOEe9MDJRsrTMRqZfScS
	 3vFoFGtxeuQ7r+TnAjD2wf/1OYU9Gc+6kNh5+1BTp1jVLITmgy4mTghLB0cS+GbQXt+Y6
	 1g81zPnXiiZXUkbnaSXICmej8wq7OGfloBXra0t3pszrbIpJnrxiDpkuNw62JTC8wySTw
	 CcVomZQL7iVKr/WkOwrhA8O4Xbj9cBYOSaJCKjSKvMT8hFx/RD6r1q/16+KbO+nYNRUFu
	 rf3391nCPN9W7k+r242HefaALoLybm+QMxsMSCk6jJfwraEzGCGF6yng/ne99iQ/pKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
	b=Xwr/gcEYRlRDzVz7DKs4hilR9eaak9MdfxrQA341XmEPLdBIKUSn4Xq6iRFP773l1fYc
	 /msQ+yr+TL1TyeknshvSiGWgldlwSFfbxKoOuujXFZ1Yk5vZeVENeJAw2IJrHlUeYkkPY
	 yzgUOQbKCi20Z+Jzf5W6Bnl6gqHMHLLHVhZCJjxU4gFTeoiFlbzY4K95mWbvq6wTtWol3
	 T4r2LV8Q4ZIXh12zWCBNhCbqx+agz+5Sy1MqF203ncWDo2JoSQHMw3t7XTD+QQC4IboF3
	 oWzDc5Cg6+3RW9Wv3uuoZL+VYzgWu/hJtp3ShAKWai0eUda0yHATWNMExuQ2KHH6tew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H2NySs/w";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7499606A32F
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 11:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7499606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2NySs/w
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7qTa3530191
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 11:42:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=; b=XHZiqs3tfyu3XpFe
	qDD97eaPvXHGBDI+5dlWbwN+fAEm1G/TZ5j7OCiq7i6c7aVHL2pdXzrWiTnetmGx
	3Z5V8jt0+Fgir1JkVItDnUWF5EPbmNVfZQOevcOp6bJGf11lXKC8VH28d9t1NUjy
	m3Zp32PQSdlnSVsu+lUTDnkzFhZn0lQtAOGKcxHJ8z3k6F0kfxQKgiweHL/EoKPi
	Tg//khwWfTrVBp6HuXtZv7338tldF1K6uunfKvJ8P/2wAUCN+6STJE8/5FdngNYr
	MK3JDh84insdBrPV4MwNEdeNtmm0NYqHnCI3HS+PBvdhlkGVNxbA0tFtWQWCYL5s
	ykKzhg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh04fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 11:42:46 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd762487so96663836d6.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 03:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643763; x=1797248563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=H2NySs/wfnidwR5ps/ORyYihZrinIZycOURQugDr5dJJcPIjW8BLQ6eLU3XnNJj6VV
         Co7PI65H3L6Hhvrxlwn2qBNZjHcJakIqdDfACLmXaMku6YAN1udga5qLyM1ZOWzkYjlk
         wR8vGNtzwe6OONuuMBBLtgjyv3MX2LJcBB0GssYTgxKlTcv0jXX2CtCskhKqlTU8oywE
         GUj/sMgedCq+fxe/k/BfTmNmaxD1YxdjAvYHwOlZIBVEu8PsGWN043AOWQSZOfFC37NY
         t/kx4b02oTy5a/j2tVpzpE6sriKcME9gsaaUCfYECsSjeH3pAO97ihSGDYTv55kkLM1f
         97bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643763; x=1797248563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=uAaogzsw7sPuxXymOdSSlr1SCD7iIxb0ry6rBbDkRpwOXGRLWb6Camu7J8Ny8kKTt6
         oVs9/Aggp2cq8CJir+5+qLML4dXGB6v2rf7rVi2YX2nnMUyLwUxxeWbi7XmouEdXC7DS
         KRoQMT+kr/Tv9lBkex36jDjKfONIrEAOKBbj4OGEC9OSkhcxQY0wo7JkcGR2FsShahcP
         rA6y7vNCz+uZ7lIRnWLJUI2WCcgfUz/h9h671IPr9+noAOLC9mcf1FLELbTim5tdu3/p
         fYUXsTlLLQa3v4F/BWbrAAbz7arPT0IKhich/LxWjbtVdgB+rZflbKc5Rk2j3jKs2xvK
         ED1A==
X-Forwarded-Encrypted: i=1; AL+hErEhyAv4cLf6mwQ9dpodVHvHtmyT6hN6zOeTJMjiCfErqaHErorniXUDioDbQ84blVcGOmyxSeXlVA2u@vger.kernel.org
X-Gm-Message-State: APuU4Z+t5Hw496v/8K/BIDqX4MVxCkq/hpakuWD9wo13yPsq0qbJlekX
	PN3nxTNGP6B4DAbnPycEs+DiXyCxgoQmEGQDKrKpOgsGHBmxOot2exiycvDkjYAGwaWcWzqgYgB
	EIe+FDZiju9hCOlYIv02I4aYnbVq5BITuWlc0dICJVxKOlnGagUhqaRmGR9qk3j6P
X-Gm-Gg: AZFdTZeS5kkKkURkce7cxwyDqzATNHz1HV6eRqd0btJSoPKU+z0+Fu8EvfwGl+hYSe5
	8nY0Av977ixt2xs6uuigmVP23Q2PZXB5Lx2VeaH5/7xfzNEC4pdeOJQ08IJd8c0C+ZXCfKFAMWU
	0CrYilHzlrv6eEH54/5riwjsaiXVi6+vz2HlUpNt1i8wrLk32IW6PnjxJi6eQC32tsp674Jn/jQ
	pPeMzjAOFmdZKtr/y/yyco512C+5I8O/B/BzZv9p58qg+ZjyuiOAK4CnUwKuLCgxXlE2A3SZGaF
	5hEJwXE5eLtJc8aEVyOahmqhX3l5bZunJ6Em/KiecrNM7puBH3MZJ7RzHhGGeweCxY/2HHkOCDN
	X2VE1/Wvbn4EURrG+YnhL1cCDXCQsH+P38CI8qukhj6YLcfkqZN5d5rgJLfORzJs3dvDeTI0jip
	YnzZOIoD1LCR4ejAgZ1DcY3Cud3DViRqlrcLNuVo7wFYVnCpMKEbc4Nkfo16qczA==
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450831085a.50.1796643763197;
        Mon, 07 Dec 2026 03:42:43 -0800 (PST)
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450827785a.50.1796643762757;
        Mon, 07 Dec 2026 03:42:42 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17d428asm210535175e9.4.2026.12.07.03.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:41 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bamvor Jian Zhang <bamv2005@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] gpio: virtuser: add a selftest
Date: Mon,  7 Dec 2026 12:42:40 +0100
Message-ID: <179664375691.62285.11952195811077072957.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: us7nUdp5kxQZgYCfVL3N2vROUhGCCh9H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX3od/r8liA1ue
 fkOr/OfALOiL8sir+0BGiJf9rGz6H2HF4d9t2zsbom6Qp9OBnIU3n9D3EWqRV3x3tdlgItHrOjq
 YgZBrA0xepdIVwdLL7GuHFfaP2v9mgA=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b169bb6 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SGp9OhRWwx7w_kg9oLgA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXyB/O32PA/6Or
 0H2xKunrGbHpzkv0rYgV0NIOEtF8IwyYINe3B6nku21lgRpcOyp1PvVC48aTXtD8QnU1+5WExur
 PVfNfXBQSE3ZDXZPuAyGGzhg409DB66YddvvFDM6dNUWjOguP4me6cLXbGVaN07wL/YBNECqjUR
 Z1C6mDoGqYiB27w/xlBdx9YEc0rrFzC3+nLcpC1FRgcFBjNwlecGmZKektup+gmZbWSSUdodsQO
 /+ab0/Ravy8LaueE5gjsOwgdzdjKEHU1bcZSLvovwrv8zr4fxhme+f5zKSfzO2fg7sOECSz0pW0
 DyaZCJ6AgJWH+sGLBS6hqQ9h23n9i1iHzn/I/aXN8o8FTEVfiZ0nKg8mS6JHwZRG8iL5oUSqVxk
 R0lgwhfex7k7IxOxznAF4c2pneQHswZKrM84WFUZgCCtz0q3Ga+EbAEQObFVzhfd48JGHy0oH0S
 B9zHFz5cDaunG8BY5/A==
X-Proofpoint-ORIG-GUID: us7nUdp5kxQZgYCfVL3N2vROUhGCCh9H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036


On Tue, 01 Dec 2026 22:27:01 +0800, Lin Tzu Yang wrote:
> gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
> do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
> Writing it turned up a documentation mismatch, fixed in patch 1, and
> two driver bugs, fixed separately against gpio/for-current:
> 
> - "gpio: virtuser: fix one-byte overflow in lookup entry key show"
>   (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
>   test 2.3 reads back a 4095-byte key. Without that fix the read
>   still returns the right bytes, but KASAN reports the overflow.
> - "gpio: virtuser: report the right dev_name before the device is
>   live" (sent just before this series): without it, test 1.1 fails
>   with "dev_name changed when the consumer was enabled".
> 
> [...]

Applied, thanks!

[1/2] Documentation: gpio: virtuser: list the accepted direction values
      https://git.kernel.org/brgl/c/0c19b9aaa1344cc79766d4cb97ce5688f191c087

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
