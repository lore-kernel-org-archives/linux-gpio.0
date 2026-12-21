Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859097;
	b=jfZib36UuOmbALqZEaBGitgEmdY4UhxDuRd/wlAMB8WScu4vdr6UNV9L5A88eMnpoEId
	 B8RbJvph1byutQbAN1w7DyohqkieE/6hirO6z39e3gB93hhin8B1YGoQkHqBXdxY/UGGr
	 QTCBhpSL//prK0lIZkqLEaQD0KWhLfiP/CB/VicoPxf+mILkTJXuCfod/yyUMmDnvamu2
	 3oSK4TD6UsI71Rud1MiRbDxaeta5ioBEVmRwesHyL1CsQYzUbGGJ8UHcwjUuh5QGq3g2i
	 mdQ3VHqD7zko6pFMGbuLWBJx0uEt7+EfOULQLX0PgHH/vXX2hB7aQGGATuVbLj0gACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
	b=1Hrq2OLf4k7Vz2K2UiZiR8zoE8o7FOTi14ydYxqABCatx6qiZenTlR/YMYrLMtd1mo/R
	 /cJx5hKTxJ8ySNC2Y7+wb+t49CLYKcE89DZyX/xjQxzmfugVm6CmuPJYydkOtxN9A0a9e
	 fWlCKmwTngq+ALRZZBlqF2nMmYj9XuyTxq0jvFqrV3qk2CKHQGJW2j101pn3A+bb1QS5u
	 GQhUDNwIBEkiCUU1ZiPaftiiFV8sxMzHHdkjY0ofv2Xpr/3HKcDjbZgx4CyBCVvdEodCD
	 ocu79Gi7X4dT2zkPEE0csKJKszCQJkk+qfSJqkF4w3vGRxV2P49AnRYhQMx/T3k9Kiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvqNxPF4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnUB0nM7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E70606A337
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E70606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvqNxPF4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnUB0nM7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV2vo345608
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=; b=gvqNxPF4kBdxlkWm
	ueujidJbITLhH5QgfvkKlM9C56OU+AiTLy61nnoJmLBnDSBp03CRW0sugiMW/5DZ
	pPiRlXg3rV2uvPC2Ql+xV7w6h+cyFa7R+PYYxIg/E20W1q7RuLl5G7FiRupKqp8l
	QfzChHc/NHM3OsE+zjGcHgmTGT9Qd29e+o+D/eCBPmfCpu3lIxiQpiFO1PagBpFD
	glhaWu4ndNin+FuaqL6huNK/w8MJlC71BT9x8weUaZaOiWPiEpJ1CwFiaxprZoJQ
	wmIo7tVkbCsQp9zUKzLMetE30W+Xp5TePhOi1CrW710grCkyMsgTxffTiglYX9w4
	CmavzA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0eut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so220807e0c.0
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 05:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859094; x=1798463894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
        b=gnUB0nM7ZXtq1Is7NA90QxPlbQuwZKLlNIVHy/f/kcwD9WP8aGPVC8hzhlYfLe67NF
         H8cYPt/x4QunxELiA7aiAFfxDocfUxigZrDzA249ikjS0/N0kK7eGsQ/BYrisL0R+oCr
         yEcguuqF2UkLd86z3wXzpAEf4iSwGVgQVWRf+Dn6E0MtZWGsW/DRV+g9EQevuV7J8Q4D
         bDjNBhb9ZyNGTsnbf8jvF2q552KbThtaSEH3R7E0O/7WD+G4nZBPI+aK9X5Oq5oy1jZl
         /M9Zh3BfAaK5Nv/r4xVFUhHJKOJtK2Oer9cZvdComSflUaLIHM7sYxuJFUDG6EOhF63w
         E2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859094; x=1798463894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
        b=rAD4gOaQfo10Hy4LWi4nydFXYf8XtPVY7eOs1pJu/fms6lbqhsEhvCJ+H6R9lrVD0P
         sjZ1jD0RzL19q15Uwh8T62rCejdthf6j7Z6YENcUNWKZI3RGzjNtkebR744YZ12VcCwa
         azWcL5YuaaPhlGfjgIAkGPib+YEKlfkXyakOfJPEW2h4ITn/zQQZPfXFv/E1vWGsUgu8
         XBmha/lw4XuV4dlX2q/7XZvtNkaoT/uuLeAEVlQIpxUcqttxoEcNf46TtL59uqVUEtPx
         wotJkNK5AdMwBeuidpsNIxD6CVMtMxqXQ+Mt9mJpdstyGghEejRhSNio254mlpxfJ6Nh
         RJJA==
X-Forwarded-Encrypted: i=1; AL+hErEdfMMTwmOvNnRaTMUHjCeXZjzAv7nQNSme+oLSPkyCUWviiklO93Jl5K222I2d7AoIRf2wewCZmZLp@vger.kernel.org
X-Gm-Message-State: AB4q+uEkSDgi/+pmmvemHSWuejBUD4EIwLgfowIf3NFY43WCOqA20eea
	CJOuu5N6GSyJxv/56JPy33YZvHterqI1YFGVKsKMcQd7hRP2NM2hgXVEzzD6FCn9erutHsy+8TS
	8H+3lYSFr6Ti3pNC5wz/B25Cwi6Lubbxh44N3eZoFtzVZIAL0ZCxek6VhGRPH2QflReFZtuzg
X-Gm-Gg: AZFdTZfQt3fOLoywQBTu9SrJ/IVixihvD0OX0yCVzvbuJmB+nWoV1lLtc3b3nH4jjwr
	Jgb0onzWdkvyjXRNtirYyTBeoF/IV+8z4mD6qhD9lh2gKSvcXZN2qCtsOzjhqbRp0niZFycpb1r
	qEAJHpnOIa++Qrmi5mlihNWVZRpYENoKUB8EC26Bi8j6ZXjqdELyw1QFfFFUB0G7h4eP8CKlBqo
	4V8APPgJlM65Q0uDcKqJwBGoejmlpVhbAN7l0FDFhhAOXiA8JBI7BBjZiK8Gs2sFNOggchgF0BU
	InE9Pwt2fNH/d/VAR/rGTTgabk8EjCEZSp4B4nvH4Cdedf0vvLdMjBTAgK7oAKi3ZSQp7JBNOky
	MPgMwSaTcXFBgoMS4qrnxx0x/sCMvj9q5zHdzEwsRj7gApN/xwynoplZz3nTEfdUXXkNDH0wqX9
	W1YH4dsg==
X-Received: by 2002:ac5:c5a9:0:b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1d886dc46mr1761356e0c.1.1797859094071;
        Mon, 21 Dec 2026 05:18:14 -0800 (PST)
X-Received: by 2002:ac5:c5a9:0:b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1d886dc46mr1761330e0c.1.1797859093602;
        Mon, 21 Dec 2026 05:18:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59d2ab1ae7sm38806666b.56.2026.12.21.05.18.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:18:12 -0800 (PST)
Message-ID: <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:18:09 +0100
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
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXx3CLY3UqdNLP
 18Nd018d66jPpf5xjgrZXOSeevRAREGXBfCinOyqQM6+QBcnSnGSsOJQYzWZZzqjCsK+oZX7nSl
 ZwCF9bYaz1Cmh7VgHiWMv8CLoI3M9y/HuIzhDcWlBQwCf71G9Cj/FeVRWEyGdCe9HOZkJx6W5Si
 EJr6wHAB9xWgxcVKhoWJjEfdsdH9GMEf6V75WC9Ino53wHEcN9L3YU4Tiw80C5kyvLdORBgcLpA
 KzQ3fNkZQiUG+4PRMxLpnNG2F1dqq1qOaKzGbAfir2yJJ7w9xouAETh8p9msNFTnmnMRuNGVy/5
 nWA4PjJ56m7MueUA8d0MGhf6MbPFB9VHMcDwywCm4AeNORPeMlVMQG/L5f5XTQTM4PTC6Jq4SfD
 9R0nJEIUU2mTybTJPAYx2p5nPcfg09pnQQhKHtaDPCrrbw3hyyBfNsS83Km52caXgll1/7/ZrWG
 AvIZuVljQ5z1kq+6YEA==
X-Proofpoint-ORIG-GUID: _jBuFKWunrHRqie8WJ6RObHvF9WtEtFJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2ka4bZc7v0eq
 aBNK+Ydnou9StIGRPPTDATVaXrkqIANrgu7xOQ0K7oVAZg+ZRvRkGqqXcHgEYYwjKThMuTX+0SD
 yWGbJDEFjWi9PDS23zqIBcFB/b+CnGw=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b292717 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=4jDCy1W9mg1DQbjohmcA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: _jBuFKWunrHRqie8WJ6RObHvF9WtEtFJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/16/26 2:16 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens whenever the audio DSP is stopped or
> restarted, whether audio is playing or not. The driver never programs
> the pins again, so after an ADSP restart every pin is left in its reset
> state: an input with a pull down, muxed to function 0. On the Lenovo
> Yoga Slim 7x, this disconnects the clock and data pins of both speaker
> SoundWire buses and drives the SD_N lines of the four WSA884x amplifiers
> low. The amplifiers never attach again and playback stays silent.
> 
> Keep a copy of the values written to the pin configuration, pin value
> and slew rate registers, and write them back when the registers no
> longer match the copy. Write the value registers before the
> configuration registers, as lpi_config_set() does, so that outputs
> don't glitch. Also keep the value of a pin that lpi_gpio_set_mux()
> leaves driving as it was without writing it. The separate slew rate
> registers are shared between pins, so only compare and restore the
> fields set through this driver.
> 
> Check this on runtime resume. The consumers of the pin controller resume
> it through their device links before they resume themselves, so the
> pins are restored before the SoundWire controllers restart their links.
> A pin controller that stays runtime active across an ADSP restart, as
> during playback, isn't resumed, so also register for the LPASS SSR
> notifications and check an active pin controller once the DSP is back.
> The pin registers stay accessible while the DSP is down, they only lose
> their contents.
> 
> Since the runtime resume callback now takes the lock, initialize it
> with devm_mutex_init() before enabling runtime PM, so that it stays
> valid until devres has disabled runtime PM.
> 
> Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> through the remoteproc sysfs interface during playback and while audio
> was idle.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
> Changes in v2:

Sashiko still has a couple of grumpy points

Konrad
