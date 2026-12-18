Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570056;
	b=XpO1Hq/Ca7BuGSrQLZfsmrwufeo72pNflC9dYvSD5S9uxE2Ja1DAbDp+smsF+ztxcVM1
	 K6chHbumURK3otXsnrDuSz/2bFjbvppv6OuclYVME/r1lEVz4+Gl+alJUCapEeM/VQ7rq
	 C2vCwtT98duuEraQgz98RFMCF3woNwsUAdWLOxejFnonVtpy7IJ0CYoqdxlibqoRAM/w4
	 lz8BGQ3QdyZnLa8b1X8McHKRi5SMJzgs7YSN3B9puuEwBDntrFLDGi7NCS3dm6XestBo0
	 yUT1X06E8Aha1RtqyfoSbkQWtSPHKOM075397FXUga/C2uthnFLAPhqbAZv2Qx1OPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
	b=zrJiKFMUKLupTESmwt7v0mezhc0RxyuJuPEXDMLOeoQFABiUNjJoXtiP48tZuzsPSO2I
	 JzXq3ykZubj1SKfC/IEsKEbVSWQlnV6bANLrDbs+kr0YMemVSyMMqv5AYohzv0dLJYsFQ
	 Qt8nhurDdqwKQ0tI0TOdrYLnmRs2ra3Y5i4IiigRvINlAbNU1C20TaWHzdV4ZemkpafCS
	 aiZ9OW2+LmP/RsdfH8rAA80dpf5l1np7PXlGz4Pm9y+89FY7IzydpgCHZO3cuUiZH7DjF
	 C/EBmdclZcbqGXqxyA5/HvQ+dz4/3r3Sypn7nfrhHHgBF7C5VeFZxKpuiaTsa8uW+Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=equZgfg1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IJDoVT/c";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A809F606A331
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 05:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A809F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=equZgfg1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJDoVT/c
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3boeB4144858
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 05:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=; b=equZgfg1KVA7BD8E
	tg64QfyxAJA9MwBES3joLgoS5uxtuIcR/RNG/Vzefs4c67O42sylLD1Ke6VP5gCA
	oJVz3HI6wcE1Bgudd9kBnS6n5wLu4ty8p70ufa5OYH+HjDPlGaoKLxWYTZS0l+vC
	qzkOGSokdhoBdo4cGweP6sUnEGkWVGai80QuA6XZuOHIBgBvh7Mt20jelbkLtLx7
	oorZvOFeJj2v5C8IkjJ1HRu7jZrC/6eFnqcX1q03GlKB4oEMTBdsgfgdEWA8Y/V/
	fTxIiXBdcM5A2Qw6uNJb+AMYmJVsqQH/LaATyZSMSHJh9Zgn4pakDiWsCG89ELgi
	hqpnjw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h9ukc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 05:00:54 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1428846a91.0
        for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 21:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797570053; x=1798174853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
        b=IJDoVT/ctqPaYvD7aoW4+WhF9y7WEXf8BEt695uyODN/1MkinLOvioDRdgmAWNPV2R
         r4oIO1pxuRwarRSGmUeYb7tCFcXKUkxC40kiosuDS6GHsoxJGYSgVkroCLWDPDAWd+L6
         iiq0ysWOc9pyYYWsTIBtpbaWgFmpl+qfdx2YRFbn6AYF8aTu3x43W0UJjIjZmWPYm3wI
         Bl6ilC6AyU7rrvkytVdpb6HHchulZzYdWS4utbRZWKk7B3uGepmiP3e2bDf/6cDHHh5c
         ioJpFJ+GfYk1erEPLfGBvDpA/doE/oMLCva+lRjshEo9WBn92KKXc08fdXF0i4ULCMQ1
         R8kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570053; x=1798174853;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
        b=H4MgfzSMlhdCeuMbDHw6bmiL9sXAoTMH3FClziblT9TFnx9zQfOLO1o74t9m5Vmx+o
         I+v54gbRwrAr0CB467YAeu0hW/o09gCwJdTf2L35XZ8/S1tNR00sYIkaiJLWiWHZ+vNN
         uVAqLO+7PpoCd7Sf5CWMGX2R6T/OqMA9aIBWUqy7iRc/vpZX/LRW6zP9tIqeTReZ9w+p
         Zk6jd3B90Sv5gFqAFX5uDrAkVucfyrqvWCfabTxiHdnLUc1q1Utkj6dKyc0bRjnBWtCt
         z7yYntWXKHlKBcDHFSEMOhj1VMZQ+IUfrwE6pRdE8/IsXAOhVlkWgdigLusSlt0ug0BG
         Tc8g==
X-Forwarded-Encrypted: i=1; AL+hErHA7sl5SW62MsULoHt6IrJJ7vekpNJTElq2MIJ40ZR94zgzdHQ2juC0Nm7fwglydNYH1rxVfIEr6OF3@vger.kernel.org
X-Gm-Message-State: AB4q+uGJMv4pGCGMGsdKXLnSVnud7CpwpQzJGd+K3PC+Pyh8K3eoT0Fq
	mTixV5yKan1wnvV+mPkGvOwtqE4k8b5xPS1IS/vfEeru/5M9lQLiWKgjLLDu+blxZ7yk9eI5036
	uv1W5us8axL4ADXNodT/XV4FWovbf8AfSS8fyDY9mbRaz9kBZWGl2EoElRlmJUhWv
X-Gm-Gg: AZFdTZeOue67sSpywIDvBO9x7AgDZTClysqziDRQOfWuljGr0LC+JH+IOrn/dqSwIuK
	JCvGAYXpBVHmwb7OP29z3CBJlKwhGJgt3J2Z8ADH7D+6cyOshFOtXxvvJF45BPyCCnrXtuAMUYL
	tBM8zlOsqPfvDCILFEu5q+ub/La27hwRigM9hYjK3foB4WganrMuxPwYBnCiRkuPCfyiB9VoTT1
	+830ovnCmmzqRxDQ3eT2BS8NEg/eRMJSzABu3VXTDdkGO8GvPnxwugFqR6PXG8t00E2HYLzE62t
	3CnpQ15SrhahQFAZsGwSByd91NxWbBsV34s9mm8Za0RLsuXoa7mJoNPCUIlPIoM17sVNMbfq44l
	+oMNl2m6rVOWB7X2JWUREOOY3N3Quw/+v3EP1JG1lvPjLeSMNzORzt3miMgTKkn8otbR2QGi1du
	KIQdUzUDiCSRmmbwI=
X-Received: by 2002:a17:90b:4a03:b0:3b9:6ac0:de9e with SMTP id 98e67ed59e1d1-3b9701ce223mr2964008a91.15.1797570053383;
        Thu, 17 Dec 2026 21:00:53 -0800 (PST)
X-Received: by 2002:a17:90b:4a03:b0:3b9:6ac0:de9e with SMTP id 98e67ed59e1d1-3b9701ce223mr2963983a91.15.1797570052725;
        Thu, 17 Dec 2026 21:00:52 -0800 (PST)
Received: from [10.218.14.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm19565305a91.13.2026.12.17.21.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:00:52 -0800 (PST)
Message-ID: <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:29:13 +0530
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
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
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
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX9D90cklcjHO6
 vk5Lw1F5PWfWQg8pWwjjYYEHlft5DuVnqMFgAR+J5/st/cexM6xI4QufQMiLca1K25Vk9OB6J4R
 je4gsNtQGy2rrlFa7lWttu0O2MrcildmiUegOTtWxixcdX1QQeyP21+Lr6hlmomg6d2bCeMECTH
 6LIW1FF2khpxpBlR4bWpatCiR317tQET6E4YAEQYxsYtCvslZ4+gmBRoYxmCYbiCDb7ZveIGoSY
 x/dOX4kJzVxuOfz0yM1bgco6yZt+YP/VoXEtOgzWUTA8no9HtKLnkZl6SjHOEz5dTpOUjaBiklS
 UVT7mKgCuzGOJY8vmypThJoB7xQnVPX2fw4waPyaDCtPKSsXBZknLGIiZD+ryJX/K9ZgJ6W2+S/
 90tG6rdSaoSAfdqVhvHkw5Sw5IJYRc8pSfRN7Bz56Ii78lSgBF4mIi2Ri+Lnj/Net00v/+YfUr4
 qrZRmaLJU//9RzGS3Rw==
X-Proofpoint-ORIG-GUID: sXX-pByLca-sjvf4ygXl5iL2_Xh0dcIV
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24be06 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=FTb9GO07ruh0pO3ez1UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX3NfuztCj3vGe
 VsUpUa6WFUzmpNspPmh0MXp1uFrETQCxLUT5ibp5kObsmH22MS4p1rT8p/FoBf89H20M6yHABIt
 /Ff2/4v4KDDyWpPiCuDGG3YfurZOhtE=
X-Proofpoint-GUID: sXX-pByLca-sjvf4ygXl5iL2_Xh0dcIV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1011 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180019

Hi Dmitry,

On 17-12-2026 23:00, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>
>    Bluetooth: hci0: command 0xfc00 tx timeout
>    Bluetooth: hci0: Reading QCA version information failed (-110)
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
> Without a sleep state this would silently change nothing, so don't use the
> wakeup IRQ on such platforms, warning about it instead.
>
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
>
> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
> index 123d1395c7ce..6b476b0471e3 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c
> @@ -20,6 +20,7 @@
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/panic_notifier.h>
> +#include <linux/pinctrl/consumer.h>
>   #include <linux/pm_opp.h>
>   #include <linux/platform_device.h>
>   #include <linux/pm_runtime.h>
> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>   	if (ret)
>   		goto error;
>   
> +	if (port->wakeup_irq > 0 &&
> +	    of_property_match_string(pdev->dev.of_node, "pinctrl-names",
> +				     PINCTRL_STATE_SLEEP) < 0) {
> +		dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
Even if pinctrl is not configured (is managed by firmware), the device 
can still
register its IRQ as a wakeup source. Therefore, wakeup IRQ registration 
should not
depend on the availability of a pinctrl sleep state.

I suggest checking for PINCTRL_STATE_SLEEP before calling 
pinctrl_pm_select_sleep_state().

if (of_property_match_string(pdev->dev.of_node,
                              "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
     ret = pinctrl_pm_select_sleep_state(&pdev->dev);
     if (ret)
         goto error;
}

rest LGTM

Thanks,

Praveen Talari

> +		port->wakeup_irq = 0;
> +	}
> +
>   	if (port->wakeup_irq > 0) {
> +		/* The wakeup IRQ requires RX to be muxed to GPIO */
> +		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
> +		if (ret)
> +			goto error;
> +
>   		device_init_wakeup(&pdev->dev, true);
>   		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
>   						port->wakeup_irq);
>
