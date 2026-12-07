Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638722;
	b=whNXL6Gji/I3eeN4Ag2HLIKvu4xUSZLZRzYDLjp2BYIhYtyu0Iyol5Ov+rB06QuHfJy9
	 jNKxgKPn7gIVwy1f6afpMghD9nYmSC3d8TSeVgL24UqTFb13cafZTOhYd6G0+wX1zfYDl
	 Jaulxw3kPhLGrPMX7WdBFKGderEbiWWQZ9Px7W55/pe0Kl40AeyBKW91DIKwNiaWEwm2h
	 w4WzNsh1g/brP2qhhK2G5jHkJSY1lHDdHza6NfCtV50ekC2E215rvTnVdIJM+hq4/hS98
	 snMxTvOoenp5CHY4OtB6v3+T0CINLlYaVP7PxnCxMng6wU0vHq5axtOAZEC46RpIyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
	b=RWPNPJeuyIYlPyx/6eFZ3iIee72FQV8rd/z/EqTjd6bExMes2eEPdVXCCMursijEcewL
	 Fy0YVpQzkrGiY/mClmI3FCld7aF9KJbx7P8Vuv6/ox8Li+n2tSkPwAVYIN62moq+3U0tx
	 QfAUA6gsGNHIhUj8fyw3n2LfqDa+uQBVS/dNCh12YtO2L66rVrHX9qHhlnYeyjNaG37Bs
	 yPBiyuKiiO/48sFZ3AuujKeqaCUaFnkLcccSfv8cMljRE6lmLhuDztFUOtU4cUoRzl11P
	 7t7q0Rz9OCDMYFJ0UEXatLMFqa/YdVDbSYWSF+TJLfxoCkwCfnG9pYfMoa7Uxf9GuVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyVGC0rt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8HmQrk3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F9B606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 10:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyVGC0rt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8HmQrk3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juQE904233
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 10:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=; b=YyVGC0rtBxi40uVh
	g47GDLuvVt/MBDaJ9DTQsnySK7/ZS1YYFH3gxKeYCFb8RkJeslvQ7C2EkI49VHU2
	mu1DqW3h3e6itbSR+mEbRBNI+56fBaQJbgbvsJAHFQfgLdCbh7x0RdibjNF5GcgF
	NpxXXNsZv/YOh9iYQheyRZAAcb3gYkT3gGEnX7GcUAyKpET2tcMlwrD1wLTcP3QL
	wmaP8Zxp/WUVpSrPVrPPKzUVprh0RPcosBMpVku9HThgRHxPTLowYxIFYLWuQ4j9
	r0jBbKI9hXS2G+QPFNNoCcHbyAH8hDkwxz8GtOwsF+aKUAwG1aqGoUTHM6BMqLVA
	7lPa7A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxyye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 10:18:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3ba8so489537985a.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 02:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638719; x=1797243519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=B8HmQrk3YaSUpRINBDeB0uL4jKsEXO9FERid1dHrFJS32jRle4OdPul6tQ3136SRSc
         TDDcxnp9YYIYGLUIcpy0wyAGiM6Y3V+cjq+99ppqiFzkhOshh9ktuPMC4S+J68xAgNSK
         eIoKfPJla5iYNPb8VXjBL7lFPHPBxkz/JDNeqSyVRRyagUXjvPxnVU6dKyDX5mOwX/Ed
         jT/Vb/NsjWwyM4sZR5OrUHJ4IjRi//ve2aTCwlm2bL5Wvijizk88QtoIfHGagPO7cuqp
         jTLeGhowYupCH/1UBzo4y2CelY4tz07LEETvLiyg5dkR18LvMpgyTCXTGggt+meatxJx
         mkwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638719; x=1797243519;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=YQH5xELO/t59IPvjORX2CLhefsV2W0zaeb6WeaVaGaAvw4PJ+1PRfGolOuHuGnw9oM
         4kLa2YWvDL/XfseQjFRmqoVrhDYmrBL4P6noqPin/i7LTFhlAZHRKdYRXDqE/AOgm2gY
         eUqpBe8DT9Rgcnkc3R5XzSAhP81QXXftJd0h7Wn2MUoPhfP6UVzgX9UA8HaBKWpuADuS
         OpFR6xVMY+7algxxdia+ZDXPd3SM0fdXq2vvH/vAtb+caM39D5SgKDxN8dlvOpwLREVL
         l5tcblb7iFNp6EjYw+E+vpgAbF/f41eaaQNjHnwW2n9Uk7vfjxJ0W4C1hywffBDLKU5f
         +QYA==
X-Forwarded-Encrypted: i=1; AL+hErGI8/ez+4MD5oSXDzoKpO1XU2ykONq/CbskYEiv82HQufgCzp7wYxWLiI5w6tTVfygj81TOfxbSoPL0@vger.kernel.org
X-Gm-Message-State: APuU4Z8rUfVvYed5hp0LdCnNJgevih3tJd3OFLzMrM0Li1fNSoVIWc0r
	ECGdcZtNFJxSejWSeB9SPxpeIf/oPZ1iOrfAPPtyNvlW5GuWf6CO6QK7C/eFaH03imNYdp2jhoA
	BvCBH8fC5+++HeVaVXu22ZL9yV3Gp9Ps53x1H4PqKonVIae9f6snM7xe/B7rfxVH1
X-Gm-Gg: AZFdTZe6vVsT6Cv4TVzZ8uffbQfX/ispQmPKKjb0SgB0NU0q4Om48cjPDao3SmjvNPA
	/6UBm0RDJzWEXWSE+Ch0UyBv0hRUFY6kam/HcIxNpMaNna4TjTCO2dSQna42qhKmqNs0Bx9PBYE
	MC4Mn/hS9GrCF9SR/ziahPY0+vsXtNogQrTrbsIR1Cu8C8caZPPNocFr6LFUXcn+jvqh5CLZ2+6
	3zO0tfdF3Zk92ze9gwVLpbxRi/tMBNIIwQi7xMn+FHUNdDuSWOy7lGsAxe6XAjbTBEySrk8xboh
	ZqXsARoKio7ATiXkbZi2NNkTgd5OW5Qe+dzTMDxPd72rU+G6TFUoyh6NYDVzOTI+AyEOnyYD7C6
	Yl5M+rDSQqg8k3jNDHtd+n06TloiBKUn2pwBZ5Q8b3WruoCpMRC2hadri7NmyVPguvevJcQynl5
	XXCbx00nyFIN4UOdTrzM951P0pPMoGorKV2CRI5+lcL64JewDxGQ8Qbo2l0piXvA==
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523228885a.45.1796638719521;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523226585a.45.1796638719123;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm263304645e9.0.2026.12.07.02.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:18:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Cunhao Lu <1579567540@qq.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
Date: Mon,  7 Dec 2026 11:18:36 +0100
Message-ID: <179663871345.34589.5703432060919868148.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
References: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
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
X-Proofpoint-GUID: 6I1xY924_jI72PV7F0Yjj7cmIZXW3aXn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX6Xe4BHeOhWe+
 niL0p3Nrl8dy3Ds+jFwT/FoGRKKvxByzJlVn7+Grg2y6bRlKuWnFubwt9Mfl4QzuG4ilRUa5Bfx
 s4KtUFZvOhPrlyf67LLyEMWNBKkYwBEVx8sb/EiHvkm+cMFkKWt2gb89T2skyjg4rWMeOwygF+p
 pluWqo8Y6+n0upt8t1LcUq4WAxzNTVS6E6GY6rzDRUiXeYYU9iCjaiv1NHJcbqsr2KZ94S+g5ti
 D6EIzmr4mfgURSD3u+j6BPQLovt6qT5CqDNHEV+f/3pkbTIF6Wr140VOlQzJ1orMXOX3A2H/Mu9
 u9le+W9nQZKfjryzYv8RURhDvQUtZkSB+OBSJXk7Yp+0lo3tXblMwRX3oQ4QtgyB5F5uP8teQdm
 BZrAmSEmWT9/LjN2PuMhvqki3MGOPJLbTxDVPvBRxbIzhetKw356oq6ms5QsrpIcHyinrGBcmas
 0tkFjKbiCx3IyzcsN3g==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168800 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=niySDSfwo0SJVJIX-o8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 6I1xY924_jI72PV7F0Yjj7cmIZXW3aXn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX/68kbMSZnBY4
 0SouNuT2B17imBiam6ToT5u6lA29eM24tzq7C0e+0duqY/fVvvwUesuAb4lepGK+Q+CqzeE10DL
 01VtaL9iuu6bywvVyQHFxQNKd3UYYTw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070030


On Thu, 03 Dec 2026 10:32:48 +0800, Cunhao Lu wrote:
> RK3572 GPIO banks have four parent interrupts and a separate debounce
> clock.
> 
> 

Applied, thanks!

[1/1] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
      https://git.kernel.org/brgl/c/65a35454e527d065579a56dea1dc625a1916fd9a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
