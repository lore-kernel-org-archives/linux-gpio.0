Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028646;
	b=b+TYRyUhxbJReoOMQTwFPPPXsZA71ea54AyeatwAtq3zISd17qnTh7fu+1TKoAFc4kbu
	 kbVt6oueyR1LXCJAUrSrv9sd2Of6AUOvHIM/APAOtuXeGGE46XgA4XTaLOOIa0fVZoC1V
	 DZgkVQnbQ+beHFbLMrlmddCup1JUqnyppmVldciuTbJHSpZlyk8i1ROsG7EuqIHaPhISj
	 z9h4wGS0M24vkhWaz4Ja/u0SwIHIh6hjkuYXG8C67Ek2MWVBT94tJx3LT7lV4+0C1uf4e
	 gNNMC37uH1gHLBGY7ty4a6Jt/Z9H9oT4lmG6DdWaZ0jwueLBdzrrEeZbOp5msFQZ57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
	b=Zz5IZB54d38mdPzF44XCkJ5LKZy7Wvc53yOQTF+B8hhQ4ojJuy8xM4G8r0UgcHTs08W8
	 t5WqFFDLO0LUDzYL6eONnstHi2kYIcaSM/Pnap9P0symJ/qlPptV5f0w+t39QpuGRKywQ
	 O+tr66L3EIcXaVZ47+ppLhdkKlnqcO+bIS9HiWmNhIrWvV4KCNZzSUIYqYPjbEYGXVm+k
	 WX2SeV+xzmuKFeX9gXxCi6JogYjsgM5W+m8iOPGbbICEpl7cupYnC2KRmbAvd0gabPTFF
	 zzKVTHQhXt2J9RSq2vUBr/CKNFeHz2ws7hOxJ61UpgciJ3D9kDpdLyOqPAavc02l0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwNlaftt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E875B606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 08:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E875B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwNlaftt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7Dn1F265354
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 08:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=; b=hXRes26sAeR3phW6
	rAK//XEl6Y2HYdb/YJDtSqghxRzuUThhUEnzwT8cUc6Et/9BCHcf+Rjdgcq+k60N
	73AOUMv6uL+1Wlwtn+VPHYM/0K6RlsLbc4Qt4RayezEUH/oilo+GW3voGvFVyVLE
	gI6KaMkjl1wQ58vLN0L/phOoJTwJRb12Yz1XI1bMYR6HGGDZ0Zbp7ilfkCeoH2ey
	/CNIioRnONqLVNt7m/4112pJAt50gM4dBm7y9J7Xqv2XCIgeT1gQKsuJiQwoZKuX
	+k+rZ1yiu9trcC37KPCzieqAjRcp8w5f+vAsyNNFLABboYXFHxcTGcnd2xhGTaZQ
	CWL97w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgc5r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 08:50:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so1412431585a.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 00:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028644; x=1796633444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=SwNlaftt4ZZLvbGdtGMlJEDoLeAvmI63LE9KMxhVUODVEIMUndsTvyhLfToP2GzlOA
         52rvM5OtvyKlbttws76I3NWQuOY827ufFFZIbkAzV4GXQG499ZxMjpkS0iCrjEVM4f2p
         8yLK6Dm+nhoXf4CsXGCvFxnNZWy4CDswvTrsDoh/VpYWpSScnxqtrG6FoUHM6YAGdoqR
         TJ0xxodm+U8qlBRiwBuXBnjPmWBrATz1zENL2r3JATY9MEVmiSOunZ3rQfLlVUF9DCsG
         T7jObbVOXAl/wui5bkxEOgCXLcUQu39MfHCwr8TW5qnuxBgznqukevsPJiEwTOZ02HxV
         PI2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028644; x=1796633444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=pXEM4APdvnmMWipRFADRawf5DEcw9TUZvXhiaVL+R4WkdSjGuv7/rsyaMvwgJqX5Cq
         vQzKwN/ucnSm+gM4oYarq27/0qLJwgLhTxY8glC9pueG7Zn2U4glLbsXmdyIjusiqDwk
         91fvuoFLKfxIXiboSIO5GebGZsWd4l09HsVk9TkGkfehn3g/fjKqLfN0/k68HUIJUVTw
         FzKj49M27XsrN8zMXTiOnd+9RZw22hQUq1HBNv5tn7tr6aSPghSVq8CBqTmVj5M4djux
         WuM5NkJNXTwz4VYpp08YiqoMC6+OOOzCYw6QPbfCnEj6yWNuhvIZU6r9ObfKq+7Azkg7
         WLHA==
X-Forwarded-Encrypted: i=1; AL+hErE74XuqKVZiekFbGtBNr9y9NdezHEL7VKnhRwKOPr0DvhgbQFB+9YbMWvB9LMd6U8Uv/wE/Xo3gXrHI@vger.kernel.org
X-Gm-Message-State: APuU4Z+u74RMeQKxR03ymP3aIDutRj4mJeqUhUkLvQ0gXCrjPlULfXkI
	L0JCCY4w7WrHlCCSm4+yX5S/Z3UsoTHvtanYz/t9jr2Sn9uEFuexkLMDfE5GsgiCcMJKxx+Lyrz
	OZb2BjdcSSpuiyjdDJjAVkicfJPG+3Lkkniz9hOYoo89qReTBaLP3n55j6HT4NjZWRchrkfY5
X-Gm-Gg: AZFdTZf8H7oOGtjM9Kvzh91vDVI4yfRodfWMb0n7nC6QkDytoC2X74dN7rMM1vEWisI
	GXuJoW3hwkcW2n0MABeZ/RKAIguGsqE/HWOWj/cefRLH7gos+wZz9gNFR81i+RPvnKf2Y0waTGz
	o11M8R7d53RTxHphVW9bdAesf6UGLScK9kTES6c6hiTTYTB5rYFVVkWOHA4h6jqAuvnCJvmBoSI
	FkhmZbfYwX2jB5BL/7zNIanI+0s/nG6zC3jkIOvpbtdL1IoEeQr4BlpecL5CpwemNGg0qmeiJW9
	7DWlfSYzUeb7qUb+YwgI6R+c61RuA1wYMKo5zNrH7lADPnpBDrJl/0ApctrTyzSuLcqSabkt11/
	uHxaIyCZHtDi7Z5EBmYvfpo9zSUJQj1kN0vM2UboV5xRn1Pwa6ebSH5O3goZiRx65X4e3pJAKqb
	gA8JwtiZBizSBJ89MAJf2WhG+wogAP5FowT/0zohquFi1ewkURtnmUlTPNboRtEg==
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056798485a.16.1796028644097;
        Mon, 30 Nov 2026 00:50:44 -0800 (PST)
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056795685a.16.1796028643595;
        Mon, 30 Nov 2026 00:50:43 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm63166390f8f.51.2026.11.30.00.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:50:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Eddie James <eajames@linux.ibm.com>, Ninad Palsule <ninad@linux.ibm.com>,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-fsi@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org
Subject: Re: [PATCH] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
Date: Mon, 30 Nov 2026 09:50:40 +0100
Message-ID: <179602863897.5601.10739962559732993185.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
References: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX0Vj8Tn6VsnAt
 8dUDrNO6DzMpFB+tiKZ/pHOvW4dIfpCEst8W5k9U0Huoru69hfc5BDUTKD8fbIDVYJtMip8Tz2d
 3Nvnk8BWNlGAgFUBEovEd7ReYm5d8d3oYh7ZoK2+63dflSsMhE/sBKoN2/x/kmjeenMa4tMHzgX
 Wy7+1dWMNyGUAmi5Our5+wxoD13xyKWmxhf51B7iqb3Vu9xYFPSvSEW67CDogLma2UDj0zLjkf1
 3UmvNcG6Uv5iAA0yxk2czTO30Noq7G1znXpLEM/pKPYZwGzPIxooWSu/BKsXpK9XaQA7/DhgLz/
 /VDdhLYuEe0RHwUCaTvvap3t3vbVyHALfCNrVLI8kjKfrFYAe1FwTbo8PFbl8OI9KVYP36Cnbic
 hDMhRm7U0xXCZxArMs+jCd79CJfiQ33xFBXfMPEMYIbVwdU6QOSNpL+HYpZ5jW7nYp97bNgbIWZ
 R17tpZcjZSb+JOFktxA==
X-Proofpoint-ORIG-GUID: G_CtVdgB2yO-jv1wFGEhPG3ZamYaKcS-
X-Proofpoint-GUID: G_CtVdgB2yO-jv1wFGEhPG3ZamYaKcS-
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d38e5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=h9Jg0LL12mwih1ymCTcA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXxjPopIWQ/h2T
 eog0edXk4qUfmy95macaEYu+ziU6xwvwkFW8Omuitig8yx3CQMhnArqrqZxCyfGFxyObPKFb7YJ
 ksYkjZt0TTJoCmeBODeN+9nP8m1+Fzs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300035


On Tue, 03 Nov 2026 14:20:42 +0100, Bartosz Golaszewski wrote:
> There are no users that share fsi-routing-gpios in any of the upstream
> DT sources. Even if there were, the right thing to do would be enable
> HAVE_SHARED_GPIOS for the aspeed platform as this is the preferred way
> of sharing GPIO pins. Don't request the GPIO as non-exclusive as this
> flag is now deprecated and will be removed.
> 
> 
> [...]

Applied, thanks!

[1/1] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
      https://git.kernel.org/brgl/c/05eb687ea46672020daf27ca7894da46dc15184c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
