Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892231;
	b=cZFBcGDLYMe0SAw+wba4GySpYCvx11lEm5gJ+EA82xPSAfIJ0c3SYuzeTRyLotfJ6YXe
	 gW92NN5zGkgcKTO72PfaGr4QrpS4Dc1BnbZ+nz49MxwHeFLAVyJEOCyxLyBRkS9PZX2Bt
	 k0uXBH8Xu99gxE3ir7jZ/8xIZBuzeztyiAmfyvCai7wwk7NHlltqy1xlsIGOBQiZ9fi66
	 mo/fMSvNoNG8xzmraMFxzMsbPX5TV42ioEeWi6eZI8yuXL17464m1MGEQf2UzrK2SjB/J
	 2FBG02Wb+fMmWT9GwsGv+kK+zXiXhTz6xKJZSbMe8ez6nmOna55FVH2gCfrbNWYuFaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=;
	b=OOSvKz21CT1blQWVJXpoQjiZcZCmvbfwvWUrd+STEKV/93IUDyc9zXIA+UR0GXCyV9Xd
	 KVxM6sWuRHZK2bFnh952qgK3veegEUUMp5Vtk3Uc0QsiGesYtyaUTMlLAsUPOfxrTNlm/
	 21czrAhNUBe6VQLm7hT3Tt+j4RrijGAVJnsTZvB9OGtR9TJWJlLU17jZMiKaHykpRgALD
	 YBXoj7sDvBfvVq1ke1s6KcHl/MByi7IG0TkjthQhK+WZRkn1kMcOQCOnt+GGdl4jgYVU6
	 68/e0dXHZ4CXGlAXUnbYPv/xjx9ex4hLsurkYeZqIrjNox9AJpswAT5McobkLEALykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWuy3HVi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqi0ciHN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71780606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 08:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71780606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWuy3HVi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqi0ciHN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5nLg5218950
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 08:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=; b=SWuy3HVikZ4bcTRX
	WT/3RjWAMb8H2RdZZJ9FsAQM5zsJ+U45jmUUzDtWvhyncnEs5O/B41H694C2S36n
	tWYDJJMl+6RyRfL0CU9TPNKlTqHhJlJmNUX226GpWvONgp0RWfFUK3uM5J75giq0
	/4in/UlE/OhlozPl0nfXpTgJN6TYipLXIR3Y3rN/j39fVtA6PYEhzA6MhUpexndq
	uS9Uih8TQAM/EK9roeioAEIhIxQ01nrIuu3i4m/nrZjIwQQxLa+n0yw2dZie9T09
	CZlkCkWwbqltufpvdcM7kjBN+GnUB6I7veAvHyo45nJ5rEENmWPhdpH1w9WNDXs6
	p+nPZw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkv4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 08:43:50 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d65ae19133so1402058137.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 00:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892230; x=1797497030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=;
        b=dqi0ciHNSloxJ4+7PCt4sE7AcuF7tjOvJE917xdh9CYHQ249v4IdgOVdSEKvdO9+0F
         T5rzD9zqw0A0r/0k/zFTzUQsxsogyh2k7ArMQYeU+Mz7NtvYiCjQGkQenAI9FLvlL8r7
         qNGRrLJd7x6JM1g10hk/0h6tuJ70Q2y4216YTRv62kS7EEEdKDNzCwTfgCBkUkZ3bB+P
         FvBF/T1nJOiqGR0nGj/RAewkjGyDmS+9fTx7OaAFjOe62UgTi2NiOpjtI4smuwGB0pMd
         DWNT0yatOCwR3UsZPg7XRfx3ydjogKMg+0L5vic9O7O7V5uRp+rmW5mnY/FwZurCbMtH
         1wRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892230; x=1797497030;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=;
        b=bfW6ln8jGx3UKY8Oky/rupj2oRouRvfV9TR5plJwqc/vOFZG4CsKQlekUOrk3i5AVn
         Yemc3rF5RBDI31zqTpi/8U99THkoWOjkIlPFRy7zlT2+WP4e8wX4ZDz5XpRYZmCdc2mJ
         nAeFVdtyHiw+Op/wsyi80mBde717aF9RyxK9iNhRsl5XVn5G/wtbXlRqXq7/ZC/CY9P/
         qzbVxfI6aVg1tZuxcltN3aeYUbF/uLnpJ1UQJkedtceewVS5jw0Mwr8VrmvJxMrBEXa2
         ETcZBqY2wUT5im9uiFeLLssXq1Gwpb/YemOU4wU4gXLaVF4Qjr9xid09c+YwOVhWaFwC
         Oong==
X-Forwarded-Encrypted: i=1; AL+hErH/9CS6jWAZalv17Gxasl89LwV2qFkjQF7d8HjeL3jBJVo8HQ2dQOczqV5vATmfvih/4kCE1hC8CO5Q@vger.kernel.org
X-Gm-Message-State: AB4q+uFKh9kWEOmFbfOReEIYGwpmS5A5myczlXNaKdJj5nwo1dBatk9t
	nBDb9NaYZbaqeN5pjaEeypjfsu84OxVQcuszhirOH7bShGJrnKhWQL4UyrGlcjVyK07NvsGXvpu
	jKTiOk2LjuHcrhIXY3/0fTcQrPnnDmMtVGtLnjm+HM0CYG8mlCzMEPAz/ZiavHxlf
X-Gm-Gg: AZFdTZf9bc3MD9eYXn1JLgCfpYCdtowv7PTqkWBUa7to3GLQA4rhaoCp5hDvrEiAFeM
	+qLgdaJR+MB8B7SRFjOe0r8udv17XkIgLmHMKVvbE3gFa+8jNhHtoRj7zKf3YWvq72b2g6T5qG+
	mvotsVAVwsQLG1BTznAlhl0Hy8nZYIca8pOzWpEajJeIgKhZ3lWwjjKZ3D08rQPop1U64Bua9Rq
	Yrj05kZtWii68QJvYJ0CAyr6HV/6EpUhoWgneTU1+hjB+K6Wtb9j+ZtivTM1nZ8iRs20kuhGstl
	wtfLXaB1eY92qTyVnsKGsTOvcfMe9EwKwvcIqjsrzVqfAexZm+L5DpvwSrcJxlmX8Yb+R3BU9af
	l4IJ7X/tDu6l7TWDZPaE3AbGAaBNAQBvwIkVjLYjo+agvKlm+ZczvB0eQqZ/FYlL+zMR86i9AHc
	3w9vMXyMoGihLYeEYRZ5q848XwkJyY3NxFIzB8iHsBrEWhW5RCNm3mf9+Mq7bO+w==
X-Received: by 2002:a05:6102:6046:b0:7db:278e:4fbd with SMTP id ada2fe7eead31-7db48acc012mr2812037137.5.1796892229757;
        Thu, 10 Dec 2026 00:43:49 -0800 (PST)
X-Received: by 2002:a05:6102:6046:b0:7db:278e:4fbd with SMTP id ada2fe7eead31-7db48acc012mr2812010137.5.1796892229188;
        Thu, 10 Dec 2026 00:43:49 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm11263415f8f.34.2026.12.10.00.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:43:48 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/2] arm64: qcom: enable SM8650 audio without ADSP firmware
Date: Thu, 10 Dec 2026 09:43:46 +0100
Message-ID: <179689222356.5619.12843336572649950576.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
References: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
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
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a6646 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=D4TOP7XPNwe_fmy5UYQA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: nInxmflzLs44B2zaXd0SZBRF7JPhOmDE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX/gw7MqlTSSEL
 DrRXaCuJLX9Pp7xn9YgXMGFpAKUD1E3gTKYf1sHbgzXLZ9rD3pWuFk4+TTmpmowHKQL6ittyfYK
 aX1CI7NBa1b9GNwzpkUqeyPCwESYEBA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX4AJYzEkXX0T8
 FNeByXCYaaBZlQul+BfIilUZrqOCVayU4w+ovTUmLU2Z793dwidvMhrbKOrOriOFMjaiqSoSPLa
 DyI2gslWbseiPJNZ8gpH2Irqp8igD0//fpIaA1lxdCvUOXajhgV+8zzDLR16pCsO23FvwbkQKBX
 feR/JC5uIYETsN/6pc518zj3goYtOKD9wz48SlGO9b/t94016LWMVfYGZ3SAM2JbC2QkmD8Lp1f
 ApMPLxyNNIlgZ+Bebxm5IGNMBxsWGH1rDZDJOlseP230I5a9VpAZ5gtMhue0/5do7/WHi/auvbg
 0wjYAD2iwbjR9kTMAFu1vBvF3rb5H0WbNNlrkuiuGs0KZedx2rNuivd8ffEL8xR17nYct1AmyW5
 Frc8PlaccD4+nWDNGrdGJKi8UWpwi+Hwz4Bzt3D7LV5J+fPTAMSD5vASfsbCFcxY6+oB/bndVRc
 AJES2MgS3sWW55Hd6lQ==
X-Proofpoint-ORIG-GUID: nInxmflzLs44B2zaXd0SZBRF7JPhOmDE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034


On Wed, 09 Dec 2026 16:32:41 +0100, Neil Armstrong wrote:
> This patchset is part of a serie adding the necessary plumbing to
> drive the SM8650 audio interfaces directly from Linux.
> This is required for boards like the Valve Deckard that boot Linux at EL2
> without the ADSP audio firmware, meaning the audio interfaces must be driven
> directly by the application processor through lpass-cpu.
> 
> This patchset is forked from the monoliothic v1 at [1].
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP is not used
      https://git.kernel.org/brgl/c/b20d97d56764a935021aaa828d42586c28c08b16
[2/2] pinctrl: qcom: lpass-lpi: attach all the power domains
      https://git.kernel.org/brgl/c/d84438ebdf34306bd1a2936485abacce078f8a8d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
