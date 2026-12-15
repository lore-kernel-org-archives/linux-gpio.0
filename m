Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335849;
	b=N9bBO00zb8u7Q/VTfNqF4MUJEWq6C9UgUcCk9PAdfQYsFc1EY7IdiTmEfmW5a7R3/yAI
	 C9IfXFnO4WBbhAq4DIiPhftiEFYwRLzBI4F9kbRYjsZ9k6UN+zbgpFYM32nKZBUjpmhml
	 56VjZuvFQAZ/a2SNa5Pok7D1LdrkYsI3P5ZwrjW7KSjdxVYUsmPVX/m09xM+iAGkPlJYP
	 KPFuaL0SEPOPUEGEASIZSZBFTa+o4TJazKK4PVVfdtBRUO/S0cVGoD8J965jpsEf+b83h
	 JvsQN6+DLx0FR50FmwNG2jkbVRanAtHm0Tj4+2D6ELMBKNvDNnzMZ9eThPki14PG/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
	b=PIpxk5gjQNLZveTVmroW5Xcvuge5N6JgQT6GYxJ2qDV3/r5wdcfSw3mMIWsJQo1g4Osb
	 uVKlgsN51wsIRE1pP8QKtS+fEWpFWORQXbGIWg2WHtvtvFfQHDFKjMjr1OArtFOx+V04D
	 q+CrM/14vwr6i7zXeJ9OagD6/g+79AS8HOtub7dOkABKIFjqhhKmwKop81bPkJCV7FU6P
	 ECYbL1wZvslW64ECT2WrL00WWL1NsBZxRJksr5ei/tXzIUDUyx1wCft4yC8mGzYjI44iP
	 m88DtYynvbVXig3caXmeE6wWDxJMbmlhdAUMEgpBXC9GFDSsG+0AqifgwW6jU0IkOrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dmiz9C8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2C2tcS8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA39606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 11:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dmiz9C8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2C2tcS8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96CDm2933542
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 11:57:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=; b=Dmiz9C8lYXZkzZ+c
	+vM26fZ7cpIfxbnL+ZiLPj8dGbB7Y+z2NmJTQvwIH1Ns8a8iJumOqawHSLBR4L74
	WUTGCm19s+2ZSXK8rBUxUHE18/CzTEdtuYwKWWj3zneKwnKWtvsbFtdOruJ3IEbX
	XtRR1WARskH6FyW3kJ4Da/8voIRAe0xN/n5vJEn7v//KixqnRjNcXo8zkuAtvdQL
	C4FAXSEuFJccJugsjf1ldaU6Mu7i6Xk1+nXc99G3C2w/RQFtQltjIMfAVeuJa1GX
	b05/I8b6/lXAC16PrtcaPBDloEmhIxzTLj4ZhFgRWHGpXS2PmQl2EFCMDPvhBc6Z
	9HZKnw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd524wt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 11:57:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so922081cf.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 03:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335847; x=1797940647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
        b=A2C2tcS8wRNnF4k9Xw2PNULwRDhXsRsLZYOAj1jwsUwsa5+iluGEJTduOfNPzGwv2u
         zoKqJDNjpjJwG43sABFKsFEc/X4Rc0dDreflsrUtsMYSvNDBDgaMIgiEeoFobivF5nZY
         w9NDLUIKHx/fXtq+N0E/HkKaGif82pEKSatVAvMPTF+PhTWnZd8r6V0F9ncNY51hggrm
         FcYFLBveuOe8ge335GY18iB2lKfIPJV2ICxflZYTMSS8+siQSdimMJSzC6lLsO+Hu6VP
         d8QyxgmufDLuAVeQVVvxvDV/ztOWJ+GuGGGOStbqobbLwHn/CYBurG+s/D3SY3N3yzCB
         RFcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335847; x=1797940647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
        b=TVUCKReBYEBxGXK5p5dOihR7UJHRcIkRaiprtc1Rj4UbqAwwNwL68FUQIDHTpagHDn
         suIMe0MMfzU8W380Bx39OHbuoUUWmnacZZVUCYkoLUXsipScvKGFxmYBQkRZvF9eFvok
         ofBPkXUNNwtaFB/y5aXZv2O3Inn0UEV121QG47vfWJE4ZDpGc84GqnLYf9ZrCc6ZdgF1
         IA1nROh0W5rNe/YS4aEG/Ye8rx4MqZksIOgnPgUiITV6e6N1iGI/rqVcMdNns/sdvbim
         wKoy1dvzD8hl9z1RfD7Temy3qxPno5Qh0/WsY4YVoS2+hPYLtqgOlWfoWSOoOgy/vzCI
         Lv4Q==
X-Forwarded-Encrypted: i=1; AL+hErGvnpdlOAiUYareJnsoWmNwQZOBY5QvVwn6x7TQMtWA9l24OTc/2/r8W5BllG0Azpyi5Fz7NW9CVGlF@vger.kernel.org
X-Gm-Message-State: AB4q+uH3K/FJM/83pXKpNy/ak2UqM9cj9j+l7qaHlPClARO3dz3C44+4
	gp7l4EZDTNjVs6PJEoDmtEuUktCqiCEnroXe44QoCm5JX3XBaiiRw9omrEHVloRfePSyOZPgR6g
	uOJDDBJFDXf5jE/Cjjr6KrJouBsqr85z/b5Lc5VT+PjAxfGu6xnLahjYEMj6lighaIrTCI952
X-Gm-Gg: AZFdTZfFeNwk6jqNlWU82RNVH1z7SpkhaWOtl2DN705t+vnaUBmElfnOSR/pEo7jgrt
	5onD15rUJB/JHU9WUalTkpmi+5C1qEEXKbUpN2iliT5MbLQKQ8hlAcbKXP7jqiAmE9s1TYC5fNK
	ijxTxZwd5uQNUiw4dkhWULX87XI3xWBRAl0w6dqH+11iWXQqxV9/Iaf/3jMsOdtagwfib/pjtuC
	xs6hlrn2A1ztT3BNDnen1WbXNz5d9yN/WOEwCBSqjz0g3kHWxwDyzbWDtcLBMhh03f454Q3V+4r
	/3QA2YBJZaYqDVpsw/d/zDNBf3nHoyOvZMFzXtQnIqqob3tCFGn1w+Gh9x91rlfM47YNUraZQ4k
	ANhlwo0q2oFNSrBYfZvFY6Y3HWHbYqI1aBO87AdEv7G1Fox+xKW1qsLu0DD5lcdor1sqN2Gc=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr35363421cf.5.1797335847361;
        Tue, 15 Dec 2026 03:57:27 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr35363031cf.5.1797335846818;
        Tue, 15 Dec 2026 03:57:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893dabsm51415866b.66.2026.12.15.03.57.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:57:26 -0800 (PST)
Message-ID: <009c242c-d108-472e-8cd3-1007fd88d522@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:57:23 +0100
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
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij
 <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b212b28 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=n75Q-Wgg2xP2wtmNv10A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX9wcx91GDdzOJ
 lbyBQBz5MJR75SK2fazNZqpfk5wrnOF6DOgh0oim30HT+l1IDvWn1hDb+K6EKIWLvbBhx2C062B
 CN4wBxw8XLGREEXKypEPFKzUg6/mxFfurFwvGBPjiFahxj2v4OTDrkY8PXolCg+aToPNzvYb9N6
 XBdVA7ItcCZKiBXbEAZYVgCcm62DnM07e1d2Kglf3sRlqQWoYeou1nZr7ndVe3wp7z9DYOiy/lW
 KV5G7xs8PSb90f6vM5dicA9KV022SF1Fz5DxnPem4MCEfrw5UwpAbHv6df02i7hEceaP4RaaI54
 i38wrGxL2OWxr82UksEM5FS48xiymvajEwz+79QTu7kpQFeJBURVmCC+xlXFcLzZAxOh71WnkQv
 JvbXXzgWXSlMRKinOqpdjLUAPPW9sO4eo5j/RjJda+tBzSXmXGbaX8qNTtwgT2D0M4X1xSa6CFH
 xG4lWiZHpgxyBQFW66Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXwEGuI0cmHxvI
 iUZV9q6XX8rgW/aZuvYFmnq3/P1Xv7rZr+F9GH/2MHE/HiVLdxAsbONUR/aPkTx/rkqhpqNmb+o
 +yX6MkrqgXLI6Tuh0hZ+TyXtnbSILgU=
X-Proofpoint-ORIG-GUID: m4vPy-RNi5414iusRVpHpEV5-9UwhVRy
X-Proofpoint-GUID: m4vPy-RNi5414iusRVpHpEV5-9UwhVRy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 12/14/26 2:17 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens when the ADSP restarts while the audio
> blocks are idle.

This is *very* specific - does it not happen if the ADSP restarts
while audio is playing?

Konrad
