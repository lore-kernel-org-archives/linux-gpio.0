Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201244;
	b=eVkMNf+9HvhIw0x9zzxdrWzONu6qyka3RtvelCkLHJ0pcFJSNHOPmZl3FLsBqQ+E38TZ
	 PWDXFM6wcnIQdsytrx95ZpuRpbYigFBe9EFMDpGgeczFFjG5TXj/JoLs3E9EkDrKKr/04
	 N0mKSYS4OvXf6szt5h7+xYmyPBWpHmo32nbTTftt1rE0f2cfDnw4SKrwRG8Wtq39ymi0D
	 f1SUbpcS/0PU+vAXt+u29dmoxW7+8QJ5sqGxhA260aUCPL6zvsrApDXWjVXTeefstOh0l
	 vU/gmvazZPWNTSEf9r2aZbRDBC62Z6ds1wXuAk4HHpVrM5oALbLfL9K59TB+xx5rz0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=;
	b=sqQzjnG7vfEky0EqTndi7J5PVTaVu1dIoZiMSnYBEE6HY85UunbzMY89jYrC4qe9QbRn
	 zVRoda5JQ/mjggrC6coLV4Ho9DJfhppuTCopIp4XM8hfs2I6DH3DGgm52Xdxws5k1sBco
	 sju5fuUYLpQJKQmbcpwNnX6lG03lbKCobXvCxybW4yhbw0117M2OTXFIc4r3ggL/9jlUv
	 IKMBHOZeDiW8g4YguCOvoiB+/0QYAKTMBai6lLLMrS6bG97kZ+hKVb++Saj2p6nDB/P0M
	 uxuet5DK3+QWueJRBgcdqUwl0NDLj5EFedvF+Uu3cKrzsQ2ZnUvoZKd/rtkAukHzJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/CLyOzw";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJuUhOGp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B84606A693
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B84606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/CLyOzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJuUhOGp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLkk3193156
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:47:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=; b=n/CLyOzwptdFehXm
	finoZCQEulxryUCc7VkfvhdlogLLlrFp0dr3pa06kH5ghb+L9s/EDmaCTdtI2nYS
	c7qAPhWDDszuah5CHsAiTxs55etkAOdpcm2OiP0CC9skA01MDbFBfbTefsc/Nq5G
	E3TsE2gDbbSehuvKGYiRZ/Ctaiau2L6j3+/6ZylaZXvFwCnBVyB8394UxnPyqLyo
	plUz8D6hbk0fg4XJW4XZcFqUhKQ74ACDi8PAa66lwx4nN8iP63adYOWauUnv8c0v
	0z2GvLhS70cETRWiC6+gMys4jEKsiUE09jUDa764b30Vix7fGtzO4kU144dqQwmc
	ON+1nQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92p34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:47:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so2120940785a.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201240; x=1796806040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=;
        b=cJuUhOGpFBC+ZlAe1BqcqVD+jf+H9cZbkFePfVJVTANDmPDHfaiHuyZF9t6Ah0o5sQ
         7ORR6uaxNMvxTvkcEGSwp5qCPBRe/lba/smh2jFqShVqVWWMxjcrLzTYod1ofjmNAnxk
         8bJAqeVgekh7zPmXsJwTXYHQM9apJoaMAiiTdUE4BdJ4x05jAKA9TFE+h1Q6VBPc9NLl
         THW8JIBpPqfhdcbdF+h7vT0003vq4rYeyjdkLNP4nKeFv7CNvjbxTuhx5enhG/ufZ1vl
         ljXwELR6Ij31+DpTQBEuFfRO0o/QvA4yAQC2Qa8GjICGqkBQO0DTiWkd1aUpCkWXZBmR
         edPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201240; x=1796806040;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzEW4yDpMFnuxjDvhQPPsC/SsKYCCJzEPtsSL5iUEWg=;
        b=Mc2oa5/X5mDZkaxZcSfA22Dtjnw0WevM2OCQSdvQm0EaH8rMfOqNfOA/cXUxJUA6aR
         CqcvLd8RJsTEhXlTMshQkARBN0wtuRY7EHO1Yl2GzDLRrTbOzsr3SMTwMG7IHQq9LsBT
         Ic/IwnC0l6L7Lfu1rtWqc1TCs1Nu9wgGel9U6n23CxfAdsBVL7M9QCaVr6dxI4nPRnUV
         Em7dVVXvOZNuiRY/7nSu+k0Px7acYwjS5FgyeeAdrsE2kP359FTN+pm4tSDvet6SeAh6
         aWdbJIfD9kg0431fsql0sRWCcELjP6ZF7UHL/To/BS8Gd5tzu2xZg78jSQqnSh9Ezf61
         //NA==
X-Forwarded-Encrypted: i=1; AL+hErF/cpl2MWPQNk+fYdH3BSvs/QdArMhqpHyIsVmBCgvvPmzzbWY/UVoXQKP8GpmUm9TcgYRmyRFe2o//@vger.kernel.org
X-Gm-Message-State: APuU4Z9MX+fooGq9Uph/EKBJO2NXXnEaUy3B+31TQOyGyiSE3ZvlGSFk
	N0lxHrH/iGFmXvOiw8FP2M+1CpGC/naRdeFBj+nwD0gYXGj+aIKVJfU6GkBtHaarAYmVWCDu2gC
	OVyh/s5oeGaVH+k1fqQeKzUGvpSEBmv5OBeWyVcJnUv+YtHKa8/P2rcsfyDhuKU7w
X-Gm-Gg: AZFdTZdN9ntR0Ob8jwXt4Q9Q7JhsSXJEBDbWaZ5yfi6ZndGJ+XUlBXkMi6unN+bjO3Z
	pKP2X8VoNSSeUo6/6YxRLwyk93UMeNMapClNspUAKxtd83yNP5U+KR56nmlBCbhzuNV6a5ce9Za
	pAv0ohx4Zb4JryjOZUUSpAaF30GJrcLc0uLBV6M6j7CgCxiCFXT41Dd61OOHmMRz/BR/CezAaUt
	Lcm6Kds1xqNS2uG2s4plmZNJeTtl+34aXTsVC7+3UdB6FOuGV660LI1CjokBiX4y0jC0khgc1PA
	xr3JAYqEAoRK3jlfolsmxnT9pZowBQUcSeowctE7rHTlbvKMBeIaEatN/YJQyk3GRVyBuhsym0H
	GFzuG37FPjv4DYJUD8+B1y0Tz/SQIKxvY9hp2h8HfxAm1pGUDiCwSKiyAincaNGyQm836xbfnNj
	hdlHNykmHWTIVgh6cplwpY7n+C/O3dQ1lJwc45G9Ucb/pP+Sv9VgznEy02Q61ckg==
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id af79cd13be357-949ba95df8cmr7236348085a.26.1796201239641;
        Wed, 02 Dec 2026 00:47:19 -0800 (PST)
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id af79cd13be357-949ba95df8cmr7236345585a.26.1796201239130;
        Wed, 02 Dec 2026 00:47:19 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc9f80c59sm69815525e9.1.2026.12.02.00.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:47:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: refuse the atomic attributes for lines that can sleep
Date: Wed,  2 Dec 2026 09:47:16 +0100
Message-ID: <179620123189.6074.12920003686481098287.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201144950.901806-1-rongh7426@gmail.com>
References: <20261201144950.901806-1-rongh7426@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXw2h7R8pB2U1a
 eqnrRvmKY2x//rlkyWnwauzymPQF/qFKD4T6lKOZ4e+qLTuz7qObqZjncP0qj/JrMhbYQXYb9qU
 /rFLkW9ksnzNOY3Ktrwcdp4ddnzx8rIfr+i/cgP2U8IbnLMBCWiybH6h1SGxKvcssHZYl2YwCjW
 RvUUrKr3OvGMXSKA6iQD3SX0XqOaFz7uJHaU4dVaQD8eXaQIKm3UC2/Nl3y5vsKS2Aktn6Z79hK
 TNhWFol1cy69z1ekKI4RbjKUVFY+OGCk0ynEaVBFgBbRU0Z1yZ2Nrpe5Z3nbfxThlpe5INnWWeC
 NiNcjKqrPHQEkabaRv5w/JpAUv4CqAmvcEZ/bjumkQzmLNCUD6mq0bd8HL8eYjg41I0My3sUias
 Ia4yvQsBR0kqe4Hel6q6PNw+o3P6HQrE5BQiEWR8HYS/zuyF7c/YJ9JZDnLcBhiX4LDbUqxLUru
 lG2xOPeWAllMel2EpxA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fdb18 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZUdPtaw2M9Q98k3fHLgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX+vGWnkSmkn0Y
 VgT/qEtj2uShA1po5xuPizuUeCNimaK5qmkhzAe25zea1HCP+lwlpseSQKACtVT1A3HTZjSlNv8
 53uVXQ/zYqE6TKiQT+scym1wmNr1ils=
X-Proofpoint-ORIG-GUID: kxOrsdE740gSB4mtR-Kg1Sy0L4QNTBvw
X-Proofpoint-GUID: kxOrsdE740gSB4mtR-Kg1Sy0L4QNTBvw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020034


On Tue, 01 Dec 2026 22:49:50 +0800, Lin Tzu Yang wrote:
> The *_atomic debugfs attributes run the non-sleeping GPIO calls from a
> hard irq_work, but they are created for every line, also for lines on
> chips that can sleep. Using them on such a line, for example one of
> gpio-sim, makes gpiolib warn and the chip driver sleep in hard
> interrupt context. Reading value_atomic of a gpio-sim line gives:
> 
>   WARNING: drivers/gpio/gpiolib.c:3689 at gpiod_get_value+0xb4/0x128
>   BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
>   [ BUG: Invalid wait context ]
>   cat/108 is trying to lock:
>    (mutex_){+.+.}-{4:4}, at: gpio_sim_get+0x30/0xb4
>    ...
>    gpio_sim_get+0x30/0xb4
>    gpiochip_get+0x78/0x150
>    gpiod_get_raw_value_commit+0x10c/0x2ac
>    gpiod_get_value+0x74/0x128
>    gpio_virtuser_get_value_atomic+0x34/0x9c
>    irq_work_single+0xb0/0x1e0
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: refuse the atomic attributes for lines that can sleep
      https://git.kernel.org/brgl/c/1d1f6dd042e3fbf6f823a6c952803a0769a80484

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
