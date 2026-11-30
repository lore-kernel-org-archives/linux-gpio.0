Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043653;
	b=QgB74SWzmng+jE7wPMmbS81pQpKHTP943L5DDqTt7z4wEBS3Z5NmHMD/nwAgl3CusAl5
	 xvi6DeK7sJayrFEATice3EU5rdvp7WzQmaKGB4ykMF/SC7Fych0oK/nOfNl1yV/mdyZQS
	 7ZChZ3x105ebRu+GyE/mmld+PEpWzvpmUFjpspJnYEZce6Sevf+f1NeluJbpH5ZD3kbdS
	 5xm6pUWelXE+FCl5NaIzQ1YhIaptzgI4ZWPUn4OJhHP2kg/oAYw43gnal5wwUlHTxT8Dn
	 9nfkmblwZ/tkhnsjygsvY3o43IPcqNVX/9FqJj1kmRJABMYLdeOoB/4wVyUd6WJuX9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
	b=Nmvum+l4hpViP2EZrahMi7jQIObVaqJ+/JMy0aoHhYhJTFsmkgMNC+VWNFzplgqMQ2KP
	 C7iQg4LsWngaZv2mihIHQMyWBEOb6g0c3rCYf1qL9hdp3p4OZBAWTc2U7WUZM3DwpiV7/
	 JW8LZzoAsLgzvtDFb4lCELkOla7dKaQYvaFpS3gOC2jL0ZKV+IO0v+ncVBUVwUJBK5vub
	 HiIHeolUtfRaD0B5ZUN9uKTOoO1tNtwRCXWSCtyB1VVLDFqnWycUUhUmlQXsRejzxjPMK
	 Vk3rpNsY/dX24HybRbp/fnY/2nqMkRPgwZ/Jq7fSKuOqdY/R5tirTsQankUX42A4zsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCA7606A335
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCA7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VAAJ367304
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=; b=GFCDw4FqObou5Mt6
	kLhXTvf8LZ4p+GcxppFyqYm+Bt0EZfNzRmpkC3RcWtjfWoXnHz3qs1s+Q2Is40cf
	ZIc00oc5WZ3xYWA7If1MED1+ji8l37LW/t83gmESt/GSm20ySvkdlR6SAfdLy5mk
	I6MkmN2cxEJLKfs4DkvnTZ6Kc09jvNeB5qufTSPGFihy8/cMcygnJhuIqPzDJ/8V
	LdmJnHHRzrFkj3tavS2Oo9taYmdmUgHH7UzWX3YECM0xsqj4Pta+QTiL+A5viDZj
	GCG6uxnGddfRMqyABWSLpbeIR9C3uiX8X/wqofniqfFeHfqD4pvNEFLvhEbde2Xx
	iCqfUA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1t71w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94993a54a73so92851485a.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 05:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043650; x=1796648450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=FmKvrth6Do87+frizeS97LP3zSpLNVwIsOWGTcHd68FhdB1BPehH3E7oSjmXl19yAH
         9qQZcZ8qszDgr8578NIyJ7YIIZlCa0tMruK8+PJTF0O0IHJIamUlHvDU+eozFAup5OmJ
         mGm+dM8HI3aRZuMNXx4r028OwHIcjFR/nqtnv2V1i8VKS2KuHCWRe/WORErbcXQQwJR6
         hIYOkO84lSX/62Gwju64lGMTmr2Za7Srwh++X+xoGVkBdgJ6N4PiqMQsoHYnrEytQbk2
         lvgpQ4YRCFxfaNf1BjOVqA1FUfIT7EkqhE6hImrtKfodiCLVD+JS3LAgd294dCoUWvCd
         9WsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043650; x=1796648450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=uOQWZlVxNsmg0gv/PcV3N+89uKlOoAhia4SZSN8f9N2EwxK6dyjxzr++W02A/D8tKE
         iiaP/SqeDmuKX71Ra9YUEqd7fZGd7MkctcD9xhaWLU80cqeEwp3EmuPY/4jhpant4hFS
         qqU41wg8FDYpBmhVvh66BLT5E4nE5ywLGZYOlWj50odLPU0B9qrktKcxjuG1PbELdYjJ
         NRtCzzeiNsa/3irJgmgCMnuh1thqXTQ+TcrGaYvQRzuitrKORAIy0T8/t+dTG9ocaZcC
         m4jzRr7r3oWlJwdidiCabyAds6D/ddhl6gHg0fcqletRL00wU6PrIv4AE2nBT3ZQ1DD9
         it5A==
X-Forwarded-Encrypted: i=1; AL+hErEmb++7VxetFoMiP2TAmM+MpINtQXOafDn+V7bTh7gZEJ4GPxpRr4xcsDk53DFmG6Zv2KBC4XH6Qflw@vger.kernel.org
X-Gm-Message-State: APuU4Z/BLftOgbIzI61wL78EoO16yVEfwJsWqnWO28xw76DUf6fIYWWK
	XMxEkwdI6r8Pgnw+hn8o65baHlhLaTzz0P0xX4hykROXSMhhjTccYg5FBR13NjLajGw2IpVyhs3
	DabPlIJ4tgKcvRTMZZA9RAvVG3Vgbe8g5mdqIlD2hPjGa9UQgJeu+3Im1zrqHtKxe
X-Gm-Gg: AZFdTZdB2WVaHncNFsQWWG4m0AtBI1Fe50/os31pUPQfYnEhYMo/xtNlJDZS2vwEAD0
	401as8K0pbg9TaEfpy6tVNNq8O5ndnpb7m1RTGVJYxKTr0VAMtNoZY83i/kMw7gpVx4BGdyjQR/
	YmpIoCvKkF75uF9WA7ggEgcFhanhpzHJPgsoayNBBYK8niYf9BJe85H4UM+m/kdzT3jP/EN1CSR
	cVay0xTjfCR6Rmcdv2Rr+Lie+okNrt33H6B1st4HuZ85LcmqPaqfZL1tXfyiBPnvjQyVnqF6Bfo
	l86/kIBoWTzLMNAqslcRzb8RggCJVI1HV6Ddrt9dP8u09bJnmmCKajlXDz7FPb+FEJ1St3hcNvF
	BmBW8sIChTz/IwVtSnVcfs6b5KflSP98E/ZNEXmfbiiuathZRfAEa0nqWtCxI6IaQ7FE0PZA=
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236252285a.4.1796043649899;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236241085a.4.1796043649177;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc316bsm1148021366b.56.2026.11.30.05.00.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:00:48 -0800 (PST)
Message-ID: <4adfb2cf-319b-4cb3-91fa-0c956695c32a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:00:46 +0100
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
Subject: Re: [PATCH v5 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe>
 <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d7383 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=L9TtxRHmsHhiT3p8ir0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: AYUxd8gAvFpTk9Jb6gEd-5n0oVaoYTvg
X-Proofpoint-GUID: AYUxd8gAvFpTk9Jb6gEd-5n0oVaoYTvg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX/ES87JWxbsVp
 z/oEThtugVCjmWbtTsr1pQya/JG3fhfzAJqUfIDQRHRsP28h/eMlG9hx/+R9qjrVf2dzOYsolNm
 nsbPcBdVDWmd+efKMYRRJKlaE09Iem+lXFzUBw0bRdF3VwyfoYuzBankRRRB+aD/ogGnnUrP6zl
 sOIUoOLh3EXqInHzaFHBh21osxDJub8W/Snccuxe76jRyqqGmU76IFanTnpfThAgPWe2RpIlOSR
 a7LkCacRqjoSF/Oa+1WLOMRxAJ/RvN4nOU0FVeAjrGF7AHWyZvUHLHbk7TEruoveEosR5o09iki
 4+4cnaJJMyXc/C8jwxWLzAyK48hk8ISZkqc4zB4KzqX68i0t5TFIDqp3lkOBapctjTTYwF8WQ0S
 HH6750ePefsG1S28gIDpKVtYPieCfS7yzP2MSolYsmnGgVn32r16aFwcwF59/WzC6Hk0fsQI8up
 hQnYlgs7WYYmU9xQeKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX65HRaVziuElb
 F1CKqOxqH6gB3D6kLcaTMzyF1IjILYhPUWcNo0QFap+YrRl2TjaGk2v3d8O9zR27vwbF4vY9Lrg
 BMc0B6jbk9KMtR+h4jKNFjwvd83D2RY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/27/26 1:51 PM, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
