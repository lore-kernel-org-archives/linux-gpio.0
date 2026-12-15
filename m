Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359909;
	b=Impse0VFr/gU/D2KSoYKPwp6QJJFgbRZgcvOD7+4fKHM/zQvLCt88wUJOR+heH/9IulO
	 zxT5WQHT1gTyTdbvXB1daUFBdok9PSPpMjosaLA4Uhi5mepZiPgZaOGvE3DluanHr2V+F
	 cjKxDhC9+DD958nqQ0Tqry42r/ybh6Rf5PFJGI7+GGqY9v69tA1igzmU7Kho1uiLIYJAe
	 O058Je1afwagNmgsonqx9+6Iz+Y07H7sciaRQ8gCo9bWqwh/B0X7ttp3M722YS+7NwQt5
	 0/wIqA4dwAwZkNr+Zxb7d98kQyzfDh9Ilo5mz3N1Xs60U/w6ffYu36Lh+kAbRUU0bCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
	b=DXCGRDpMp5aLjvfvtPmuGiBWtVtcTk1x2YtTkQL0JDziatR1+/zPgaJ825NWx6Bz1vDP
	 VKmYhrDHgl9e4Kkwh9QsjtRkDoh37C1tBGat22deIgvZFzIYN092m5u7cPXaRt4DbQxP3
	 +TDp3qB/GjcodU3AUww1xGrPXezaL/Vl3i9y2m9H5pepT8HmBKrAqkQZbfF7m2LXT4VlK
	 P+je6T9zroS5C1mpyWhY2eaH0UEcfgzUvUnV6dtky4UL4B2ipWuOQmAWNMUPLvcsZWpry
	 wKUGzVqK5b7To78/9oFXr25UoXw1Cz2zsTnFA6KsJTk6/xacnTHRbTcaJd5ynuAIRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L48W2oPL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFqqOlDf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF83D606A324
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF83D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L48W2oPL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFqqOlDf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMsL4031799
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=p/9LgqH0tfYtTUiAnP3HAmOR
	x2UqPhGxgjqpYJ2q3tI=; b=L48W2oPLLuO676evOL6/IFNQXdqm780UyHh4TgDa
	ovEcy1ORNi6lnNop6AuPayrJbHcyHXQM46x/yfsE2/wYtozUXok34FLEyLdEDqZ+
	DMY9HCGCipaoNlfPdnAHBhG17YGrWl6SNDekGxabnI2/Pp44shf+6+VZ2EPM8eUS
	S2Jnef7wUGo7N5boXMJ+dOx80Z/okqYyYX8xaQs5+GXjPL2GhOuFxVbrk2FxQesr
	IgGcnIu0bH3kL5tTYzfkzngyFweYjz3kAaoFGNHAjrcckyvdoXsBd614GUxjaz2y
	BvVrL5CmKO2q+zkioiD4wjc35th/B+L0gtbLRWo3VrlW1w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabxy4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:38:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eda8eedfeso14076171cf.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359907; x=1797964707; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
        b=AFqqOlDfzLSbTH+TNLLTFsbzpCA59Y4XCmr+xWeiFwpZOPt26Mh4srYPff3ESArSo6
         6oUKU5c4ulxP5pOw+0Y1EqLkLxE8tjDQZDs69tFVORwuNH8n+lJYn/awi9sn7TSSgTFC
         yi7MzqVpjshGoMS2OyIm5vPAyVIu3pOWYeyU+nNo7/arkXZ/xjTsH20Lw72sZ25Zj8sh
         Mykl4vf6rhIOiQkIFMzKg3lTk8rgaAPC2vuG2FXi6kOixdIn2GlYg5sNW8D/i2L2F44D
         jHfRbsop8HIcoks9d6V0NbYaAnUDgFn1n6Weh08omG4Th9J7EV+jEX43NQnlhsDjTiQx
         NWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359907; x=1797964707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
        b=UZItsi2Bj5hlqUsCIf6mx6zHf5PKff2dYnvuV0w2Z5A2inrp742szf9NtBq6N8mk5E
         XXTGsZe61uqtz1Q3VWmghfUoT65g1DnOzluU/kHQyDCRhZL+79OPtB3X7R1C1Qpq7Jcp
         cnNuQAVdhm5TUJIHMjFrTU2gL8sMNVt1TsOun2ohQnfg98ljDWwFp0ipdUwKg0Yveran
         fA8//T8CipNXKK6Hj6QVNMCQBCPO7YepjZGN+wg0cpDoD1kd7RhjKIojHZekEg9Kr9Kh
         SA7QXSHx82cKxDPMUf1jZw3cAJEBhFpQ3CbE4Pmjc91GrBGhPh8/gpDt1Ya8wD9irGT3
         xstQ==
X-Forwarded-Encrypted: i=1; AL+hErFD2tWJYzLwRS4QcEimkWu6fWU1A8yGkoMqKG2smASjmA6Hlh135rsETEdeq3A3vmVT1dBxV4quSDQ7@vger.kernel.org
X-Gm-Message-State: AB4q+uGUD3i1q4i8NQiWGxOH6ggcyCWLLhfTJtV075liWa2itZN+Rnow
	q0zqEBi9qgtZj3SmJl5WggcaVWypmh1dHTdXj3el/shpR/4JHuHoTxg+a8p/kyayp5KPGMipuEO
	dekWzh/DUFXImKMsFFIxIRH2qwGLL6PJfNGWajV1rQlSn1FNWEZABuCs3SylK0AJg
X-Gm-Gg: AZFdTZe2byNrb2FwQKDOe+8JuZJT1waQNq1xsK2M+BG2xGEC9YiG3I5V5PqBwihxiXI
	OdsTvdnLTKxj5eAkXDJKZEzyQYXv/0vKJPAtxmVWfn4+EDTCHpWXe1TwIMbAGtiRqUET532zBpR
	A5FXUAoX3i7q6qXblZjE/OgQVR9ddpNKzKeB+G5Z4q5PFouS8moeGrADBM3a9bkpCzeI+GFhgHG
	ZnG8q9cIk2n6jQDwKhyBiM2gwB4lY27Am6dhKhe+7xZyIt3l19tASV3+eCv96REF38/ZDF4QnDK
	L5XaE7he/VNSam+IJ+cYPZJBavHD5RAJ05f9Q8ak3ILx8zhW0esiosEM3tgAWgRyVpnQ4wmQVSz
	AI/bvIAPNy8gIZ73nK4fAUL4lmVTAr0rr6IGj0j4n3WAlK4IToIJgjOcWT40IWMg5ZhHzIJP72T
	50m8ref7YALFojAqV8NBDne96MPisdTped4jzKlj2t38K9Tqlv74XVOfUqAS5xSzQolBAAgj6K
X-Received: by 2002:a05:622a:4d8b:b0:532:9282:ea51 with SMTP id d75a77b69052e-5603dcc2f16mr5612721cf.38.1797359907124;
        Tue, 15 Dec 2026 10:38:27 -0800 (PST)
X-Received: by 2002:a05:622a:4d8b:b0:532:9282:ea51 with SMTP id d75a77b69052e-5603dcc2f16mr5611851cf.38.1797359906546;
        Tue, 15 Dec 2026 10:38:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8daa2e4c3sm6377831fa.29.2026.12.15.10.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:38:25 -0800 (PST)
Date: Tue, 15 Dec 2026 20:38:22 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <zb2y3vmvfntrsa7smzgsvxvfl62kyly6gjurrgjmvbgtuu4jmh@3prncemtusnx>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <aoVQoYDWZ-w6PUJr@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVQoYDWZ-w6PUJr@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX/EzXuomG3s5r
 dTEzBeMpbRQte7t7Ovk4h1HHSL5MdO/YwWGiVGbJnpQQmBX9Xx+KpsTG21smvYakFsQGp4XJIO8
 Sldfd/hbCBVFisvyx2sPek8mUqAiGjg=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218924 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=hdWFvRFsCkmbXaADS14A:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: YMlxZ5Pv87TMWm-CKSBPQCw1v4KfkLd_
X-Proofpoint-GUID: YMlxZ5Pv87TMWm-CKSBPQCw1v4KfkLd_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+M4s4ovRZmc1
 kTo7acm7+kxgl03HImHxmR4CgPMCzWLJkEUCcuzvE0i6Wl2uXKy2cHcSYmAPQ6p3oJUXRoGVRsG
 fgWMHd/beW58BHuAVpaX1D1kojZFe3Tifj+hfi2gmAGCD/DzzgVR9RQIy6AyeNWOSDhXnNdCuNL
 AvnlMIzf+ZH/TFYuhXScGJXvo9+a94MVTo23jAJeNOmyQ1hgK2Cs98AufD18LWlWcO86o910BmE
 8tqobfJnOOxnGmleBBTNEgQWywwM1fHg/2yk0adwyRkQLcr3GPN5Ycetl+Eo4HKgWaFJaeCNPlT
 vC4YAFogCWNkw/r2mUP097NwMxRKTOMqWaQp/wOyd25iZOJ28A0Ot7r3VYd429eC7kI0Qxhw38a
 jZiSJUTXT0Kf5eE96FzWOTenf77D9hD7NbEcX5OVwVr1cpGq5+sX3NrR+SzgjW/V/LqT+kSpuec
 nV+dtxFQNnb6CCoxH+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:43:45PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:10, Dmitry Baryshkov wrote:
> > The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> > and nothing pinning it active. Right after a successful probe the
> > driver core's pm_request_idle() runtime-suspends the glue (the ci core
> > child has runtime PM disabled, so it does not hold its parent), and
> > when the glue sits in a power domain - the HSIC instances live in the
> > USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> > underneath the running controller. The EHCI register file reads back
> > zeroes, an onboard hub's connect is never seen, and subsequent bus
> > accesses into the unpowered block wedge the interconnect, eventually
> > taking the whole SoC down.
> 
> If you want runtime-pm support, you may set flag CI_HDRC_SUPPORTS_RUNTIME_PM,
> The USB core (EHCI) would resume the controller (CI core).

I'd prefer to keep the runtime PM as a followup, as it might affect
other Qualcommm devices. I'll just make it hold the runtime PM usage
count.

> 
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> 
> If you would need HSIC wakeup interrupt, the CI MSM should support
> runtime PM per my understanding.

-- 
With best wishes
Dmitry
