Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359949;
	b=ECE/FD7S26ZnxKt7SBXlTRHJnTTODm8wBL8KwcCnQu5gYit6ewl7ApXSnMYbfcTrVNhd
	 KHTCasI5sCdkCDDH8eomtYSHxm5E3h109ulrbsGp7+dc11v+I+UrSaxy9sWeizimZpMjM
	 asizfMRvqZT23TArHKVnj6JD6Z79d7guDab8PWKibz+95sIAP1sHm97TBQNA7P6hWBsaN
	 /Zxxs88pmAb1rW2iRXF+p8lhHsdcm7qbE/rxaYD0GTMNqh5KBN7/Yndfxo2Zta2BrSAwy
	 Kr89JkRDpFB9i1ijHIhJA+nsrWrGCGkVMHosM9MfXoxIYLJpGPYMKJEVxr/Uf8OCcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
	b=qh5aSFcZgRXAGj++FtBIYSaS03TUpm/ihctgjiFTGrJYYRleGMOI0YoDCAJK8FBNyaqJ
	 OLDkmyDJPumjn2QM5AYiWChx2h7humGk+oSCk14e/rJ5NH5wHMLahwygeYIi5zrwVr8kE
	 eiboicgXiPMBcxsLlDatE/KsZcueiZ0tlN81wzSYHagBKYP/M7a1cXjHpblYiYzwT6tu1
	 7FETkeETwG5KfjgedYk687nnPy+6J1GpaAw8wBMgzsjQHGxef4krDB1O8h4nU3vN7VlDU
	 OI1x8TxSjd+bjeyNUdA/+RXLjNyMOx9CwjwRH23AdHOwtdgtE8yjtiS6pvk+Kl1YBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irvdDafK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFA5606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irvdDafK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwmnq1777402
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=anFSG4edEgGjRlgVuXYWYbCh
	KeeOpfnH/ZSOZibO12s=; b=UQtkmr5S4/fZ2RzoK5KJWz887FpC5E86h1LonzgL
	JGMq4TT9rtJhAd8sQcG78XS/hlrrZKFBxjC8wy7/khHyWycCQ15YBo/W+4Q8WoYo
	Istx5GSrEGKo+bXoHR8Q//N4LIMwopq8275eECzezMwqk1/0KyfFD3+/+ABm1J4L
	T/FOrsh/e9KB2H3wmn3S/QLtR93L4IdgsXTToXe8Cjo9rjISNcJ0GE/ww4YoxKh1
	z9IET5iXvQX8lbOEsvq8sfe6sYfSyeTBJHqZhB+x3Mso7RN/X6hF+7M3J9KjXkRL
	VU7fDKq1UYfpGUGjGd0HXq85mK9dBGl9ItXun0MGPNM+CA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mkeny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:39:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eaf4e4f92so14082541cf.3
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359947; x=1797964747; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=irvdDafKk1xrQXm7JiNvwOX9KDNEkNr/heWmCJor1Xnm9EMk2ONqusIFQBZRDjUsjI
         +osTVcfkfkZHkK9ksakrcgbghiqqjXo8azhubqfBLva3C8PI1X9VLAchReuAiDW7mZ4E
         TGeCZrpeyvjN5N6vYAB4E1YQeC8fdCjTGBIJ7cIIg+deSxwjbUip9SgGGXI4r22d5KW6
         zvrSo9aDXOPjYeW9fBAz2wSYDPySGGEUYpn17YcD6LyhwR3lCxinDpDud6kOl6jpbljd
         CoQLcy7zHHgB1x6TY4knaqGecKu/5pHEuvwGztHpaRTjykw9y5gi1WnYNPh3+FrmA86B
         dKVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359947; x=1797964747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=gjpyuJaguJdE9SP6pavlJ46BfPHK2AEObzEKqM3nMWAjDpitKlWO9uCcd8CLm9plkS
         ewTF1iPXSvWSs7irFM1RupaDdcgZD1xwRQYVTSl4dYTD829NeOf5uhqzhnOZw8XGkvb0
         1inrPw6BSDAro+A6kvvM2FxfICgDtFkXXejt8nUfgUOtj9ppQon5Vls6QW0vsiVCsyhD
         +y5qWAEohoKDQd5Fqlz+86GLCUCDqIW3XJEtT8UlhLxqIWZQ/vlJOClzUROmzDpgk18F
         fwTYcK1dlD/cOKqSC3otzhkE1kcItAnfgQhqZMlRZkS0e2z7Ii64MCHFZZ2A5eJS+n5N
         iUbw==
X-Forwarded-Encrypted: i=1; AL+hErF+lKiQRKE7CNFcieJx+f6nkKBbps8C95muGpRjTO8fYisKPJa+voEKeEGUggORk8YGBj6gp71BY8oh@vger.kernel.org
X-Gm-Message-State: AB4q+uFGuBgGX4/q7CiLpA5hYfx3H2IB2ymEgnOkO3GJfrF5ZD+p4b6Y
	fvGgx20SRcLRUiH469NOlroBeEwCWyajHI7PcTa+YZP7DMOVeb24gYiAlmMRgFm8JNr/sNfsxqm
	Fen6rV1anjiOKtrdshN59FNJNzmpNcSzU7EAmvcqQloAqs3aTgeLxZLWtMW7qJrTk
X-Gm-Gg: AZFdTZc8b3PBGn3sD8qtpuI9WGaJUh5eJjwy5yDFbOzA5qodqqWJ8YmY14tqqC6R96i
	5HWOab+LYeVPpOUI+F9J59wKzRM7Tn1yaNDlZ8ozect7qTMV0TFuOAcdqiMX7LDfaupBIzCLSDE
	d2F2yPha69uyfROiCPewTozFT94E883jlz/Zs5emEEAtCCHRTIPxIsuOtb8VM8/rpimDXdBo8EW
	M79S5O0auhmrWj0gY6gQzcBxyq/v5x+f0IG+yi1S63kk6n95UpmUKF3IHQRJKJlhX4I/CeqbSsB
	QnpJqixByrbCCOhuQsoNiqg4lOfCn/7VIiG4ORk2N7vj/g5x8yD4T27pBK8zc3lLFswKT5ll0EK
	QgVAu2YHLAN1X8/l5zpSjzzT4Kzc2nXD33+1ZIHo/Fr1jjpvGnKZNDjjhKS67C8lPN2Tf1wGwG5
	rQZ2rgIH9gRvdVcFS0/6cjvKiIpBlpnX7m//gxNMY1CqsLOuC4lxLkkNmYCV8HH4cN8NNATY++
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620741cf.75.1797359946979;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620351cf.75.1797359946459;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043563csm661144e87.68.2026.12.15.10.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 20:39:03 +0200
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
Subject: Re: [PATCH 07/10] usb: chipidea: msm: do not force the TX FIFO idle
 on HSIC instances
Message-ID: <srrfg64njsblgoypnicf4pfnwghn43jtaklq3memmkf6z3neus@3ffe4r5nxerv>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-7-e5f93ea76ffa@oss.qualcomm.com>
 <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
X-Proofpoint-GUID: 4yQsMxtPpqgy5Z4ZAwxmR8RyU1LpX-b1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXySL/RpZMmX7d
 ANGtUh6ylWSKOJzBpU5R47l2Z0dbvKxHNfBU25Uhiz20dJyv3U/Qpr8d4kkIjtyPPn3fqc01I3b
 wzMqC+spj0qdn/IBqY9r+qcrUW+KY8QZ5EVVuSnMy6H+zuRNnsbZTXtIEPVtzyTlAuZ5cJa2nN2
 ZgkLF9rzxopMn9EdAAiVy0ub6CQ80O8QfjuXV+dfkbKXv1xjZQwXby0QfhSNlFNGb8tLjv4iAF0
 0ZTmYERRCjhQWB6W39qZXASK43YXnFNBwECiMKWcLDvWiJ3yhoCpTpjL2qZoRtAYKYk5z/TDmBl
 tmHy3oAzF35lPHXZkEZNmtFcMHdc6Pg92d4LxDcJ1RqHMiaB8MGwKdfZRrNGcKZ4xvvWF+shN4C
 VfUJjHOitn0eQM9OsCp/108a/l9lmO3NsVotpYaomEsmPYrRnVLvS3u9+qsTgidMksfGAyBqqO8
 XC7lFIIIcC8TdonrsYQ==
X-Proofpoint-ORIG-GUID: 4yQsMxtPpqgy5Z4ZAwxmR8RyU1LpX-b1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX3tcc0n2UnlLZ
 3GeG3SOPJDK1yMaMs/o8TNoxS/zb7dUMkdGPmB5HDeVew/UX776IQppSK6rh96jC3j3SSv8kLy8
 x3WpOKJYOxmbxC6ORewB6+4YJQDNoBw=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21894b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=htviPIt9NxjZSnaBflIA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:48:22PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:11, Dmitry Baryshkov wrote:
> > The controller reset handler unconditionally clears
> > GENCONFIG[TXFIFO_IDLE_FORCE_DIS] as a workaround for an RX buffer
> > collision issue. The vendor HSIC host driver never applies this
> 
> Why you said "vendor", it is just CI MSM glue driver.

I meant msm-3.4 kernel tree.

> 
> > workaround on the HSIC instances and leaves the bit at its power-on
> > default (set), so clearing it makes the HSIC instance diverge from the
> > known-working configuration.
> > 
> > Skip the workaround for HSIC instances, like the neighbouring
> > GENCONFIG_2 write already does.
> > 
> > Fixes: 47654a162081 ("usb: chipidea: msm: Restore wrapper settings after reset")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 9a9410a814e5..69be194f8e27 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -108,8 +108,9 @@ static int ci_hdrc_msm_notify_event(struct ci_hdrc *ci, unsigned event)
> >  		hw_write_id_reg(ci, HS_PHY_AHB_MODE, 0xffffffff, 0x8);
> >  
> >  		/* workaround for rx buffer collision issue */
> > -		hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > -				HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> > +		if (!msm_ci->hsic)
> > +			hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > +					HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> 
> So, it should be a standalone bug fix?

I'm dropping this for v2.


-- 
With best wishes
Dmitry
