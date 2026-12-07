Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638815;
	b=24NutxJ55bbZgXcwTWmGm3MxNQVhHGfRhUGw2nTYgro28jbxO5/oMsvz2xuE3qPcb5AM
	 VnGdeLal2VjlhVfIgugAzP94dYc1AM5wB3J/EIFUIc9+L4/v/yHjbMqK2lctJv+YDJW+a
	 Xhzh4+rWgrjiwfGKrAl1FOPoK0zdHdsYaDbRthQICnNAo7wPeFBTjpifKc2y5NYkwQlMD
	 nU8gIQIJ/wpGu3VCPcTMWsx4GDfPDRwiQFAyRXTppjV0esOoIeYIBZr/t6bNGnddNUrxi
	 kw7dYzeB9/GBTje4P1PKNyg9ZOLNVOOdH0PcSsNI+iSMZUm9b0PPN7Atk8fR/ExIVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
	b=pXL6ioBfpEhdS/C8vlsPsiDtd11jybebxZWhpI2ZyqDx2PTWdkByPVOFYavLMyppec+A
	 EN5u3zMWGG7R38wQvh+78GAdGB8Ry7UiHWYB4OV5eTXxxrOfY0v4VrB4CRHVgRmmoWfd2
	 0W2K6zjKDCMxyGpvXP98TRgiyEhTuA0IgTC26ldK4Ehc1q+0lRSHrMVbpsuAxHbSRWBfV
	 zLYYzMXR0OllWkgGZfxQfOBlRlvJQ5F0YpYytKIjpvqAviJy8lCeEhCvG7lZ2MNHXi7Pq
	 gBm6inuhul1WCZgZOBdGVKyWiS8etFUrU4cLrdwp/9qsCOEqeNiu0KRvZ6scHiAiBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNrPq4Hb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLsQUJzB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA88A606A321
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 10:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA88A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNrPq4Hb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLsQUJzB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1Ti904300
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 10:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=; b=mNrPq4HbCoYpwvxN
	jPQC6+nw1LLuWNytxeAx1RL+NbwdoCIx4sqTKdtDcIMXabRMUH/lnZMM3N6IVNuc
	1scwGXyPhxG4eykPf6VWLpDyQmdzZHm2oY/yZAiTeqYwr4v64JAHMpsIDfAEpKr1
	zkZqy8MvJWdbSF2zYkeb13k6+E+oBAaqGuoJ+4c6AZOHI1l8eTg84YzvbU6Dmjcc
	ldDwDV0bHEaITRwLlrJ1S6VesJMue1njhLv15AR850xdilwXZA8J8kCT7vvGX1QK
	a2ERap/5d0VTUlbIU1/rBW0kCiGc+azZUPxkBgqGTMWoqfCuLjGLPl1jsCZlIhxQ
	lyprMg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy040-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 10:20:13 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db1419baffso829632137.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 02:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638813; x=1797243613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
        b=BLsQUJzBsZtJiVlN2iBokoaLSWprGGy5andnYAdDwXikwa4ogpskCrdJhwAS9gaNdG
         kE8ptuEFEOToVpovqXyh/I3hPNJuYwxs0GYO4L53f9sM+sm7TzFnOLIQMFdE9z4suF8j
         ZVn6rG2xWt8MAx9pDSIKybsiUeQ2xqAjFF64Wh3k8KLyMe+risry7fMr7n2TaZrPC+nv
         HOLNzTE+w29gnIRdfZ7lFjQ0nxHAHg7nAXKdYYLOV6oIt8dtDyeA3zAmLRaPPuDJl4Ps
         ACimN9bHNtsdJ/6HG3WFNUU373Y1RHBVBhsvYl/0LsIODNNZqncPGU37wQOIa42PADip
         dzFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638813; x=1797243613;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
        b=Lb/CP9rQWExucgLnRpLoNv76k9KL4TXnKIe3B1jRhbPs6KXFewQ59IIAJiZJJcUV6l
         4UJtRVzyutaRV6H7e13m1AZg9z32Kv19kJZy9DYOYoN0VUWZEzAL3wAbjoH4SFM/5wCy
         Ad1xYDkAcrSqvqTGMPrEdX0DUShqZacGwlq7o5iA/O0fihIpatSamUh5cqrIratI56FX
         9y2OI19xqxp7JCQ1qdKutIc5795cEJXdzAO5h4f53QuBP+bC1TkKa76IpXI17tLwei0T
         /gf4KZYg+UZ4plBSG0N1QRKzk2XyiSkW0XgW8LWdMNnYYSexJCXfZ8XdLbZR5TEFmKTZ
         x/5g==
X-Forwarded-Encrypted: i=1; AL+hErFFVCF13OTNeDFW8A64RvlYd1kqTIGME249W/oWDXGb+6pPZlF4taI4XOemNCwgeRTVm+THxYM0h2Fd@vger.kernel.org
X-Gm-Message-State: AB4q+uGgckJvPbdqs2NZY8nn8rSRpHeqfUn5bJ7OgKuw+nxiYZnoJW++
	kUQjvO9DAuoc+j/cCkxqpi6tPNa5pEyARK9PuKDgrT6cZBM07O5mtnZ5lqbsUTOh54aHZacb/SI
	QH1Qe3KhOz6EL2x+Lbz+g8+KKBV70qGMsCYB9aCpZO8unMhDGBXRE3YJbxLx5TKN0
X-Gm-Gg: AZFdTZf8VygW3iRPP2XEKPgZFYiJdRjNKoy/mKgqoaK2eLHuukqwlj20eOtd+TU0khh
	Mq9WypX1hNBWnFlawBK090o4ciKyqWnG58T0fCjXqOy3vq277ZqoD/BWSdpLOkS2zr6DT4hCl9U
	OxxCrmhCATq+9XX9GERxFJZ2ETs7VA/fsRzqg00P3xXV2L880Z3QuV2I8olReRZ2IpGy5WyuDpT
	qnwdlq2o4/MtcYSxMQoIk+MbDMPsFWBTTTpI7YlrptmgxPGb3eG7aowTwq4blk88qYe6YUgaKXd
	hDkf/CipgYUfqlQhisosDnlmEMR4mN0MpRrseY9f5nRkQKJMHe6ZQFuZ7UO+kjhdKrvXJZYFqEf
	c/MMDdF4iBB2ozlPDrj/rFONbiGI9KeyKDTlTpgEwfOorul2DqArGta7LIDWeKSBz9kun1Hjb+6
	iC
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db0d7cd8fcmr3179333137.5.1796638813031;
        Mon, 07 Dec 2026 02:20:13 -0800 (PST)
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db0d7cd8fcmr3179302137.5.1796638812511;
        Mon, 07 Dec 2026 02:20:12 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm24139432f8f.37.2026.12.07.02.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:20:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Suraj Sonawane <surajsonawane0215@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c
Date: Mon,  7 Dec 2026 11:20:08 +0100
Message-ID: <179663880693.34910.4697438194559043897.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261122173449.21009-1-surajsonawane0215@gmail.com>
References: <20261122173449.21009-1-surajsonawane0215@gmail.com>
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
X-Proofpoint-GUID: -jGO0KDpP7X8-Wqf5qTiulOgJRZvPqzC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXyw3MEQ33jh/B
 gGjHbvlIdeUWsCNNsDe/zykTvfdwIHmn2Z6S5BmOA7r8N+sklATgENAXxmg8Pmq8b7noBfBQdON
 KVHBJ7ZcoO4lATfSUUzqS/gt6UYCBYhpGrzhoWFGfnFeFX6l6g/52+cVLJYkG9q6ERBYXDQEym6
 rCH/68OAZEWGhWK3lo/3MkslycSnPVfdRK4eVf3v28fylx7ocuFD5wGFQ0LYNoceBvob2wOZzi/
 bEeyG07xo+ooTEkG+0W/97B+FSZ2iCmgp0k4Nm9rpIT1GLAs2ieQYJroTL6inIl3fi1Si3gwUKI
 xq2/HsnliKS8EeaazjbeZhh6vUNDxoQ9DtV+bmmALVrkeAoUpQKVZHXUF/JGl2E/RTp8My4jRq1
 gqRVCSTgPkb5o88rerx/0GLA++MH2VqiheKuh+s22xGVOSwHfzveq+AxbheVyquy1Sivm3VavrB
 HUSlEOd3ZT1hSnKDA/w==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16885d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=iw4zmT4IdOFuk6adJDMA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: -jGO0KDpP7X8-Wqf5qTiulOgJRZvPqzC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX7JuwNvpvtr/e
 jnMbEhSTnePPJH6ijj5jX5gra2dWqm6JaApX6TG3Wa1B1lIfR3itKi4IRt9E5TTeQPXWbbdzcb+
 IC08s1T/cMBQcLLDmi9Ffr/zhRsXjIM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070030


On Sun, 22 Nov 2026 23:04:47 +0530, Suraj Sonawane wrote:
> SC7280 LPASS LPI gpio5 can mux EXT_MCLK1_C, but the function slot was
> unnamed and the binding did not allow it. Name the slot and allow
> ext_mclk1_c in the DT schema.
> 
> Changes in v3:
> - Fix commit message: do not claim existing SC7280 driver ABI.
>   The driver patch adds ext_mclk1_c; the binding allows it.
> - No change to the code diffs.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom,sc7280-lpass-lpi: add ext_mclk1_c
      https://git.kernel.org/brgl/c/b82479f15f0d29e0f8381d53aa845a15904a775d
[2/2] pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c function
      https://git.kernel.org/brgl/c/d014db22a214edfa8bac62b8783fd3c813ca4649

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
