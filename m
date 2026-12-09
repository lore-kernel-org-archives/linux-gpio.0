Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806253;
	b=flla+IO964bLFxFejRHtGToLm1Dpo+VzN0jZANeD9yhZPmppIW7B2mXCz5Kdub3F5amd
	 MEyOhQxCRVbkrqq+1/rugUehPRfzlaV4ZS0ec0OiosxYrHem5pEzwc/GYAAzfO+b68YJU
	 idy7OGLaKaLAB7T1xoILSN164rPRb4ORrmRnb7q2bPFzvIQ98/W2mkFrsWA0Df1gySy7h
	 ECGSJrIegciO4xJAWljhG+93mDb1JJDIPJ5VNA4Y1MICWbvHlYweblrNlUh5pJyY3qGQs
	 Ly1rJXnwoAyi5NVr9DZj3fdqqAbjUvk/s3cADtWJtzr2nf/3iZNYennhkLP6gFXxWuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ia3ga62h/HnWf/wlts5htj1FB1FAiCF7eSjq+pA16Sk=;
	b=grtukwdVTfv8NS9ITeDhXMZQzvuxox5MOtiStXps6hRSdkaqNkVq06TRaCShE/ttln3N
	 3Fl9WITerqYGClRfDavMq/JhHPUqpv+Jw3M4TW+szXatLNnfwN0IGNkRGkALS1+0evDME
	 ufNUxFCi7dKCM43S46pn4xcRGE7cfgHPT39SYRF1trpef2KYa8YL23FGFsIActcy2onU3
	 xDTEnHOR2WA9zEpEmV5wzXZ1a42a1EdYwyePt1zpcSAQtiEiItSrNNGpvaiLVfBAxkBuc
	 fkTdir6AaqEGPN1OMtc+nibBNrHFXXpf2vit651oEdM8UXSdB2T+3Vi/ovuEPkjiWFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IywNd9Ro;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KoPk3ZPc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B44606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 08:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IywNd9Ro;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KoPk3ZPc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aS9f1111156
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 08:50:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ia3ga62h/HnWf/wlts5htj1FB1FAiCF7eSjq+pA16Sk=; b=IywNd9RoW44bLdsz
	sJ09o04jRUpMJ93bI2H5mlKmcFIBCBFjnhv78gebCqeAghNSg2NJJtsuQkDHXixk
	WhAjlk3zj8iZSc7yGK+va7IsfJWwr9c4C7n2CtJ1oi1gzncB1LtoTZ59xpv5Kf58
	t6ilouvlrVMmKWxK9FKzSiJRMkdLun248vNRo3hTSNZcuZH/IlpMdEd4KHDA401i
	qO6px0Wbgmq4oCBaTvvYUjUwX6e6eyLzIWIdFmMdUOYTte3tA6G/5pRrXnPewhgC
	hMz2EmsUAJ7AN7bmNExLgW0eHLd2S+vMJEYwSNQuxH4JYuWh5SkdyDG+xVOyOWE9
	arhOng==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1aq9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 08:50:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so102032685a.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 00:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806251; x=1797411051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ia3ga62h/HnWf/wlts5htj1FB1FAiCF7eSjq+pA16Sk=;
        b=KoPk3ZPcCU6ovI41E2BSHFNJxQOD0BbsjrTirBaHy/ir4XMtS6TwWrvzuVZRWNe0Mb
         oLYXBsOVM0cdtRb/o65KWE/BXFbnr6gk+W5IlgHhtmOGIcfDR9ySpv15r4JB508NFemj
         Xc94jQgEoa/CC095HVigZ17a9Y+sV0TehV1fRoIcaECjiM941BVElFzVmsQRa6Rpx/35
         /gw+8bAhc9cn9wd+4A8XLGiEM1TDOhwGM3IXjpavg8+VAxYbtG9Lum1+YVfAXEODriYE
         UFp56piZfba7w6T5jbp5BNgMXQau0q/4N9a8ZJY0MN7eseW5YHAS7DFKqw1qe8Aj1YCZ
         qa8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806251; x=1797411051;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ia3ga62h/HnWf/wlts5htj1FB1FAiCF7eSjq+pA16Sk=;
        b=yjtf5phJfLvVNGZa3ZgFujcoTH0k5Krzr98T5zx8d68o9luCmzlkC8blILm9cSX0RP
         DwIoJXCGaI3zg7ThDXZHHHfZtSoqQKs8ZNOgOmjbcC8f5VBaZLEibv5Z4EtpsUmE9AQC
         PLFWNtYvfDd1Cnw789RH366gD8hk9IkPSP9Cvcl/bm2Q8/Bkuh2Us8S99IO9JnoxTkYv
         ncPiTjvzfexToAJ3703hUIkuRHyOQtuas6/0xfZwWCxKeCbm9w6l9vNFCzhxpN5BaYeA
         +Y442J2/MOJG9xd61jji2Q4kYFYf26gCcvdWti3jqSa2b6aWBbD8fNSHNOExaQ/Q/kzC
         nFsQ==
X-Forwarded-Encrypted: i=1; AL+hErF4Sl8NwjUVudgokoYvIwVV5Axbks4zWwmuA35X/iK1pRPepyfAOMAOAlyhlA5ycqDqgxuI+Lhh2kxA@vger.kernel.org
X-Gm-Message-State: APuU4Z+r99+uDtfN0F2REqcSnUzo2vuNZn9M1iCZU0zDt7+Rrl0tq7Uq
	1D9zDTG+1lAYTvd2t0JLkLM9S3X6Hzvx4DhrB9jIE8GOrnV+/K7ZhIQwOeopWnt5Y6s4a5+HDvW
	alsQ3auCV92OFJ/iE3BzAY0H8YicxAAWPTAgXaYDVt+44nkjYDMRKNDyxcVUM9PCB
X-Gm-Gg: AZFdTZeLX6f9S7YFMcYIu+/OMB71gX3zCVTLDQ71ltO6k8I3CaFjzxhN7XAc69YiDb7
	LsojCVWdwP4LXEFtbSfIC60KbgsGIfnUsEcbovIOCCtUOl17K3C3dMCBNAWyYKgezAK8QIlNunC
	URHh/e6jki602UErls3nXwJLal5ZnSdap3jCgfMY99oFWg9gS3/h9jyDkm+lzX84qxPK3e54Sn2
	Rjk4dT3cROVpJ2KhpsfnVe7AkUfxcwxfZLwXkj4uUF1CU6D7a9OoNhk3OIKDIzosz1c2gPYsvNp
	R3g1Ia/s/XW9XUHtP8IsQ/jHdQvaVsTd9MXwK51w2NmEnBmi0Xc7N6bHKNw4cf0o3eVZyP3ag0Y
	1k1wl3CycBUbZ5xnB0wnkDqYZTSxV1O6HkzXBoXt3xnqvyb2I2FEM5dbu+ck4EOeYvHmauAuVwf
	6yVptHAhn2rkyV+eOQkoULgeFO8sYl7KfwxlKIqiK3yuRUIwRjB19WgCpeWYmI0Q==
X-Received: by 2002:a05:622a:a0a:b0:535:a5fb:645c with SMTP id d75a77b69052e-55e7da78a46mr24146521cf.71.1796806251162;
        Wed, 09 Dec 2026 00:50:51 -0800 (PST)
X-Received: by 2002:a05:622a:a0a:b0:535:a5fb:645c with SMTP id d75a77b69052e-55e7da78a46mr24146231cf.71.1796806250468;
        Wed, 09 Dec 2026 00:50:50 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d90bb9sm15407475e9.5.2026.12.09.00.50.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:50:49 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v2 1/1] gpiolib: Put stubs in order in linux/gpio/driver.h
Date: Wed,  9 Dec 2026 09:50:48 +0100
Message-ID: <179680624552.7337.7489587478094728003.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208171628.402662-1-andriy.shevchenko@linux.intel.com>
References: <20261208171628.402662-1-andriy.shevchenko@linux.intel.com>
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
X-Proofpoint-ORIG-GUID: a0gsXtN1s0gQZ8Xu6wZeVl_ZNcdBZt0l
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b19166c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=R1HKrjJ9_uqmVPnJiWEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX5JWUbDQJOmEW
 mRb+zTnaM0XVhYve37LnV4kBwdc1uSCcYz6WGcTzNX+bqylXaMWhdBbD9nfb/x2bznmmPubUSJ0
 u0cEhWhyjw7PkYM/BnCkohXjjikPSFgPeMuvs04l+JhDGHP374LO3pKXSVRaZbcJPtDbrxBWCV+
 ry24+tukqkiJ1uYwPB1iop7zxyl8WnnDOK8Ho17d2/3O7062oA/sogk1LLJtHDxA8dFXM5zsR05
 I47FgTSKlohXwQ0cU5zXhTokQUfDcx0E2hr2klfLNgq57VIBYLc0oUqj2hnYQaaAXSjmpKnCMmF
 tI/CuIrSshk5Jte3H14V7nxYi5dzW0OTy1SPHnKM3GQVmK8p5++qJ3luQN4ozqqB2VVqyAHQohp
 TrNIBojxpZhoTEdJ5h9+MEZUJWRFEV2gyhkyvtCb0XimKbjSiuvbQIvyXOpM7ZK1atdyKyq6i0B
 DcZaGhQV+pToFpEnGQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX4Wg8qHvmyxfo
 gBzn0Zns7ktAXmN3PI3FL4Kgx/Mc8q52Nypqv8uHBKdsBNE2ZVWhse8RAC/ezqxQ3HTVgHACEx+
 oDMmfdcQbjDvZr42pAgFVOIjGPTcMAE=
X-Proofpoint-GUID: a0gsXtN1s0gQZ8Xu6wZeVl_ZNcdBZt0l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032


On Tue, 08 Dec 2026 18:16:09 +0100, Andy Shevchenko wrote:
> The stubs in linux/gpio/driver.h go in a slightly different order
> than declarations. Put stubs in the same order.
> 
> 

Applied, thanks!

[1/1] gpiolib: Put stubs in order in linux/gpio/driver.h
      https://git.kernel.org/brgl/c/29b34bf62412268db6d3a1f1b4ff49307df3408f

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
