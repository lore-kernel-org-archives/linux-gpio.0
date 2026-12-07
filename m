Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635317;
	b=sMAHK2iutXdWwr60oxFS1HpMC1sTN1DESc4zBV98GiewUPyJ5ICZdLrSx0aZl1JbZLfY
	 ah0o+X0YWJA7KcsLzbhCap94AzcNzOU4NBxJsMZw2Vv8+hAskFpxQNXp2JcON1/kxynif
	 uK4cN1dsTSf28W7gQulqA8xl+TVPW8IbNp7he92Tr2WuUeS/9XOtLqeuP4ygi+17g0AF0
	 LcNQMA6ZaIgfP3oUsU6ZWmmN5iDt6MsrDZyLEippR0Ws9dkO8P7GMuB8gJ6xHYb+6zRPX
	 hBGK1cLSKsN5mhHWeHKtdtj55l67+muu6fRBmzycAAGixBDU4Gg2FSSzg8eMe72Fcyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
	b=dndeuSs2ifXWTmskBEAr4NNZeV8yAeNaJiLs4PXSLIQrAwQyk5MszsizjLRAeWO+Yo1P
	 B0PyNOviV2X1k5KsgKW9LWpHfJOLXu7UDbAoKRPWTWDSp7SXaWQCNSUOPPojCtrw2IDtf
	 Ny8rTJpV2Up3sWbNgle1QfaZDcd9RAws43GREBxnhJ7fVplVdGTjIy6AOVilgzpkDXufF
	 4BCdsJQOHQ5giWB8jJpHGRQTMYpDtjPt458nOThF2w42mzooUjupPqSnJIH2smsUwCSxd
	 LQiZzpv2nmKdW8iLXm8lcs4jsHKmCj7gNPVOwT6zVyCqwSQmymQPWoAbfMcSMy8thOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E139E606A322
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 09:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E139E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791QO84066801
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 09:21:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=; b=jjrNvWEDPZBn+IOH
	GzRJ/6wag4lJvzCigAPLRp+kSR3euyMzFFcHhEiyFqfjhPtenHNgphIe+cth1Azd
	P9QlSx7wSRycZjv8N+YjuYB43rSBvHtYx8uVsK92V6JK9G8orYvB2Bt7YkgVcChS
	MlWurP45vA4SRUff0XlC87OY9ak+qGMr/O1Kj852NgpzCoA5fRhBWOdifv1/saZS
	Bufjin4w1JIjUk/cGJJdnBJBO5Dzl0aFuKIsaZFGSeoxGNSTNGgmqMlOAlsHbtMB
	DgJDJUwxgr2Adjj69se6+lGwtW+x9l2sxXEfNHCSwVVaC/sJGUPRP5E9RSfmOi03
	f1t/kw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g2nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 09:21:56 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db153cacb6so445434137.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 01:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635315; x=1797240115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=bxDjXplB7bdRz4iOMngiPy+j3Gcf0UGsuPJkvY0gAM+Fc115b5kp3gSqXzeqfPYw1H
         vuoQhumHomWaZFu1A0X8yHCy993GI8Zm6haWbcfl4kRzZ7SW2/VW/KOQ82O9hZIxSGEV
         jMoLZ9fHrC2Js5D39xY3Nhim1Eq1Yf+SDHvHAqNYaYXJFAbVv4G5779dTrBVI5NFXlyx
         OXS/4ZjT9yxZ0ic+NbvlVVxmTIfGwluZvJYqL92husuYaCsC0S8N1j2FjdMOR5SuxMLD
         lxmtx888lbDtB2yTYlf9r6pyofncdM8lLBr86BDu0+zKX8d9DV7d/Ol7zJL5HLpU5zH8
         Np0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635315; x=1797240115;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=UWkDOwbGT9Juq0F7WbYVVQqfRl+2MZPGjq2mwsXCw99i4OZppWd/K0orU/G79cpwEb
         5mHZGK8ferYpxCgqce9nIPTDx4Wr5gCggAyqGv/PFpLCNqFhSAuyWtj32CXUgS+7YiA0
         ZVzbZZttPNRr24oGg/c76exxwR8GG58Sh1qSsU3WRXrKooPeiD7jVb0hf/tGk9d3izHW
         X4QVfAa4GsAPHRhTkwBW2nDoDaVSmlC3KZmnZOWt7ja8wkMlR66xDbtlUg4Wig2PUc6p
         Iyz7+08sUeKJmkTqYsiiKpjAV3GioIwlu/qkAWeokF3eI1HYIjLaw9BbHP2T/kYlV6nC
         /FCw==
X-Forwarded-Encrypted: i=1; AL+hErGxXobe64d+Tnay+0OZs6i1m5ENlrFnSMSoh8633352nKfCh6ugBE1hbxaQDl3gUvXZMNnCg+03/WFb@vger.kernel.org
X-Gm-Message-State: AB4q+uFqMpZBx3vsz/VA7RgEmCehXeSzrKMfQtbMvezJ4Zu3sKWIsszZ
	qyENgsXizfqzlgIWSbziEEzWpCBnNNiQXivW4mM757AQBARDvnxuWJBAg7gnUmxb/xbVsYm6yNn
	fHf7rYP7CVPJHt4+vJ8msK7gQwey+iMIUCgQacNAKk8yzTf7P9BdwUVmsjSPRM3wP
X-Gm-Gg: AZFdTZdJzizYgE0x8l3E1dAgnDr2hm01kaMwlc6jEG9PatSwAyOI/v54TCMtUXHU71b
	SV76C/7ee4Z1KFGOjA2VkKFYW67mO1gf3STMVeAkXH2QW/OHHf5pCvagow+6uBlhLSH2qV4m3o0
	wEKJS2qoeu1Nj0fyPuxdLRxy11cOldxB5ooj4f3AIKaY5OPRJkhsRHx9bQxN55IeZ0Nn240tbgO
	SGBG/gyp/m1cNylaRlI33NsjYGjEFkY7I8JaNBuQNQFduXvf8i9/92cufrKgZQmh1NtZh00bWha
	5cRr8WYV2V1ZCaV7t1MxCsdpOUvO/gWpiDgKuclpyHsmA1R5vMzaTEXmBds81BNqEAT1AfYaU4L
	ZcsFdrtcrBiaLkhERAa2Uszr5pjvPATZlxy7jl75GR94e5FQMXUMqmnvUhNfOo7Tsj0y8fPaC9S
	ZL
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178782137.4.1796635315037;
        Mon, 07 Dec 2026 01:21:55 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178770137.4.1796635314624;
        Mon, 07 Dec 2026 01:21:54 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm21749104f8f.28.2026.12.07.01.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:21:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Mon,  7 Dec 2026 10:21:52 +0100
Message-ID: <179663531011.10593.13849719568034182388.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX5K2+G8SjU7KE
 qDorrnEi/PzXJ0POVThM2EFwJE8Vgk96ke0WS14HTMFqKEKoFb5Gv8XyFzWY4S2Kc5h7gqPmJ/Y
 E8dGu6QWSakPeoGWszeU/cxGS9ZmNOg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX5NcQXRNzYZ9T
 nILQYObx2fujOsSNu4YXTszA6iTF524j0oOQh99I0M6esS2r7rsh8GoKRX7C+11rQEJaAWI4yVO
 TuVxSlyBDjKxSEG7aBVi15bzNSC7YUR2LAYZAlK6lizgwv+wCWwDsWAzoSNVjweqptv9riUJ7Lx
 DX0R73YMBIcXGlwds6ikhWHHNJ5nq59R6xNdtXUp23rWBkfI5R6RIw453nP3yK59FNFZaHdecXC
 YlCkLa5N53ON26KXjQOsDyH7jSoFqwZbMUHGjQb8XvGIV7j5aGq7B0Ae+Mh2lc+f5OeZyZccgbn
 kk6MzHl0SeP2KCAASACZy5iFQtEuZe0dcRLXMo7iCrh3PhbA4pN0Nfe7xQsDm0qx9x2di7lSX5v
 oaSeoP9atJDI+jwpNLC4lydLBC4O73bOeBBdXPpSWEG21i1QWNcquEr60cW88dh8JVpG4mvEcy7
 yb4iCbgnzvPvOkOPxeA==
X-Proofpoint-GUID: nUyJyiHwslfLmp40b2YqMrK0KoJlgfKJ
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b167ab4 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BIhyI4_w3YRYnsbcZNMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: nUyJyiHwslfLmp40b2YqMrK0KoJlgfKJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027


On Wed, 02 Dec 2026 19:46:41 +0530, Yadu M G wrote:
> Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
> several peripherals (clocks, regulators, PHYs, resets) are managed by
> firmware and exposed to Linux over SCMI. Those firmware-managed
> controllers use qcom,secaau-* compatibles, while blocks managed by
> Linux use qcom,seca-*.
> 
> Add the TLMM pin controller binding and driver for Seca.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
      https://git.kernel.org/brgl/c/9fbcd0737373a0b1d4700afec59df4cc2cced4fb
[2/2] pinctrl: qcom: Add Seca pinctrl driver
      https://git.kernel.org/brgl/c/95590e651be665339592e019114261b22650a904

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
