Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081604;
	b=oTITkhulI+JFz+4YD5Btb2i6SMJp6s1YFAysoNz0/8CvtO6InKwZ9/uo2YoOdrMi+5c+
	 6cXWLSNsPke/5YcBjFxlQlJt4Z/hxCn76WV1i1CjoIUev+jhXvspPF5WCxrrD9H9svTwB
	 mO5pzcsvSIEmzf9H3R7zl6+zkFCzJNz8Idrz/L51mar7Vu6vkn1DyU7h+ZBxfb2NHVF0k
	 c5KLrpmxUj6Zt4259MORuSpX/2x2b44QypmW/h2rm9RZP9P2b7MVBXHOp+JDMS/WQgjvX
	 o6lJcuir778FLsd2Tr6ZAfsrZkMuuvzQwrvCSCcbLp7Td4qLKB7cQOQO2Xb2Z6AYDxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
	b=T7fYtWO7DrxKHKDvGJfAQ2FZLPLeY134BEB2dbAYdmvVsYvKtPG7qjOVQVwp+/QXmzFQ
	 vPml/0MMeMJk+fwg8OPL8W6sBoeyoqVDtBgLNPYSveJy5R/9PHVNjDs3gcOxJDg6VTX9k
	 xzf+uKG2mP27jc9RH6DSQ8h6l1DJEgy26V+c9MOgPXLuraL84mll52rtHTnKDf1TLXJST
	 nFz6kFTKwW5BCs+5f8TvneJMtako7uQuC1zi6t302SnpdlPxg7NgZKi6YYTahSOiUz80p
	 JnL07Mb6EuuqCSzsyxHo4hSimKNy8YRXOdFwNtrVw4lYjNNDuC4OpUJ9KFZ4I8UwErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mK/Y+5IH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSDixX8T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237E8606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 03:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mK/Y+5IH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSDixX8T
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1a8we2860226
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 03:06:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=rD2obwAKBG3qg
	+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=; b=mK/Y+5IHy6DpVcgqQP2v0XH/1HzGJ
	gT/Vnlgd0NYdYm+7xBeQ4YCSso87YUXei0T4OygcLqhjfzbHDsiyM3l6uUH/dXUc
	1KunE8Qy9bUEcs2YriQwQq0K00DNLaey42FRWtljkQmGipHE8fzp+842SLLRVk/A
	fHWsWniki4RWeBA1XXqZYt0R+oOfxPb7m/i7znEmaYp2uFAjDkcopA5gWCSD4g8v
	3bw7mo0S6BWXqJvC7RCF/EWnGkvjTGG6cEDa992jNzmGNfGAaG1v/Luf10M16HoH
	EaMXY2uJHCVBdCdSh12oqhMcmOJ5rjPEbdbI50OEMuaWBX3+1OJIkN9uA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0trbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 03:06:43 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b74e885da7so37948417b3.1
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 19:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798081602; x=1798686402; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
        b=gSDixX8TV/f8pVeD4TaLPxrcfzzFaqO72xXm8J4yOEgRjY50xQVaRpCSNHHmYwB/3e
         9glRKCEZeRB/GpO+Yav82xKoQoNYKQ5rHj7dswYSPnR6HjYldhKFC4t+JdyZhnLLL/8+
         BPOMwppi8TG8AGhmluv5et+FBrZACggYjK904V0qapU6sY1BjCxFOQpg9IQ58bCrVjSJ
         CL/A29Agiu52SFC4jZHa/FpR2pHuI+3eake8bct50kyVGWQJfGv3psyx/ZGJpT/wikTF
         vV6A6KKsEACDbGIVsvw4E6QKC2JWIbZeri8ZtUqfD8FVMEYybuS6IyfOPwBb3rDofA+E
         UeeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081602; x=1798686402;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
        b=ejFwcokDv3sqsNqeknTT16s6zKUNUnz8/gw60S7rQeLuYYBasYIGmvVtoRfDxmhU4s
         4LuaU8NoQwLWaxEo7VXdTtdtLSdP3FscEnT7Ub57PSJDQ1c/yVKyznVqpH+8aIjkU05p
         N9ck9oByRwEhn5kR9uBVafIhFwp/VncD4bVwJUS7HXJWaXDmdoqj2txCSje2FTrU2mmo
         XN0Stzx7w+xq35+gPH33wddlgd8BhepP+bJmgNG5d6oRhC3m4L2ivIIo8nf2uEz4rJ1F
         OP3jV/fc1MFCegY9LctyfTyNofXF53ns/RErDeDM2FXszZU/0eEo1LXMc+934P6Vk9Cu
         ihNg==
X-Forwarded-Encrypted: i=1; AL+hErHfvEWP4vYQ4sk/uRMCn9HCOfvxkDRxCSvWZDIxFa7X4Jz4AOGEwN6twLtO3tMkGX5xBMcyC3LHIjy8@vger.kernel.org
X-Gm-Message-State: AB4q+uH8JqwJD5RDhY8ggSetdJHVXUxO2uRrX5IiwAiXdsqRNNuNcP/7
	PFgxrZ+ELEidIjJkR0Icr6VcFMJ+3/Rgj4vrjYBsFVV4Rvy5+eJ45Ughl0XAUmup3rHBnt97oTx
	ILvGtW3AZbcS4Bji5hfeBs47+JM0/su64AWTputYe4aJZ1YQ+VnWMHlqrojcRgEN1
X-Gm-Gg: AZFdTZfiDa6Y24FJlN4CAN322v5Rhh9T/efY7p5e5o8baBkDdFYvJUw6BHDc1bK9pxh
	mwrFHZFwdUqpBlJTXARzTeZWF3uA9LS5Amluh7n634Sem26oQyUx81G8yzxSDTF2ni9cYYQhYTI
	lYXe5BSpGPA2yHvR6MtQ0XHgFf4rpjlD7iTHr6IClv5f3m3kRG0rqo8StYfrJEkNnYTGtFzVHbC
	igbzRtcN6WyyFifS37gZdwj6jmqblnx3UW1XHAtUchx0a6UNts883oATkfXfaH3ueRQt5iiEbBk
	xdhqX7697ePyF8S5xmjR0Xkmhpl92EusVrpGnRn16Gu3CjxFWiblIhKE40YROsJR1wWi6uMUgfC
	5Laf+OOq28SjhW1UnG6AoeYe7G0wkdGd1XWMqGixUoly0QU7YTVzIZakzXtnEmFwEWl3/ZrmPDY
	iPVoEeGZV6k/1Iyataxe3X/7Q/ICx0ZSYsTpAxPORUYJJ+prTaW5gleew=
X-Received: by 2002:a05:690c:312:b0:8b9:267:bf65 with SMTP id 00721157ae682-8b91934f6c4mr28534417b3.41.1798081602131;
        Wed, 23 Dec 2026 19:06:42 -0800 (PST)
X-Received: by 2002:a05:690c:312:b0:8b9:267:bf65 with SMTP id 00721157ae682-8b91934f6c4mr28534107b3.41.1798081601421;
        Wed, 23 Dec 2026 19:06:41 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b91da9b7b6sm28215897b3.21.2026.12.23.19.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:06:40 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
Cc: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v1 1/4] soundwire: qcom: Honour the irq trigger type from DT
In-Reply-To: <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
References: <cover.1797612032.git.m.szyprowski@samsung.com> <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Wed, 23 Dec 2026 22:06:39 -0500
Message-ID: <179808159917.553390.11922393941508368547@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfX4NOaBxf2IjSc
 lxA3varIfM9UMjMBM0otigCW3uq/JJJp24SKOyxTq7Sh90ar2b21xc5Z7eNOJFObhi3tS/ItfcC
 FUi9inbMu98sPSOb5+eSAhDyAAbHf8p5E8ttTos6U6uiQVcEbhk6XnS7Z2LcfpkdS7kt3godpQG
 EbxUSQ0fZtl4wYhIp3aRWyA6Al/dJe+WGgePbzauAnJJedj47i7obclJ3oHhg4pdIvK1nIQcP2q
 jTRbDlvCuRilwxdS4lJZ6L4vNnzmFK6qBhJTSavxnhk3Bw/I+pNOq80YyWAT8GdsNAD5x4CAnUy
 j6FFstp94qaxFzihzxKOdrcAwqvGpHhGzDH7LjT0xkxiO/9KuhwlQNZS3KBrAnC69UAeCpDkoeG
 YF6mlY07wS34Q3GmUzw0KyOUz24gNjiCsNELreTdAW65VCoQE1/tM/qXtOSDWXIpefkMOMQ+8hS
 sS8ZGaIMBfY0fAfxjLw==
X-Proofpoint-ORIG-GUID: B4eSHRXE21rdYfWcM2ZkU1BJlG_uOj59
X-Proofpoint-GUID: B4eSHRXE21rdYfWcM2ZkU1BJlG_uOj59
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfX7Hti85x741Gp
 BOOqizwZFFULVroworJbwSXPmLl1jrNFdYhui0MCp2/gC4J4mKRCq3mCV55+WPR5fK17ohiYIYQ
 CvihInfvZ1mVTPiansY65/cvaiTJNjI=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2c8c43 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6jbKIeu7AAAA:8 a=akPGWcyDQ8dKvUNR93kA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240011
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 06:07:07PM +0100, Marek Szyprowski wrote:

[...]

> Do not force a trigger type, so the one from DT is used.

Vladyslav sent a fix for the same problem last month and Srini has
reviewed it:
https://lore.kernel.org/r/20261129151323.1879-1-tvlad744@gmail.com

It keeps the rising edge when DT does not give a type, as in
sdm845-wcd9340.dtsi, so I would go with that one. Your patch fixes the
rebind on the UNO Q as well:
https://lava.infra.foundries.io/scheduler/job/744328#L5333
