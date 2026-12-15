Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360120;
	b=zwj92yftHmQpJjS3slxP0eE7dVu3popuhGBixq7j5MLIFv/2CaoysXfo04mBQ7SprQmk
	 dS21at8aXvdSsMYotwNzh5HXgeKUXSY+lHQyGPQCj1/MrdkdSG5oS+GQgMfKmcwaxW/vq
	 kvLbC7iSAk8fRN5cHlhPXBsJJqDkqWSbODeAMsfngKMPe98iRUgFCqSPVRK1V4hqR3bK3
	 vhkNp+/sQQGYqZtvgzDgdc7L9XYSNaKMNuJqKp9HkyrYA63SPn3QfhweLQdb2OvHJVsQr
	 x48MybQWHW54SJXozHwzYYYZlbMIx+d7s0jV8/jkPnK2N9sITCJ4AQ+4l03619tT2ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360120;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
	b=WqzS710aiUjhqmw9N//H6feovHzi3r9bcdwYy2NbBkQif4PthQSheE0lxD+tM4gYa3eg
	 XUqhuhtxpTOYt4gvQmsWvx6ghUmvxi5rPtfQK1ko4viUdFUdqRvtVZLQ7mNaYt3eZD1xH
	 lDLSdWNhSIyH8w5nyz1PtQsDlZtfNK8VO0LEJ/tscjOyT0PRkYpxBHxfUGL+pntB06nAv
	 wwCWwOVb8XIhYOWBHiC6qcS4C2zzDvcPSJXjby/3dqPxjEq/1T/dwS0UU9Ha5u+bXq2Cl
	 ry0MDzWC0pGqUE30aysGG5AerRc6GXTlqUa5TtvPHSnI1GREpu3vQHxRBVARVYek4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOCtR4Hp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89146606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89146606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOCtR4Hp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGx1iW3110147
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:42:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bfXF1xB/02EqIfXeMiuhHBxZ
	6oNng22pi+FALHzePyQ=; b=lfFABHdqobdXeXmzsRd6/NpFOEP4TLdlqOwcoAZK
	qCRrT0PdxMq1sQcRdHpN9v2uIoqBqY1qHV7+JURHJaMV8G40V7XhZXeVsKcX7DYB
	H730SzIoTeIcy+C3906wbEIOqUqINylWhs5ee5ff1vxKYnBZzj+ut7MptXKYTo1G
	YioPyv34bFsQp1qwmAjNjqwdoFlaX5TNDUFnVNrdgqOMxqBH/vK09OzlzSDPQOT1
	62y8jxR1G3Fs9SppRkSsme9ReaEZ7dJKJ2YV2rhMJ9cM1cjelN8o8Uy1SMzi0pBz
	+kiGOlLa7FcHvNltzIkKciN0eV8LtrzN07kbTXKaXTkkeA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43g24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:41:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e6eed6e76so26214131cf.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360119; x=1797964919; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=FOCtR4HpP6JtkIswDv/klJgLYtsSoeagMzjMNPfQC4OtuOzEBopD2ufX7LYhGOJdbI
         xcT0NEqx66ujr3yu7fSwz+dJz3Cy6VlFNslm1zeKfvHzlJCZA0LZBlx/jdkhwqDRmL6q
         nu58iy52s2YoQbFXwRT83KzkVpkoWIA7HkbA1/EV7yYRWdzCDA+jH2u4NZd8v2T04vTM
         91YUz5yNslGs85r8540l66la16b286bO5/XdulHLQ59EiKv9GNzMNzqkLteeLra+pabc
         +s969BP3uoRG3kowbQWqJaHf8/OhGaQ6rhNgpmtMHHo4J3B8a28K0joI6beLSBnklta8
         trBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360119; x=1797964919;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=bIDUIGQiagPvnPhS7m2nYfTktfwP3anxzYfcQ5J6S695+ObhsKICfhxldzcVHYgiFU
         d1IOJaXNihxRbYtaLbTgm8MvUYJPOl674Li7YsGbROAo+n+EQWyYqTvrerbVhPhS9okp
         /Ul5JDt72nICLM5s3TKDhUxX9K95FvUsfoHkU2Bruf0yv/aDrWvMit1wRdtQx+B9qowB
         EDNkTu6Zb2lNV4wGns8pv0CnKGhCzMCPQQXiSEfwRrnwi+V3ve4b6tVs44NC9piHD26j
         rBgK2FOJBQhvv4mrgrau1oFWbXCgJZ+u7gjx60qQxspmBQUILYhege5RL99O2oq2h3uE
         q6zg==
X-Forwarded-Encrypted: i=1; AL+hErH7IwOkNazJCRFbCbbcr/WZCyK7lBz1/PFrtzFnJJ2Me8vQ56o45oyswAvV5Y+2APEssFoznxQThl+g@vger.kernel.org
X-Gm-Message-State: AB4q+uHSJb4m6NAymbNlJpwTHIpS/5LP5hTXrCd0Ff181lBCLeQ/lOds
	Wh5Lb3niXJj1HLFH+GlUCZV5LLjO0wqwjUsAtZffTXPMMdtjBmJAZ6ruK7NgOs2FXgYiZX+pWAL
	TkF+QeHwJM2MXCNvq6ORrJA3IUeYurXKPpDma+G+CeDl8lHK583Qa5twsWjgVHJBu
X-Gm-Gg: AZFdTZdO+dmdTLizOF0mQhzuZq3Wc9Gvj8D35ivEGntoAhryGbhhNI2NVw2N6ntkaYJ
	6B7oEXyKrxOYMJq32itFJY83yUg1WnmzQ9m7Wrd5Ng9xojkEZV5LFcUzygIp97fcmUOiNnGdyJX
	YVj3+XCrg5dQI+J/2WK7ceTtnrr/6NBYFxeqtv/JlWNYfK05T/9+D2ixDXzLf9JrJQFzlJkRx5h
	HRA1G+YtyG6K3+RUjn/IlWVWHbQ2wNNw4VP94X0ZNp6TUn4douqvmKhgrwvzpsp3eSClOOPI4YL
	M0wHSXuUku9CcM1/oiGyX76aqBUeQV80VOQ8Ja08QNmGt3eOJeFxgRS3ZT1lWivN6mTshyqKEwf
	p6L1OWGf94v4U42v28vzmzMZDI0anq5dobz2khuq876U64PLWlSIckNsn9MBeS6uaDrgKPtwjhh
	zGdzWD60PD3qYgYf7v98Ul8lRS6DqttpPDvYipSoWOS7qDKKqjPDSV7/kWZMpM2BVSCV5OmNzy
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3080261cf.21.1797360118543;
        Tue, 15 Dec 2026 10:41:58 -0800 (PST)
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3079591cf.21.1797360117368;
        Tue, 15 Dec 2026 10:41:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm640091e87.78.2026.12.15.10.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:56 -0800 (PST)
Date: Tue, 15 Dec 2026 20:41:54 +0200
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
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <7wrms5nfqbelrtldn2gl4gpuwymqbjhsffqaauzjocudks5l45@kakews54knbk>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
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
In-Reply-To: <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2189f7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=JfrnYn6hAAAA:8
 a=EUspDBNiAAAA:8 a=hdWFvRFsCkmbXaADS14A:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: LB2NJbPJxz7IP50c6FKs6UbwAw352gqu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX5z/Zg3OEQCPT
 jaRbWGE7zkXmwXjPqzkcX2li4AMw/YcRZIFBKnYnLD9JTO+JsNDElHI3coDWwRWPOMv7I1+/ugP
 AxdAfx9zcUOZfIyxPeF+SpQtYLTWhIaKVHBV3Y5W1P2SqRbRfNGPBNuG9uJbuUvkWcd2Xber9GN
 pV9l++96tjmhxjGbyDapMnNR/Sl541NgqY+zupI577IY7hjQLnweZyB5XI+fdAmJGY7W3FiImpV
 KK9bcNe8ZHEELrgZrGN9Kdvih+nqINcUCz0uXRhyBUE2BN0mTbxv3KCq1ETmR5vetzTbo+Bm3l2
 V8c3wYT4HVXZc0XddJVV+TVc3RqAHkkI79rtlxJhTtDDiS3gmRBVF7Q7SluCj3YPHYftYHYvQ7v
 Fdcz/esa8jA3L2M/N8Gx2X8st8M48qaxQLUTsjqIeHxNd0B0F4GnWlYlmItnxOU3+XuGZohxsC2
 /qnn0T1BUl1eiuHW2hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX7OVqW9PQDfs2
 sb+SMj7cgMRNpMpxSol8DGdH/wb4JUn5kYaXWSmcX1yU4EJQulv/rYeTkO5l4Fewt9Pp7a+I05I
 OjY2NOBuySQtDJqBPe1Fq3j4wL3pcHk=
X-Proofpoint-GUID: LB2NJbPJxz7IP50c6FKs6UbwAw352gqu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:02:14PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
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
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> > 
> > Fixes: 2d0cdcc5a0e4 ("USB: gadget: Implement runtime PM for MSM bus glue driver")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> FWIW downstream seems to implement "real" runpm, so perhaps your
> agent can have some fun with that

Yes, and it's a separate piece of work. It needs low-power handling for
the PHYs, the HSIC wakeup interrupt and restoring the controller after
the GDSC is turned off, for both the OTG and the HSIC instances. v2
keeps the usage count and the commit message explains why; runtime PM
will come as a separate series.

> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad
> 
> -- 
> linux-phy mailing list
> linux-phy@lists.infradead.org
> https://lists.infradead.org/mailman/listinfo/linux-phy

-- 
With best wishes
Dmitry
