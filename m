Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741056;
	b=l+gR8CCZQrJFFAVUR60SPJuTeE8agJDIcvuja/W3mLnTe5PpGCTfqcFk5hwS0AV5g10J
	 oJFdyCUgzGrrqGDg+Ax9xhtxD9bNvzibTP8Cq3GbgYgvcp46qE08Fw4bOv4X+/Jhqmgjw
	 uPRgfZ25vrsptRUKr7jP1JI2ekcXbsNQ73bAEECI3+I/bRFl/RaM7e5lpbSjb8Tv+NnDZ
	 8DYGtLS8cnLy0U1ra/YGIv+CXqSVHO84U8lEXXKzIxqYlnrhT8kJpzZpHDM7TnMGTzNW+
	 FZhGL/QE0tZayiSfMRHdzvwaxm4cTaIOMYO/5bMf65rAzirVzQM9vsUiFcJdtEL5saA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
	b=4i4RtbM7NH9ZeC+FU3jEi8wTXeRihMp8ZoVdft7EFiJaY0isABmc22Hrgj9EfikW4RVx
	 KZSVO4Ej1oGVdQ2gX6oEKtO9curofo6gScTRT3nbQu2e36J8k9ngtd3qdjBuzcirXTfVz
	 RuJHhL2nfJud2NG4JOpwyH56+8+cMpM3i3c/hoLIrqCav1zUPYI7W1pab5VHCJTB4wHLz
	 S6v7yUcD5TBiOUCdZMUeCIA6jtp05MfX+wsArNtQuXt6EX05/X+gtpM72h8NxMHsRektL
	 9tLN40LcjxCWxyn+hnGng+6+lGty+zK0ebzXhGaAIEfr8a427Q49du90mG8bmOd9Tqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AD9N8cRK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A619C606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 14:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A619C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AD9N8cRK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBCEW1766263
	for <linux-gpio@vger.kernel.org>; Tue, 8 Dec 2026 14:44:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=; b=pi5ovCFjUsHQVLJ1
	lNuzuOMlV1KSN0dA2usWUkTS8Ygs+PKrJ2JVJKTTU4TYvVF5kEpmFEWQAQrJbat3
	NBegCDkz7sVRHJ2cOtYp7aplQ97rWntPt8/GWbVHrrS5p/3MvKmsp3Ix0Mr5Gcbn
	SA9q14wFPRN4/i5yqjvLWts4QPX9tvewUmZ79U93fswFoAQmR/DC9G6dwCvKM1xt
	TCX1DGV1f4tbnJvwpR7QTNuFhhsdSPW9m5QoWkSxBatrRy7Effi4Vi6IAhr0hfpi
	C49r2a5+Lg6Ww1B9qMHqXQc+3qhnEhG7+4SZ1Vpxll5+KlSJJKmJsrPj+a5N9mU2
	TfDdsQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fkb7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 14:44:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso1771285a.3
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 06:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796741054; x=1797345854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=AD9N8cRKYpqsDKIA0miw5Una0DVo/aik8AoUqihtEF4/8iMsHheerLeUl6LM3KDRcM
         1OzsiP14UOfoc1D/lHtTbVMsQbjnV3ziAp+PZUnCj3ufJSa5S+p0Kabiv9EqbhtXqTad
         dy/6CUyx0Rs9gB+MMyMGYSva0Go7MTBj1i4klAv5CVaRwcWLsNWyH4FzBDrwviur5IWE
         CfauU+tolGm1JKCjFRURoMCSoXZkl7WC9HWgs71f0W2iqX3Hkzj6Lvj+pIV//zhR13pP
         oMj/u3PHF5U1NNlh3FXwhKv8a1YISFIjUGBlXPgl3PIU8z4pu36p0Hu50Qg3II7BHbEi
         IgjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741054; x=1797345854;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=R0uSq0Pd8NMayPWuhFxlaGaHiwJZCpniZnmhwCjv6mqiyQG3FYt2A5NsIuOtS3FU+F
         lu76iFFg2FLIRMZWd1pswa34NOSn0dBOvUvFlTVDCOpyBq+uGEBhkUBs691eZPCpAqpG
         CHocp2umYZyCeXhGPIGVs3qGuXK6WQ6Y0jaBwg1taAMKIdOzvBNWtGuSvTLJ4cYq0fJ+
         6WkGsvQgf7ZmRgEs0+hzfU770gStCFWTkK3pymDLq2gOdKUeLWYsD/gYFLwJBcGVGLLM
         sEI1sLdyeZe3HUnNustbhbOnLHsjsLNZiJiEE39VcBKcnrx4pIpQqO3Rl06jSVES7CW0
         RLEg==
X-Forwarded-Encrypted: i=1; AL+hErHImSnR2UfJpvgbJxsMffVQcneZn80pOZU8xvuzUgdLQ9I3Exlf2vA5GuwVBijya+J0FvjFkUGDQ+Cu@vger.kernel.org
X-Gm-Message-State: APuU4Z90Q55Yo/BU+wOWOtMpvoSQtjWANrKBN0S05MLtP+G/mlZGc4H9
	F9mEvFu1ahKtOgLo2Ca5to4NJbMi30/pnl8h0foWNJ3G8vzMERRrTnwm2rnOkhG9YzZIJMnzOnJ
	yf8mXS7smfb0QtLYFWj7BjOutHJWDRyxq/6AAhUL7+cH7TvIz1h0pwCzAgLspz179ZXy37v8/
X-Gm-Gg: AZFdTZf83maHNFeCLXK4SSN/V1qX9ZA1jm6RBAYIp/IeJ+Z/G3Ld//jgQ8lkFnIdvcN
	dJEQ2y/O93uykFM1HRztKUN1RYPFkIzQ7mBr3ETDXwJ5O8t6PMHCrH2VEmqLcAxN6h2rT9dpW8p
	m9M/GGwuDeO/UkeG/RdvP9L2PY45j2n4Rk8nlzvGGPY41GWcn4UrXmpB/YOSwoM6t7uDyRqIfCK
	6zco1DfhFaP+jZ0f/QBu3lly57UBYZ7kZ3gIP2B6feoA3LK9g2S4wqg5dGw0lo0u/RafwsypM9Y
	YRNccUhZR9TUg2n9K99oWJhEeqfNCkdnui8A7dgrza4jIcUbosjZuERoPdh0mrGsGBWA37L/xEo
	etM5IWvT5RZ7+UK7Qydz1Q+lrKY+AfGlKgXu0jQK9cnFJoKTmpqjY+reK5+/yqTo6vsgNJ9V0QV
	VvYWqYZUgVMsrkl7+MYR9GuaEmJovrMrEmF3PT63ogRvOPst2xyxvmOLE1HBnD3A==
X-Received: by 2002:a05:620a:84c7:b0:949:9388:41db with SMTP id af79cd13be357-94a82f12d7dmr1991004685a.58.1796741053704;
        Tue, 08 Dec 2026 06:44:13 -0800 (PST)
X-Received: by 2002:a05:6122:431a:b0:5e9:731b:84f3 with SMTP id 71dfb90a1353d-5f01cfae391mr11411232e0c.12.1796740590599;
        Tue, 08 Dec 2026 06:36:30 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b07dsm30975287f8f.30.2026.12.08.06.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:36:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
Date: Tue,  8 Dec 2026 15:36:27 +0100
Message-ID: <179674058505.49565.12927739842944283045.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129175957.2591505-1-julius@bairaktaris.de>
References: <20261129175957.2591505-1-julius@bairaktaris.de>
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
X-Proofpoint-GUID: Bn0VAcTTKZytPyYsqeZrLdboWm-IWjLL
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1817be cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RKUSohFmc1ruLMJGSaIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfX+iNRKjfBmLEx
 Qjt6tOQg1mad43r9aWpJFHPaOISkEJ+RS4QorzT2TKQ5oZ4Bdwf1akH8h/OYOR0CAhI8HzwFi9g
 e7/W0OH9dcO9RfTA1Ga7qS3M6pTzu94=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfXzpkP0chd1/vN
 bNXM3EE5itTGy9jYBXhwFAf8O2+IQY4gYQZQUF/jboE6xU6l6Z95WJAnU6NemNEQc3YO4Ta+1BO
 oCd7gc58Qy9i9kAS17dDTpSBBIMZJBEJvYEeGx77fxWt4q7ZYYSfnxIBAPcMAeK1DgCc1SZc50z
 DL0yWjt0Eb7/KqSIhyPVhfWQf96oetXeGTq/TsFc4tiXwv5h2q40GDYzIECl4Z+q6SlTgCFRrIn
 tbms55PV3PXfGYdOrA9+KnJKQQSzc/FEvFn+HVryPs+lwFso8nuLJ9J9lTea+2quYEIIg4qJwgq
 O2PxBsGOPL+3rKKeV6gcx8Oja5xWQa0gmGHRBfgB9ldzIASNaAlozqxaBmC/3Z56FCKqwVgzf3P
 Hhhe0JvhQoflBVvBkd4hkRXC1p8MyIBpL8rvue4XQMjYKtbj9yM8fxxrqjjWV8tIwmCSwuM7DGT
 z4wMnr81b9LhFaVFNCQ==
X-Proofpoint-ORIG-GUID: Bn0VAcTTKZytPyYsqeZrLdboWm-IWjLL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080051


On Sun, 29 Nov 2026 18:59:57 +0100, Julius Bairaktaris wrote:
> The function enum of the IPQ6018 TLMM does not match the functions of
> pinctrl-ipq6018.c, which have not changed since the driver was added.
> 83 of the driver's 122 functions are missing, among them mdc, mdio, the
> pwm, mac, pcie0 and audio functions and blsp3_uart to blsp5_uart, the
> eight qdss_cti_trig_* functions are spelled qdss_ctitrig_*, and 91 of
> the listed names, such as cam_mclk0 and gsm0_tx0, are not functions of
> the driver. A board that muxes its MDIO, PWM or PCIe wake pins fails
> dtbs_check although the driver accepts the node.
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
      https://git.kernel.org/brgl/c/fc34af9c3fe33985169ef7ee6cc46b6c2e6a5c7a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
