Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336082;
	b=5Yw9m3c42hexkqjz4crZRTM7KVaY47hIo5mhKMlmVN51wqldOkBBIKvIhEzasjhSppXO
	 U1PU2wj/jSOJmD3W3feCbQcOIHkdkQ/Qe1s6uqkqU68us/HkTJt6e6lWbV9ixR7X3dKgd
	 MlUWr2Bfh6wDqFZs1eUX0hPkUxbulWDrNUuQ/KYrpZ1Y85/FIBgXkNG1mxIV5iT2smAku
	 WB325vrPYsaIude9t07UfpwIuLHDIlt2OEUif4ggQjjpNySqGJ9AHYirMHL0KyW1BvIiq
	 icPws50Zkb9NLepXZudwnF45KtwU8rJTQ3ifIfHvy/hArJk62lJth/N/JhmwsqeW9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
	b=sQy+dQGHIaUYzoy8P9+Pl8rEfs5HQeLqNgcEAa6ymIOvFeWFsrKqjuLG2UP1NIS/7xZN
	 ygRkfGW887EHUWWVRPBMKPMblp9CrfKBhY9BZhWizOnN8CeddSFWV+UYXL4Qg/Jn4e6sK
	 GA2mX3pmPG+GhWlgRYYKfw8XsklcYdx03MyQ0eu4BywVhAsTeDCXrHbBsbje+00MrGGO/
	 w4tcnly7a49Q1qIIegesbfqPvBW25M6wPCR5kC6Eo4J0ydtZxGemC8POZWdPIGi/UMkvB
	 2uVr71EjsN4JePvnCFORYJPd42O2/rWP8pRSOIxcjymo4Oq5qS4hQ5/jCfW6p0RJd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DufdtSPT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D2D606A32F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 12:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D2D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DufdtSPT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF93jeV3215748
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 12:01:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=; b=gSBMbBNdDyZEOgyP
	KI8Gpz7vM2ySt8+0xH22/sCw4NgjE5DMVmB0Zi3Z8pAvzVwwvqhtZkBU1gTvBp7t
	uq5utyb2ifIRO1JtHfo/WXmEi/u0BHQD8I/VK6Iyk1FvRR1yYzjMCRnYSB54OibE
	nJI/5Ni4P0j6e8n6uFPGxM7vCPa1cyGjVlxTWxV+TL14gswrHA3ayavbTJP8+G+k
	05ia6VYuoq9FWKiHBpW3eLxORTv5qRO7GoTxxDN+RTWXObzmPU08jobaSQEqHa+7
	yWN0Mb3IpUiOfq5I1c6V664L9Idl39aLP5HRaRtbP2uXv/HULpZ/WWroELStOIK7
	Bzaqcg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gu7gu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 12:01:20 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so15827e0c.3
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 04:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336080; x=1797940880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=DufdtSPTjjyvCwC6b+YT6k9hUZOJ6WtoQ++rhd1Wx7oJieQ1SCnMSKDX9gztJ1bCcu
         YhzducsjjoZ3sP9dlJXDhOgk7SOBTZuCvul8sHli8Yht5VfatWWISkyhX3kOwDn4ORvH
         jQVVMVyL3WRYl4cCoWeP0ifvs02qS+W74kJf1f4ChbI30PUE4XKdDJfKGLYtBDgLisKb
         Fei7pgvBWY53f0oBP9IIE0Ap9GtGYjG+329cWLHY9Azc8/4b6J1HQM7pvIUI2TnCJcFP
         bYjWxNoCceyJR5BagNb8Dw8coy7VcD+37i3q/qTGUAs5jY3XZa0gHpC7sMNvO0HeTDDj
         tWGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336080; x=1797940880;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=a9/itUlC0KWusAnG2B2O3vESGl1OCf34o4ZV/n/lyRMTKlxOEJAzThJgckMS70r/GH
         uUnVvADlZ6gjJUFFyccL3eX8YLkVWj4BiL2rrS4VA2RYczrCtv+MIZxBDRUfgaNonLvR
         50NIU5LZw3aFaCf/TnPLI/9boy2mrT90b2Ax4ynsrwnfhbL8QVOuxyQ7pXmpV4ldVDYO
         JstusTnsZ+texvCirpdpEwXvXDGBtWdHj7IU4HI42nW/Ckw6dbUfGYUa7wbdU9t+GkHG
         0qNQkFPgTlqSnX+wT4HP5+ISNg2Jw8djk6GskXCrnMvMkumJu705m/2868cGJJU+ns0K
         LYMg==
X-Forwarded-Encrypted: i=1; AL+hErE+a/7haISuonMqbZSBoDW/XrjN5UM/nrzY2EV6sUNxpDhDSBmsKjjRqWVlhmhUE+maNL98ZhNfUnUq@vger.kernel.org
X-Gm-Message-State: AB4q+uH7JdEISW7Lu73zJ2SADZi691uLU372CY9a+np+r5dfxidlaO1u
	N6GZiJmW/ECNbhIvShw0AJ4rLI73IP36EM37KzbGDH4OGbhNdISWM35AYe5ZNEFhZeJcoH9D025
	UX/FF6Sgq1wTVEt7AYOS/7xEbobjiMYFFKH6VuJTVwreeP09iIO+MImqei9FlDis2
X-Gm-Gg: AZFdTZflYNxF1lYYuq7FH6ddtZSkedf/SCVFuIuFjVEgsihFfoyWT0MzhxQNAebcQgj
	FOHmiJVKKeYkNRHtiyfx/sDnU7BdVMzeefWLg1Eb9VtikPUdbLcQWTz5Dk0Q6tygT0Vaf3cwpp+
	q1ZKoHGbNvzl063FNI1ENYZKiG7EUdYx9147kC+Xf7gYELKrTIVUBuBok3lVK4SWTc9U4EHfSBA
	igTzhzEL/5AQGPXW1vdvn/DcckyyHLUkEmBpQ6Yqvu65ldLm/5N110KHLsj5Lr9uL/dlVeoA9lk
	uQhauKJZh8+Tsaw6abqK/whoKDmPNbZaTON1lfT2B6OcSJ/Rb2D2MQybVkJj5wwkCKavycoZcQG
	tAS+Of80OTjg171xGVnPD5sHNb0tofcP15G08fx99katHg1eBI2BTYA/tFz5Sx3BTuNhwAWg=
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260137e0c.3.1797336077610;
        Tue, 15 Dec 2026 04:01:17 -0800 (PST)
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260107e0c.3.1797336076961;
        Tue, 15 Dec 2026 04:01:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm51735666b.51.2026.12.15.04.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:01:15 -0800 (PST)
Message-ID: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:01:12 +0100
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX7/o8hHElnhxP
 CPSsS3AtuuLIdnuaVz+qhXnFIwf9TATd4kpqzJwapKdDNWZDIOKB/bb40Jpn6H3F1Xikas0SUUk
 lJuqxgCC5wIn/jBvLqhw7fZ1za/Rt3E=
X-Proofpoint-ORIG-GUID: -wDIrUjrWgs73d6WPSY9XVU3fxp5XPc3
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b212c10 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Oip5T-LCDctqVLc9nEwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: -wDIrUjrWgs73d6WPSY9XVU3fxp5XPc3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX2YtxSfVfzIlT
 nFvPvAceuikxOpsMP/rihDP2F/McIE6Z1ph/Zq4AFWRtCRHaTBVKvO6CcWwlyKrzBJ77i4C0egd
 w6jVJgysN0JFyfHhP/zISAhEwPLbyxx/RY3rERY5Dt6+9GBmglTPt9BqTUu2HyPzswEeQ3Yv51i
 ZvY8SzpJ3SgTAx60buTom37+oqc9yGkth4BaBbqoxO3xhPQOM8e+l0ZV+lF7JCnmJMVRomoENEy
 IL5EDTrqlysLstgv/SghwKO1nS/LOzQ0Ok9w17Rd9lireuMdsBO6p8j1gvihVytbTTUzP5zRLv6
 ERXVFGEazPHNiC9WXpKl1MqVKdRHbsacPzOfiZMd8d4dubaIuBVYKcKOpAy8E3QREdHPYmVUyO/
 +vWhIiDEdbpBryhU0cfmdT2xwEysWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150047

On 12/14/26 2:17 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens when the ADSP restarts while the audio
> blocks are idle. The driver never programs the pins again, so after an
> ADSP restart every pin is left in its reset state: an input with a pull
> down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> the clock and data pins of both speaker SoundWire buses and drives the
> SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> attach again and playback stays silent.
> 
> Keep a copy of the values written to the pin configuration, pin value
> and slew rate registers. On runtime resume, compare the configuration
> registers of the programmed pins with the copy and, if they no longer
> match, write all saved values back. Write the value registers before
> the configuration registers, as lpi_config_set() does, so that outputs
> don't glitch.
> 
> The consumers of the pin controller resume it through their device
> links before they resume themselves, so the pins are restored before
> the SoundWire controllers restart their links. Pins are not restored if
> the LPASS is power collapsed while the pin controller is runtime active.
> 
> Initialize the lock before enabling runtime PM, since the resume
> callback now takes it.
> 
> Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> through the remoteproc sysfs interface while audio was idle.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

[...]

> +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> +{
> +	unsigned int pin;
> +	u32 val;
> +
> +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> +			return true;
> +	}

Hmm, this is a bit of a nuclear option.. But I suppose it should only
take a couple dozen ns..

Konrad
