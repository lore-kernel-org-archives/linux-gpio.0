Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826114;
	b=xrrqksr+z1VLrS+/RkUxjHFZ5yw7vNmR53xmTXN4bkw3YEJZ48DLPFdBLOsgRTg3o5ud
	 JmrExzMi+HCsu/1Lfl5rcZzSdLrqQ5laSf6FCii0JT/OYURT2Awt7ker/K5L9lYP7ws7M
	 aVNvFQUauFO6fH8tgljG0wRizx62zZp8kusc6uYqJ3779TB/jmy8wdsy8hAYBQ+LCs+Uj
	 5g0IPtn4ODB3i/7Bjp3moD4oUsO081amXIGZpPcH7bjOUAY2DDe0VD5qLX15cAwTbqAdS
	 v6ZbkpsPdQ7h5KQ4Si0E+8IReKHd8SQScGCCSjw/jrVMC6zNc2vJZobk5uKKvo3BfLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=;
	b=Rt9jyY5wDpOPxUpPtShMqI6kfTOEKwgDctz05Raa28IiAvchSWbpf6qNTXX/HWW/aoCI
	 aqLtI00n7taTpWywbT3Lsy8Oy7+VWEkPHEpSJ2i0eNBaBObdxwjkVsfP8uEwwX9P8N/z1
	 hmHk/3BvWu3/tAWx3CYKJBtpQSIPBrY1MgAnMnAAiTLwiv0lThH9buEhJg2/oWBQoJVSa
	 z492AebjovNMhOObywmA5SLd2pISIaUYn/uYzQ8yBzpgLhD5IRB5Sydlls85yAnWqJ1Ab
	 OMKIU3v8iIwgM2RTXHCF8IwWV1oLgh3EsZU3Foh1LtbItfj7N/HefMB/WkM/AqZGaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtCc+OdU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfTp5vCk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB38F606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB38F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtCc+OdU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfTp5vCk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSiX3665756
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=; b=NtCc+OdUT4g7QIQ/
	lV63TuV+amnfCuWtZ0VhMMg7/GugWhBepiICe6XOmKvmj91C3fTX4RlVd9YdOPB+
	1/9zOya/sgX0tDvWcRGNLTGdFjyUtDGCtDVKXFcTJHTG8su89e8NZljeJWjVmFBW
	XdJXXUq5QLzvdI3jB/MoGkOTjo0Nidr9PoTeDbfdrFu+jn128RkulJ88M/6gupec
	ZHB+enM7XKvFAxWBPUFi/tHBlSrpMbUGcqwxzYlfMx7+ihlruNzK1ipHxsDXcQm4
	B/70VjFtWZUHZjxqRTwVxgAmj9S1kme8wmE5cFDcsHPAtTAR/An5Fzg5pVigQ5MM
	9boJ7Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0k7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:21:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e5b2b411cso23418511cf.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826112; x=1797430912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=;
        b=IfTp5vCkJ8FXeF0KAWqkTFMHRZUZpU4NBAwNxY/CthfkRqfB8XI5fx9E0tzUsnR+iB
         hkjGOXTAm1iQFzhOCSjxpVj63yib1TbW4HIXj5wvj5wDIOcipwSLxNAtrXtS0DSjB6Hz
         RXLqj4NrS0dTWhWijvnTtA3hpt5qR0GU4GtQx4B8nO+WJ0uuGXRZnV7UVzeKq5RWCa6O
         8RmkTZJ24aJ05bDObaY8zENn4Btbrjx3LhhmY6SZSK69zSAgJIOmjDUJ7VVJ10a65Er0
         eoVba8ZC+9FOLT4EaRoXNfOIE9KWmbdj8EgpYR9RmxVaDqYAb6sDr+cOOxB8FfmA2IwT
         8H7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826112; x=1797430912;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lwoc3KjCJ9ltfsCud8qQngldVR+kJhi7I7iPOmsk1vk=;
        b=pUa6/0uyOf99TXFRDZHamSwOSoFmTWIL5VXv0wGxYWc+l/b8e8+Knfn1ped/XOZAUy
         XJlwohlorgMHb+rVZApp0i4pl6aoSUNTQVaFqmgGEjBIAQY6R8qGVuX1kas1yHCyNstM
         trMAIGxmhBzog8jCo3oOsIGsxJHFEtMAMj7mcHt4be8yEXHQqVonnRvV6ML2rUL/bnpQ
         2w5FKcK4IdL6duDGMnAtJ1ewprKx59yglsgHSvupMWYclI19ODhrSShg4wJNv1HKD4sW
         BZXmT96a8BjM6qljHB7+46TeVevQrc/OsjMeEkSJrNCMlMCIUAyPoLpesJ/+wnpkCbIW
         IVwg==
X-Forwarded-Encrypted: i=1; AL+hErHm/8LJP9ciyzihhhDDUgoJyN0/X+8wZ9fnKtWqbYgOZuEfFj3MFaFN1rqD+OzoAIGGP2QSD9owrvPL@vger.kernel.org
X-Gm-Message-State: APuU4Z86Qgp1vjifSIOtfAoToawTlhpY8fqBpId5rUNTgYvLThhUk03T
	XuNM9xtTx/UKTRaLE43uRHqRul1OpLREP+gPvQcdb1zgp6i9f54R+TBI1zWzR0/dlQ4wTTkWTCJ
	r9RxSbcDI77CKxKF2KnwDwo733ozy44jGkph+UqHQuHXA1IqrigSF0rBeu38zwRrH
X-Gm-Gg: AZFdTZdEPDJnBShjz5WUmU/ybxpFFi07j6fMmBhpB4+gJbB2qWlw9xRcQ1SdyWG05/C
	u2gLQW36wzp7ffwqEjLIHMZoLfIDjTtdtoR1/xr9fKye5aa1xBrTBUNMj6BwtHZPNSvf2N438t1
	kpMgL8M3G9C7kF3vihtsYEjyqCzb4wiGMN+4mJwzokhfT2y023x9hMv4VgPPs0dVSMvBCBm0Ngr
	P3HNWL+PT1FEmc0zn7c91m4TLfbKea2OwlXHLRGGvTSMxdZsph5/kasNdsvimr56w6lINY/0lrM
	P0VbJ0+XomK4GxYopR+lXElxbgULRw9f7RTGOhUHcaRTe3HjtXblJaOo47L69gdKb+aHWmEL6Wr
	gAt6aOorK1lR05WSrwSDCYoYoeOgiaP6/R2kOu0vB28nCCuPV1pyqsNSUMa8j/XCvz1PV8tOOWI
	kRHuMLfh71IefyW8cTFHAS6uvaRHm45VdSApPFhapQvykK78nyo5MWceQCNXOQdg==
X-Received: by 2002:a05:622a:2609:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e7da773c3mr38281831cf.67.1796826112108;
        Wed, 09 Dec 2026 06:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:2609:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e7da773c3mr38281221cf.67.1796826111487;
        Wed, 09 Dec 2026 06:21:51 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cf9aa0sm41396695e9.9.2026.12.09.06.21.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:21:50 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Gregory CLEMENT <gregory.clement@bootlin.com>,
        Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
        Alexandre Courbot <acourbot@nvidia.com>, Andrew Lunn <andrew@lunn.ch>,
        Rob Herring <robh@kernel.org>,
        Thierry Reding <thierry.reding@gmail.com>,
        Ralph Sennhauser <ralph.sennhauser@gmail.com>,
        Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/5] gpio: mvebu: resume, PREEMPT_RT and PWM fixes
Date: Wed,  9 Dec 2026 15:21:48 +0100
Message-ID: <179682610624.61659.1558309805086265395.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196400 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_Xy0ymFTXIcjEFXr7KoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 7x8qYPbS8sbwXsMmr5fW5Y8UA5p8_URI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX4ZFY3l+g6Uvn
 ViXCp7ZyYWECdJ/fi19gJJ2zaVlW926+wPRNQN+1nbdQodLTyCF602O7Y4xpMWkmpl9BiiZRnVR
 YQwinlmHFFflrwGZg/PHBdz+Hjo3jSFU8jA98G6UsGTJBVWZraoUtJNSCEpWRc1zuOY6L6DV9dF
 0zWLd/tqSsQbJmOnwbVqMsh1rK03BN2ul2KR3yRDpbmBFECA2UtxxWFsIkGfDq8V/o1Cuizjt3R
 4VZRo8fNThky9VrhRHdCLErZXywxIPeJLpiVg9tj41845Q+fZQhWN/ShyKqPFHGkKOmwiGTMaRT
 96xcCoQZqmwFUSbL5vJEmkSH8FKF7G20yHbKjY+v2YPKJS3XaRB7WR02XmQcmvRvFisH5SWYSCC
 NOumCsNHgAIsr5rLYpDp1Zo3/atE4VkctYWK7cjZA8HGeYL42u3YTZgdCe8WDrd76LJBtpdmGlu
 /vHMf6EE1sqU0sWiFUA==
X-Proofpoint-GUID: 7x8qYPbS8sbwXsMmr5fW5Y8UA5p8_URI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX3O/AFUvVf5L7
 Yv+XtFjhuHLKISZcuH4vy8yOvyjnkou6SXwuZ8KChgyfUViTu0QQxZn/lD8P44r4ti6AB21+TPI
 CWTvTPQMefpE8cV2G4y2lEOKx7rxCz4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054


On Sun, 06 Dec 2026 01:23:36 -0800, Rosen Penev wrote:
> Fixes for the irq mask restore on resume and for the PWM code.
> 
> Patch 1 extends commit
> 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()")
> to Armada 7K/8K. There the
> driver used the parent's syscon regmap, which has an ordinary spinlock,
> so the mask/unmask callbacks still slept under the raw gc->lock on
> PREEMPT_RT. The driver now maps the parent's range and uses its own
> raw-locked regmap.
> 
> [...]

Applied, thanks!

[1/5] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      https://git.kernel.org/brgl/c/8b666b6a7c6e70e22665ab082c5f7b1a15680def
[2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
      https://git.kernel.org/brgl/c/9615e6b160d0a9d9f826bb155795b101a4ebd897
[3/5] gpio: mvebu: don't re-mask irqs unmasked during early resume
      https://git.kernel.org/brgl/c/e0c5493e4b3963d56077859f1c3bfcf915a8f185
[4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
      https://git.kernel.org/brgl/c/5576f17a4cca87864ec975492e442e1636b7d743
[5/5] gpio: mvebu: report the PWM line's own enable bit
      https://git.kernel.org/brgl/c/7808026a0a3e5236f216e1cf41e665484632cf48

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
