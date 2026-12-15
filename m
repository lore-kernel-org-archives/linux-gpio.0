Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327054;
	b=OcnCehMUbcHwYf0K2fwMDfoVgWBGbjU/Fm0HHl44gZNmd+b8pB+YE4ZjN6e7kR/vvlRF
	 2wxcnY1A8RJhFXQJilbqYYx6BYrUx3Pk0KywKlVhOX+yxK584pKuP7msVlH0PZ+sthKle
	 LammTCVKIatyrj470zPUpuGlOCBTv76b5i6G9zW6uvSVf9sN1AVECRL7DWqHi2bIqqf7X
	 YQIVm2rF2HkACVam8/iZ4E95NZayMLYWhmRNwalDNOB/LU82EKIJnmQ+gBMXesoN51UwV
	 ATpOG5rcXyzXZm4JuMJvpheAPR7krWJnEB5WjZFQaforPapwa9+VZY35xTffk6z45KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=;
	b=Uze4IKr43Gw8KP7c4z96/pFyMD8Lw189J9LQh2TepwqNEIBNYUyhIeKcmDJxKWhuuNAo
	 FGVOfbEU6Pk35ZhiDhFqQ029z/IP+fkZ3L/NEAaySdtnbB4QVq7ohLcvCd/iQ9KWXdezB
	 H+zi5aW5ddSYjNbfHYgTt/74i1uQjLyBMtQxgJ+MFdVUtAyytG+SDTonrTSrO7jRHVdje
	 dtPHa3I/X+i4f+I15GcTrlUfE/AF1qFOzrZ/iM+FAHAORfzqT0GNUMlnayEOI0xbVA6Ua
	 21Tfb7pKv7q7P+h7noK2i5cnhwe/GWP33CdlvvPA2py+bu3QrF6CWvyzGGWWAa1GDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7Q0g2m2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MTOY7+aL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06361606A32E
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06361606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7Q0g2m2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MTOY7+aL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tsM81465320
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=; b=o7Q0g2m2JuBKrHiT
	pixeXpYe/hmcE7gA7rRdZ9Ke6nEmmGNQWg3JUCpfmfEHZo7nwzrRtWnSsMZIu+e4
	iTNyaim1lA5BUpS6Dhgs8z8JHZWztQ17wrSqMKXuzNKDIQWzCwxDOISzfRC8XGx+
	XMAs7et4+Hz1gYTu63FQf031GbyHmRc86VkOasUG5WBalV6l3aehsIw/rB4y5dT2
	6Kn1uVS8tonBTCAc4pg8cADCoyd6Ge4v9cGXUvZzBjEXAaPKDPlu9NXNRy/Pu7CK
	Bxd4IujbIJqpOS6P/NmQcb52gVlP7U6zOPRspWV3pmxYlnWwSZG1rtwO5XgeQnEH
	spHwLQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy412bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:30:53 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1339811cf.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 01:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327051; x=1797931851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=;
        b=MTOY7+aL8oUJ0T9tdRusWZfIg928wJstLArOO2QtIlEyR93RrPTAXXQ69qria9iQEx
         VuKiwe3G84nVAAmQK3PJXbRMkuEzrvGpYV4ENGjLTc+fZHMcIXLINA35R8HiztDtCSgz
         ds5m3IgJjcOJsHZA3pwiyBkMfqv1PoLD6ciMEmOohDWDSgRaEtWoLZKIatmiEWPDdVGV
         SXs8t+z4ycfLP1xwuZnuC2CASTtYM2fM31wVtF1Joa+qM4Ue301UcvW8uQwgfgrdRGut
         OhWuNYdedOGD8lqgDULLZDrVK3fTkLE8jtnkC68+smUobEPOBZfNml++xcrJm1Qw77Nh
         ILWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327051; x=1797931851;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=;
        b=vOFLa+Xo8pz5fljoxK6GCnb+qlHUeLXbFynU38ZhgomSy/IuNch+KgG7KJMdtxOxYf
         yaOU2LNyiaC4UBSYzNU6qbz20abcs0RmlWPbx/GTeHG0arxRjJ/NBa2KEL/xnbE49c2O
         fr25fIx1A93BA5X9SjA4TEoJ0ulyOeSoOOhUHHh5i/YupCXSpr0bUgm5L7/X6VdPgWdd
         BQsQ7Or036lpcG0zW7IX5AKxmhdNKPPiJCPLDc4xePdv1VCwRtYkMLmR2GANduxknYSi
         KbCZR95on+V4XUT8N5EKdLRucjVTv6QeWxqJ7YE2EkAE8JqgMcAggwvqYV1C+7wyOidx
         mTtA==
X-Forwarded-Encrypted: i=1; AL+hErE+xBZHK9tD4+J48oLHJZp494302HLqnxXuG9mZWjOWfe4RPctSCqoJWenZrNdh8qlsOQEccW356ikk@vger.kernel.org
X-Gm-Message-State: APuU4Z/UL94Bhda1khyOS2Q0SCnZmaAxb6Gi0HyvL1agCmnBKNAaoukW
	0s8V5qNpHlGWgw7oVxKH0IRD7kIsytgvHviZ+RcQcbgeT+V6w5e7M8c8sz0jmnUqkit4Mz6Ja2i
	3Zvew5SuODJHDJuKkN8irNKG+WZzhBWYRNhIDYqvq++8oTw3c5idt9iCih2WC23mN
X-Gm-Gg: AZFdTZdV+4ic+/8J16qReY/uhupXELnJgGj4L7jNw7jmrxmJRB5Itw82ESCn0C1uu/o
	u9NLH6oUATOXiflDt62RfLGVWNjgknoQn2WQ4jQ60qQ4ZWvcxKBz7JICxjT2mkafcZxa2AHywTl
	+xPF+rXuL8j7iKdIs3xTqG/SO/DZyj/X+I2/0FfEgGD2VHYEB94DIjOXqSdoqW8DYlvLsBulDRK
	PFvDnMVUAn7f1D6Ig1Td3oqet8bY7KWUpenMwyYHjC80DaWYRvyBysFPyJ3xNDK7r4yA7aVScWA
	LVQTd+MnbPV0ADr1gjcSgjSoEmpGr255ShiNodphXO5/VLjg3LnJdwH/PtAPYMe4SW74hVuUYls
	6WG0lxVb8jzyUlVxKNdyxpsE0aHcGH2WcM5UwtUaHyq4jQ9gmqW4iFg9Jo9oOeCPqNW3edFk=
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr33145781cf.1.1797327051294;
        Tue, 15 Dec 2026 01:30:51 -0800 (PST)
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr33145201cf.1.1797327050688;
        Tue, 15 Dec 2026 01:30:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578936b7sm36950566b.65.2026.12.15.01.30.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:30:49 -0800 (PST)
Message-ID: <e3eedbc7-214a-4319-8f83-12a1b34272eb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:30:47 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
 <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2108cd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RGYMJifS2nHHJXhC3rMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: hejHxzaHzvWhnjM5Fvkn8rXv1oOBuhI7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXzsibrTBCsmFA
 GY/jxCPYuePacHzAicYi2JnuHUELJd8Z8V868A99z7jcdwd3n2jUaasT9CudhwXKRy7nXYZ0KpF
 Q/EPoSzVxpZN2DSsZ2cbJRWf1F+n6dg8w6IgJmoHDUerdvfliFdQbcnIytQ+vpSnOMRBBIb1NQK
 pEwnhjc7EuOcqystjKwrIHZdY5XAz4RKMWxUb63UHURG8JcVPHUtUYWythL7UG+LEPy13wxA8C+
 GdFwNZVcSjpSbMn80+WiWLC1BYl67mDLElmkYYAC+lwy32cERe0d+GNNrKab2oq917x1OWNZlla
 RSzdB+jwOKPMv5UkJT02QTjuxGRLTaiS3BwH6FfUdy5wSg5pVkURAuJNsrbWYf0kQuFY1690Hut
 cIoX5kVw+96rzL2eo0/uY9xbtz0ReVbUxCzFFpA0DE88GkgB+ZvUH1E7iptwTtV1z6w0wZVZuL6
 6zoJeGkbhJ0pfy6fkKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9aPEyb9JjCX8
 RqcJT/cKCeFCHmpuQmt9cpW9/fOix5ZaWlvZQvP3fv491gUR8zCP+HVpSdqy1xPC2JQ3lzVoIpy
 fC7HuRitKF8K38AwDrmMYknUNePuiiU=
X-Proofpoint-GUID: hejHxzaHzvWhnjM5Fvkn8rXv1oOBuhI7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/15/26 10:19 AM, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
> 
>   Bluetooth: hci0: command 0xfc00 tx timeout
>   Bluetooth: hci0: Reading QCA version information failed (-110)
> 
> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
> 
> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
> considers the default state to be selected. Selecting it again on runtime
> resume is a no-op, so the UART doesn't receive anything until the port
> goes through a runtime suspend.
> 
> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
> platform") depended on uart_add_one_port() suspending the port before
> registering the serdev device. This is no longer the case, as probe now
> holds a runtime PM reference across that call.
> 
> Select the sleep state, which has RX muxed to GPIO, before requesting the
> IRQ. The following runtime resume then switches the pins to the default
> state.
> 
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
