Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027305;
	b=ZNY4B5udvR/O8OuFXQo41BpSX9GVAFdulSXpTDlkBHZ0mPTR4Dp9XPUavrJPmgR+FSD/
	 PdSXqTywcp5eYNw7Bm11xUdE+IBah5vgcwGk3w7f1/tgxo2JyCVRKJq7ryu7ZxekNG+D6
	 pDcn5cQthuJU2Jug0qTJFlPeDaVsorsWXA/8YDB/kG+nd3ZCULZ6awAikLSk1odE6WHXv
	 oo8d1QvJyeGBiKzl5X7PpGVSmAAc132oCuw9KllHUSmqSWHQBQslTuo9ELuKx6xIj3PJB
	 AiYPjDT/kWx0+vseBMnW3vprlJcFAeValylrq2izFsaTEOPkPBqJPnm45CLiJnrfCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=;
	b=eMFRYCQrRkfWUOAdWZfdmMt0/KxEvxmIpvL/FCcPL4T7K+1RouiwxM2vtZ7StzSRRCHN
	 UnJuAQmaS15LwtYVWpCv5G57fNa5EdtSai97htihFBNC5XFKp55JlILMGfYf9Eb1EERDm
	 L/wx37dxKCPjM4SAJEfAyc1EEPOg84KnDSjHYHyWkkQobAnMNN/paN30Z6Y5qw6md421p
	 nkVu5NxtRAEYsfo0jND183AJJ3oGdiXDJ8GT3R7LZHVW9Bm4hjd26yrNtQ/p6C2SRCaiH
	 L38MIEJmbb/Gxxa1e/TJ8i/esIsVwdXzRl1L/wfW2l1ckAES5S8r1I1s8BYG3h7yVEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hcOqCa/N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cewBJm8T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36170606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 08:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36170606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcOqCa/N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cewBJm8T
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7Dnu0265354
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 08:28:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=; b=hcOqCa/Nn74pwjNX
	4uL/oo4eitCEurdESQOlg/56RMuWFFCTTAWnXnd8LQA10nKc49tx2HBSyrCg/c66
	uAJIPwsi2BgYENXvmIN5ZKt08x4JZHf5gZrDao+F/qcZBDh41mt1BMudhWtmBNj1
	PwqwPiF7ZyYDr5N8c8dmVD2nNcTzmieHCq/jzx+qrE+O0TH6/LXsb0XK2lME+OTE
	wo2zCquL6K79DkvOrmZi6/jOhJnMCYhgrOk+1QZS0cPkpmvQcjvc0FsMLzrDpT51
	RXO696lrokQI9KNdJMNz3FwqsTuef4vOzZjRwKapZHtwCFM15xi1KGkRJy6Ttywy
	KekxXQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrg8p7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 08:28:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so14990691cf.3
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 00:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027303; x=1796632103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=;
        b=cewBJm8TgZqImK46EPm/ZQSjmqiZbCOP4VYu/66aUSbp2yaAmfAJQosWJ4V9N3gPV5
         cbSgxwNkxvo+X2N+8qBOO/e48BUkFnaYjW2irjdsepzWgneOjYbzDXHLoJfLKBVrl8WG
         M1UTyhekwx0g4sGdPQFji7TYnl45BRZbqc1Zu2iE3HnecnfLcdjaWsPGshjM+Y9xThnM
         okVD7/VMyusD0YTE6Y8UvT7xwkNI8SCp4VSPjuHKlr1fHji4ae6Qi9M20o+0hDN+XRTA
         prsPEE3qhGnf2q/ZjbbMhG/GfdaCG+ggtHgWSopAqlf0xWHx/ew4ghIMME/eEdUJczPg
         OYTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027303; x=1796632103;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=;
        b=qHw2YOvqw8YExKrJitJjZPJsO9bjNREnf4H+R3L9KnPFdtRBPfNAWz6GRCvWMEbytk
         OAt2YCnWyoLL3E5DDumbC/tSmDrSUabnJ7AbdgPtvNfvdr7l04OsVsOOQILshYXqVLxn
         weAhiflXGzsc5Ja+rK44q5pc4h6n5K2gRfSe1+FOQwKomBWYHX2plgML2rA3a4riDWTP
         dt6Sot4bJ7RKJzcSr5FlxFenK4pvsgjoNrR4/Pe8RSxB9ozQ93ZZtAfgLPZtk32Xz9ur
         CCcJ5Qkn/Ndhs172FQnnNYbtm4c6s3H7K6z0h8tAbxMIZhZ7pW/SzlO0wjP1+Tc60Qu/
         0gPg==
X-Forwarded-Encrypted: i=1; AL+hErEFEBZoW0bOcfSCkOrlUBeqSFhB82qz4+Za1h2yyshNKGuBPkKW4SLHNGWFE0SvC+3zNcmmunPwKahJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+izIrt7UFYQ7zKf2MdybdRzN4eAyrBsLq2npOjMpymsJ5e5lC6
	4iaJQqTPfMztMKREOQsR+d2sFjnrqjdO8ZUNgXXVqwfBgAmt8DWTo3rbNzuQlLHO5MiNWYRF8RW
	6+6+sHvcjR7d5CTE/YRJuOhaoX1FH7coSRYw5R53ormIO1ywZ9Ku9ub9bMsk93fC4
X-Gm-Gg: AZFdTZcDW5sDvfGhbUfsFT5Pibi83ScN+xruYwZUUnmDu3dIMumJIltnBjvRJRrRmc6
	zjl79J0HnuATeiB31+uAXnYkhLXl/Inx3oWGU/3g1y2UYOORPHUueooy8VsRdgi2LPvvxwymOom
	nRLZ+e0i/SZ2csJuy19GXsc3ZCz5RnwmR+BvfXEqVfmJNz1iaOnHycNtI7qK3YqU4PS4p3Z5JiW
	xOTaCMxQ2KMVXBgFjQ1qNrYrpUL5J7j2r+FU07eOHL+16tyMNFfloL4LUknkb2ZkNryG3+c/U34
	k3s+Z1+U5pzePkigDgxe7yC8Q56h/omD+41PeU55xQoyPmoFndotEpm45vMBKDNJrGBgrbH/YqY
	ojeNB68MWblIToukzpXzDLWWqzeNV568nTqCopLEKI/HOj9/tUhnWcxT+928xiSC8KamEwyI=
X-Received: by 2002:a05:622a:e447:20b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55d76884627mr587035841cf.1.1796027303488;
        Mon, 30 Nov 2026 00:28:23 -0800 (PST)
X-Received: by 2002:a05:622a:e447:20b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55d76884627mr587035661cf.1.1796027303099;
        Mon, 30 Nov 2026 00:28:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae67bd3sm1127423166b.27.2026.11.30.00.28.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:28:22 -0800 (PST)
Message-ID: <8c6f452f-f6db-4649-a48d-1e4b563e07dc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:28:20 +0100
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
Subject: Re: [PATCH] pinctrl: qcom: Release the PS_HOLD power-off handler on
 teardown
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, andersson@kernel.org,
        brgl@kernel.org, linusw@kernel.org, sboyd@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        liguangshuo@mail.sdu.edu.cn
References: <20261128110235.875432-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128110235.875432-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX3W7H+naTzR9G
 YTvxplSpn5/m5ErY6G8uO7j6Fk6OR8kAWWBSXKooGQxNl/6h+Ja9G7iuyGZMo7lPwAuErkKowGz
 QcgCqdw1jqN1De0tfun1bD0OH84YGQU5JS1k2LeArEkV/qiznXrwa6H+MlJVnUGUQS0j2uTuwDc
 TPTs8ygL/eTOk6yxhfIDltie60MBT9Tj5FNu3XS9NUBMx9vBA91mNsbvBvpEWzj2PHpeNZSkIuH
 2T35g3B/e/WLhVNYED5owFp39ERPoSYhcIvv7FPcjexjglS/UcomEdRhGe84jcVkYkIuwhYm7Ki
 efuXz3Q6TY94gG4kYaaPxUSV1mAQrXxU9k/hjYxa3P8zgW9Uzj+pdE28H9I4rLWwYi3qxQYwVHs
 MEjpUDQgfDUTYdhc8EWns8WAT0WaiK7TZMLw/PEzxlUEk14ZStQ5QOmzacf1JXqXg/r11qBa86U
 U0GF/A73EVGyme4ZMnw==
X-Proofpoint-ORIG-GUID: 0w3uBaE7W9phOoHd4tiBsQUxIZvKzBEX
X-Proofpoint-GUID: 0w3uBaE7W9phOoHd4tiBsQUxIZvKzBEX
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d33a8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=a6c_KIL8w-azfEOqGNgA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX7/fdZNZ7SHxb
 vgVO40S+B1q2rpHzgk0o5jNPsJA1il/n9ewt18UJ1b5CCNtZXGSmHC7QSnXD84YmQdk5f1vk2bU
 GNljWrUBNFq9DVCGYq2/1YeoU8wUkTc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300033

On 11/28/26 12:02 PM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The power-off callback keeps a global pointer to the TLMM instance
> after its device is removed. Register it with devres and pass the
> instance as the callback argument, as the restart handler already does.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: ad64498762dd ("pinctrl: qcom: Hook pm_power_down for shutdown support")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Please rebase this on linux-next/master

Konrad
