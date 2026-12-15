Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360066;
	b=jDWRxmKHCBmxgAxNHi9OJiCmyqhYcmolm8GxvD8j8XZizxt4piYTG66brlP2M3ZPOghD
	 IgOrCH4hpiFyi3tb1b+JqI8pzS4yeVVEPDYT0AAOiEwWxVMF7PtSIeIMVI4jobZ5mEpiT
	 YKvbCHU1++EPyZY4evAts7Bf0JoUMlNpwY+zvtpIgJoNDqteAvdsMXJjsuxqhrofVL3eR
	 ZOtTFfenw9mPmkJTkCBAwgYx2Uc9R6GD68jRympqug1N3S6Oc1+hbk9vFbbEK5qCwhqvc
	 IGQqOHA+IhC3L9NhMluMp7ex4CDUjH/Oe9YAqTjx8VFbu2r+bqJvLlUq9yFtpvilwVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
	b=inD4Htgg8xwRMcUv3sGqnqKvvGDNKJShWAGVIV9f+iAyf7b46mClS4hvVhQdP7Jp2Swa
	 eBt/z4WDa3wpNSHvNM2MX7WBWQAaWp7Kffg9BPHpPEXsE4SKNASOv5p9PUlhxqTFBA843
	 l3Su6B6MM0+xi2aGEROaXL8R9Y/heGH7XuKcIJqPlrcONDUh/dt+Trond4EgcHDP5xCZB
	 70XpeYJGZJH9RQljOlwN6KBZ7J8vdl+LnpN8BGmrns64AMQr2Kt7N9V1DlL1cx0geNWMx
	 rP3KM+a5MHwrcvXxNqAYAB4CkAZQm99d0ziCbiAxGTkqAkeNmXm6mEJmQ0xC+9xxB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD5E606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKJt1406962
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y1v5t/Qc0UqSGA/siIaJ6KBf
	aS0NBfEAKtL7001KKPM=; b=e1Ozfe9gVoOe14IZC1AjmIVc5oYnsx3AQ5xb/RY7
	4/X9Jj2XhIxeO0I03FxQxULB7kCkPZo+F+unylcslqRM8xWg0HfJigxI3SPfM1cD
	hMQ8gxYc+VMlanqOwglOWzOWLwpa5Gd+K0Zf8AJdj4oQyGtZaVSNHrZRe24lCHrV
	w3gR2IZIStSNRBXgM4vSiPILxfi10Anvb4uAIM1YPtJUmRQykQquwBYy1xo3ZBDJ
	ZuNJj/rXm2yFV2ih8mRk7tPYjXHWmToCgeYLbHOzhRhGdHke/dMj+LNOwfcbuRf3
	dlK+ZRZZ5BEwBY5sKejKbgVsdjFXAwjvJDRjvapyd9rnlw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bcdy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17c9364faso744241.2
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360063; x=1797964863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=Jf6j38mWpzQpwfDsacTsNHOWftqX9KFbtygintvjRtTC5sRhRSy1BBHe5EijhMkzG4
         0xKa68RoJy5Re5y60ToUhu06AkW9Jfa5MKjin9aktKs6OAzFY3fTto+Ic7e++GaoYQ/5
         2CxYGD+v2oV/t4F8zwHgyE/z/JffJQJ5l1piJtUWY2+pd7pUplIvTlKy5qx9vAcg/iBz
         swnXiDVCD1Jvl2Dq8bLKsRJLTUbSFjUBitZe2OvGlOKxJky/q/zDFWiZ8dZ8RHTOP/B8
         XjijjLfrkuxbsHwOXWOfTxYVH/RWALkxiLAPo3wUIufOLuWa/+X4U9+33pr7ZmpRPOCF
         eudw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360063; x=1797964863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=Yz4939Rx8PDo3/f7YxATMtyaZ/RFDtZqt4KfQCvYVS7Y7JPtxfHOceFLC+jZanBuuM
         yaAIT3ZyNjWm7skfyXyRLw6N8SL+e6EIfmkthmdAstCEkNCBlzPHW8jgzxYga9bsBAtT
         Pjg14V1nKRgrO9iAieeSeFoRpGnANRlcbxEAhnDlSr5ESPLaVOOxT6Eg6B6OOAsgFfos
         CDMYrDL6c9axc9xf4+AMT+UZr+FiYLQ1jNxGyS7/Z35DiV2sV96QLWK0ZXvgBzTJwMDA
         Cfex0crMuNWwDfxRYQkN+LcsGn5StPkr531fNSjvaT6myVNeDOzjrohcQJHgl3nZ8dz7
         nu/w==
X-Forwarded-Encrypted: i=1; AL+hErFTtZ4eyR6ZVt6rWnR/29+mUkFA3iDc5wvOziZkGZs3p+20peTDZqAUHw+TT1yl01fuQNoL1lnXQXJu@vger.kernel.org
X-Gm-Message-State: AB4q+uGhr13Oip9q66pCm7KW/v/YQJ2L2rYXtN5uLq2haufwPVtJzSD2
	H+Ylw3vMrybK1X0GQO6J7jVjdcaJnh/X7QQT43o7ljktzkA6Z+dceZnAcjzQ8nLDXlO8eHV5O+Q
	McljXe2ydBAhcslpzIh2nHR+ulliPNhK+1Fm/OkkxhvZ+anYbCz06Gf2NfpPPz7jQ
X-Gm-Gg: AZFdTZfw2Jqea+Telrts8IxBZA+1r/c2C0xJ6YP8+2ClYiVvrHLYibMlzHJd4cPtKep
	3niSEUXZqmBUZ+z3BFTHVbuNzisHxdq5ibjxHA0AmerdQq1A2VjyM5Atr6kq/FLnohUbghFL1F8
	c6CwBfE2nZEOsSsdh27mGAd4Zcw+D7CsnSMBbHHNVLsyh+rPych14aL5zi4+yD0PwnPu5z6z3j3
	AKn8/Yar0BAFUNWUolG/HpsLgHeA2x9EEPDGYsEMRoEctKbTOdv0RX0QqTQbew/fo5QDku1B4gI
	O0oiyS4OASloYy1gS2n5YM+93L2AAN0s+13zNcZ2uONQGZWHe+sqks8qGxWrH61iAjW5B3zP0uU
	beC2lEvV9JV6i3ig1Tmff0sUX7vV7VyWs/UxFqgVq2LhQN8M0yPqdhX1EhA2p4bVIGW81UvKM5w
	leJFVJO0kwu/O9FS5GwbS6hbxkyM1isOd2tuv0mVq2CQT5PkIlV/g6Vh/GMDbm6U5hqqMbK6E4
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307899137.3.1797360063317;
        Tue, 15 Dec 2026 10:41:03 -0800 (PST)
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307881137.3.1797360062738;
        Tue, 15 Dec 2026 10:41:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c80bsm646737e87.57.2026.12.15.10.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 20:40:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 03/10] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
Message-ID: <2ruutrmjmwqnc6rau4wkyaocynro4kp4xfzaf3kwgj2psturz7@46ncjpnfxql3>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-3-e5f93ea76ffa@oss.qualcomm.com>
 <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXy/1kqfg/MFUL
 dJEmSrQCtN7eDY0MigY99YXTemiV5yJ465gvMOzpkN279mkCPiiqlSOTUd/COvzFo/oHjAmiiCi
 VzNVUvAU4H78730JljlvYJhH57Ekxdl+6R1Rrluj9GREi5IohrdXzc6q+8GIRQOqGO3QoQUUE8Z
 8rYv4YaVQc7JtsJ28iQLtaZqp2+vB1n6jdEqi3Dpbd75fb/GnOGo0K9ETWlEt5sLc4wPqLs8K/o
 oKYvfvvqB/xqmZeye/Orx6A0yH+9ddXWWKCkjpgkLfvCF8fiaFaFVw48EXfxbmh5b/NMOdlMHN6
 FUhdFm0/PdAMvRJrgLXqCioUuGFJK0SvYGhEuvAeQW6TTxn0xqrXqk35jL8GZ1jTE23hflHtFzj
 NOMd/1yhgwFaO3zwPOAingnBu1GD6iVUxV/zLTMerNyZrePvjXY9KjdaZwhI2VN4/u/84Y8qeld
 bXcxQgl8fddp5/fPifg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2189c0 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=6nj3s22b6mMzZfExMwUA:9 a=CjuIK1q_8ugA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+V+Ukd7R3Rov
 2Z1AEu9ne/x0m12ko0KSISWs/PTMnlCIg4FkYY/9kpaMgQ0fD0U24rd/7V9HDg2EdpkLHHHqWls
 U8SZRDyo9YYg2F6fVC2kskzHF+t+NL8=
X-Proofpoint-ORIG-GUID: Pw06UGFZB_OjT3wfoiqGWgdhsGRa650J
X-Proofpoint-GUID: Pw06UGFZB_OjT3wfoiqGWgdhsGRa650J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:55:06AM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > With the cal_sleep (32 kHz IO calibration sleep) clock running, the
> > HSIC PHY engages its sleep calibration: the strobe/data pad
> > calibration converges to different values than with the active
> > calibration alone, HSIC_CFG reports the sleep calibration state, and
> > the port no longer detects a device connect - an onboard HSIC hub
> > signalling its attach after reset is never seen (observed on the
> > APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
> > register state against the vendor kernel, which never enables this
> > clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
> > registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
> > working vendor configuration).
> > 
> > Stop requesting and enabling the cal_sleep clock.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> it seems to be used by the slightly different xhci-hsic driver for 8084 

Yes, the 8084 xhci-msm-hsic driver enables its phy_sleep_clk, but that's
a different (DWC3/xHCI) controller and PHY, not handled by this driver.
The msm8974 vendor kernels (ehci-msm-hsic in 3.4 and 3.10) never enable
the cal_sleep clock, and the HSIC connect doesn't work with it running.

> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

-- 
With best wishes
Dmitry
