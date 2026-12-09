Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825875;
	b=3zZKCrjH8t+gz/+TDjSQ7ACKQJC9FUaY1e6mj0JyNFeK5/Q6ovZfDcz3H46w2ZIrRBLh
	 CrezuitHEGUcIZltht2yEH36hk2x+WP8/wFCbRk2r5YOzmkT407CEU7RmmTK1KCt4/Ctt
	 p1FS9Qz+YxGjAhsts9gjIsKI/ZLKRqbhW3bvfP085zXCXBGTQVT72tWCmQBef6HKZnLF4
	 hgVRF4S58SDTooD2RzXIN6zZyOmYdjh/P2YsTM9WRCzCENk3ZsUCB9EN6+HEoScncOs2x
	 4CMIQas+Ao02cyFW2Q3wWzrPzUXSPU3x6UnKoRZw98SX5sbNDktNFiuZwuCyNgdy39g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
	b=GWcZdBIawF+xKmj5K4bK9LtjexumnNJ/LkAx1mRfLIGq7G94pGlecvlYumTr/NeNKhQU
	 tbT1zgWv2uTgww2H+7Lr1qhzsAjHLxhVLXbMpLQ3WD8rvonNggsz9+vFhuONplbjqNF5o
	 7DGwCtl0MTsY+xKNOdsogZvPmqaD6Y8GAiVUlz4YchRbsED27U3IZGq+8i0E6v4l+zfBD
	 yMgY2ppCnfK0voMF5WlZQXkO+YnHvdIUptNAFe9Up7HCjj9qtQYvsLeNvUATvo+HfUSz1
	 LetWsP67hT305kFAT2fZlxWvLGC16C4zAxpeq0qraGW+anUlW/Qbn5EnBIcrddt75BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QB648xeF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+YpR14z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99799606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99799606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QB648xeF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+YpR14z
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASJoB2324492
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:17:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=; b=QB648xeFk9n6EqJ8
	cB7R5OlzK4Qs4qytTVmChyfavujUZpDSzQ28QmbCwsyJngQzz4dJiqbfcfm4H0nz
	Bnw97AkEP+LkRStauBu5e4d1sIQMqW8Sx3E19j4J6xWprliufmpnD8y7AR9FK8fs
	lGZOplSCxI8KtvmKoJV2OKGn7ekeIXMZD1mQUIlGKhPch3n05r9DNqvil5t/UK8B
	OBSt8Qd49XgfwVjeUVRdzzKrbdwxUy7jE2AhsUiNsGGLp8dZ69FdZbEw2l1OlYQq
	FV3OPpCVd5nRFN/JuF8/E1fwZlh9TSbck5ULqMCgUYaClHxuIyztdJa+9FNKzExp
	uA2mzA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhrev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:17:53 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2e7fa9fbbso565420137.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825872; x=1797430672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
        b=L+YpR14zsHtHRe7dY1R+ANhX94UzND3mVy3RwLaatQITxo7UOYQERSCOV3kzWJE1QL
         0OLccfweA0UfJraWj96aSaSBRN2UuvmylyzEUmE/1puSVwYKqUPIOTlLASwbtofiNcdk
         L9UrlRjPuMFaWzXu8L64WmnPdFT9exIDlSnRJM0CHaDBTCk1Cy7Ks29+tVZO/Q1+fjMH
         xd+qRiXWcsrbCYvqoTYjdq0LntfBQ5+BTnAyUSG/upImrOIiyszR51/+KOE7PszzNfgk
         ZyqYTzNTzl9RSEFLzZ7eTMQvYuN3Pi49WOLHh73WgbSQhHar0P9LoqrcOLO792mjYmEr
         llpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825872; x=1797430672;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6ybTMt6iheR5otdY0jxIs6sFcvRrrVlqdHtl0sU47o=;
        b=INIcm/clRbhfAsTjKyNChYVRBkydu9zqyHSrT2ibBdYnCY5Lp/rJr3aDCBaqjjFzCV
         sk0UW6hWT4WOt9Et2uscTGHjjFL1BP4x6ErcRW4l+ovNWzXtHeBQ+SXNzRDPIfOzTM4g
         qUtdTI+M0DS3YOtxdvfvD5f9IlEmiX+xhkBRArUdtvtWn3CQ8M0swJyOK0XfWKJLt83S
         iYgNCeMbN4bE7bUkTcd6WlOYMMhpTZjStpY+mtwGC4CXuw2A8IQ2gOWWQDXG7FBGznu/
         QB7sl/Tkzc71gDHpHYAHXiSaqbk/Au62C4h5IJLiSJgOEhBdverBG3B391F3nCK5B746
         nEGQ==
X-Forwarded-Encrypted: i=1; AL+hErE2kiDNfKDf0/INxSbpWVU4/4uOhK5wHucVgSeupjT5Zmj1HQtEgCFmk8r9EvSfvPXc3y34TdGA/SJL@vger.kernel.org
X-Gm-Message-State: AB4q+uFl9iG+pcjOBn+57wNztuosz1r1uSQqqtv7DrkTimkBGmdWrwwG
	DM+VAUY0dcKbm7HpCkjWxwm/FjeaO2S/4++dq38dp3B9UndDj+I3OousJgfp6VGvNoQNzbzxe7F
	QtzwaMJD58lYnmCHyS/ga7bYq79eASb6AyvmqSzt2PnRc2qEyxOuiNyWviXCjtmCe
X-Gm-Gg: AZFdTZeTSVgfDTf14e4RAvoN2vomCPx8bFnsyafiTa0qmGpmGJyB1SkZ0a3iq1eDWY/
	rDMogemzZSiVr6ZgDrd9/2m2RLptmKutRpQbB0zkpdOFlqdMtns7kwJ5sohzXxtNVWyedF/6Ork
	sGbNdiLgJ7m/fbeXzwGcSCXwzIH/HWs8ES0hzs4143sLANrFtD+SpUK1Z+uAcWjCy60XTXWLJrp
	GuJoYaU+kr8xcGCu1qi5FRmGHXku1/Ng5YriuI0ldTb6B2XOYU8crXLbRRXTUSEPGtTmgiccFvi
	jFsg0mjuogSzjMZ9NrQU66NtSog7t1luKKHZlpGwR9OzFikTexr0/qrbC0i21aFEhCbPo8KX9D4
	6NPG5/0TJ4zRMXk3q+nhVAqiHl9tq5xDN3jfFqOHkPuJrTtY58EFZdKHj21UkAXDPlPob2ndeS4
	w6kliR7o+lSFyczHk0WRa7tRIOB/3Hqk2nLdhATmkCQRpLGYCDO4Yu5sM+PVGPWw==
X-Received: by 2002:a05:6102:604b:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db3188795fmr2606296137.28.1796825872528;
        Wed, 09 Dec 2026 06:17:52 -0800 (PST)
X-Received: by 2002:a05:6102:604b:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db3188795fmr2606282137.28.1796825871976;
        Wed, 09 Dec 2026 06:17:51 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm7083361f8f.16.2026.12.09.06.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:17:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Geert Uytterhoeven <geert@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required
Date: Wed,  9 Dec 2026 15:17:49 +0100
Message-ID: <179682586203.61145.13805377291510368609.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
References: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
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
X-Proofpoint-ORIG-GUID: okMtZGUN4N06MuAAz4XxO-Z1-2ZttWhF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX0uwHpcPPrZ17
 IcH6GG0sMW92G2oRf2TVK7kbKcXv4hF0O7e6jjtxjllnTuqtQcQQyZjbP3aPwwjaiGF0Fc24tkV
 afP2y/s8gfarx9NnZfdmoNhEaESkTYlBYJQxsiiZClG6nImLJa0t5eM1R9RhNGqQergRy5S4MHH
 auUtdQyf5W8IeFK/yEmRbjcEUJPU9Cq7pIiqLEiIBrps0QbCeWVKysamVKcFN1U6azIGqQNq1fh
 9vz5JSY+d/TvO1ZJ3C76/YWDPseT80udZA+HADiY463Y5W8y3M2iu3nJj6QpiHb5ZlEuVizUa1P
 6O8qeedzw3KU+DUbGR2yXpsZ622b/0958MfD0VsSSQehTfSCrNLMae1uKhgwNBdMFMn0UIrs4iM
 JV2d7TPUwPVVi93H0n0F1gopGVF+qexLCgWSE5LcR/pDWAQuFlUwu2/OBTI0vQ0b0lSdi6vtxUw
 VRJmbOcur3JOdjAk4oQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b196311 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yxrlNf7Q4sCypE848fQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: okMtZGUN4N06MuAAz4XxO-Z1-2ZttWhF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX8SvhzE1hmjp5
 k8NZaYXzR52tBszTf9qCV8FQ6FRLVJBbRjbk87i/vmY46c6exG7CvQip2ybqhbhj6/JXtKdInar
 DHOtWDvclVaSfDLnGwBJDWLnt/kCe3s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053


On Tue, 08 Dec 2026 12:56:58 +0100, Geert Uytterhoeven wrote:
> R-Car GPIO controllers are usable before pin control support is added,
> iff the pins used are still configured for GPIO operation, which is the
> power-on default for many pins.  However, without a pin control node to
> refer to, the "gpio-ranges" property cannot be added, causing "make
> dtbs_check" warnings like:
> 
>     arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required
      https://git.kernel.org/brgl/c/5cd90482f95b661214e90c78791b1961d5f63c9b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
