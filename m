Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805541;
	b=AEnfko+tEwUdQsWbhjGtN+0yM9+rQkaV84kDfrW0tHsVp9MpjynbxwtBC+TI6IShRTps
	 yVsnFfyLgEUpZuUvIxxz0B+7PNHe+3nw1uFj0V+VEriI8l1PsMzQpfhtApouP3FA6UNtz
	 uUkxUfqraUwBCnxmA+Dw8/KX+kHiaacE1IEdOY4xHFzQLzQJO5qTSUuTG54uhim2Ae7/b
	 L1FGYVNXv+9tivOad8zJdZRBCc2cyUrgcrtYNAXtLMz3KamN7VJjA04S7zw8psVgQOUAC
	 l6OJXKciNDIctADgOQUoVL33/XUsRUl3167SLAjyJ55HPRCIAhh5sJhmQ3heZo25ihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
	b=CYQoak93+Uds+MRp5hy9ivSHQ0y54pgxxSHhYvG/Pn/7uqIuc2D240iKIDsVXi0nDPgT
	 Ng6K5Yvo9CCxqumX4Mhs2zTLshK/E6bXtiN3sO7BLfpBXULx27IzbKq9tvLh6ZTl0MGqp
	 iYzclIHZFCyXC6OL1yUnt+G3z/j88CQ261aVLCmGd2Aj5kAMSLZjvLaNTXlnaT0Hs+hVg
	 nKv1oHwTSJQFB1cmQUzbPyO8ECn5LvZAT12Ocju1ke/IXp/gbqQZ9g6s5P6O3wiq4AUP5
	 KLBEPxR3ERvzUciXKDOiz60zL3hazRYmnezN78g3SCfgj7sHlCrpN98+QM2AXLmvmXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230ED606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 08:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aYHP709073
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 08:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=; b=L35fSEopk55bG2t/
	1iqgYti3gQLD1Vs/aoktbNLNnQ9E47KCz3WW68o0oiDLC+pkiu5kK/rEC8RhB+Ni
	1FfK3uODBwBcLFaA3SXhbhwoSUrFNGCGoMBN9Zcx32XeeQSIC9BItuGH+A9DcrMe
	tP/kEJKSj0n+SS2xp7M4pcL6p24iHccMwrKv/ZKfSIM35nSHZaCAzuURN+kUxsaS
	/1KzoLlHu+Qx6nLSVcguy64FH2hu4StaURNERSWenWJgDjOnrNuk1XuSfkqHjpuG
	zfLdNFQRpNMh2KTwJ0PjNVuskKdQir7xPrzMfQhz/bfX6xODddEaZvGXxoATQT+B
	sOtOdQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92e5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 08:38:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so80269785a.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 00:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805538; x=1797410338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=R1PR2VpEcvQlCsp8cisM470cJILcy+rLlbN3DOU2giLJJ+VEedLuIJ/ZZlkkH3Ncd4
         63Qce6tJ+EQX2GMB9virpbiEcTGqI9T885setzaOdKcrLVVBC+AxNBHAqc3cdmgvrQHj
         G+5AcqqWuy89v5I8hbZCC6jJMGD5po+yPQ5Ur28LjgMksBCbx+Ju9/FkQScsVkMcTNGs
         mDJL8q2BKK600ipJtFunZfXq+MrV7NLJIHtRIUUhwwHb770K5iDQp0jzklmR95H0tor8
         AqY/COVgJ/WJVDly7cEK0tlIKzukLHcXm+ZHStTapRZwARYSGL1UQUUAAG3BM9ypBI1u
         xSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805538; x=1797410338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=X1eGur0FjKQqAd+qSGpYGOwJmxcacxpg5CWHn1nMyAuN0zD9zd4j50/KrF3MHteKDE
         8HZM2/4BkffW5dKpvOOnPkgQvkrJAJHw0FNOyoW7TOhXhllLvzR4lCCA6GzcTfF2fj/l
         cG6XPCBmNPxDzfERAeY+TrK8Acjpsm9SZZlBBGsUvgr4oDIEVCV68L9n4q13viO9OTvy
         GKVGY4zsRvsZVp3YuQ/GvKOe6t7/YPOUp0sMizMVhmIocc27klElQe4jfgHXRuy50/qP
         1vwjPu1jwfdQ0Er3C7zKSYi6G4YU7l14CRWs65c+7ngbk45RsaicowkALx5iGHmL1X+9
         TKpQ==
X-Forwarded-Encrypted: i=1; AL+hErFIW8u93rHMxJNEJ4Hr+qaVYmog27sqhEIhBsMWAYUzedf+A2byCyZ0CHR7Y4kcATc3D2gvK0RmsL6o@vger.kernel.org
X-Gm-Message-State: APuU4Z/fEsEV1NdoX6Qebn036uXn/RmU4Sv59OtbvqLRtfC7tAkefLck
	JQ9pC9m4FVm/cDnjw03b+nkhia2FG3FjEtGpETS+FA9BiS1gmTzIC/89VW+FNJ5kKedl4MdJWVy
	/K6aIG6qTwrNPucZR7iSC9JOfWoHdF6xbqVY77+WOgW2B1ID17Cf/EEA0N1wJdeod
X-Gm-Gg: AZFdTZfUf9UYJx77TpS7Rh0m2hSXIyNeDaWvsdyjh51DlC8HZ8y5os5l5qwPhtl5uuV
	HdqfvolDTLPdun60O8ptSY5Kie89QsmKeu8naNd3t/BdKSUhQA5Ak/tWkNUvTuECitp/oBeqgUK
	6OVFvw5S0ZYTirJe5KbSGuREWONgofVKnXtj7DnSx29URozOlt4RDtrVwZ1p2iup3PtTM9OIpkJ
	8D5QDHaLidWsvJXhTilnOTKastlMIHZUq1xGF1GDnQ5cHY98AZm3FzzA1sf8WG+UQGI76xo8BJ4
	cb1QIcNqkwpBmFl8vEhwj1b+gCz/PzZ4kkbTbXksBDtNbge2VJhMIMyOcf3dTLN4aGimw8cIS6f
	tQXWmNV6J6A0k4Ye0E8DHL9TbpgrhM+31H/1ZAyTpmodkXr/hrYPkCmIPsdhIPd43i8R8o6jMkl
	Dp
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602791cf.69.1796805538248;
        Wed, 09 Dec 2026 00:38:58 -0800 (PST)
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602321cf.69.1796805537611;
        Wed, 09 Dec 2026 00:38:57 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm16173835e9.15.2026.12.09.00.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
        Long Zhao <longzhao@ambarella.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Mika Westerberg <westeri@kernel.org>, devicetree@vger.kernel.org,
        Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>,
        Chanho Min <chanho.min@lge.com>, linux-acpi@vger.kernel.org,
        Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org
Subject: Re: (subset) [PATCH v15 00/14] gpio: add Ambarella CV75 PL061 support
Date: Wed,  9 Dec 2026 09:38:54 +0100
Message-ID: <179680553136.4962.13902875440366903540.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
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
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1913a3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=aD3tmixSahfXdVE5_dwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX5z9gbBBqCscH
 ISgphtfz1C1HzatlB4UhBVU/msfKepB5EUjeMQgih3c7RCXH+c6tzEo+lCKOrFYOloFTH/Zjpak
 XRUgnAiHPbSRuKnOCHZNts745NWkhneQVkqWfyp97Czwv/Vr7xsgCihcmf4TqL1afBlcMT45agv
 wf5SN0PAnGsP80+IulO8t4InmQZKnkC33cyjJxdQxj8M1+sTv876M/mnE8+N5X3CLNis8K4qM26
 Rb+HNwj2gHW7r6bjuwOFl73ex9tVktm6hEcL4BCUJJuQaR+p5R7F42dThf3lRofANG5XAH/N+om
 1K88y/fjjD3clWoxVlOi+J1pllT/NolvrT8+XZh2pC98sgfS+COuLIBYhEeiiiEFyY2Iv8hk/RE
 9eTP/wjQDKpONanoepuwTh8ZIPe4Lqiphkde7xkYAYP8h4Yznb9CMlWHFAZJ7Vn7ILSfYywqP69
 XR0ZXuJJkUHm96PkrEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX6kAKbUSNWJ8d
 sYXrT8QWzQhCEyGKHBe62ISac4bb76dGqjB61wNm4OrDrLfJN5O4aBwoRarM7ESNn/SgFpBSJu5
 xo/WqipX05XVNyCfKaW6dwi7XEySUq8=
X-Proofpoint-ORIG-GUID: DIjh_7mYrbPixbVBgQVSbmTJ7VUV7yDD
X-Proofpoint-GUID: DIjh_7mYrbPixbVBgQVSbmTJ7VUV7yDD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090030


On Wed, 18 Nov 2026 15:42:17 +0800, Long Zhao wrote:
> Please take this series through the GPIO tree. The quirk, the PL061
> conversion and the Ambarella layout belong together.
> 
> These patches convert the ARM PL061 data path to regmap, then add
> the CV75 layout. They also request ACPI GPIO events for an external
> irq domain, and remove the gpiochip before tearing down its irqchip.
> 
> [...]

Applied, thanks!

[01/14] dt-bindings: gpio: pl061: add Ambarella CV75 variant
        https://git.kernel.org/brgl/c/c60131b775b56b770cd7704210aaf788cc2020f3

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
