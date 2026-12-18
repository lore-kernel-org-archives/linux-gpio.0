Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583600;
	b=ElZLsQSCZlb1iXVOPBdpVAK2SEc4MJGYGV1bNYw6eZTF+phqwWY2XbO+vOiFcwfcXmUV
	 nH3JTcLmnIGhAkBkMolPbXSSFFArTCoc2Pn3yVmihZT3Ve17a7gtwG94NIskziy/j5Zd7
	 SmM7ib3G9WCrsY4arRC76G8gTV2x6F+VxuZHw5gh1uAa3OLbwuuvUW6j4gl4xsEyb4/bU
	 xrZ7A14cyGLaHbZsqCljfWjuWh6/bidQ4uWsuiibR/ORRm8ZFsMmPE9pnDST221jE8QjH
	 J5JvbQqgwHH/FBroppYhKFgApeL4OQmTEobOFqNxvTbNY1H65HTDWXTj7YKie8jYcpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
	b=NccU+68goNOIKCg7fdkoe1kVUjYwM10M2mSOABkXxMMLztNGIWLjhp3Scyifaey0L99n
	 88yrtxbUD91cxtUC3+iaylGeHNs9slXkPWRC7874z663ROe97VOjUrXzdlkYFiCd349GN
	 fOaCt+WWN5+M6K1uWIagtjGhRVI9yShY0Dranj7VOCztWalSfz7Vzm/4Ey/kQO+y9DjDE
	 pmoIKwQEBczMKJphhLcVIxc6uTU0aBL9HVYq9x3NakE1OI1M45SymQs4nIQZNZhdQNnbS
	 V45KMiNDPPa1mrAyDksQdxB/PxbVY1FywTcUYNOf/kOdSjD9R622RHqVUQPlVQRoqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ozBRqkWe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccK7ytuA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D2560A2626
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D2560A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ozBRqkWe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccK7ytuA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCB22015718
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:46:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=; b=ozBRqkWeEnMHwsA1
	0aGQ6yxzX2lqgL7c8TEnlqVw1v9cAS8KS2eGZ5nd8+4MEofnmQBxzCLp7Z0VpReP
	iYtmxG7gbu4z9bqZKXdAQJz8iJ44ZlONJpSx3TPiVQTQQgPLl/TN1E1e0m2svdVz
	kWp8OXmFlF4yACgVT5mmxC76M2GtN3mc7BOty8me6hZy39brCvXqnuss0adNSxCm
	W3YzrRvkUbSXq9k21Yw6nxIrivaKrL/+2Oj8KrN0JtvmwH+BvL1FYhyFegtu0WYe
	2FFMYmnfPQ64qRPZD3OXt/55t8gvnIIPgzCOFDvs3qSRpbzbnMmJT7Ivz8wypY0e
	nNfrRg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aasyb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 08:46:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4319751cf.0
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 00:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583597; x=1798188397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
        b=ccK7ytuAg/n7U31Vooth7Hru4bCIrGNKzgJ59pfyU5vXXmGoVA0cZMX2Krt7q2NZkW
         UlCLjx3vP0NzONk5rTh3af3KXqEEwqUSgTorlUEpT2cMdECoHEyXph7SaishkjXeVpw0
         deWooij3niym6mHZ0x9f6p0hVPnylmIP8pe5PWcR4/fpB9bZVmrRm++VcsH53fPu+iSP
         22s/pfZ0GdRDbZan/KMo2l9BiTPJ3E7n32UYSFopvlCcAWOL2iW7N8eFKCFOvC6scxm/
         YeLVqrydzWKgjnX6vZZc8jhzM2MVq/WAGAGAtZlv+9q0GHIkc/2OCaxJmf3Cy1T89EGn
         HrEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583597; x=1798188397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
        b=dzWKII7YHaBbDL6wX34LWQbNM38QCb6mbrwvYi3y8NuSDlNcsQ9kN9GRnIIFYAmJ3w
         5Zbyx0fUL2xqjhsVBp6aCY8gBo5Mr18loASu9xeqvjhJbYbiLq0snlOyD/vZoc5yuOAa
         grotRn9Y0Od/6e6sDbPqKdx9+l4Iib8YnN9DFuJ6pNzXzg6hJRvuqfSAi233LLvUZbnp
         7qVgDAzDvnfnKPLvRPB5WJi3/4VsqHEC2I6tzFDVpltGw/PORyBUQtnwZBe/evZU0Pim
         4XFsejwYH2/bsq+YkevlzuiOXuC6TautqAKssXsMv/vISdBrbGZstoIOt1IMjTSsffqx
         cc2A==
X-Forwarded-Encrypted: i=1; AL+hErFubaa0y7t9aOLGIvQfRiYFAvmt1Fo6xIyv9+hut8XGugciRYwupZrYqdCnnsP90n/JkKlvXp1JFAJb@vger.kernel.org
X-Gm-Message-State: AB4q+uFg+fE3JJ8wpwYpj5e8jpU9IB2KT3SwvJUlqwYJPa/4NRqaBquH
	F8E/3G4WLjxb3sfSDg08T1crjqSCLEgL9Zjhkc2eg2k6qxQXyFCQaTppGXDrMVMgupe11JoTP7U
	lY4b9wwybe2cPHRALo1GGwu8OdsaIYdwZM2ywChv2+xrj2cijay7lY+7QI/WhkhDI
X-Gm-Gg: AZFdTZeT6gR9e8JQL83ckWt2kvHnqmTQFiolSpMBiZ7LolaALwUVvo915ejXY5bHM/T
	AjoVyI7l47AWPm0j3eKcvVe8V8Lf9weNQR4zx0ieMIzbEy+b1ums2Gwx4dvyH5/HGxDSQKKQFgN
	kmpB7E/sKGuHgVRMwlrl5AubU3dq1gVrNzpcNfe0EEWkzdrafR9nEegBmgIP00UMpY5Ht8AYFjK
	NhIcQ74DLUz7YgpYDlnuPak/5+6lOfxPhkRQOMDDybExPLf/E/Xp9tpe0QVO6xv+LpJE5MQifpK
	F4ByKn5Fmwub5nuS/AC8R+9DH0Mjxex5nBf7PXi57kK0R+BLqz00MoHqkz+u7LHN/4tUWuLqWLk
	VQy74B94LcxLAtdT7edo/iDPQ0aGUAGT3jYWxclyul72Gx9FSwuIeGBl9XPdjbLLrjRi2XqFefa
	uont5DLg==
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr73150361cf.1.1797583596895;
        Fri, 18 Dec 2026 00:46:36 -0800 (PST)
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr73150071cf.1.1797583596417;
        Fri, 18 Dec 2026 00:46:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm34362166b.60.2026.12.18.00.46.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:46:35 -0800 (PST)
Message-ID: <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:46:32 +0100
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
Subject: Re: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
 <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24f2ee cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hmnSizhBLX7zFj-9Xz4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXw3UeMNctM8Jl
 X+Y6Qhe+gqTMJLHgScEuqagN3qz8YViIfRRP+8SzWFjPzarbHyqF+Y4Kuucq+XCSgtNyIu/mrB1
 vIiI/brfrNbh0teD9htzPDyFpMdrTvY=
X-Proofpoint-GUID: k1ndYJpPUzYcyxBQG038ORQL6t-W74f1
X-Proofpoint-ORIG-GUID: k1ndYJpPUzYcyxBQG038ORQL6t-W74f1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXzeGLd+knX37H
 OcW/6NAQKefXJMvqLVXNgukEmKqvZZ9NCL7naZYOpFQTY+xDEPr5tsQb7SXVHuP8ilFTIFk/Muf
 KF5xBITzvEFbETETjdPETFSCnOvS/o9HbBtMsnbxUa1Y2ipSpYcz4oxgVFenJMgkD5odqAqWWp5
 FE0WOes+/nUQFmPXsuqD/7+tlGSZWwg4A3G8ItPitMI2mXuRUiBWU6d1QdKZ9sM3pfYM2T8jhdg
 Wv/CHe6INQRUCnO6Gx2CFGfmCsjA78d0vXV4vZ5iGocw83odXyO4Qkq7kmPquiJpO6PUtp2l7ou
 D6GhejrYlTR9yFci9giizeZPqQY3cxT7R6o1tsdR9UBumQMy37ovAgxJmreuWaWIzYj+KEHEv0L
 tflTvp9actimWk1rjd7LKBQm436hS+pojMPhduCEycwzFFaBfGasZMF6M1uQFGRijq/NwLhOset
 lFGaiq3kYTLnvGKmCUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034

On 12/18/26 5:59 AM, Praveen Talari wrote:
> Hi Dmitry,
> 
> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>
>>    Bluetooth: hci0: command 0xfc00 tx timeout
>>    Bluetooth: hci0: Reading QCA version information failed (-110)
>>
>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>
>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>> considers the default state to be selected. Selecting it again on runtime
>> resume is a no-op, so the UART doesn't receive anything until the port
>> goes through a runtime suspend.
>>
>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>> platform") depended on uart_add_one_port() suspending the port before
>> registering the serdev device. This is no longer the case, as probe now
>> holds a runtime PM reference across that call.
>>
>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>> IRQ. The following runtime resume then switches the pins to the default
>> state.
>>
>> Without a sleep state this would silently change nothing, so don't use the
>> wakeup IRQ on such platforms, warning about it instead.
>>
>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
>>   drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>> index 123d1395c7ce..6b476b0471e3 100644
>> --- a/drivers/tty/serial/qcom_geni_serial.c
>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>> @@ -20,6 +20,7 @@
>>   #include <linux/module.h>
>>   #include <linux/of.h>
>>   #include <linux/panic_notifier.h>
>> +#include <linux/pinctrl/consumer.h>
>>   #include <linux/pm_opp.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/pm_runtime.h>
>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>       if (ret)
>>           goto error;
>>   +    if (port->wakeup_irq > 0 &&
>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>> +                     PINCTRL_STATE_SLEEP) < 0) {
>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
> Even if pinctrl is not configured (is managed by firmware), the device can still
> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
> depend on the availability of a pinctrl sleep state.
> 
> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
> 
> if (of_property_match_string(pdev->dev.of_node,
>                              "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>     ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>     if (ret)
>         goto error;
> }

select_sleep_state() is inert when there's no pinctrl-N/names

Where this would fail is on platforms where a "default" state is
defined, but "sleep" isn't

Konrad
