Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651040;
	b=zjenp2l4RanAUc45kQKRU8q64Nmg0fRi4Vj4dNcj75146x7jwGEe984iDItVX2KMrSA1
	 q6uYC8pUWQQ4wXWw2sE9famCqBb0aT8JMhUqtVQDXprZKwJCfPuhaE5YjcLZctHg9dbuu
	 4fs3r8xD1ggA9KNQysALzvrzrcMikvfCOQO/K+GiB3qJ5tC/wncm6/uHNJumqt1crnsTB
	 l8uB74EJZnIokuF1xDow8y2h5KsEcJi+xyAF93Qqc1D4qHfQEBe9KYarYl1jSpGZlrEJB
	 FQl6HG/U1svbkPV1SAzHhj/EG9uUCqmvsaFaFq5OsiXPQzNpJjxGh7wNDMeleL8XtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
	b=wbDiL7ikWWKphPBW1aAOdjBTE82mW0zJOlwPcBI18nDuky6CBA99x7ts80PcX+SG/J3H
	 FT3LOKz0WHaeHLQznV+kEMu/f8ux226HAtGSNt5DIM/dPPsBEtWAaNdR9gi4NUoZLOaOl
	 wQJMv+4fyaqpVKdOxuN2IhW2mGQeMYD4R37ofF885JKBeTbLq5sScxAzit+hi7Sh9wqi1
	 KOM1/aLxRgC+bJoxSFe7Q0eoQF9i+2OJnderiUX5xaMLLQogmnlIOCrCc+CI4IHcHciD6
	 vjRyrMDgfW/NMeTx7oO9hoJ98NjReXdzf3X8KSrlDVmkow471Q/Z8XSb1NSguHKDd+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U/CeXGLd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpfcLyCe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685DD606A689
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 13:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685DD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U/CeXGLd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpfcLyCe
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ1qR070821
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 13:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=; b=U/CeXGLdUslXW2ct
	UEGFPR17xK7po94jcPwx0k4gd61r87SlsWhyTuHB/f2/xyP5dN8+mpAa3XOlFdXR
	2her/aE7bq2aBZpUEDWrxAZHNwJB4EJjPJr/icuy51nTvAIvOA/oYT3a9vW6NsSj
	UC3tPlhhxalcmeN2+sHDqboYs4XNFjG3E7XQPacTkM2QMQrtmbnFZEsrYk983Zs1
	zHGMBgHDbXxjx3MnNTzersZ2N8tIYVTlxJ5zcmwYHqpxVjvu5qw5EQAbXtM4b2pR
	nY0UdQ9rZ7gbjDjHE4dRggg2/mXV/rhNk/MQE3xKwLuBtVmBWrySFHyGqOpkxtWQ
	ndF+wg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8h1gj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 13:43:58 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db1419baffso951461137.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 05:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796651038; x=1797255838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
        b=SpfcLyCeh/xvUREmvGhQ6xnk32rFiJnyv9rZPXcDJPK+Luuw/n1CkEUfe/2me5Tsua
         T//pJE0OsILAHz/dIoT37tmjWollxGPqfcR4WNUjAOFyzNnvzdfiB6JvHqUm2cipkY6i
         xqvXskF/NPGfoVswbTiZNDT3Iz3zHKx0CnpbxlucqK+rfJXY/wY3cVA1BgKDD4YSY9+4
         XVZPBNYBQiXR1nq9gugPQnAH1e98qmh/vg+pLf8HSkbenHFysZW0l8d7eFb4q9o6Q4fj
         iYE97+ujlVxNck/kepHH1eU/pFfg86YY9EXVy0FCpKU5SFMxmja2AawHK6K+fwiwCTyC
         QmwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651038; x=1797255838;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
        b=OiXDiXk0mJt66NwcTYrl+smgryk0HJm8AklO37URLpppXGBxMnjsTQ1h9YhQwAZSoF
         4azMpL4qCqZkyY+EQ8UNWSflNAGsH5h6m8/e6TTt3g1vXK4dq7GnuAbaIXE6Z/LGS/Bi
         XAIHqkRvs9bVkEkvTblBUx2vIx6ggw10qDSEuwt9kBI6I5L9jgnnwOHDW4AbOrjBaFm0
         OfUcZKjDo0FL9liD28PRp5s26rcJaOawKoFVtvzrMUhJ1f5DLw1uET3B6p7o/VSSH3By
         Usxe2B/8s4P1ygC4Dx5406Y+TdY+YPwHgWykEnCjLzPL6bq0ohZFMfcj7+/dnCDlMKNe
         sXeg==
X-Forwarded-Encrypted: i=1; AL+hErHO0z2IXJ8x2GpXTTjRahccVjcnmya1r0mlFovJ5KEQIaiTZkMhGzMn9rh2gYM+di+NytDTB0/jogAn@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ct5zHegrf/ONu9JehxPddhw835ec54tdvgUkrZpvCDQ3JmFu
	xGEnwmznSryQikVCkjTDMqefUfXTBuDl6f26lMR9lagMZSlkyhOB5Oj1UoxF7c8ilGaaaVwTaD0
	z3spT9u3p8QtSO7UvmMabXyQhdiltQJ1SiI8BcwWHa+caQOFArzJyYw+v+UA+sg6r
X-Gm-Gg: AZFdTZdP9ViftY2+yAqhQshkwBSb9+l5MqSe9is4GcrJm9atO2Bal2o/TL+g67Y2Pze
	r9ASDlASFhfgYnIZojqekB8KfmFKPnOzshyUwhVUx+a/JGPkMU2fV2cOwNKatpqAE/N3BtRCgjH
	Lgo5j2hgdLLLaLw/xgNJNayf31ukViIm7hi9WHiogilcgSUrPPpOQK88F2i7Se/rLHwfZ04EBD1
	Y1HEkVNNDx6Yq9ZWuuomObJecSwcyyJLvdzTzOiYWtUH7YYXrLYp6A+GWyJZm21sxZQBuWBUNwS
	Bnx7YYwd8b0AIVK09ek8Ur6DrOKRzBO3sGx4dGiyQf4anvanKBqV9tbZifcxZ7QnplB97kYB5xr
	Tg9OGR9vHJo31sDURLhgn8cJa8Cuo3YlxEaBQdcnt6LgH+Mqv1NI8hllCODsZxehacHBZ7sAab+
	09H5iqdngKn3GdVa7IJmNZSSVu9ZBx4FcXPD4bZhi92x15hX1U/sDUX1JkGf5uRA==
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8828723137.13.1796651037570;
        Mon, 07 Dec 2026 05:43:57 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8828703137.13.1796651037122;
        Mon, 07 Dec 2026 05:43:57 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm24509880f8f.45.2026.12.07.05.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:43:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Zhendong Liu <yzddmr6@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Melody Olvera <melody.olvera@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
Date: Mon,  7 Dec 2026 14:43:54 +0100
Message-ID: <179665103192.68059.15452818632117681422.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
References: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXy4D5Eyz5Wb6v
 VHtzxHhRaNZhybDPT5qaqrAhsjsh3QZOg7oI/Q0U02tqOwq4LjDN3sN8zRBYlumkwsDfhwHrWbQ
 vk0s1BN2dYefhhL309kfXijx6WXA4G4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX1hj2Evsi/BGf
 tHKGhCs+5TXz953V+o3ztyxUFpX3UwlWBbXBC+AqamPvacH1IunJ1MAd6m3kgoanpt0YZps+V0g
 dpQWU6cm7bVSA0pWXhUvAZKNe3JBk4xKVKVvJYDDcrNrgBFjzXkZIAfjycTMxWRL0j+i0g3r+Dd
 T6vSQfJ0Q5hP4/AgQcu3Og6cvn+/sDfUzDsmN+eBFAerIf1zpsND1shOhqnfvzRswCM42n6U9hG
 fRIvEPs5/xpSifB8V5nJr4dJRFvFi/CV3HBZBpt9uMXbSmpBMzOwn1k/lfmBX6HXVcfUzhEO1m+
 jBNt5/T/fEnJaUT+VgRl+Hbq5CYsJG10q/oIrgR1hvavrBuPrR/SHbAf/LldCMBf0ozIpVRlOaR
 wpVybU4MKdvcrNWWpcywHS1GfZFYPF87416hBM6VgxBt8kg3sCR3jCdgj2XDenirzWaLVOW3fHA
 xr7jgM2BEZFzttinIaA==
X-Proofpoint-GUID: zfy3J047I4xO7DFuQI-KIIxCINumaZbX
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16b81e cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=tqHlmtHY2VAmLO1RjfMA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: zfy3J047I4xO7DFuQI-KIIxCINumaZbX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070044


On Sat, 05 Dec 2026 18:56:16 +0800, Zhendong Liu wrote:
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
> [...]

Applied, thanks!

[1/1] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
      https://git.kernel.org/brgl/c/88518457ca9a2d306ecc71135b1789833b02e0aa

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
