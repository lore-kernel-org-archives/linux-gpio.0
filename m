Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720534;
	b=NBpdxnHkW6nE5L728uNGWe2A3z8LsrGYK5DuPF7j0fdQE3oo1P5xqGUCnzJjJdxqD/8D
	 qo6FV6zbCvR0v30WrNexS3uTlSiycR32nqloHJtAo5vI1rAluP7eXUzX7POa2IcvC0zQQ
	 vMeDdLQ7rSHvEiia+2iJ69+E6ISTxDnbGD21sN01qO4JCmSB6RKa6ybhepL5TDkPub945
	 n6bClEr/GLf0+oSSHTpuOShP+6wPH5s8VqbfdmofPAosQPAGkgVzXMwDh/za2RhI7wCsS
	 Vptj5PJ3qdd21mcJpyJHLwnK9pQJb1r4dY2dzzNKFjbttYaACwGlJXzH5Ll7sEYQ02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
	b=0sHf5kpyBxklEWGfYTt0JHZyaegXo0ye+hco3stCCM1DZLzpcZ/kiV75KRX9Snd2bb4S
	 0NXTBKuXdSy8MCQrWPPw8PEusTrx99VSKT0UIVur09jJrkdsmwdInowasmvIWcoOdjE8J
	 oON/cGujbpGD1aIvKlFFQAXj7yoEmvGriIdOL9TSfx+ra1bVuZDDcss/ow8EsGJplImEz
	 UawEgvqDhVgt9IZkw0X6Nf0GUAaBGu7qFjp8mz4twRlTKK3DW8JPHOd6PqXMScChT6fpB
	 tN3CieFa2nb9ucl8HC4CizU7VEfJCJ/Y6qWRfj28FOS18sbtZxrM0yW+msevxq7lP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIisFuBb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vyxk5mt3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA75606A32D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 09:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIisFuBb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vyxk5mt3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85whPY1775830
	for <linux-gpio@vger.kernel.org>; Tue, 8 Dec 2026 09:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=; b=mIisFuBbnnRUEHv4
	jNUuhGPBgC7YQLsMNvWELqKbfozTW2Coon1K6WyksTg2eepc1PzuclSC53FuWVET
	GvAhavqA4NN6oDQsNsaaQdQbPbwaRvlbRl2Zn1lbGe/firEVM5NOsMO2vS/0VCln
	E1e3HwsqBQHuy0UX71m2fKP9IBZSIdHaWGZmbILiHvovs6R1vg800JzflLVZOioN
	WnMLqWIuLf17mj3V3ASf433SNth0b6AXF3bk/UI4WQpcPyUXSepVMQzDI7/YFG+B
	B8qQ7jPB3yThZVd2xgX1DmuS3dJAEp9/ofGp2N1+VojEwBZYCONXU0nfXf8ogPZp
	FWyohA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmacde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 09:02:13 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1067598eeso258148241.3
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 01:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720532; x=1797325332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
        b=Vyxk5mt3bwz4Qw5s9tQ9+dOk2xpbo9Cf6Mjfj45afbd+Qw4FR0wFYBdK186BzxehyG
         mdUmvBUkz0dOpMpuG9As7cm+lARI55j/QlVmDR7dxY1Rgy0tSqyvR65pQ9bfiguzpW6B
         zQbvrCF5lOvsgADiTpQkrOxbo7tYbQ1aTVLq8MxdllHD4SzD5tEnlrm8iRppqyJgG9zP
         kPnp8nHhae9v9PWiMRGlQ8CG2mbLrvMP9DOmKAdaXFjZdkdr/iqamqJllaHRCl8dNKE5
         4R4pRIfEnbzMAhhW9CtiEFJ36gMFVsNkQrx9nesUCNoVqQpJoGei/Y06YkkS+zRcCsIS
         DNRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720532; x=1797325332;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
        b=FztV+ZlcGxmUqZ2MgbvWOYmNeTFr8TyRWEoy2+nF/2H2U0DxSb3bKS3XjEMmLtrwZT
         l4R7+zLJXC2VtlPGD1lt6fEu9NQ9SKz45rX6Z9+i2OMNaiPEtuTGrTNBAdiu3dFutqHm
         i2ygV0flz6FpY/YMKNUoyAym32djZ+F0ve1q43q0VMDihwyny2HZHuYgUI84Bep/pFLi
         8FYzRz+im9TFq457BeH9hhQAS9QlFFDCzVb4Frj4ToY70kaTKdWrNTpmGDJ527lv9qsw
         fCU59CleDfBEmwrhDtmb1B5chLXzyRU7/DN2LxqitA02ipV5HMUbrpKmjYqDsOwWXo+q
         Onng==
X-Forwarded-Encrypted: i=1; AL+hErGYWy8VFOFJvdmhaCT70pEbpn68sXfRl1IZH7Xcvh5aJeJivsB3jLTBSYXocMbAUbGBznyifXRFPkGl@vger.kernel.org
X-Gm-Message-State: AB4q+uGpABbYjp++zWYPu0Ex3JQi3UgB0GyBcHcfJsLSSK7GtqrokIsJ
	dCciTtjsjwIwLbDCiKPdhsP99Ct3spP39iZ+pSfJAFEWDe4jmTgj9qhpbivt9awEw3rUgmeKVpH
	EJGll5pcNlQwcYDY64gnZ7wJIvfqA3H6nOq2NXz/TWKDYJi1H/RrrBAk8RiLUpw1Y
X-Gm-Gg: AZFdTZfzHhbTpIBcYhkvqP0QI4G0SShMIXbWqcPiR74iU25gztTLsFbBkFMpjYulVkl
	aGfrjotQiPwWdxVpko3YbJFfNS0X0/HfNLcQyPI9adm5ENLkyKMJtXQEiQmhWCfiL5OW+xVXV3n
	USArL5Hr/TuqlqlGtR/cbAhqR7Fv26z6IXYxiysP8QQEVU+MeuNRWOxAH+Mrv5wZD3AJa2ks8m+
	6vo+99deKBhnj/somJUgAKFEgi03vzg3mGDV82eNm4u9vayTVUSl4HT2Q2Rtwg2LCx2RejnIYTj
	BIBYfyiZoT2TiZ//ijT0BmP4TaAeM2lGVPOSS1o3mGK17me1lRNrgZDFQnuY0h1PUWDFPoqn5Zi
	TG99bV0pypJ3+UPROWQbnNthyjw6yCjdc4iP6gdzYWI9T04WoAcdcHD/DLRzXCne0/9GjVBO6mj
	HHWvuEINnVvdM4hTXYZfgKmoz4A88+bg1oO4fbbGVM2S8dRC8TecEsDAjBTXaMPQ==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr11828428137.25.1796720532014;
        Tue, 08 Dec 2026 01:02:12 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr11828394137.25.1796720531513;
        Tue, 08 Dec 2026 01:02:11 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm31383348f8f.47.2026.12.08.01.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:02:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Sean Parker <sean.parker@viasat.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Stanislav Zaikin <zstaseg@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Iskren Chernev <me@iskren.info>,
        Abel Vesa <abelvesa@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: (subset) [PATCH v2 00/11] pinctrl: qcom: fix and extend egpio support
Date: Tue,  8 Dec 2026 10:02:08 +0100
Message-ID: <179672052617.7429.6230989008824511915.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
References: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17c795 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=3FmSG_DaQpiI3iZ1DfoA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2bWslqMFmNSy
 aTkGzBWSRw/ee8aL5/qLJpEvw4+Z18zMLe5oKyZemRwY7didiizXOCKKA0bYlP4GHwjZTPX7xa9
 JDusIYnKY/09yJmPQAK89WWTvjGxphQ=
X-Proofpoint-GUID: ORshwFbtTcCXpUE5dSytZpMO60ZQbWp3
X-Proofpoint-ORIG-GUID: ORshwFbtTcCXpUE5dSytZpMO60ZQbWp3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2T9PUJo1kgim
 JG2co1yEET/21CVa8vrX7mbAriqN/suUNf+JjT2/WE7ktdS9heNzDwNZ5QOE9KmF01rW70hJxWw
 8gfsRnqLCFkxbZBtIYjpChXfEc2xiRvpy6zW458U1F/IW76Y7h8eJNSgzyYKVM9lVipqncICSWF
 DQmZ6QSDCtMS9NF86v/TY0/4z7WMjE0OXZ+ETzGEXzIEshgWt98WScZkch+wCuTEBZhffdEul8S
 1fYvifXy7EvFGAt6YIF/Gdtw3bKKJNE/Uk5a41D5qVlmsnbXH+SgtGtKMjgmoFm6l4cL7LA1ntU
 1sCovEqWOF/W9BSgSMQXd3THW9Sk6ZM9TmaQYggx9w5B3D48gxgqOkH2MKrif5P+umZxjHu2qvY
 6+sRNTDMhFePdvmNHv7orMihAFGxB8piFMh8FJumu31Wha0QYaDy6e4C8aoUORfg6yxUQylfmlW
 W2pBHDOg7aeelJIOyNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030


On Thu, 26 Nov 2026 11:21:04 +0100, Bartosz Golaszewski wrote:
> Several Qualcomm TLMM drivers still register egpio as a strict function.
> On those SoCs, a pin muxed to egpio can't be requested as a GPIO. This
> series converts them to using MSM_GPIO_PIN_FUNCTION().
> 
> While at it: document egpio in the sm8250 and sm6115 bindings, and add
> the missing egpio function to sm8550 together with its binding.
> 
> [...]

Applied, thanks!

[08/11] dt-bindings: pinctrl: qcom,sm8250: add the egpio function
        https://git.kernel.org/brgl/c/f6c6ab375b98781120d5b249aae41c412ca584cc
[09/11] dt-bindings: pinctrl: qcom,sm6115-tlmm: add the egpio function
        https://git.kernel.org/brgl/c/a2da235569384a3def7dfdc46f2bf4d051fc8742
[10/11] dt-bindings: pinctrl: qcom,sm8550-tlmm: add the egpio function
        https://git.kernel.org/brgl/c/d792d1f087a1db45cf65acdc8af07058daa6d059
[11/11] pinctrl: qcom: sm8550: add the egpio function
        https://git.kernel.org/brgl/c/93662641ce6d504a32e5a2a6ca9def6d3d9296d0

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
