Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140453;
	b=sNWLm7zUQrmL8s2agqMYwlmr0Y5K+2nnm5u8XY5MrGBl+2n+qXzbaMEwYgPAwFsbGpg3
	 Uglgnfn375N4yinkud/OskGAch+mukgVIyxI+SFzj0fYB610N7JhMIoelPLUqCaKxAwc+
	 SnURbzR+0JB5qRDeRbjcrgJNQEpsAM/ProvPSnAowaM07Q1+uEr0+TqggFtHE8QExN+C7
	 00bC0p1m2nzInFPqNfl3Nl8v6PEAl9IuDCmLkrRhX2qESvf48BVRpsyKbfO0fYOZvw4ql
	 HfWckGmk4f2UzntnBwIVnoUq+/gjWFXKl0+JVq9Tse552l7n4+K7nHdZzAJTE5Z7QxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
	b=LqfEBmoKtRnPt055Usd+OG76v57fr+6V933KB5CFkEPBlm50kbm6bCUFIVr+ue0Seo/z
	 hnLbxQBxvYw34NbAzKgqzVjn4PAy/RnkQXS8FjHV1s+Exz1tKDKeSXCYwF9YUlg4LOn77
	 xNLKNfsNpqLNZNGcX/WoLH1+OWtccM2RoZSC2FcNXS9ftJ0H/ANReHW2iN1nB5nyTIYx/
	 7p976crBpDpU0eM+p/i3Hv+BMqH/FejMzovB5PCJIlH6gnRAGmDdF0fE8FUABGUj1B4Ea
	 ymQvc/kvOWYeUw7W+cwzLjJvle+NcbkvVp3xl3qs9LFoAfr0nje/wh6IiCFp96mt+SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxVnhV5X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWwnkRJG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F51606A325
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F51606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxVnhV5X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWwnkRJG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6eUa2347298
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=; b=HxVnhV5XHoS8NlA1
	FU/zn5sEIt/hrizF55uC3WE7TMdzA4IyNy7h8KJiMwqmIecQUVpUA0clLzsLfM0N
	fNlWswhpHzi0FD+TCnfq3L7xCaXreuB5rzz2Y9bK5TD7sS3BTggFkkKghdo0uklh
	hyaDwTfqf8uh/INejPwTCWuMO6rBRkQy5eCIfeuPfasDLmm6mPPlH/87dlrIlz9Q
	NqCcc7QoExEiced2biUf6A26DcEsviy3UIA6p0IW14noFmASae+IeoTBrITceiEq
	iql5qezXkTQhL0+knfHjqRVQSPjpvB0xBP5kRxSKpHz6HcVo8qkvQYtri6H+Ni/N
	FeKLyQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj7mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:54:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94964828890so117631285a.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140450; x=1796745250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
        b=VWwnkRJGdY1kjv6MpXrXOP+LQXUis1eQF0LaVqaO4HpgZbfT+g7mJsFpHmnBSUm5vt
         OyC72zzIuKujS6v5Xfoanv8gJO5/N1JR126pruwihk6j9oDtFdV3LP09L/cIThncJxZ6
         eMWku/5zs3PNFXVOuPLnFpx6KZ0hY129+3gr/zGMVxu7hRWAV1DnocuNkncfrKTi2nA2
         Lhl6iHpYeA7+yRj1Ah9eu89UTrBuadapaW9YjAeiEnkE4Iw+taWiviGMVbeqWHioVnLy
         mHIpx0XNeRgRGOZ4XgrsKhcIlugaBB/4kk5Hf7yV+SqEYHV1eBZoIWQkSU1BaQzneycH
         glMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140450; x=1796745250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
        b=hjypkfNDO8Cc8h+8Ng8tdcB+s5cchL0zHfV7piRBBUKRBQCWP7ooX89ya4oX3nEl77
         7yrhjPiQW9XPJd1nKo/pVOYeS8X8CVgMgf2JualxnRkiq+ob278DnEXflMXuEsMNMSsd
         6Cs3pSCqIWkImydf08Ln8RjeW6Tk6dY/G30hfWdFYQWlcAEakNWVyeRb2c+z9RVmCbyd
         JR7mC6hnymKFuvF70blxYZoA3EvLkkNfTNBjl9bM5QcPnOqvJBzoRObtt6zLCwsrrUUP
         byS6w0/0A6VN6XYGPYbnoaiDNcVRiYG8kMTBah4klnA4eK2OwrVhfg+J2wRtDq/uOW83
         gSZg==
X-Forwarded-Encrypted: i=1; AL+hErFK/vGCJ8JpZL2d7/3xT4510Ss31rbZ49SVkz354PN4k+hdZ52m/sQ5fUjBf2emQ1mIuM2JfIJMX5VX@vger.kernel.org
X-Gm-Message-State: APuU4Z8LL3ZpXIRXUnZbwpe5Vnc2OS3xgYSF4T+iFER8eSXSBBhbzhCq
	lh1nFXVVipuCzRaYecE1h+Orlw5L5Z5qTT52iOXbaOGthImHEz4PMeZepodIOfG7DXJHcabuORP
	aRgPAwGoHC6Th3/UOsZrgbunXAbQjt1NMlbNgsFG4eW70LfwIU026olJ6DxMmNGB9
X-Gm-Gg: AZFdTZfl420jAQdm4wKWyQfAQlNAH01N1W89JWR3eet8/mBeJoF7bsAytXA2eRqCsF8
	J/4X9j4PNsfVEI63CFBUPm+PMUDoV8bazBK1sfIVKG1NNq15QZMa8xwF+ndpmASNJEnQg7kqpdp
	EhDI3iNWXztMNw+/oE+KHYTbtHXVv45tDiP846R/+ENvAwV4jPlIx6PAFgLkGg9SebOj4aXJWSz
	xyVkUE4k1gr3nt3Y98HMnRbgNs7CEYulneDOUj9Z4zGJULig96HHMH3fKZwh8f1nNpKU0qCw044
	Sb7o+97Zr/Z9AyssH/ktGD4zutWPF9T06z0MOPbey7qleJv0JEieTAJJU2vbL8RCbfrJiIbC7jv
	G4WZj3lIZVq0dYSkvP3epI4axPPybJW8UgtnTJAwJWO6GME91ad+tnfpqlDfg0WRcqbDxmA==
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1994415085a.3.1796140449899;
        Tue, 01 Dec 2026 07:54:09 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1994405985a.3.1796140449098;
        Tue, 01 Dec 2026 07:54:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm2044990a12.12.2026.12.01.07.54.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <9e24709f-6b54-487e-83e1-3357c740aa5c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:04 +0100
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
Subject: Re: [PATCH 5/7] dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing
 parentheses to pins pattern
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
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Lyp_JbCA8r2PgvZKl5gR5IR4qfUHbYKN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX7lBdGi8EgqZJ
 a6BK/iAAnW/IGC9gJXkL+9PfVsqoMOO/1F4/6NWYsUN40cL6I/3WfXw73VWqWb5/9HEuL5k/53e
 8Ya6/N9XakmUVAHAfD9EtDi1XRXNqIx9uVc5479D8ud3SLNL1U80foOEox3GBDEsb/L4zP+LtVQ
 250zpqk1GAAWDQ2av3FdwkSFzJN2wbLXbodME8alW+mrs+2x0H9zayM6KB7ucnxL675w9MknDf6
 EU5CwtcmdisXcy5m8fCUfNKthpjm/RZ0NxaG5uh6HxX6GrvNcFe75jM2xKg0QrNdfC62hq3MYK2
 numUqL8x0J3NskI1ePBj861h8lO5J55v9Tvw6rxYJLRI5RKz9QsVdfyv5JFSB/HrMaYSt8KRCDd
 yfC78F+qfHr4xGl/bbMwjGDuNu9CgywtTJBV8uP+xwCYdrDPMcZS97n7JuX7XUUGx+1H5OqxFoT
 kpar+eUPWEezX5vh1tw==
X-Proofpoint-ORIG-GUID: Lyp_JbCA8r2PgvZKl5gR5IR4qfUHbYKN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX+wmyfmMDDjt4
 S64GS79odQrvqDZnJt2k+27bP95FQqF/FWko+KVlsWTfdbCpz5bZC5uxWzhXs+6OYZ/oU5ToQ2I
 lfaZ1WrXjiVgQi0JNsOSRbXjG4TROIo=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0eeda4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MmodTd11rOpLhp3wafMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The alternatives in the pins pattern are not grouped, so the anchors
> only apply to the first and last branch and strings like gpio9999 or
> gpio1x are accepted.

I can imagine gpio9999 in 10 years!

> 
> Wrap the alternatives in parentheses.
> 
> Fixes: d3decc70d079 ("dt-bindings: pinctrl: qcom: sm6125: Document SM6125 pinctrl driver")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
