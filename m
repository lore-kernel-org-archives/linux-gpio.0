Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826951;
	b=ouKihTrIYwgWNveri0xVlEYA5zeXc7jFAPpQaZwRlkMqXYEUkdZqIXh0ehR1JG2K+SyK
	 /w3mI8t36WuCc2+ct1CuyUn06PshfmZBqTi1Phapsc90Np4Qm9MUZhqW59m/gOtLr3UhQ
	 DXTJWDQg110r1L4UwAZB40HzOZEwgyGpPbxoKX0RCLmFVUk5rue1k1DSQmv1s49iLwg7a
	 xLzhlytvwpXXMPL20rIqqbXDikjMg4naQmgQcllDt9qVK2j/mLMFvE20iXhk1VPpbLvRM
	 hYrfM7B8TWUoUneXe696+1exUgEuFlo/0cJSRtC5TJGB9DvURo/aS+4VcL7TJE1MNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
	b=CrIEy16B35B2tVsbb9zLYPSddzih6FY3v1mvdMpNECJvrCLUBIozY9i4HRN1srjLMUdt
	 /OjiDrBW4EDVyrFtEQz5jNBts8C5jko8Y8NRGYILNEe0oS6zwTrDIgK907Ws1CgNWF9K2
	 CNJdykCuqD0G3gQk9dFFYoZ6gSSY9PNDmUGBxQq9pYymVjlgqwEECikSQ1CKK7n6B/2n+
	 efHtEchYQ3VVoX2FKyhCHhQVVAfcx15k/krZ3vqyGRXWpzdBnycOuNXNPPQzfQk5w36cb
	 B6fI3mqjYYb3jtP/QmFKkDNGaESnxED/CoPpdI/xWpzap+gQP1Qs9SlBBjEoyVjwq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXQDambz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBvRoC5w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D8C606A335
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXQDambz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBvRoC5w
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUsK3665903
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:35:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=; b=OXQDambzoCNrulQP
	UWC8UWpwEnmWbq2X6whZo6+Qx8vFuexrsdZAkaPY6VSLil8whROz+EW3KXGmbKBE
	ORQVgexBWLmDWx67FqBxHqcnYAKE3Pd6oB2S4BSfYCTa6ReF5rv7JqqAvZj4KI7S
	ypB9q73R3YFE2wLwsYtsAeWT6ry8BXlxPSO2vMigdqwjWG1BobVNawgXVmCSopdL
	z6aalDg7Idgekms9XgZ6o36YSCCL1a9LNsjQe1Hjf50yOCjedqTdy+6dUb8N7kyB
	VVvgdKOUmBMXyOv88Lz/DuU40+QzqHQRe9ofOjNN0IqnfS2wbhP1YhPXAbr8GKm/
	IJ3W9A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab2s0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:35:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso14351351cf.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826949; x=1797431749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
        b=kBvRoC5wcWFULcqnSjcbnhmfKkw5eOTPoVD/11Lj1ZIs57Ayl783Iewz0Ohvc+Y+a7
         T5J+j38S4QMNX1hDskoeBp/Ar5EuVcIAgweE2QGthtWDwFkaNckhs8ORSqMDgIA62oGO
         hWr6fvW4hJUHklo5F+9eu7CQDuqvULTcKKFh8FUxvBVze3QiU2CUei/U/h+ihaG98EmI
         B3xWGlaoKH0SWB+VmBLRs7Pwfj2GgPz29wA/3kcfXHKboqCiMs/pFUeH6Yb94/BB8icR
         M5bNx/tgjB2UINpAZIOiRieIUxa4+zAn+fSLdAkDtDA9TArL5LuTNxKyaWrlXqiiTzRl
         3G2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826949; x=1797431749;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
        b=2jL9rqJ6p0HXMWPsfPjnYE3Oq93pYGgWtDWpIbFfMtUhfpN2N1fP58FHVOL1YuenHK
         6SGXT84QMn62HZbNRhNbFc3aqU3TO5akTgT4QaUAdBVnGspAaHFg7hr1pHpehouNAxao
         Gv1r/ppFfM0yWj2YmQZ3w/q7Y1w/htdg/YrAKSnAdhTWhuWZoQmD4RC/a0mG4/ETO0hW
         tfyLbQq9tKL4aKGIdNQGMp+Ab7B1PaM/LnfYhemoQKLsQAsLTnJoW7mttMSW5t6HHG7W
         +x+SBAk6xJ8gdLoFoJvJ2dtI+0Bop6o1rUVQK5QBDIHC1Wjxqoyhi5LCxdiJNuRMxU4m
         O19Q==
X-Forwarded-Encrypted: i=1; AL+hErHQ8Fh9LLhTnV0K4OsXWmd7FbFbFxfFVjoD7PWvF3CDzPhlc83HRibxqyu/XxXl/TfBTFKBC4fAx0Cw@vger.kernel.org
X-Gm-Message-State: APuU4Z/7ThwgOUV5j+yoVHeDdiCLXEgs22dx+Wer98H2vIpq914ckvpj
	T5s7IufbgOnRMARA1m8jy2nlaUvGYiVp/0Z8/NV4Dkj7WBShRR/2FoymCWztb+68iTyYOI+Kf8F
	Bh1D+quIgTHcVvfVJVr7M50HplG3014QgrsVZ2Q6jFNZUXd5uDakJuReitwC4vh1ZMIIORNLF
X-Gm-Gg: AZFdTZd4yPR7uwbwIjftpt0CTb3hLJ/AY441RlaaOgffMrEjaLENiY01TcWeoT0ABub
	TvbJfBguBbSHOVoqtp4djGrLjgVLtzutQDNRep+OPf3/Hm0bae21RTfoz1mTjCCMYKqQ00lgddu
	uHB8o7opzrdZtS9fAUko3sVmnIZU78Dw1XNMcN7Bm4I7mqTYvbSdo0t0hjBxW9HIBzqdmMyxhEz
	zSMPw5tq5YkD65X70NXkUC+nFUz0ZMAQCgZ4tHUF32d4PpsaOxdnp2hTFaI9ac9QvgHtM4DLpjH
	eX0VyaHAjI6ZF/QPVJYBJX4IyyGVeteQo2/Ms+FdAoyXnwp4DRG6GciTrgnmQncAKN38XVqLv/Y
	HufUYtIvvj9nhBjdfTwmDBW0v00GzZ7CxtnCULa7C1fhVw37jzekYRq9nB7MdfZOCovjAG0VnG3
	eD9KpOkgT1+9tb2Kzh9c12uG/6K0J01nCp/5spXdg1V0HE7jyy4pkeUEv68k5dWA==
X-Received: by 2002:a05:622a:608f:b0:533:4346:57fe with SMTP id d75a77b69052e-55e7da78502mr36190151cf.58.1796826949142;
        Wed, 09 Dec 2026 06:35:49 -0800 (PST)
X-Received: by 2002:a05:622a:608f:b0:533:4346:57fe with SMTP id d75a77b69052e-55e7da78502mr36189321cf.58.1796826948552;
        Wed, 09 Dec 2026 06:35:48 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99986sm41933965e9.7.2026.12.09.06.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 0/8] pinctrl: qcom: Add gp_mn pin function for X1E80100, Hawi, Maili and Eliza
Date: Wed,  9 Dec 2026 15:35:45 +0100
Message-ID: <179682694214.66298.6194380425609299660.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196745 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=swNb32-jX_6jeETteQoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: mZ3ca_Xv5DWINsrDnBXOJvfRqobr0KMA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX96htb54OP5GK
 s/hpnq/CTWx4WwX7uNLNl/W/3A8c0Bv27TylQCQGFdQdWjiR9PGCQ4hAZCQUVTN+l7o8QGND3Bl
 hLODDRP0df0uywd1zuEVso2oCWD8Or9lSBDTKlUSIxTvA2kp2AFeLdt+8YXDNGWsAlqaeQCDcYm
 3KMTFrikIswCj/urNLCgIEGxjXoXsIQyEHfcy7/TRitLIn4cp4s2dmQQoFGpaYFgckZgyNTzh+5
 68HqHud2pHXFCoMIxVoxkAgu6IlAobt/FF2YfT3lvtFmAqmhnmNxccNfWWNh5qFCEnWsD/aKhm0
 VhHwmyNDRhNPkm5M/mcVxJDyWZwuK003rxf2peJCc7a8rk9fyHiyCVg2FFdc1kItZkYlsixacHV
 dBvoU0Y2sO0QCqH7SyKRvMKoBkSauiSm7HtlsULMSLFH8PxDUzcidQel579UXruo7Exto+0FFsn
 dwlCpK5C1SSvn0/BQhg==
X-Proofpoint-GUID: mZ3ca_Xv5DWINsrDnBXOJvfRqobr0KMA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX4Ak/8XhbvoN7
 yixoqWuy1xTTzAlBQz7/vqigW5wSp2wjbygUMWzGkDsq1c8u8rTOHSkudMZQbwteB2CXmGmN5Rw
 HklbI1GsGP8d+qxAVRwm8DxRwQsT16g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055


On Tue, 01 Dec 2026 22:53:20 +0530, Taniya Das wrote:
> The TLMM on these Qualcomm SoCs can route the GP M/N clock generator
> output to a GPIO through one of the pin's alternate mux functions. The
> function was not described, so the clock output could not be muxed out
> from device tree.
> 
> Add the gp_mn mux function to the TLMM driver and to the binding's list
> of valid functions for each SoC:
> 
> [...]

Applied, thanks!

[1/8] dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn function
      https://git.kernel.org/brgl/c/f204a049641d5ab9745b0f799e7a899a3229da05
[2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
      https://git.kernel.org/brgl/c/1d767cfaf4d7364ff4722c6c258cd87372ca4b64
[3/8] dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
      https://git.kernel.org/brgl/c/7613c5a65749e9bf5a457fab6980f9b92a8e5181
[4/8] pinctrl: qcom: hawi: Add gp_mn pin function
      https://git.kernel.org/brgl/c/619caf79a831b165da30540a931880cee207925f
[5/8] dt-bindings: pinctrl: qcom: maili: Add gp_mn function
      https://git.kernel.org/brgl/c/2ad76128d68711d440003ffd1d0c903d2801d593
[6/8] pinctrl: qcom: maili: Add gp_mn pin function
      https://git.kernel.org/brgl/c/5d01d6f62d4787df695fa5390faab71060c95abc
[7/8] dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
      https://git.kernel.org/brgl/c/acef0a52396ac361c32a5805157f297ddd9b690c
[8/8] pinctrl: qcom: eliza: Add gp_mn pin function
      https://git.kernel.org/brgl/c/222b28864db59ec3fd50a090c665e6200b675ad6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
