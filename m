Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359827;
	b=EyI+6AqqsKXHM3f/8/GvIHTp/rctPZZgvrcSztyVL+AqQ9ksoHLpsIEB16L2CYztWJfO
	 msfrP90v7w9xIrdLvohYok+hzJCdFv9gijTbqeWnNTl0bYSFR9Luwtb8gIatFPnb1rAmI
	 XHrSyaxEuro0UXxIB6wh5VXvFto89bOWhPIyXvhDY5s3x03ifuuex2UUJBKydSrmHO9qz
	 5pPx4fRJTjH9/In6BcQhTGaB1CsGwYZHUo88X8hbR/A+CC0+W55r3+nUFKazRx/nfR39a
	 hD7XK8psY5S5EJPks7oYmExNHzY6mcrBXRidTN6BevjZAXU1t2JrbGSLnZR1QYTcRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
	b=ivP8BXpZVVgh9zyaTl4dzYnZlwgHpezao617y7kqX0jW8NnEzCd/Pk+2fdFWzwlpH8H+
	 0O55QM3q2v9OAO6+x+TVgakOj57mlb4w9jhoVeujJLLbzSdD4IvEXfwjL9/67qLftZRIK
	 /EUFLQq6GqhGJeZ5VzAQzbbeLBO/zr17n7jaSxontNbmsQib0iwDj55z6sTlkzJAwP9iC
	 x6VMqohBpwx8iEg2WzhF9tTxPvbbMgeZHlIgKLIPnUxGmZF7TYU+QMcbDaJOOvaYWrrwp
	 Vcpnoaogi5cUv+UDGFQXHWXeav8+EPO3pzWLxnupRvmqUUcNOEx1rZ9UfjwhqmQnIPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7C6606A324
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7C6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwWvK4032072
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNfUYaQ+eoP8LJG4Ffh5j3V/
	xV2UoetoiUpaHcHrBvY=; b=fejUXYuMzg8Hik19lKirOCpaBUzuliig/pvoeJfP
	yo1ybnFGKTe9p4YpSck2g/LF9bxoqqWk4da9F5bpL/c9vUVO/uMFQQw9Oogli8ha
	XIkWZbY6fRfD700aSrX2zz/UYKkMbV3RyOERuSeyouqnjdI9Fw97Ts/yc1TxYe/K
	NLU3VhksjmMGhjA3HKkxxCMXibKWrX4uwWXCrWT8jlJnzJzBDy+6KBnACgp7yY1O
	FV5kL0ZJKg3I1LZcPlDpD9bUvhbR2rZK/TeRC+wsXk9J+sjvLMDfI4Zvo0QMrn9s
	5PgqwWVQ5DXqIjWkohDsgQ6zMhlyuwOBIWqqHXamxWv/rQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabxqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:37:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d7544d113so21401641cf.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359825; x=1797964625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=TFmEpaTxFcple1vMIFHF/JvABNwV6J01cLb9eF4vkhzCmjsQAXEuKm9X5vyS5JbGxN
         oZNPpSdZecp+ZZAFgSgs5yMAb9SFM/Q5WItoDTK0NdmMOK1gfODhNMv6ELt/NPFe/Kwk
         70tMW3kBai/evGCFbwUMZmh6oDMHSVFCpPFwl2qW52p0aOmjie0Aqv58s37jxiQqBodO
         X79LSQxByGxylEi14LaPpuOkse4lc6mSbsJnfildTlXSMIubdOzIVj+1P0O8eZQgM/Ei
         zcWnvY+vbvD/dyxH6bZtOjLQDnlXvAv3bNTDmUIRSLK9ajibEJTbF52v7YD9+i2O2dDt
         YBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359825; x=1797964625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=w5ys7LQ6Q0sfp/ioahF6GNrXZw39Z+fSsZy8Pik3q+VhP0YiCr0qsHnPXRYzziGJaH
         spCJYjjZpyyi6r06Z+OPJjIlqI0XmdJUTCqle9V22kaZBSrai3vEd6oQwidajiE+UOkh
         c6o6auTXynrAo9miujy16EELK2JvCl6KngE8z2ZDF0eXh1EIlqaiJOoMzM0UHo1umzN2
         4uN2zW8Ot6teHZJrHNhWZiiq8tEQd0SM+6rS+bdxknkn1xtcxnzuqhqKiWY4bzZRWXa2
         SH0AOBibzMyMZ3y2/3wVBuKl+cPeo9K48o5Wll9PMGMnSdK/h7UouzHlHCv5z7HqR0WT
         I+Ww==
X-Forwarded-Encrypted: i=1; AL+hErG/sVOlldK6+CcU3NLByZHmUeJIvPiOqxT7aCU8MTTQwyvBCt3tADANVJIxMTAlki6PnUbi352R+wuO@vger.kernel.org
X-Gm-Message-State: AB4q+uEaf2Xhqf7NQj0n56l5dPMgSCbTKRVD9rE4QeEepI8QFxeUdFpe
	EuLOWnfSEKjATBPp6y87yiC2Ip9xZotS1Cl76e+JukZBvcQQOvqKHoGscLQWaGHnhYpUSD9MtVp
	FK2UsLBGlhZ7k/vXsD5EXp7//Yku1zEBFhXsP8nurNUEf9ncp8u1x5CpaB2jYjH1c
X-Gm-Gg: AZFdTZfmobZc5Oi+P8hk3vEuZ4zCB8u4Rtl0aVvVfTPwwBliB50MGJY8N/tIw7cnprv
	I9WKykZFN+B9GJtRODZ9y8hVdqNjscp+J0pQStVTOF4Y0WQdiujz/n9wncR+1EbvCRwpCg3SRPr
	ZiS6sEo4FM2gDnUd/oA4wo8vfFmTetjXzsCy8qgDJ6fUXzohUWvKV+tlVQ9JmiQTyKxuyY9EG4Y
	FRr+irJj/kG57abR86nOX8lcSukX87RlE9OMOK6P5zMEwAEMlaMEvtygr14lAl5VoFSs+jjmoCJ
	aEzzA5Yzl0kGMd0MQLhLs3pfxFlAcff1m/p4ByX9J+wtiYadrF5MmeYtSnFO+PGvjxJ3+ulLqPF
	f2LCwmi2CpFZT3dwh3wtllrGwi9x/L2k/wr7pytc6z4kg8tNTSaqsdtQpxfM1lwI/660z5Q2x9x
	31cFctUf2wQzNO+Jywj2sRDwCFDsZFs2SISH2cohmAh4M+m0/JwPbzRTvxj+Gugf4NiwtGWrk8
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4056391cf.39.1797359824678;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4055661cf.39.1797359824157;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da84191asm6753021fa.26.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:02 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:00 +0200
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
Subject: Re: [PATCH 05/10] usb: chipidea: msm: support the HSIC asynchronous
 wakeup interrupt
Message-ID: <owbhv7vtgskl7awsawgseemppfuttyvogcbcpirumf2vyjbb2y@mrvb6qa4bw2y>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-5-e5f93ea76ffa@oss.qualcomm.com>
 <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+N7sG8N71xSn
 jTvbcfYB6BlyhNzJ6nsdFelc2nbTI+Us2ajFVwr8CKGkr3woE0NSQzCGBJvt3JXg8l9KwLjGaQV
 rDIweqQJKV3pLiIkbUCfIDVSuiBCsus=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2188d1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XR5CHqxU8HvLsaBWe4oA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: -vKU3fIFOlO6jLhXmR4MHYp00sd3pqkO
X-Proofpoint-GUID: -vKU3fIFOlO6jLhXmR4MHYp00sd3pqkO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX1Mhf0DBZa3Jh
 iAZP2Yn/Ft+c2juRfo+jjlX11bT1kOlKcwNxjmkGUerLEOcqzqkBLEcwg3OHghhzc+ME7Mlic61
 NIsKefc6FT0SY27eKCYF0X/ck0OmvGWW0E8zDLMyH3mu/P9ZcQ+IzR0bmcCLp8msRUzCcq9e48N
 /AeEPhBGnPpUNRcuYdnid/uRYa5OzS82hiyZhAyV1fwXpuwcdggpCFvEO7iMU0JFOi5ew302apL
 A6RLFqA/6gaQaDAS9x5Xl0UxpwMOnhMMoHnWAhfPdeAFx/BVVijsRs5B7s94w/F4VnJEV2KsZAz
 qSO0nGn3tqckZ/AE93flBr34ez3eOmbQ8CEigYum3tBoN3sg9IIp7qJtTakARbGuYudxqwlzdMF
 3zWwfRvGbJFAmq0TekssIJrUbDYRl5aMkpIPTHiEjpi5ttXELmsdCiWFNa7pa3X6xFM3QGscn+L
 Qos6f1sTnMw2Ezrm7Ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:33:07PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:09, Dmitry Baryshkov wrote:
> > The HSIC instances of the chipidea controller runtime-suspend with
> > their clocks gated whenever the bus is empty. HSIC has no VBUS-style
> > connect detection: a device (such as an onboard hub coming out of
> > reset) signals a single connect event, and if the controller is
> > suspended at that moment the connect is never noticed and the device
> > never enumerates.
> > 
> > The hardware provides an asynchronous wakeup interrupt that fires on
> > HSIC bus activity while the controller is in low power mode. Pick it
> > up as an optional second interrupt and attach it as a dedicated wake
> > irq of the core device, so the PM core arms it over runtime suspend
> > and resumes the controller when the bus reports activity.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 3ab3daa78e34..e28ea87f9898 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -4,6 +4,7 @@
> >  #include <linux/module.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> > +#include <linux/pm_wakeirq.h>
> >  #include <linux/usb/chipidea.h>
> >  #include <linux/clk.h>
> >  #include <linux/reset.h>
> > @@ -173,6 +174,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  {
> >  	struct ci_hdrc_msm *ci;
> >  	struct platform_device *plat_ci;
> > +	int wake_irq;
> >  	struct clk *clk;
> >  	struct reset_control *reset;
> >  	int ret;
> > @@ -261,6 +263,19 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  
> >  	ci->ci = plat_ci;
> >  
> > +	/*
> > +	 * The optional second interrupt is the asynchronous wakeup interrupt
> > +	 * of the HSIC instances: without it a bus connect arriving while the
> > +	 * runtime-suspended controller has its clocks gated is never seen.
> > +	 */
> > +	wake_irq = platform_get_irq_optional(pdev, 1);
> 
> You may need to consider error case:
> 
> https://lore.kernel.org/all/20260807065619.30604-1-phucduc.bui@gmail.com/
> 
> > +	if (wake_irq > 0) {
> > +		device_init_wakeup(&plat_ci->dev, true);
> 
> USB wakeup may NOT the same with system wakeup, the user may don't want
> USB event wake system up from suspend. You may consider the solution at:
> see data->wakeup_irq at drivers/usb/chipidea/ci_hdrc_imx.c. 

Sorry for the long delay. I'm dropping this patch from v2. The wakeup
interrupt will come later together with the runtime PM.


-- 
With best wishes
Dmitry
