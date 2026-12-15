Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329297;
	b=kIMXxmP0YG8HyYyovMjiB7JO71EJxTTvMrhGZry72ZgOKBL1q8qeGX4dcXPriWjlGrVq
	 VSaVDaff3dihhuLi5tQojQUgbFp5cqwibVBzNvtWmk9+fdizgihtJPBo5k5PnNR8d1jGY
	 7SABw9n5GJer/wSS9a3dH4TP6c7OZ6rCgUuSNmnD4tGTkLhXDg1z3ofJXSWsNjANj+W1I
	 I3HcAZ5LIQ1HX04y8b1ALvLpIj8fq2+DzB4z7K3hIE/2mSLOleeHi8oDVaSsY0C9JY8zU
	 bZ+pJPoh2MY/U+erccRTfJXNoqXqukQuXEROkmlpUwZfWykvlPWztsQ6Y9t637wiB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
	b=PNUw8DE/whOWhdBLdXNK2M0IsNy/WLItQnhcZN5NsYPivn6cN/FrNjga/ZAdv94+QGdP
	 LDJpoqh489waZX5sHV2z1XLP78CNHQVVeC8QG1kfb9/KKsgJfgemxJNEoyTMpods8dz2a
	 wOEsExIj+/KbKE8t0fKG9ke9Jg4G2ePdMD59dF5ffsUD0bkp2HOHXQH+GTXocH2sCWpBI
	 Ol+PtUpbFfZtE53PVlJ9xdva2Ns+hAMLt8hBvYq04jpQsSe0xKd0FOA+qMnW4xBZvhwrk
	 HUGL+r4gPbpZD4cfCbfT9mg+gC1LaK7GP4s7BUrDCEi7mNnNzA+yniZaB1PEDdFuPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IN9fbS1Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SoM4pKnW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28454606A337
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28454606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IN9fbS1Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SoM4pKnW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9r3DD1465469
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=; b=IN9fbS1Z9AO356av
	kRVOZzT/m5XUad6R8vePQAiVkvmdd6H7N7RDwjoWpJk0Gx4pluW1YXB4/MntBpYI
	Di+t6h8NedS9m3C/saK/NtoFOrdSj0Yl9in7obyBtstSBIx/6Wl69D+HNGYKKsSG
	H1lKJz8DnR0xh46bHO12FvwVB2LkcyXOIHvD3TGbm5pPQ5h4bjMnt+AEJiJiQUAz
	tyyXYRhAb2FWak+BcriR0sl2MeKpdAGqZUGk6pqTln+/W99Ex7LJwH6XP3LF4cA9
	xpECqsKmsyHwXXhUy2ILPme+ioex8JERuP/Unc4bj/b+rmwOTk0BUeJv+fIRSYUa
	KxU16A==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy418y5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:08:16 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91256a7b7b3so6385076d6.2
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329295; x=1797934095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=SoM4pKnW3AHnlA9H+fsOCm+c/NNTeqv6DleLqKdw8INfw8byYGVL46ZOWnTDdpce5r
         G4RaSYiIwXKQVio9r9yDT7+QmTzS1tnY4k5xjq/l2eOme/oIjY7gJ6UiXnTjQ4gdDejN
         1XAGWgt5GihBk8gxijhjnayHnZUxmaQVfbd38As4XR58YmRDzYyDN7kREllpQPfVyMo/
         G5/5jEmGPUrjo2OjJPmUiPPwpVkgK7ZiPKY+Mqt+Be3szZq1/65wLogolJv8Gek9a8z0
         R/KAJGtcnsUaDmynnRxr9pRXirJfq89RQAPIfHPRtQL3yc3xP8jjW7kP6oOsOnz8UXPD
         JT9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329295; x=1797934095;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=Rnj132gAeSr2iRq45frqorcIddJ8dpKI+N2jPvHyhxmrtaN3zet4bnEJAwRaVEW+YJ
         EJ6zChb19srjdbfxpQOMuFzN+KG/GyiooC6CO2u0jd9lEix6tYI+5/zsTH3yqnIRG5vc
         IjSfSm5BPcZsRcl2PTkiNn0iymczn8PQJQYTHaQBAvR/0ZZqSjiYqtWRyjXUFagB8C3q
         C8mqOuE5u5a3KYR4lVo+T4Edyqt0bSUSjNgsEd0KtFmUBdG+twVkVzEFU2/wHc5Tr528
         vqR+egpDuqR1XqsXT45pKcH1u2kM2DVmyjtI6yU+bCgSGEZHnfBtxv8uZvHmJepkD0xa
         X1wA==
X-Forwarded-Encrypted: i=1; AL+hErHJ4MSOSySo+sDrdXI7eKGbcl/vjbFXkAmj8CSdaV5zkfdu7LN5jm5NAZX1P5s0nv4EaXbJxj1iQaGj@vger.kernel.org
X-Gm-Message-State: APuU4Z/CoNWWwuOqVAqd3SXVio0D3U6ppL/MbKnuwkUMiWIe6MgUy+4w
	kdOXNNeS2bIpITXQ5BNpm1AQz6ALR5gmyNLMTK9QCC6Wrii4yfeN0S416cO4C2uFKQeqKMegXyt
	HxJOkzEVe2AqT0ZOJOdtBtsBTrgVHf8YWPnFJA2oqkfjGX9SSE8zUEDRxFZLiCNQd
X-Gm-Gg: AZFdTZcq+mT2GesKPstqvaOnVB72VyP3jQXgKgkXISg+iOUg4KHqSGTeeOSVg7Xemro
	RSS1WhjY5r99uRVdHZCWo8tefR/rPq12wOSI15ycNpeyf9f9+BwX2ppxMVcz8AXNi8aPv+XdNOl
	x/uNCVU98VmyN83goW1vm6jJ2dtIBQPOD2pO/zXD0a1WGDO0hwzRuAW/48FZblNh4ZgdzGyKjbh
	1UgtwOooFnyfcCKBO8DGszReQ2aO4CKG1q1dABZ685l0yx3RFDtOwwVtAPOmvP2IW1S7/IaAPYB
	EQyDrUAD98NY/Gw89oZ6UJoz75MqmRpOsl5TOT9MMK66uiUxhksnIZ9Siz2MNLpwU9B5MdsWfX9
	lpKfKk3w0+o4gzENyb9b9l9krL+oSi9cBa/2lia6nklpacDuDBP/SNoWfzz6Y0TZdBdClqlo3AB
	tlHFmCQPWuPPyzCgJTNj1qho2108Uvp3igQc+Ovcffj4Y8fjQIr4k3eOuVIabZCP8FlZTW+HsC
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873281cf.14.1797329295528;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873121cf.14.1797329295151;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm37370035e9.4.2026.12.15.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:08:14 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Ziheng Wei <zihengw03@163.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Tue, 15 Dec 2026 11:08:12 +0100
Message-ID: <179732929028.28594.16176126729107519432.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214132554.227855-1-zihengw03@163.com>
References: <20261214132554.227855-1-zihengw03@163.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXyVnKC3tSC1KN
 YmM2DD5/Mdtn/WhsZFlNUH/MJpLbwmx6qVAZShOsRbw+bv6UO5Uyjm9ZKLP5PkWJjmVNdKpDF40
 sdxrRirxyyZrpT/bMaLMasfKaT+PrEo=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211190 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=n_zvBqYVOmfeBzSgKksA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: jLKmxn3eBy9Xx-B0AhVbNh-_oT1Z637E
X-Proofpoint-GUID: jLKmxn3eBy9Xx-B0AhVbNh-_oT1Z637E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6m6bBp5XqSBt
 AMnqNBGAInBVDZMGldJ5tOZmcRQYoeCyPSJ8wnAOhIkNJhmmnpF6t+VK75/7XGMirJQmeFccZ3d
 JAQ9UOcoQd3tAwQBmBmicLpiKt55ghxWseXLtjd2sIUYATz1ynw3PJYKsB08OgzYN1LV1/fWbRS
 Yvtk6HapNVQNx6w661LRW8nB+1o8I2+I+/LFb+TO0Zd4dXX4QNYSJAoAZhJt0ot0iXkCgZE0qNT
 YWgRIg8RCcOq3+ao3Pr/Pyr4c2Xa8Hy2j+wv3Ffx4eev4V3Rijb0Twi4K65CXOzh26Ez24kO8Zg
 sVpJUvED7BrUrbVMxsXmSJMG5els0KyTVK+/nVURQNEk6O0T/POPj9sLY+AuEohSM76A1vuDQJB
 cSfiDh0+JpB/QmXwFx0k1zCyAbGWOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150040


On Mon, 14 Dec 2026 21:25:54 +0800, Ziheng Wei wrote:
> nmk_gpio_dbg_show_one() duplicates the GPIO line label using
> gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
> never frees it on any return path. Repeatedly reading the debugfs GPIO
> file leaks memory on every requested line.
> 
> Use __free(kfree) on label so the duplicated string is released on both
> the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
> already included and the kfree cleanup handler safely handles
> IS_ERR_OR_NULL().
> 
> [...]

Applied, thanks!

[1/1] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
      https://git.kernel.org/brgl/c/567d998a3ecad398fdc3c2d9bdc9d2afdbd01379

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
