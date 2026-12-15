Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341646;
	b=5n6flBIN8efTUrdQ7DFU9y+BBFy28/KyjpGZQ1Sr5Cr1Eg+GymWZB//c153aC6IBM2N/
	 zakgEb4ErrqjsoqTL+OnUdoESSXxi/x8HrWCjMucx8YT+wE5XLUpOZ6qJenqVTZPhukMs
	 rPBW0bcZeE/nk6I1+gAMjsylKO4D0a0Gh5JU2m/RH2lnh+FQkzyDI8d6fYmRnzsCndzEc
	 OFctbisUZ2Af2r4BnHVDnwn3emN+A1Kbw/zbxfhvBLGz0qc8tsxKQfc5e+iMBOaiyZyw2
	 GdPMvUYPr9mSx9uX/qhF2q5lwU9eB64OPcvEwCFOd1T9Rymi3ImuhthEGLm3dotLlIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
	b=2807LYqD5jXkASylmSfEpzl/d/3T4EG+ORz0mbgRnnGbXPqEB2P7JStPz+duRt29OTBs
	 L2tNVA+w7nJwz07VFNh8IXHdyTw3rz9/yKp/kEAXL2r1AlWkSZ14bj/DzjI8q5yQzgjs5
	 omqMwU0s+09cFH0dX1Y0TbMRDrz/L1qxw2nrF09bl/S5q/dInHtPKrhuDs/IpblLhPy5N
	 9EPG7k7YDkznDxkB0F6LpiO/Bci8bRbAjk+kQD9vI603MoIwy7m8IQcT2jyxZFGFF2Zzd
	 odojPZn53OcdEslNY70qFWPHrJt5E+CisMnoVVfZcnfx2KDQq49ebTV6lnAiEQP1T9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF6UC9JZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47BE606A32F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF6UC9JZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Xt1866911
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:34:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=; b=FvQLU5naPVDXoHKd
	3OB4IIKTOl1CBZHt7dd+KDA6IfPq1Y/9ru8aUdkSNyAr20om2q8v3ZiOmB9FvxNF
	q3jGIE9rWbKNjGiAAbfQha64e6iT4eW3Zc72w3WBoDzHDlvOtUzvMw+K0rhjnlgw
	JVmrronVhzMvKy2UNL61kJCmWkhQZw45kxnuzOARtIIwPqESiB5QggZhiqAFil+R
	7ajgpYh27iDcodIajl0mlcABUd5N8mpmYfLWM+GW4XgNvOq+5vRFVkqZVScNJrQd
	2iO5lbYFMq8iFp+kaoSHtQMFP7HKJDJDEZRxeCz+ppVjcKDSCFMM/ecuc4Hyvc4o
	T1CrnQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a2qp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so58522137.2
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341644; x=1797946444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=kF6UC9JZAL7Pc0ZR5mhiurojmEYwWgrHUX5FxeMcKBabBjrA4yAAarYFBDRirDCrZm
         45TddnXBvVL6v6byb0UkhThrWM1TiqwAhHgIFJUWIhE6Qgs2OyP/K1T1sjlrro2Z+ecA
         nttcIRf5lz5GHosRtbCOtFpO95mHEulke3uwofT+Qr0uqfIwzVZTVcofdfGZHUxtg4xx
         6SBn85ad31PTHWTonNoOrcHmn6G9O8uub2eVkea97tzjiNmQlxCQrV6QOB13EqPBy7nI
         xORTElVtZuiSv20NxUe5wMVFZ0tntg7BaPZjGWP6CFteknEZWOsCuV9R9k0WEtCgFXgY
         WFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341644; x=1797946444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=HQ4+Iz7bBStAFDt8d2nE/c2yCBvnSEJW9zpUTUFYDY3daXFO/1gbquNFwjolBxKzXW
         bFQHDjCCwdVPCmml/G5JguxGEkbvugItJsjLuOIwjtU/U+fdxBRBgcV7OBLpEkV9bvWg
         fjv6Ip42ZdFp4hE/lm4t5nvkKs5iF7Vmv4AGmPiywOtZ7nmxpWqSUfPlvwdD+jC8snQm
         9eTA6ClcwWTFAnvKON+tNa0zE4hFjoCy19WYaeIUhRs54MDAt0C300rD1J6EyhsJFrSb
         kVL+1WUb4esbsexOpLZOfl4PhQFv2ZEPR65O4X247xWKsI8iv59ON99CLgYEvtKYFD7z
         4Rlg==
X-Forwarded-Encrypted: i=1; AL+hErF/k4PSn5M8f3GvmPIHY1SFaKsHkkrmqSP2SO0Us7bZ2ppSYHnKTAHuAZgDdmcGBZWjVM7hk5SYMvkq@vger.kernel.org
X-Gm-Message-State: AB4q+uGsuyozvp2B+rEuwEC9zub9zsEFfRRGCcDs4Mm09ec8I76sYgZn
	tOYM8SV7H5qi6V8Q/9mIdFpZcn6DdIsY3TBsuIWdruE9o/KIcezQT/WJrrma0c7zL9n7WCIvDL9
	BzZK5lM74P7bLT0cPxIih3VUgR4LFWKAE7T/AdRI8m6FQ9hzADt6+RQr1O8tNVVx9
X-Gm-Gg: AZFdTZepikWXegcMDorJ2g19c4sjp8nm4h1QlpuySrKWIYRHgq15e5VT7Ecilx5KmQH
	AfDYd3qAR+v9tcoJxsSxeLm55hM24N5QTB2vYmuXTeVt1ShdgWQJh3RdyLf3zffywNjQnrBGIqi
	TbSUO7IIJd0uD3xw2IgVW+rwofghlaYwCAd1KocaVy6UQTOE838XVfQSdoq4PBh21lu47umsxWZ
	lgIzHsrNeTRbltKLRbfgDjJfUeR752TaRvm3UYeddV35JrbxheXMPXnHVPods70w7mCLMvGpNs8
	IDq8/MteC+RBwRO6POqLkXCA7Mij3A0Cq/wYqETJqeELPQYIaU1Q+whuSLMJF5p+PR8CrPIgUji
	xSOruPHHVitzQTAqvks/LaqXTj6CvTozG2ESS7+FwWrRI3WYAwKrEFH5ttp7fWjSnHvQZLGiANm
	xYUvvemG0k9BTCoe0E6Q9hc8uBRc/RDGFHsV5OkHN5V6fzk6Wb3O5MnTQOfGOaA/Uqf197dfee
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645216137.0.1797341643809;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645199137.0.1797341643337;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm86254805e9.10.2026.12.15.05.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, "Software, Inc" <source@mvista.com>,
        Alex Marginean <alexandru.marginean@nxp.com>,
        Andrew Lunn <andrew@lunn.ch>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Arnd Bergmann <arnd@arndb.de>, Asmaa Mnebhi <asmaa@nvidia.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Breathitt Gray <vilhelm.gray@gmail.com>,
        Grygorii Strashko <grygorii.strashko@ti.com>,
        Jan Kotas <jank@cadence.com>, Janusz Krzysztofik <jmkrzyszt@gmail.com>,
        Jason Cooper <jason@lakedaemon.net>,
        Jianqun Xu <jay.xu@rock-chips.com>, Keerthy <j-keerthy@ti.com>,
        Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
        Linus Walleij <linusw@kernel.org>, linux-acpi@vger.kernel.org,
        linux-gpio@vger.kernel.org, Mary Strodl <mstrodl@csh.rit.edu>,
        Mathias Nyman <mathias.nyman@linux.intel.com>,
        Michael Walle <michael@walle.cc>, Mika Westerberg <westeri@kernel.org>,
        Peter Korsgaard <jacmet@sunsite.dk>, Rosen Penev <rosenp@gmail.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Song Hui <hui.song_1@nxp.com>,
        Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
        William Breathitt Gray <wbg@kernel.org>
Subject: Re: (subset) [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer, and IRQ teardown bugs
Date: Tue, 15 Dec 2026 14:34:00 +0100
Message-ID: <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4STHecxVSBY9
 X8w+6TRa7F1kb1Nwma8PWqQp4QzIMCBAoINGqeYOYa9u7KN74Q6Vo3d5u4BvmgQwQP687FlZW3F
 8SunPRTD2g/tbPGqFtIf37lAWvOwze7RtR4CqGC0g86cFSJ6lbY8JoChNADMoTAvRgSRv53pm0h
 seaJ1xXLID0Rjs3Rmth/YlAsTyQcxM3DR8cDQOQUSfI3bdnFs6QZfZVzrOUVvVIsmS0jw3PvRyC
 5y4SBguxdm0uMuaHneGX29ag8OQde7PTrjEe55zsT1UyYqhDvnlucrWbzNviFC0F+1SmnhRowbn
 TceJ4dB4R1W+EVbhuyuAn3VP8918RVvFsG0oX9ZBdq+30jNOCC8Ql4AeraHLOAjdq+L76AecEsz
 KyaMdEmVSTWpjHXIE2BdxE/04XcEmzbvNWY8Hd0+p5uEHzz7tmzzJZL3fHQWNMqMxcnZEaKwgz6
 X5xqrBcuiDCEVGHENgw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2141cc cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VUSkN_GpySbFFxuhOp4A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1yrGB5twNmhm
 aF6UqXfCWoODem1hE+cqa0ZmFKCLArruLN9+ye43mV/MO/1BePnA4tXwhv6rYa1xrMCHkMCiSlh
 9yFBfHV9dyKxQcT4hgHACI7O1jb5858=
X-Proofpoint-ORIG-GUID: rChCOqUf-JGUAPzazrgKcvfbN3u2Yh9a
X-Proofpoint-GUID: rChCOqUf-JGUAPzazrgKcvfbN3u2Yh9a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053


On Sun, 13 Dec 2026 16:40:27 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
> bank-count validation in davinci, gpio_device refcounting in
> gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
> rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
> in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
> mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.
> 
> [...]

I'm queuing the ones that were reviewed and cleared sashiko. I'll let you
address remaining clanker comments in a follow-up or just respond to sashiko
emails if they're bogus.

[1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      https://git.kernel.org/brgl/c/05a86b7a2153f94da495e48f5c57fa67c8a0039a
[2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      https://git.kernel.org/brgl/c/e0559bc121228b6b7265cbf0a7749589cbe2b6b6
[4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      https://git.kernel.org/brgl/c/fac1f0836597cb01e19d061df455af23b647429d
[5/9] gpiolib: Avoid undersized array bitmap in set fastpath
      https://git.kernel.org/brgl/c/90c87ac3faf17ce336bc6cde1da63409877113a3
[8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      https://git.kernel.org/brgl/c/5d46fbd62334e90251ba94cde5c0032f06f6750c
[9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      https://git.kernel.org/brgl/c/9c028d8718fce795bfb9299bb040179a8b135af5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
