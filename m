Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591162;
	b=ND6kj2HxD+p9YIO3F+7hFJ1gPc/e963DzfS4dScWm4Mp3OUJW1wY7UKN+c6r1y5oz2rw
	 7QtOIdEw62LeInRaDVPxFdckf08V0Rql4pm4efsXGuFQCYzeIBOqsT3uex+b1oCi5hJ94
	 uRMIjw5N+t2S+KErenn5Tpw683SFQiSDSpoVrSZBA4M8a4ckxjiUIh7VuoawAbUZ914Rq
	 AtqEV16p03qcsG7hGjhwR34kwswcQ/tFvx1MhPAYoT74aRh7JVBzyozO/we36gihxA9AK
	 I5P1l6w4OcfrP69MLrJWvDyECffr3C8AxLoCZpGZ3PfJcdA0beC8hn4Z/r9eMfWkYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
	b=5Lviwa8aB1rMw8mGNxhuPXilpPALQqcLJx/Td3j0ePpEVyNIrL7aSIuJTUyt3j0VWAGi
	 tokyr3HWyhgOv9RMpGteGrdNmomy/kvTwpJJ28aWKhtCI79lPPaJ8eef9gtr4wCcWosbu
	 FIgBfP8MPZGHozErlNriAoyX38IOkpjhVUOHmGohRhTw9UyJgstn7GGUGPSa9BgQBJ5ax
	 qzHG1Qax1nz+HxKZYLc6DupQU9rAgAHy+w0hOPytcZp0cep4QRPondjQpGxiV2VpiSH+X
	 DBZi6OMhPveMgQqC4Uvj9jncay0sP38wmg1WMiq+odnxQWjssWWRNR9onlxnRqNrUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUfHyUm6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C36606A33C
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C36606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUfHyUm6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8972015411
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:52:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=; b=DtxRyITOkood/ddh
	f3hcPYcMeqztUTguLvsVMYMS0BRveWWQPrjMRhvaOVtlCLlMBwrcvJnnuuvggdP/
	3doSuCOzl1LmDmaL4LcQTOqKpdMbmPl8ZcGXpvtTGR9lTFJOMCen68++qzOkpNr6
	jZIoYAAo5BzHP6AZUDR/VOl1ZfUUIFMxT+pMiNH7p3BPs/+lQcCq1Vy4/cZ4OfrC
	q2TrUc1GojE3L/6/NJ/Cyt+Aal92C4I9wI+3xytSGYV0JF8I2yTMzUdhkbJ4X+1y
	QCcI1tW5kMpOqLMotVruqDUxTTyH6bKynLF3yBBNxlksUb7yKhdrEkwXqu12achp
	VKIryA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab9v8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:52:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fb7740639so23207985a.2
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 02:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591160; x=1798195960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=EUfHyUm6FfP9CO6ncex2Cp4O0A22yq+KYbkGeUplE7QbOYQWQZ/7TVhs7omhdCCH0Q
         ZEdLP/JiMrKGuXGNoX/08/O72R04cPU+ni0urLv7XbZk+TOWiLZJAf5kot2US4yx16F/
         biOeMjLWM7r3oO3kEuVjgmv2sxvQxFVHkIMlocBoESVh+AWtGeg5fO65r7k0SCeFEoCa
         gYO1umD0ym8B/tnABluCUy+5VYMfrSpEngotu/r1VyhifXD6NpMMLL1pnx4F8sDb7zp4
         WuHEwp41TPceEpfmYkR99Do7ovFDeGWvC/FjUNbvEzQFSIEywgW5C/BLIB6G0MxE5kxv
         d4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591160; x=1798195960;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=sQhJBN2ZZ5kSwodKsFUiMLPmcaVrrF62TyTdV+aJeoMRpvZNvXNbWFfvAvVqDTPKM9
         fAOi3U72NCg3itvAv0ugShmCqy2j5igKOr2RF1HWvDtjepzOiYgbY/YUQDGkh3Hec7/H
         mMg5OlLWSR+ecVIDAjw2492jkvSGonTp0ZvC6V4nEu8R/e8Fafl92qIepmnQLcVO5XAN
         XJ4iYBALGpADDGOgcptfeKxDMEtboKMGke0K48hfMcNX1SsNvGIOr9CEjDT8pg9Yj3by
         r8uAQMb6BK+/RXJ2UN302pL3GfCFwsqwZ2arpBqCOoe4u5NFYD5xxqTYF9xWXZmoOzno
         236Q==
X-Forwarded-Encrypted: i=1; AL+hErG7OAmSDh7cTQZos29rIsZgn99JuNvy6BVQnu8IQFBA4g5BFS4haX1JStZWmnb3IEKOguCD/p1N9zGP@vger.kernel.org
X-Gm-Message-State: AB4q+uEtGEd70Crb1pgEv6iWuHgUeh+kLZemtjNYw5p+YMq2l8TcyZhk
	7NaQWWUJABX1jSlTVLBEbuzzfckr6yuU/fRvBVinya+3wPhwrXe/SjYxHIgmIscPoWIv1vSFhNQ
	AY/9NxQqTJDIXYStO+5IV695fsYUpw9oaCEO6sDmTfpO/ei9ockq7UlzQhj+utSgN
X-Gm-Gg: AZFdTZdwcQAlJWDW0uxCg+2E4ONY0wslZN/PWrrssVLk51d/2aoVgCF+VYgQm6aMz+U
	b/JzdQVFAGquKnRO8qCqWAxDYxQ69CYSoNRe8BVnIuUmsFWlb/fmC6MVsCG7yWWSVHd3d2FoO3e
	x69UVfv0R321gOXJTqk/+ydWdRI/ll8db3bwLQwk8M1DHHQveB7h5Lvm5Usf2ZOZP43O5vS58xx
	sHY44oEt81QbokcY9/JgEy1YgVIQIHQaBevpoOrBygfh38dRSfkaBlYRrhTRktDK8Hhy31c99F+
	yjY/nRrsF0S5t3LPzOjOStQRzR5KpMszopa7hlXL3NXZ7SuO+MmTAxQu9ZY++rQPIOLUeNyrQHc
	ecEaNxjlBC5zQfKJJ9p1lA+HYXp3jC1m0AKSb8fzEb2z0kurODCYUh5WD96D2FBJCgseFF3CdSN
	/x56Ufzg==
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712286585a.1.1797591159658;
        Fri, 18 Dec 2026 02:52:39 -0800 (PST)
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712284085a.1.1797591159046;
        Fri, 18 Dec 2026 02:52:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm5834966b.37.2026.12.18.02.52.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:52:38 -0800 (PST)
Message-ID: <adc67b12-b5e6-4cc4-9806-5e1858ce5c9c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:52:34 +0100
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
 <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
 <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251078 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=4yrI1F8Dn4W57O4727QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX1eW4J4yXZl6G
 T1oP0n5vMcCKjYwhQ7XijlecrNOflfpVNlIQVojElp1S1LKczSrMUP+rg4ASsLdzIBNDABm9YH8
 nr536/81k64C85kE2jCAN6Zwaas+DZk=
X-Proofpoint-GUID: yIjwp8e2xFS5xyjV05cXC5BXU9ASX1oB
X-Proofpoint-ORIG-GUID: yIjwp8e2xFS5xyjV05cXC5BXU9ASX1oB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX7iu/7weHjdq9
 J3ETS45vHoppPAGlkUVnZ6waV3sugBpMxaZ+fA7CikM7UB9g32JXsphUe39+lXGHtvDjT3nT/u6
 OAMuYztQlBn03T3NcvwsGD429f+xECH/cssfh8lNkiro6u/Zqq9Xy0KXrfHwVEnojMU3NrqrF98
 6CIw6wVAUNkB2TJSWbNNB7OyrvssoJPTlSGwNmL4jkO3Y41jhmqr6JhDfyowjHSQta+ymiXDMfv
 3Rzwog/dYtl9zCJAU7jCQ5Oi8QFZNDPGuPQoa7a5qFfZmMNUmV7CebSYOf8C75nTPfdvZ9Oogt0
 EfbuE54+wTEYO/OxAr+ucdglPvV5GAPX4L2ua21tj+GWxe9YjDNNPDtSqARHab1HtqZuBKI8QCx
 FC0RrPZU/cx4aPmmrlqANKERZJXlDl6mtlfC9za568o7JLDnt6suzxKl6UyNpxX95Up9YF+YZkr
 o+qCKMXHsEua+4hX+hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

On 12/18/26 11:47 AM, Praveen Talari wrote:
> Hi
> 
> On 18-12-2026 14:16, Konrad Dybcio wrote:
>> On 12/18/26 5:59 AM, Praveen Talari wrote:
>>> Hi Dmitry,
>>>
>>> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>>>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>>>
>>>>     Bluetooth: hci0: command 0xfc00 tx timeout
>>>>     Bluetooth: hci0: Reading QCA version information failed (-110)
>>>>
>>>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>>>
>>>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>>>> considers the default state to be selected. Selecting it again on runtime
>>>> resume is a no-op, so the UART doesn't receive anything until the port
>>>> goes through a runtime suspend.
>>>>
>>>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>>>> platform") depended on uart_add_one_port() suspending the port before
>>>> registering the serdev device. This is no longer the case, as probe now
>>>> holds a runtime PM reference across that call.
>>>>
>>>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>>>> IRQ. The following runtime resume then switches the pins to the default
>>>> state.
>>>>
>>>> Without a sleep state this would silently change nothing, so don't use the
>>>> wakeup IRQ on such platforms, warning about it instead.
>>>>
>>>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>> ---
>>>>    drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>>>    1 file changed, 13 insertions(+)
>>>>
>>>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>>>> index 123d1395c7ce..6b476b0471e3 100644
>>>> --- a/drivers/tty/serial/qcom_geni_serial.c
>>>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>>>> @@ -20,6 +20,7 @@
>>>>    #include <linux/module.h>
>>>>    #include <linux/of.h>
>>>>    #include <linux/panic_notifier.h>
>>>> +#include <linux/pinctrl/consumer.h>
>>>>    #include <linux/pm_opp.h>
>>>>    #include <linux/platform_device.h>
>>>>    #include <linux/pm_runtime.h>
>>>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>>>        if (ret)
>>>>            goto error;
>>>>    +    if (port->wakeup_irq > 0 &&
>>>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>>>> +                     PINCTRL_STATE_SLEEP) < 0) {
>>>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
>>> Even if pinctrl is not configured (is managed by firmware), the device can still
>>> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
>>> depend on the availability of a pinctrl sleep state.
>>>
>>> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
>>>
>>> if (of_property_match_string(pdev->dev.of_node,
>>>                               "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>>>      ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>>>      if (ret)
>>>          goto error;
>>> }
>> select_sleep_state() is inert when there's no pinctrl-N/names
> 
> Agreed. However, port->wakeup_irq is set to 0 when pinctrl-N/pinctrl-names
> 
> are absent. This is incorrect for SA8225P, where GPIOs are managed by firmware.

I think we can leave out the first added hunk and correctly error
out if there's no "sleep" state then

Konrad
