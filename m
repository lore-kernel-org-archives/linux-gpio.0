Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342360;
	b=gQnoM7KATeL6FRARuWylyo4+5rwVSqsheeaZHGr3oZrZbIIAdlY3K63BTF6qxKaj7ReE
	 EffAzXkMI0xBzuHC1K4dAg4LyhHIECZawhCDg8Tcq3SnWmQa8JuENJ3q0vs2wJbnkEtcm
	 1abacOB9AWJkNBFuXe0dJGk5iC9W+S+Q6mK1MAs25dX+J5Rtrig3JH8oFPKNx3i0/N2kI
	 C6K91sA1cad1n5cZbbT8taREXIvUkieMYbKxTe7J/VASw7QZQ87mfH9cHgwE3lou0a1ge
	 kPZFqJF6K3vjc1TC8C6OwyHvaTMkGUEJ1IoqbRnzgOL3trdXEfY4nEhfi09iQO2tBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=;
	b=HwAiQ5AU2AVsJiw23qHeJ/QubRe8ORIrcc20chv3g8rehiNDhiLyFJ4MjDIwc2TisAGo
	 4UeBpThL0RRoFJ8XrbfBfiagUaaOUx39n0GWfpMWkrxQHs3aeGTr3jRlrYAYK/VvUAbrC
	 B7hDUNjSG+BNgX5dWuP+1z6gryCM77g3AoeSfXh/LiI2Hbfrrq6p7z9Kkc9z+qFxFwAyt
	 1Z6N9Roz4XIv2qr+CBRoIuA1XMSotwEUW9AfNfA1GXBulJ+8+n1Ej7/aapks1AwMgSnFH
	 y7yapafIgkqDYWm0AVT4+X5m/zM6zfVyeOhrqB9+YSyUruP5PW9h2f4HCYC3PeNXlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOhuNszb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QaphsYiV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F199606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F199606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOhuNszb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QaphsYiV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Y6m1263461
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:45:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=; b=lOhuNszbyu0HoonQ
	vkQ4RORdNF3ifZmV5CvzZmPgwJRNkekJlntgzLJncKEqxl5yBsnQyWsclf9+pHZe
	56ri7EQafJPBDtSYVbXKZCOdKxggK20utdJV2jUIZQa/IDc+tA+kSdGRjZU3iq51
	EAAznQyRCaUSj7Bt59nDGYmyrpw83xTETIDkGuXgewDypjloNUjwIOzbHlxJp36I
	4eRUhBHIRQMRoYWfDpgQLkTSnIcwXWfVYgeTJ3XRwAWTgoC7EHJLY9l39h+SBhWG
	eceApJZ0ytLnHK6jIAi+I9ZXfQxVqx611NzgbAhG5zf7QivbUFGvvshNXeGCD/Sa
	YMHgBw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf331y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:45:59 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so464479241.2
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 05:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342358; x=1797947158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=;
        b=QaphsYiVcDgkPEvXO5ZSkOnLwA9rZ7m/GrCAisHkiRMHTOvMkEFLeNBJ6NO8tpNdYP
         5H8G6aWXhlS+0yNZbyw6fMcL05u+NTysD/iE3CQz4oGoZQa0fR6WDl5ZXAvRnpB6iOPQ
         OBN/w4Pz1b5Rtfvy0nZUzw2plAX9G8c6xJhk0ZKdOm4giUp0moa4N07M64crKOK9yQdp
         49JOyqu+gr65xnIr7ytDDj6DIb51hRjk8ON/bOx+JdBX+3AkbF+iOJRwcs/TxfNmodEh
         oWbQdA9RO4AMCLLs47JGBRJ2/GFB7ARZ1ve03azQybmT57263hMLoJeABLUV0nRpilrb
         xLNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342358; x=1797947158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TAAmJVvkZtjA5KHST7GNmYDk4/OQjlLZvxM0dn+7+14=;
        b=YTRkFIeO1EMNybOknxpsVU2jwBnGWpWPPHz/eyyexxI4nhqYbgzdJwqd9fhRDAlNwJ
         6Rs7LrPhW1nav23oZGTxWGnT5ThrV6tac9LofaMx6TJYwwWfLQO+TvFIO7wU+OQ9PwXf
         EnbBFIKXiIl/BUOzOFu3+IxLw2hZMTs1dl9gzRqd2o7amDo8eLMcjsLvxOcJps1ynlMs
         uC7AkXfYTeXQ8EtF4LhNqTBd/QbCDB8VJ7Zo6KyHGkOSzVi3K8BKDiARx11+pYGbX9Y3
         db9/Mddl9c2ghnUuq64662W+tn9g4PVderILmXQ0TZbLfWIDREcppnfNDhfbTkAXdGpL
         R92A==
X-Gm-Message-State: AB4q+uEV+eq+M8rWOU1cz6oGJJ1q0xDGVw71jBXEFzcDXGmzdZyLoXnt
	BEjFIhDcqcS5ukEXM/8XeFXeTJ58wAwAM46ZVYeYCk3mxw/yG5vVjpUU9B1h8Y7hLvTBxskO/nv
	Ab/yPMhITF4XwNy/XK+gJ5mvShcc6rPjDZHbtu4iTABVUoE2CNB5LCb5DV4Nb34Qq
X-Gm-Gg: AZFdTZfnt6L81lswgNcnaM89prbiIx7bPGxO1Jt6P6MUI248YONStyTRNXgIJ2iZYg+
	fPjyVYqHFSjj8XTBO2Ki/+UwL07CkLuSkWW8axlDS+LxTQDjHjg5m/4qiGzEESRrni5dNku5JdA
	cbL0DBg7CfVi0lVfnDBmZ0U49PrpEDt2CYVrTIh1OCdzr6zYFF0iMr27d7el2ZAAyC5IkOa/7ph
	3hsFQz3yU0mtixd6oBagmnnYB7ZLKaU4mcwoD5zjDczef3CJRyvJPlyH5gCykZIb//a5GYKWhh6
	aBqgnsmwEWOEswIWqih6qU6ugStImDWRpx3/+qv2sTfV9xHdxwYyBGjeHXf2FzHIZ4rBK4HnnwK
	UBKMUIIaJS2LWhfi34giFkWHtzaRJHTXtXccFpRIiKF3jLze11DT5pm0X6u6s158jRcl10ENmrr
	ldCAu0/A7avjqDmbexBIyVTgerTWbnFeIi/wZsNkAX2CfsxDgNqG/ED+BaSlNTEHFVkiXA90vY
X-Received: by 2002:a05:6102:510b:b0:7db:28b6:e598 with SMTP id ada2fe7eead31-7dbbf360759mr767002137.24.1797342358179;
        Tue, 15 Dec 2026 05:45:58 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7db:28b6:e598 with SMTP id ada2fe7eead31-7dbbf360759mr766976137.24.1797342357640;
        Tue, 15 Dec 2026 05:45:57 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295279sm3398658f8f.50.2026.12.15.05.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:45:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
        Kent Gibson <warthog618@gmail.com>,
        Alexander Shiyan <shc_work@mail.ru>,
        Alexandre Courbot <acourbot@nvidia.com>,
        Andrew Jeffery <andrew@aj.id.au>,
        Russell King <rmk+kernel@armlinux.org.uk>,
        =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cormier <jcormier@criticallink.com>,
        Andy Shevchenko <andy.shevchenko@gmail.com>,
        Jerome Neanne <jneanne@baylibre.com>,
        William Breathitt Gray <wbg@kernel.org>,
        Michael Walle <mwalle@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] gpiolib: don't pass -ENOTSUPP to user-space and don't warn on no .gpio_direction()
Date: Tue, 15 Dec 2026 14:45:54 +0100
Message-ID: <179734234382.46550.2871547340583462249.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
References: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214497 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=I8Fv_mLV_2_p1mUx1IsA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: WdvgQvgx5vfRmHr-RplMI_EtIUaUruhW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX8aHAHK55ITLw
 E4MPaVTDJoxNYwO1qc5C5yjCXJs2twFpB/zOa0688qajIez3u8myLwVHzXAKVQFTGMfz7Rpchtp
 KmfbogWcNFZyzJsScDZkGBpdyI8SmSWtbHYWsU4QORX9hGnVv5xGvtI0BwXRe8hz6Kpbi+ZUt+V
 CaMqawBELNige1ij3GN7xDHobtoEVNQwMUBL8EQ6K798sNioMyrUQ2m4pwDOvzxPMpiMRoyteF1
 GIrMmf/CKOryzTMf7vAPjl1FcBAkrV4RjOsh8ONSQ4CISEb5k7daKsjn2q+d+QuoyFh0iRg6OGn
 xyqgCghPNKR+EPqW1VJU1MJOlyMyK6MQft6eRMO3TOBFBFp38LwXp1Ao+BoekmXEK4bNh3LfAok
 J+TUXuLlgmEzsbKm4y3W3nodtGa//Ujid+ZqF2quUqh9mp61M+INKvCNcxW4+Ygu3j0vTOfl+4h
 1F8QSZuK5URIai1ESbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX496zpZwPtspd
 L+Fl2vkQnPSR+QgFbjb2XBEBOWWcukN46O4V1DWthryJGtDq3ZsZVKohdpGpsts6FGUt7ODR7Vh
 UwC3OAP+8QtS0cna7DO/yqMWkLi14H0=
X-Proofpoint-ORIG-GUID: WdvgQvgx5vfRmHr-RplMI_EtIUaUruhW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054


On Fri, 11 Dec 2026 11:14:08 +0100, Bartosz Golaszewski wrote:
> 


Applied, thanks!

[1/2] gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
      https://git.kernel.org/brgl/c/3dd6e974f19ac5b5503fb990daca848e2d9320af
[2/2] Revert "gpiolib: remove redundant callback check"
      https://git.kernel.org/brgl/c/e57842b1326c864a0d91c6bc8531496e8b70d948

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
