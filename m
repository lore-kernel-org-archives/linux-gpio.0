Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033322;
	b=wDfA20vLUYxv8Ssed0CkoukZnHl6Lem7CcbfOW1c3elCA7cpiH9nvNe7pJUkUsAHKzyP
	 VnuZC2xy6LDv83ADtkHIVawCl8Tu6z15FoX08JvRy0vC/Dzk1ExC3Qtf9Y7axP3s2OJAZ
	 MxwYa1N7s2VETbLUCbrwniunuBScJPf6yxyjuyVAluqxBd5rrPHfui/AVz8AJwX2p78RR
	 bZJHNcV4plCdnR88fhpFtxBHqHf2mS+92hqaViuHxIap/+MXJooESdSMCtnIL8l7IEYhf
	 uFCTA+i5ulmhe8634q+Qom1x0F9qgCTvukzDj0kUP4c0psteCl94x05EouVgQQtOgWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
	b=dPn4AW/C6Yt8m1X+o24iMDQj/CBuJsS+dLAL3RFI+TV0V4GFxsKMSzMzHW8EPD8PpQEU
	 ELrh+VcDrxVAmRZiaVnFtJ/ImLL3wcZP6yxl4lj0yFL5/laamr603IepytkCPV8PAWbIg
	 iY01CrPeX3gSm1uF0QihrSy4HUdHYvOhDRBcErlOBm0rf20HjuRoRhfnOZrrZkek8w76J
	 sfKoiV6qgB0p/82da17GaLp9u1vsDIqpoODvPhybKC01fpGAKWe+IHBeqX6CG+DLPm4uX
	 A+EQxP7xj5PXConUATzB+8nt7H2JnlbFfSQOp+GLc3qZhF4nF6+5tqhHlbDT6fehBrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhSmb1aF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FadCw8uz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E92606A32A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E92606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhSmb1aF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FadCw8uz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Us4Q1721309
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:08:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=; b=LhSmb1aFlCnFs0vu
	iHm+bHoNM6xYePEMwPTDogYO0s7KdVJqukfh6aKgl6yEob13+PiHBlTG0ExEVHAa
	cEOiQBT5EGIr8ZfRW3hlgyooGWO6MO61SlRIxbrt0L6n7kRuqMkNoPM6zJtyMo2n
	eMhR3M2uHI0Sol0nH0kB4EGf4X7fgU9604+C09gxmAMnIBWAfgemOoFhQA0yOIr2
	kbS8v71CF7Mwjiiu7FWN1eeuoFD5sjnFBr35K5+nQcFgoXgRQ1WGErSw8FXolJy6
	nxnSqDA1KMYNHGpbs7JsBkrKaaIg/HAekJSNMbwIBduLUhg/TDJkCbMhmdr5hRsV
	/pKW5g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrmvq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:08:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso1387217885a.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 02:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033319; x=1796638119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
        b=FadCw8uzWmYuHmg7L5cy27soTtarYWUllPDb8FLpyZgANrqNp873ayb60yRZoLc+eo
         TMi2cAR4JfQw5SflGs8r1pKh1wcGMhk1S8W/hIlra1q/4gl44sjgK0AGj0UV4QqWLtt+
         WMRtIhOsTtvvO/I/m4d4XBeD+MQFfnlUtoag82lxJ+4xcchG4Wy0vhM8n9vHDkHj9Ccf
         VEnkSkA+MhkJQGenhsLB9JkWCfydD3glfJ/dvUTEj3K7Qcn3Rz6wwaSFu2jNiT9pR0so
         GAv/LtC6iqSA3RQgqki7BPL7dVzsBVNmLSyj4/mC5CCpxx0g39jVkyvA2ZLTVc2itjim
         zjtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033319; x=1796638119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJQkgxW6qPKQ6+oD5gxUMX1xknUuR9INTprI54/E6sk=;
        b=mdz3NhAd7Dv04JpgexIE7sPhfD1aS8Y6ZDD4kLUTQ8UvAnn5A8N798C2yqyty9cNxw
         G5w3lJtv0jCo1TKnqJQJnhg3mk5TZ5fUbvL1xKI/LkPqqxFfqmIlqrNqsUaa0fvfS9MY
         pniJlyPbcmaspExvvPaVJBTBhWvKiUkkyMaHtVJ6X7ztGYsq5GTVNGac/2iq5sj6AYQo
         cfmNCRYMer6HJAp955wpy0GWTOUaWO6IXUzOs7esopPMAKTLKNiAh0SpsMQpFVtMkvlC
         9GNzcHT55AbsPRgWZYwmJmBT6CTAwnuj6bWtxdLZYQAObPiO84NlEOopfLjnVgFtfjsJ
         LjWw==
X-Forwarded-Encrypted: i=1; AL+hErG739xAe/jolpG5LjwGwd85eEtl2Tp0wnI/B71mxmJHVFKZTLTTaHdzBuafIvve0H5zZhRdzewbOe7C@vger.kernel.org
X-Gm-Message-State: APuU4Z9BNjugLtEVl97hr/3LHjVk0Nat/Z8qTAulaVAhagnOUiF1TrOW
	opG70WxUmttZgb4EEhO/HCAPzH6jztgn/Kp8rTQ7CHmh8i9w3JMGlRERYwO1TyMp9IDNJ7Jv8E6
	0W3xonCx6VUg55pWXNt4EW5N984gGWzXIaVwEJ2YU2sti+QSRCVeIZruuXQZeoeAi
X-Gm-Gg: AZFdTZfYKI9OcETltgcDPaOOeM1RzzAE2UIvW4aAcV5wXTUNCNbyyGJP0sNPfjtOKGd
	8P9HN+ZBTSbJDgQeM/pkP60jz662ojVvtPdzII7ql1wlKKh++Pzln1i6eW1x5u+PvNcQzTVyaJ8
	a7YItTaZp1lw2/pdiieCfAv6lLxhzFrVm5yAxHeA5zoTbx/f8ZvTLGFRVpG9J9AVfGn5KxcYGU7
	/fLcmgvPsSH4vrj7x7sC6pmp72iK5F3Vl2IG25ieWPT260VEHNX7/P9ZPI+/FPXx10MefByP4Y4
	jMDRMY8JFLmCGIQtsMuSbEkH0Ufj/VVvoVlLoFBAB+LIMWmN6RC7XtWN5TCLO/QZeU4dfHfG3Es
	OJlc5XCnSWzSBZ9gvMcTycVUkFmfhph6Q/he++qjvIqxMGpZ51K2NbWvIQrYFxvkgAy9Zqs/J8g
	6Pi3Al8peecrCMPFePbJtA77tJiGJx3omY0Dem+tlV6SAlqFqMv0s5hA/JSzbQ4A==
X-Received: by 2002:a05:620a:8398:b0:93f:22f4:f0cb with SMTP id af79cd13be357-949bab1dae7mr6196482185a.43.1796033319098;
        Mon, 30 Nov 2026 02:08:39 -0800 (PST)
X-Received: by 2002:a05:620a:8398:b0:93f:22f4:f0cb with SMTP id af79cd13be357-949bab1dae7mr6196477685a.43.1796033318643;
        Mon, 30 Nov 2026 02:08:38 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm72877542f8f.14.2026.11.30.02.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:08:37 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, anson.huang@nxp.com,
        Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        kernel@pengutronix.de, festevam@gmail.com, linux-gpio@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: mxc: Register syscore callbacks after the platform driver
Date: Mon, 30 Nov 2026 11:08:36 +0100
Message-ID: <179603331233.17865.13065760526555563090.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127113331.390479-1-202300460064@mail.sdu.edu.cn>
References: <20261127113331.390479-1-202300460064@mail.sdu.edu.cn>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX2u5NeapyOZrT
 IN3kkFXJU3+Q5KyDTjeAusk8oUmSW1YXQaXGQMe7ExD3U7pwgTdxcL0Ue8kIkCtn5GY9ncjVelB
 zQx3QONKv1xwCi68y5x9KvdBiz5R+K4=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d4b28 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jWtIVrMFbp5EBqwyaxIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: YT-9M8co_cCnOnuwsWkdkCW2wYRDIKzY
X-Proofpoint-GUID: YT-9M8co_cCnOnuwsWkdkCW2wYRDIKzY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX300ubmkwpUWX
 fxcs4Q4hJ6Ri8Lxor/adFCc2wFNS/K+8iuUzlCh8hhCq7G5YnWjxAOr9HLbuna71wTZmFjv4u6/
 OEC9yhcnalTnfSGSx9jpeOzQXNFtIkPuQqJB84ArZ43OqK3PgTTQjzGKiRsdW5vO+3O0pp04RFe
 OhNviBZLW+LEWBwRunRCj3XaTnHtXic1sfCj1v9DABmoYcF2KY2Gx0RmkgzTiwOEHsu8UFrLxjL
 yfgGjSfwreSPo5mNZwluaafqb224aeTgk6bgYpid8N2S/XO/vNYxWYZW6Gm3bilgI8HCdmpDBMj
 HGOj58E/wdTuiQW1liZRqndh/1zuQkpFbpUFaMiYAJnnujNgi1+JylO4Ybj0DLLRidRZJ+ggrnG
 VtLlLOsyRc91Ynycy1sQeKzlOR8lucczLkYGuTNkhSZM3mXENK4ak4pMEbohYoY55HAGmKdydX5
 gcpnbn80g1ke37TRoZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Fri, 27 Nov 2026 19:33:31 +0800, Tian Xuechen wrote:
> If platform driver registration fails, module initialization returns an
> error with the syscore callbacks still registered. Register the
> callbacks only after the driver has been registered successfully.
> 
> This issue was found by our static analysis tool under development.
> 
> 
> [...]

Applied, thanks!

[1/1] gpio: mxc: Register syscore callbacks after the platform driver
      https://git.kernel.org/brgl/c/409a09dd6990f2b97871045a86b2f0cf2ea29b7b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
