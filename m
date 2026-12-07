Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638483;
	b=07kUvVlGAJlypk8L6jqY3GKHNnkDiV2teLMBNYhguBVRT7opRrD0j/GjrTIwiLxXBIcu
	 MJTDq717TDbDr5aKFSd20ozSvUQ7L8LaB8fxsqf/+gy9U6CrbbEJI6K5TGutAyQZdX1qf
	 xCvrRoaug7CUjiIlcsBJr+EvpPu3W66ZD5VUrroIF7lxTuubLO7Wrw7e8EkAwVd4TUxLd
	 /msLq4L1c21eFekRt1KebL2fyvCdhtpnAFb1jyinLgRoebqtSSVB/0Y0L3AH59lpeHQKO
	 dv6Jv8jF5/VO7VllA4KB0xy6aiFbT2JP0f8W9R3hlHX1DhjdwSGRKfYgaiYmMPiv5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
	b=BkjuEmZBfnW0WDcmUCsl6n+tU0FYXW0CEOC4zNAzxbcXzH13SCR/x4L2V37TW8VBkPjW
	 IFzw7u0z0pV+2M+7dQ+Co70Tpx1uhMj86CGRJF7t43EsyukX2TZjDr7L+jt74qTJgxW5a
	 AtAvhJbwQpTbPvl89kl30rqQViN520gQUHH/0YtKRyWsxdN9Xj5nHSKKhcfK1062lBmkL
	 2kSPZUha66rBWDiF6BNvyUtBcIcuAZa6nW00r2kQcTKRVky6rERF+LaL2gBXswK6+RpVf
	 TPcnIffDN6sdHz7By6I0DgGcK0pPYmpjNMa+SH7E8OaUO+9vKa+/P7nb6CPumw7R1jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaguVyIJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PHY4iMI7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C68606A31F
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 10:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaguVyIJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PHY4iMI7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791Rh04066825
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 10:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=; b=WaguVyIJT+zsKB0+
	GQdDNtwl150fJ4l29jojJ4x6c754cyEa+2JgKIMWXvB5iigz+LxAtoXvH+lAgBRN
	49y40Ljyl80U/fxF5u8zuvHm9nWqjgfu1M915xOY85J+HrZ/npy4Oxb7TA8BJ5TQ
	Wl58RpBJxQb9P2kYSjLYO9QwWzYKGsi7UfdrS7JJY6ygJmb5aG72VbXUkejQK5Kj
	qWJa44c8ig4hQUoAlvPQCo+7PWFbLcOn0ZrUwy91SdZWyG528o3w28IdNixWh6Gd
	pHX6pMVr/RRT24TVsynFllF84/ifUHhehSaLbLuYg1i1uQHeiTB9MuJPXrju1UyL
	bz0+MQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g9sx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 10:14:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc6fc65ebso6188231cf.3
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 02:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638480; x=1797243280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
        b=PHY4iMI7rSy1ozEG4/z+w46sARifDJE0W79wXJC308XbPJbxHcMoJYLBHIFqok8z+y
         FYPicu7F3FtlkM7zaHIlosI39z5V0hUMKnvK4EJnTZk70YO/GlX26P1kgjatG3UNZPNH
         bkKX1mGygprgQi2jHptUV9P01QpQn32DVCmAlUWj3ITyGAtRDsROw8ny1WdLlNorF4qV
         NW0ZjDBsSdo29mBaFhsOI1AYj68s0pI7hHyU+QWUIm7MNHdz6C+Pax4OXfzdxXLoWs6I
         ayQ5O4cZ4v/9SIm3u2fgyvvjMQ5X1BtRqtpCorr88PvXREzRnZJ2FkY5XH4z8C2CqbfL
         76dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638480; x=1797243280;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
        b=sveeDwv2gorvCePjMqdQT/I9nhLheYxVTHN2nom1W73uFJkZQkNliPcys5UXPPo7a4
         lxKfG76aOq90ZFsUgwzIXbtdHpL3AVN5tVpdmvW7G9ZihCODyXu95RCrC38W28sL/Hgx
         0TECM5Pv2YITcO9xhTe52g6WMWYOaz2B9AmFZnJgosEoTkvtD5xtWo3bJjHPt8N5WWWy
         Va3mh0VKnEFoK2lyIcddXRbFcTi7fLymSnGAGkg0Mc3AGC29NrKA1++3X12ALmaf2wxl
         a2Su6KgrJBYXSPDyqfwTMug9+qFQhXuYTbpFILVLbid+kV8KCP2IT7Ka7y6HS1JkdE5Z
         VBAQ==
X-Forwarded-Encrypted: i=1; AL+hErG80bS0+k1O84+mtQ+55UBbK26WNkHudNYZS2wpIvZPA4fZwzl88RBc43n3wHOpEO2ywqI+B67V+43L@vger.kernel.org
X-Gm-Message-State: APuU4Z/VaXj2CKvsdEtNR9Gj4qNmf/gZ48tw48tOJeN84NicpTJ2jX4L
	7RYGOSh15I3qOlJz2b6hdQAyLiT/KcL1G7cOzWZF+iW+APMJbrzZ85O9HJWpmY9l6aHusX4U9Mh
	TiZ6o6g3/QkQq3qngk3krBNsnz5vvdTdBBH4mqyKG22bUoWvDxH49JEIv1FYNNFLT
X-Gm-Gg: AZFdTZdYXCQ54ryeW4QnACG9BygXrN8uz3Dzo96ycNzjcuLus15GwpsCKpwphspSmQV
	pysQAD8RJiur8HihD1CCKPBO+yyHmGyshZa7ERVKwF3jzvTCxaoQUEVZfdRxDckt0HEPMNk7TgV
	IMhZ5Ci5KzSafw9CoTpBcIkWB0t2LAVN0GcmEM028JPpRyFaVW5NXErgltObJXVGoHcN42TV0so
	jrJAuPk+LMwCTlUbJKNggiJTCJzSdlr5N/6uIrGqRZoLDoAZMh6JJk2AyBMI/vyW8Uq5kkmnhi2
	JBKrKArqzp8EvTZDsBRRXnLMLs60pNQoG9dHoudoNZvTbCry/Loj40LLop1rh77wAKLyegfYFVx
	Qg8ISEEdK/cR27uBRDZKnTrUo6qZaYpoS92LscvbUVSQJIdb+RN5lt5G1NCORVSXMYV/olQ==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr112507681cf.3.1796638480526;
        Mon, 07 Dec 2026 02:14:40 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr112507461cf.3.1796638479912;
        Mon, 07 Dec 2026 02:14:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64dfe3sm410480966b.84.2026.12.07.02.14.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:14:39 -0800 (PST)
Message-ID: <b5afb78d-3b17-4cbc-887f-1cb85726885b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:14:37 +0100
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
Subject: Re: [PATCH] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
To: yzddmr6@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Melody Olvera <melody.olvera@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXxHe9Ra06P9sY
 HVJ93FZ/U5FyoyzI5qrIXfVq0R6nXfTu1Jf4zTtOR9L9R0Kv7qqmc2SpFRpbA46yz3gI+BEzsIO
 ih5qK+BXnrWSgmPsLt6MPKVsEkWsX4o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX/lo8MQXHg37W
 zpPQ/wu/zoj2rL6GwteifyII3eDV5kQynQod2uGGnwBdi922A+XSkhlYjbGkRfEwoEBcDy0SqKE
 jh0kL0fgq+n6/SxNmOKZ4FxIKjQq5vh2OJ8Bt7q4PUoRzqMs6buoeeVSHULGJsPnGxNUg6ImEw2
 L4TEJnoOoHPRowq7P6a/EeBFBei5LNBDS+XzVXx4gJjnP5rS5VL9GRU9Ottk5X/bk8YErI+K/TM
 y1XJD6b+ppymdapDNRSZygX2xx36jVjCWTy9kWro040/tHAloNek+FSdwgFJZwqJZ1iqKHVUSgi
 rEWeeCgOIhO8pZzYARjXl6MCp1Q3MQkBJoEZav9Xymw38ABLiAridM1ytsgqN5ybz7N5y1oNKcC
 PN3CBNGhECOeo/pVYt1agskElvihxDaCeX3T3Vuw6RS/kMZvyQEJuu4avyXec6w4wnGGr3YBdoa
 piGwjgHCJzN/6h13wiA==
X-Proofpoint-GUID: 0ThqqNR6TaEv3pZXpLNlcicFhwFCCh71
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b168711 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=6iOp1MbQIkTC1Dj65WIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 0ThqqNR6TaEv3pZXpLNlcicFhwFCCh71
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030

On 12/5/26 11:56 AM, Zhendong Liu via B4 Relay wrote:
> From: Zhendong Liu <yzddmr6@gmail.com>
> 
> The SM8750 TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, like SM8550, SM8650, X1E80100, Milos and Kaanapali,
> but the driver does not describe it, so "bias-pull-up = <2200>" silently
> falls back to the normal pull-up. sm8750-mtp.dts already asks for it on
> the QUP1 SE3 pins (gpio44/45).
> 
> The downstream SM8750 kernel writes the same bit for its "qcom,i2c_pull"
> pin property, and sets it on the SDA/SCL pins of the I2C-capable serial
> engines, gpio44/45 included.
> 
> With the bit described, a plain "bias-pull-up" also clears bit 13
> instead of leaving it as the boot firmware set it, as on the SoCs above.
> 
> Tested on a Xiaomi Pad 8 Pro with "bias-pull-up = <2200>" on gpio0/1
> (QUP2 SE0): pinconf-groups reads back "input bias pull up (2200 ohms)",
> so the bit is implemented and holds its value, and the devices on that
> bus and on two other buses set up the same way work. The electrical
> effect of the bit was not measured.
> 
> The missing field was found with the help of an AI coding assistant.
> 
> Fixes: afe9803e3b82 ("pinctrl: qcom: Add sm8750 pinctrl driver")
> Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
