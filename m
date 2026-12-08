Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722761;
	b=KH1mySY+lTrZM86dQamREfAuSRxK18onMZ+Z66kFBXYK/hxmLssSamJc3CaEsusasbR5
	 7Bqw+6jrvY4orbaaanmYihfaOhF+yTVWs0VnRlPtO00C2aIrVzl8hU/kSCXhHzXTtxkbS
	 R52kN7A6/sQsoO3oFfB7w+aFu7d6FrmkHyjvaeI6uzAqqUOxr4tMxaiSIoJGDSOo4+65F
	 e8b+hugOKjCb9SRmowReXi/NTStEPpTcAF4BaRhJ0XEcIesVDCXOzkuQB/qEL16GfQkva
	 B/brG1C1U9rAJZLksSHEWTtLCeoJBZdH4SDxBjzErkAKkAUOIgMnqvE2VqVlw93NWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7mAQopcNKhlDIoC2sHzUH47M6JxtK1g4/Ms97VCVy0=;
	b=AQiY18mS+PCKnh7UvsMHkTuetx4989gdisHWtGH2vl/QPYCd+h63sjGJsdAaxhpjM94Z
	 NxHChTQHQEtTJSSmQI/nJypQzoZ4w5Hnkj9yqXB+RuPs7f/FwA2qlyoaLX3Rlx6sdyLbA
	 MRerItkRJglB1smc9omiGOgjl1zEOk8WZtClnkYi5tSGQi1+429UV69Ecpq8CpOkC7tq1
	 nWN0XhQZwAnoLJ2QSt2oJT/QS2ERGuBouRwpslVD7IpRAq9alW0qvk6yXeX/y9CaMbzLd
	 xvpf6kEv0XquRG/x5ZDXm3iK0/nhk2lklyQHrsVSEKy6uO5P/1BC5dBpcc8JTB5BHwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A00oc12v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4VqfMQu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79911606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 09:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79911606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A00oc12v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4VqfMQu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87pBb52449691
	for <linux-gpio@vger.kernel.org>; Tue, 8 Dec 2026 09:39:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7mAQopcNKhlDIoC2sHzUH47M6JxtK1g4/Ms97VCVy0=; b=A00oc12v83QNVrvh
	PKqxjg7C49yrMS239wmenDvBjyoHzGtaEW4TkP9XmXKsWHskVeB2KG/Z3QI2b3pJ
	ziyV/vvBlKRqZVP2PeflecpeXGTmyclpaP2OB41e198+dKyyz0idc15nS2lDiocs
	v++qouSIrmWmT0+IktmosdIYBsQsUqWZ8H9KQCDkxSbOdsBrOr5/nqVXOHq7EoS+
	pzKaYGtn7fIbGkwS6MzDUTSkM+KLRTAcDXkh4tFvTZePzfGKZMFnHn2jY0wwC5tT
	ThlnDq95XZIQeoy701OqB+RIuw6U1DibesuOh6Z4mhnJgjSVwe3wDLxxZK8tAPoj
	xL+rLQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68du3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 09:39:19 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso3162449241.3
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 01:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796722759; x=1797327559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U7mAQopcNKhlDIoC2sHzUH47M6JxtK1g4/Ms97VCVy0=;
        b=g4VqfMQueJkhusOk7U6pOUgdXiblqPhKW3IMCm5tPIMJe3W8ijgQpa3rs4Olk5G1vZ
         rE+suaUd9gleOaRe8906UWfftXIZdXcR2iZ7MCFNHDV0Vyyx5fmEJzFIDuv4iwt1lzrn
         xHNmurL/deWz/muT8zuQMHZOwZc4LioA5T/8rX7mny3h1E/5GR62VTeYGshK1f7YQdv0
         mD5k847j2rcme4pP4vJiO1mpHitAbHRsrBEgF8wiB63wnO7Bao0SWDiFJZZQvt99EosO
         /vUPcSYNdmphfNQXcXm6syTUwGAQ/547YrnKmOMxn4zzC8Fv4w+KN95OLfZ0FelPxDhH
         822w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722759; x=1797327559;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7mAQopcNKhlDIoC2sHzUH47M6JxtK1g4/Ms97VCVy0=;
        b=qTDdcLdeLuMMtOSWyFRPGSq8pucR8fYXwO68Ib7+RYUojcc6KeXBs0H/vc2MEJETtJ
         5G6hQj0TJQNuC3t+a4vjsovzmwDXkr82smQ0BSYXjYkmnM0eNdH3IFe8dj6aGs/2VJET
         3a0IvZZ/NEaZ9CDC1V/xD3f2WTJDoNAzW5HpIlU8i5F/OexuY8ujt78xv7wVWIaeliuT
         wU3BpCzuq/KLr5H0tjFGRv70/A9JoWepc5AFmU03w1DPo8axUALERHJFpcwKJo2XUOhI
         geQjrRhM8nS3hhA+MNNS7uw0fO/OmHmvvNXFY5XHe3z5gxtiPvbvWl4hcOJxsosQgL0N
         Bpgg==
X-Gm-Message-State: AB4q+uE80EG9FMAIg0NllNm3FCCu/Cf/TvuxwHUioR96DQ2dJ3frllvo
	HNYGXhj4GT7IScY2yvBS3BSrG4yViFYlMCth4lvIXSwzukzXgxgBS7ZCJR/VSUh5i+aggVwTBeU
	Wb7VFckKEFtouV+K1gVwiXULsr+olhTs+Qefu12pvmGUGLSPKW/BYvi+wdegqfMyO
X-Gm-Gg: AZFdTZd1lnfhqnVDJYpjkBRqjcNwOJRYKg+ut0JbDMN0nvisXGb7mGpgd0PfVBahC8C
	9MAUYrqF3YKEbUNPSnK56D/s1rXOv1k47lQUR4S5GpDZ8l/YTVzfW6zcBQP9+WXOIIrbQb2IRku
	QOQLbVAe0XraKxa8LAw9SA917X/sNxu2evZLdnFXY+pvtvukO4RLURg8bam8PTfGU/jvctWAW71
	EFXhIyMezq9c8KXtfERU71XzTar9IYJL+JvsWSt+9zUrCGGKU19c+Jy6OLmh3BHOf7SCiQBuhIR
	1pfw+gYFCH8N9n/6OQMRyRgdrpgqMS+Wzv7UCD2fFgTGqfDhiXE3kYdl7UWXzGSgT6u4kw/r903
	7Mt/sWBOt5ufwwTkh3fiRDlpdbcF5DvA15moq31PUJ1vThhEVoVRIP6TKWRiv24nyGZm9We1Jak
	w8qTRhCp3ErMUxoX4lV/qmUSEEhkLoFxIXQSAC5qvSIxDNioU3rR3UunWiHCQdcQ==
X-Received: by 2002:a05:6102:3fa3:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7daec315ffcmr11897111137.0.1796722758653;
        Tue, 08 Dec 2026 01:39:18 -0800 (PST)
X-Received: by 2002:a05:6102:3fa3:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7daec315ffcmr11897096137.0.1796722758141;
        Tue, 08 Dec 2026 01:39:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm27603915f8f.14.2026.12.08.01.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:39:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH libgpiod v3 0/6] tools: new tool - gpioctl
Date: Tue,  8 Dec 2026 10:39:15 +0100
Message-ID: <179672271143.37736.3234590381299683624.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
References: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: rd6aqhXdPXAnLco45aPVW4BR5HqfKEvA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX9vv2D5nuFcuT
 yf31cv8utEJWnvk46zWA31yCvnSahltCyJb012+tdXUFbl2jDlDP8yrIw84MuFyaJ6gmi5zAHQA
 r3tquzR9wDDIDqW3AEz/QUbiHULfZgE=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17d047 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GnAO1rOfsB63yny8JQYA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfXwiNe3+U9XuND
 WJdy9ULW7Bo1Elsd1QPp21IE6Wg29PAMgLKtYpbFF69pULq639GxjSV1DRa7b/x92P7a+hic0Qj
 1taAMqeDdsaBKF3CYa8N4oNbRWZvzw+YrO4yD0fzFtJ2ucFV2MmIp4kiyP9SMA9s1vVSdB+utct
 viRPjGDimD3Cvwxl4O5JdY12xk4kZc8BuYc687iietNAXrfWA0xelCpVqW27DDWbcyyekqNf+lK
 3Ma+5sYdcu0Y3U4WDpfcwhuTe0KImt6OQi78ykpqtnuZna8vV3+yWMO01mFHqRBqR/NQ3uJOYXt
 KbM26CWeZf2qrvGXaQmzVZQxuIfjrkX6NOdRULvDlb/Ewn+byVDZFi+vPaUUmYLGB7VWsSqygNo
 ZqG+zIp7RUAIRZs6oAiQGcPs9mTqef3ywwki6DsmRq767AfmoIRBXr4gz8rlIrBnGkbWchtdvZJ
 fgNJi5MwFCWw1717pIw==
X-Proofpoint-GUID: rd6aqhXdPXAnLco45aPVW4BR5HqfKEvA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080031


On Tue, 01 Dec 2026 17:03:07 +0100, Bartosz Golaszewski wrote:
> Provide gpioctl, a new command-line tool for persistent GPIO line control.
> Unlike gpioget and gpioset which release lines on exit, gpioctl holds
> requested lines in a background daemon so their state survives across
> multiple client invocations.
> 
> Before adding the new program: move some code we'll reuse out of gpioset
> and gpiomon and into tools-common.
> 
> [...]

I think the series is in reasonably good shape so I'll apply the entire thing
and let's iron it out in-tree.

[1/6] tools: factor out line value parsing into tools-common
      https://git.kernel.org/brgl/c/8651c0931011d6d26888195476da455625e451a0
[2/6] tools: factor out line event formatting into tools-common
      https://git.kernel.org/brgl/c/c76dd2eb81230606411d496d7e7a5a64270e7dc6
[3/6] tests: bash: allow '=' in line names in shunit2 helper
      https://git.kernel.org/brgl/c/3bc9c7062cb69f4c58112f81ccdd89cae080cd35
[4/6] tools: factor out splitting of line=value arguments
      https://git.kernel.org/brgl/c/46db3727ff7351873e728bde499b38e79e2b7c8b
[5/6] tests: bash: provide a helper for disabling GPIO sim chips
      https://git.kernel.org/brgl/c/ef4d63817235261e7b87c063d6ff56effef216ba
[6/6] tools: implement gpioctl
      https://git.kernel.org/brgl/c/462f13dcf959dbcfa42ab86a623ed9dfdc47a27c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
