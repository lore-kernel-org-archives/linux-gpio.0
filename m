Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360263;
	b=eyDPzFNuoMPSDtAmXl/amqTami49YhxHZd6di1JOrFjg+ceDVb5pWaPjhbNZDpbRORfc
	 +vePc/eXCAhqxvdIeudL11vwDLd3BEuxvs7OwQvSLWEqNphFopT1PbevrOVZaETtogvDT
	 IuS1bujxMtiMYO3ywM7xy+9wDqD45GfmwfH+VaSMPRY6EvOfawxW65t/E3H4k5ylRX3e1
	 jogEYqPkedn3fwYEoac+81oiiEIjly5x1S99D5kUznhrygn62Ge+2FB+uLL2Dk78HiCcP
	 ys6TQATAcHBYeNMAY1jsu/NvatQfk8RJ2xXLTH3gEERYBS3/qy4YCvYbAQuoGtBau9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
	b=hCKQtsdCddLz+Z6u6/GIazb2MggeD+ZHD7AuLvWX6OXW+gUGm4SmhSbe5i+KddjxKOxL
	 9zxU4946keSY6ltVLKwIrwnAcSQ1mi3X87wfOUHwe7vK6r6/sWZ2HT0Lvb3pISBYuZ4ar
	 HDxozrs5X+58Uw/ZUpyUJtR5mjuXT9+LmurWr+q5qvqgv2wdmtDrWTD5Y0M2ObYfcZ/Am
	 VeVTKGN8JNRhwvvYJanbBenu7Gu0ZyBRG50UAQMdKm+eH7SNwSAMvZpw4mXy1nMOgO/ms
	 WpwDD649VRpCtk58Y85XDvnY3KRRpTqjxpr8eAZyowQcL5YFu9edJAu5RgR/kAd6iTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bt2vCFun;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492E7606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHS8hXHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bt2vCFun
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwQUx889834
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Y0WyUpYWbydVeS0i9awbA+9+
	bEwxab3qNvuWDU1UtE4=; b=YHS8hXHzgN+DukOLOgM8uytHMN/FKo6bYFHcQPi9
	RJnG4vfud8MLCSr+UoQtt6HARScC+rG3Ia+3RttQ6nuyJM3Nfiiwsgu8PoYv5Zxc
	PALQIUgGPZqO5zAuqrUTU4uCY4L+neGVmmAAJ6nRDxW50WRjDoocdDuk+GtvmVCw
	SThBZr08+WpZedaUfyWIkfRez3v6z9/U/MH+PqaL5F+G6F/bxlp4hhTOIGyNB54b
	WAley9alDMO9ygkqEvBa31eDpzu5RHkYxku7bBUzbdFbHIWNm7yOnPD5tDQ8MQIb
	na+EdcH6LFxayCYjb3I+Cn+xrYdDNpvjO2qbeV97JZ5z2w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48p3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 18:44:22 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99089f9591aso285407241.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360261; x=1797965061; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=bt2vCFunxNZhBLcpvdcY1GrBJJ4yulJCtYHrhv4wpP9aiEdGvsNpE8ZQQKXdqHYULc
         ZigRgMrFlMAsjZYfZLK+hr8l+TfcdWQt1sKPqEhGtK61nTgthMBGEkk+TdYPq7rPTMk9
         aB6jY8DwkI3UdchFetm0yXqPV7BQvpjCYK4RyCGu3vzj4ZoY/M7Q0RuxZM1hkB5YJYUI
         9CoppbJ0roGr2YsqgDIZBrdzJ4S9TuajNi7UvEU5tFxdCNtxhv9t7BtPZ+dp5nIY0CK+
         dpao9vnkk9Csf4ITDtoPotUd8OO80c21D9Z2eTTu6MphkxUKFQoc8nf0sQLqB9Eij0CE
         tC0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360261; x=1797965061;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0WyUpYWbydVeS0i9awbA+9+bEwxab3qNvuWDU1UtE4=;
        b=Wo8hJIpEfFSZew22gzZOZBNon1D/ZhtVwKSDaXHWr7ouYsny5WzUdORR9aPhboGSj0
         2NPs/QyENBN++BuHxGIco9pfAGLr2hhyl9dWVAqY+trtg07nDyh8OscHijeaItXpXpkm
         QTtA/gBI6Ol0nzfPJf1tsm0kEVRtJX1fbeHeyvkvMkUFo2pbiW4zV3g1LhVrxz2l2p72
         P82E3hokD51dv3nPFyRwN1Z3/xuPyNr4bYrt+/DDM6zRbHO1rKxLy+8cUEF1hSQ+QwSY
         q0838vSEPsP/fUJ1olSfU05znvjjvgWK7hroPgLUI5p8ggxTqsljIhD5jRR0gwSTFo2r
         zNmg==
X-Forwarded-Encrypted: i=1; AL+hErH6UOpBgR50xdvgkAtDSkFP68US6zWfyIDJVxvENkOmXPeR8TtyTaS/jRYXHQh/RpsCxmIsXcqo/czT@vger.kernel.org
X-Gm-Message-State: AB4q+uHr1/KiJ07P5VGcgy4RB8m41Aec7tctb3OvnhRE095VJz8yLevm
	AlscwLZwC0H32bG/F0Do83KkHkI5bcvG4pki8m1RciwZf1yvy1/wMt/UHeHID0KdTIwt+vbAKa1
	Vv6Hwmr/a0ORRC39vt079vB/mtXF7oLYI4j2yDZj9VA0+oSPmeYTcvpKFA9z1v45o
X-Gm-Gg: AZFdTZc1migWkr1Cpct184oI9nYjtrEn9A6MVCHTxL1FSc4rkpd0GAfbjBRTrWwImBL
	zvC8y4qta2DQXYu1cwEQLpbohTWR7ktQlLivG4aa/rN29qfPruRWZUpP9TvQL14ugP0mXT4A/Yk
	EY3ji+87tUw6edamSU5YQbiMHy7HUm6EdUgRW4YAD7kGYokQ7Rcx6ik3Vadcq8w7ngGCOkKwY9E
	cemi2eTL1Xu8yFvYXted/j4Zz6IQbHXAmh68W4ckMsqizXG4RJoBHUVHkNSdzy8GnAKPHK30XvJ
	ekjNObczBPZp/rSPCwLYh58VNET9ua2sRwr7tOozTj1qSbukhB6oxaVyV3zYLo04ePfzDtiKx+N
	6kFUvPdeetJAqh+W4nEZZBhdk7T1aCyUt+l2yTvy/vcd++yhkYyLqHy+mffnB76ioFbK0+4bHCD
	++IWqLyfu8sHWD/VqEuQWhH64KwVPXpQp+s62z+qJQJiEfTvnU1Bn0h1DEOz48MayaX6sINruZ
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241272137.28.1797360261440;
        Tue, 15 Dec 2026 10:44:21 -0800 (PST)
X-Received: by 2002:a05:6102:3f01:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbd04664e7mr241267137.28.1797360260958;
        Tue, 15 Dec 2026 10:44:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403ff93asm651013e87.30.2026.12.15.10.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:44:18 -0800 (PST)
Date: Tue, 15 Dec 2026 20:44:16 +0200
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
Subject: Re: [PATCH 09/10] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
Message-ID: <3x3rb2oumtiflf7b7vwasa5tbuft424brltof6athpqnjdvgkh@bavxk5gnxtbo>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-9-e5f93ea76ffa@oss.qualcomm.com>
 <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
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
In-Reply-To: <6f11fda5-43ed-46ff-851e-e571be749a31@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX8Svo8WL3nob2
 JP3WmG8j/8rLFktMzR+v/faAS0vmCoy9HrOoH+BRp8/c5Wg6/gYXJxGjP42Bjntmm8pmhYC/xNZ
 XJHHMqH0DUX0uyVsrNctJAp1yBCNkZo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXyfd6iL4D9krn
 BVEvMPyenbyB9liNfEiDzkTBZa82m6RB+vdZVjvVxehx4sZgtzKvuG0iO8sXdHEJsU1tVi8AjBy
 NWDySXSQDsTpn19O7lKVYOMTb52IDExCmn8vVZIXuVCpAj9xAqIqajG8ZEJwU+M0yifL2JIhZVd
 IolJQhd+Hb3eUwmnpLHRqoYcLSJwtNC7hV3Xvjy5kOvYpSBO/ALZiX7ISAPl0yJfZCxm9YIjiGZ
 EzKbzjKTqv8UGP8xoFGAdC5eQf8MGocjtwLrRa+ecqY/+mOGXge+22CVKWyqSKrzXaG9/hDu6oh
 QwZ92BjUkxPDyHH1HgUVgQUudxPcBLUkSQXEmf9zQvyxNkbsBMzHo7VTxbzRHiYas2s2u65zvUV
 2CNEaT9JeFh6EEOuLS8WJWlNl0/MeTuS1a5u0HAcNDYqQJc2oumSZEe7wZmBZ63ilw5ak7WU0t7
 fzskv7nhQ/VBZSZ+S8Q==
X-Proofpoint-ORIG-GUID: uUchPjXlezt2KwzUhbhzGYgpC3QPvS2Z
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b218a86 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=FM-B9fZMb5vGLN71cy0A:9 a=CjuIK1q_8ugA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: uUchPjXlezt2KwzUhbhzGYgpC3QPvS2Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:16:27PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The MSM8974 HSIC USB host - a third Chipidea controller with a
> > dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> > described, leaving boards with HSIC-attached hubs or modems without
> > upstream support.
> > 
> > Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> > inside the ulpi subnode.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +		usb_hsic: usb@f9a00000 {
> > +			compatible = "qcom,ci-hdrc";
> 
> I see the driver determines whether the controller is a HSIC one by
> querying the compatible string of the PHY.. fancy.. would it be
> desirable to have a separate compatible for the controller itself, or
> is it more or less the same vs a non-hsic one?

It's the same core. The only HSIC-specific difference is skipping of the
ULPI_TX_PKT_EN_CLR_FIX. All the other differences are on the PHY side.

> 
> > +			reg = <0xf9a00000 0x200>,
> > +			      <0xf9a00200 0x200>;
> > +			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
> > +			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
> > +					  <&gcc GCC_USB_HSIC_CLK>,
> > +					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
> > +			assigned-clock-rates = <75000000>,
> 
> Do you have any docs that would detail whether we can run with the
> slower, 60 MHz clock here?

No docs, but both msm-3.4 and msm-3.10 list only 75 MHz for
usb_hsic_system_clk_src on 8974 (and 8226). The 60 MHz entry exists only
in the upstream GCC table. It also wouldn't save anything: the vendor
fmax for LOW is 37.5 MHz, so 60 MHz still needs the NOMINAL vote that 75
MHz needs.

> 
> > +					       <480000000>,
> > +					       <9600000>;
> > +			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
> > +				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
> > +			clock-names = "iface", "core";
> > +			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
> > +			reset-names = "core";
> > +			power-domains = <&gcc USB_HS_HSIC_GDSC>;
> > +			phys = <&usb_hsic_phy>;
> > +			phy-names = "usb-phy";
> > +			phy_type = "ulpi";
> > +			dr_mode = "host";
> > +			ahb-burst-config = <0>;
> 
> need required-opps

Added in v2, together with the GCC being powered on by the CX domain.

-- 
With best wishes
Dmitry
