Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723858;
	b=sBd40TIGSECabv3YXEpTp2EyPBaFqoJUPhAw/IVWhTNp2hixXoPaKMqmcyWDll/Tae0/
	 wSYo0TqjBXhkv0JRl9xtXyIVQS9tTiII92NE/QULr1653X5wkZvATBrh7711HDjXeOCqe
	 UmdgZ8DMJM7AKJwHwRGwDTwVpDiidJOLUk78vv+WNd/HfFM439vkD851JyKV6B0rTkadG
	 OE5et1L4H3crzQDZJIS1fzIiJLyH9yQ8s0mwgDsKLQTO6OmdEtGVIa3np9u6dWkQ0tqw7
	 cCVHMys/XYYobSUGfZD+2kA1PELCZmKiJmaMEkkW4MtSEZ8+nwCwNBXB+ODji+sVmkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
	b=Z/pZC0Lo3fvwZcgCjNdpKLaUOILqC5O5oroWabKW7WH+7Au/e7KywZ6YXjOeyFaItuTs
	 teOVu113exNxUdoCbis4C79OD+JisRSYL5m3RFZFwhG7CWMCbQdJMeomSNXhTN9pfIKNr
	 QzLtbNYfWcJ31NqN+FGZOsRpKdUISPudzOFA551qQmf3/SanegpBJI8KwMbI7tre5CcB6
	 6LY6nyyYPw/YjqRW3iQD6tih1CH8WxB3BNMtwzMhvdAlwUcodIc3oPQ+2qNOxxRRA1YpB
	 CEV4lLH1IbmJtnaUxqVIXc3USAl5eD3Z53YVh0TocOP9rPgLr501CgCtl+/20aiNVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjSajMQ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnABlJB4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7269606A687
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 09:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7269606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjSajMQ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnABlJB4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GbG6135827
	for <linux-gpio@vger.kernel.org>; Tue, 8 Dec 2026 09:57:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=; b=HjSajMQ7WcilPJpv
	W6i0cilquZI41bFVLJWNkHOsppwttiEYl2fPcg2Vvb3pqVMtsY4AYo+9CXUSZ1Bj
	dl11FI8dwtLu5iVkPrt2maLMtdwkbs3417wEjMxa5yZfOeY9DSbRueblo5Eu3GDz
	egO0t6KOYbq8+2Z4NnTEOkiOiPv3KsAnJGsUG8jKC9Emv54QG1H3ix9Ghons5A4q
	1IrT+aXlVedrSlGsyKSsBeJrzG8851t3i6pxE2mY9ZsiT0F2pmuKEINEMnzi4bPO
	mxpj/h1GvwaSENcwM5gAh1aF0yk5yawcCwKLn0MnQJXbt6QGvRsRuV7FurY9JhnC
	Mk10MA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890c4e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 09:57:36 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92106c98714so87615306d6.3
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 01:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796723856; x=1797328656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
        b=dnABlJB4APndqPWgVI2pMNygwE7aR58AxCHXnfp8C0ZbkBvpM1qKlRZLDqHDIqptWf
         8GWYm7KaXkPk2F789ajzqi2RrgoQ0O61/2UgYySaVEHyyArxhgekdvhmaXr2cjKXwuMC
         kpIP+YZ7gRQFro3K0CLGpugCF4MpJ8vZXDlXu1pboTORM4J6ibQnbk5j8UCTGIoQ7ZE3
         aySCXiIQhNpNaUnrG7FvOQshcvgGfTnNiocL8LMIT5NPmy6fW8a0IO/+oSMoUS3Syc9Z
         AioCJosO8C81b/s4oflGrpsrODw29PoJGlfnlgHiR8sk8VHOw/4CZGBGdXuPelWuHNXn
         fVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723856; x=1797328656;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
        b=LyUoBr7lshiOjGEpVhPJCa4NVSTYSU2yufaHeKIwUsrDL2MH9KHHp4F/EXcr3jYyYL
         7aWqS7QoX/5y+KfxqRdXR3t3AnX3P1E6W53uHXkagErxQh11xVhQ7KmPlRg3GA5jdwBB
         JEmUkDWeSqEgsPN2JKK/lHz5yG/6F8bKDAJFBZ2DZTeiTU+QZMHjXSMF8Nce6J0/it0B
         tx9R4bD0p2vBG0U013l9oU3gscJ+IMiXXFt3D1bgtrRK5rnC6VZZxujFMZXhg3zfOpED
         FIRm+shv/h+as64lPoSwm4yeLdqVKpPWnOc4WBj813qwqfgHwsPC8aQchLpjz39hPYwf
         56jg==
X-Forwarded-Encrypted: i=1; AL+hErE2i1XeUqND38o2BD+Bqbv/RR92veniLnJsB/ivCIYfM0DSWo99QFuUCSu5Lkn6chZVmNkevuXJRmap@vger.kernel.org
X-Gm-Message-State: APuU4Z+jQSr0tgeR2sqH8FeUiZLfLoPUt3bfqR+j0I92v/Vc3jxrCnxV
	dTe9og6QaV289FTnhQDp9E/aOUljorpaA9HZCIMB5bJcoudMJmjr19CNOAirtcV44sxrWBsB3Fr
	EYD2THm2+J0eIpB/WXfSBa4rHBHTLeiU0ZRAAW2Ih8IwO2+NAvGLglU3wJ+s2P9im
X-Gm-Gg: AZFdTZdS9/Y2AoFoiHnDtnnKW9WAIynUJ35mbeHlOy/4GnoB7ZFr+snRIOmT9wHlHmw
	dKyCzT9Cp8OGkM6rGfNFmkBQIDVPIRmI9vYheGCk0ijPj7Jk893JWUuCmfOXXQdS2qa6L+DfGI6
	fCjBHgB6sOJTP4oQ1F8q3YMT2JMjByfRgLEE6Ni/7fGV/xrYeVMHtotvsQeN7uOufgJ2wW7EkfC
	tyODPuQ5zpUjPqtpRbTddcPgwmwyE92fwlqAcSXrf15s/89ZiImX4nEe70Gzy5c7UGS7fSvzyEg
	DifC/m6tdBd/bQ3avoz+M+JcVgEv0kizsiiWUzwpZW8HR7XN9G+Xi8I6xi2RZPcQxXFCbxda+bk
	KKoFEy6Lge57f52E/EUe4Tm5oVJhloPzDEe/k1IM8loFVeLAdj5+NKke9ADf8YveYdn4Y9Q+w3y
	uFG5fM7EztYvRxRdLHEnIG0dKDvd8Ijm5IwPUWNPOQQGnHQJxVIKpePGfaCYDQjg==
X-Received: by 2002:a05:620a:4142:b0:949:3c50:135 with SMTP id af79cd13be357-94a82de02bamr2038657685a.38.1796723855979;
        Tue, 08 Dec 2026 01:57:35 -0800 (PST)
X-Received: by 2002:a05:620a:4142:b0:949:3c50:135 with SMTP id af79cd13be357-94a82de02bamr2038655085a.38.1796723855441;
        Tue, 08 Dec 2026 01:57:35 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30220sm59745255e9.7.2026.12.08.01.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:57:34 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, frank.li@nxp.com,
        s.hauer@pengutronix.de, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        kernel@pengutronix.de, festevam@gmail.com, shawn.guo@linaro.org,
        grant.likely@secretlab.ca, arnd@arndb.de, linux-gpio@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: mxs: Fix potential stale handler on probe failure
Date: Tue,  8 Dec 2026 10:57:32 +0100
Message-ID: <179672384954.39517.14462992817116405907.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202125246.182994-1-202300460064@mail.sdu.edu.cn>
References: <20261202125246.182994-1-202300460064@mail.sdu.edu.cn>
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
X-Proofpoint-GUID: 1RxgMIJJX0UrMtWe23LwubFf6FVSbm_D
X-Proofpoint-ORIG-GUID: 1RxgMIJJX0UrMtWe23LwubFf6FVSbm_D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX3JQ3owGUyiei
 1gCQPKTdq+7UvyjJbDlABscMy5wtV9/ILPYX3a44PJVP8y2p4P+A4htDLBcfBiAMG98tZ/wYGH5
 4cQnmpmOSKk1ADr2t5H6hDJVOmjuNyHuiW3EE0OND43uTztsAJDNasAXZcNeWUt9B+yXWd5tEnR
 QUZ/aZGEPQhuun2JHmeem7o/cVMtCE7Us3fAfLuKgrvzzqhJdv5p2Rmwgy6b8tpgviCdWH828NS
 EI7kKR3Q9g3G/CoNDMPbDeYykV7Sx1Lh0/U6mo4qjGMa+u2Q3/cXbrsvkQRSlFFZNmNkYI6CPhm
 ZWjj3fIbP0Wiwhrj9T6TBO4oSa0uQVIUUANbSzv7GK5OFzEqTSNm2KMX2nzGEvtPnFEEwIJ0kw4
 gK8/CeDCKyc2bIxwV1FQ4C5zeQuOutCAWAe0H9Ij7/17swMlLLZkwoKQlhCW4jNymXCGFN3LZA7
 aRrXKtnx+Kayrf9xkQQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17d490 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q15vCLe9Tbv3K0dFg_EA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX4V+yNInQuB08
 JdBGJ39cMSgEH4xsqCb6zm5zltJRadmxOqwegMhigQspzdDAJQYMpB/KqAZt1YAMgCohdelrDzi
 xZFdhbilHkHquE4ehWF2imRezvfbFNE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080032


On Wed, 02 Dec 2026 20:52:46 +0800, Tian Xuechen wrote:
> The chained handler is installed before GPIO initialization and
> registration can fail. Those failures release the port without clearing
> the handler, leaving its handler data pointing to freed memory.
> 
> Install the handler after the last fallible initialization step.
> 
> 
> [...]

Applied, thanks!

[1/1] gpio: mxs: Fix potential stale handler on probe failure
      https://git.kernel.org/brgl/c/a128cbe5598c25039597e476aca8d35b067c6601

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
