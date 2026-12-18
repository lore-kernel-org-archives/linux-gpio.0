Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589800;
	b=ztx4HJQKvm1PMqUjZjRzu0LPwKph3F7zaD9TFHJ/bxD15xi9AdKWV6FoqRmjduPPbtPg
	 giIpvdKpt0vkm9eSGblHJL26gbiC9sGckZAi71Vf+nU1CeH40hPN4rjZ4w6l7yATHpmz+
	 f1mfpTjliA2RxdjX/7nXvwa+X40mekDWLvOmfD0YeHZH7odi74Ijr1z07HiHZdqrvQmnG
	 kynLaNYu1naxhkiGD633nAMEEbEuwii2PelcRNms7xnx6T2suxYD8x32GyO5eNvEvpNbN
	 zDGIlr0W61JpNSZV6ySw4lmAdj4FOzfDGbkM8gByei056Izrk8/A0zVni3jRO6ZpV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
	b=YHF6gwCLKq8AMciJaehKGQNDQRJWtAKZbAu6Uh9iRmxh8QNs1JC3AX+kCpTHTszG9S05
	 dGHwsruPZN4x+0/Vik9G5p/r2+i5pPXajrIgmCOTComdytTdIhK9HMJJlqTmIY+6YdW8U
	 BDw8YgzoWZVt/feQe5goV7HE9mdDeNm36AbhpHN94XxwDLVA30OKL4ZrsnznVvsyMkEHE
	 ykUnHd/mH775scWsPPsmsQy0JllWgHDiwNc1N2QiRdWQvO3mrI5GUDI3EEMTlearssVXU
	 9cJAsO/l2mRU+EsyjHo4Xzmb9KiyUGYVWeT1092aiSm2jvAUFiccun2n1uMrmzB6Iug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jtbg/nIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20D7606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20D7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jtbg/nIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7xk479506
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=; b=jtbg/nIHmsMyIPpC
	DN1rGikNXuSNQAeWS54uFAfiV5M4TpVC8fvR8cbtjWrf/6u0ouNqAwPHZAo6XRrF
	MazzsXfsNJCozpjlNhthyaFOABvq6LGlBWYyeWWzOjkkdzLhVnphRRbuJM64QFk2
	PjCuTLjJfAN6Xhm22b1mM+dMWWlsRp1YfshTaJq6+p39fDbHLc0H/6VJw327OXNt
	PWK4jd79QBYZ7WY+ztcOfvOEJc0+uuLaVDZdjZbN+CVATFQyt73tDT85uCBfP4PO
	IZw7IHicl6TpWIHpJyNVSD3bxxS9lyZpS9nSS7jYlO4/B9IWSqjtAx4ZWVviKExy
	uXp6gg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb7gy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 10:29:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso53525485a.1
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 02:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589798; x=1798194598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=ilsrB3S7iRa8Jqumpyy4S0WnyOvplMDpbtuRSNBXqNZPBlPs0VFeHU+hwWVNsVdEZO
         vdY6/cYu+vHDuiY/RtU+vtk1XaDAIbV/vw/etw2XOFwWUZfsROzABZ36E3jk3pHDSxb4
         xQ/+91Fp/ggPl+QNE8igxG/udHRejBdui4mvy3lcB7nUFRXVHWNWv86uPEQ76SBlagWC
         ceIDQRkjShapnEJ3AXEUX0oXm0AaHmy+AuXY6FoP6nYvClgzvmhnMsfOL8OypuQDaNed
         2Oh4Q9aK6OUw0u7Sxyn1JFinUUPMVV82wXOpPt7KUOcMIWPXSIOrsqheGsxCXttJV5Zg
         j0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589798; x=1798194598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=X72WdOnDIaBTpWCObFYpXw7mBCdBZ/C7oy4HcA6vU1eV6vpb+yfhx38xAlBEUBUyZ+
         ryAF9HrulE/gJpo+0OAeDq93r88M7srUSfcmJyrNVxKHPyCGJNOiTukAXhraOh07DdtO
         U0Ikf5clZsZMKq57tpqretJueYtiBtNO+LRjtWMrKl2bsma+vLJqdC6T7au9M037egzV
         3WH4dwQF5skV64eS5M2H76GgFTe7/QjGZOGzbBY1KtOYToe0w7h3hSlkryHtkv/BR1Il
         wE7z3X4sjzl6hJ4uhhKV3IvoujUV6Z/mt8O4hUGZi4kUBivpKGzwihs7AfFKwhg8xrNu
         oTRw==
X-Forwarded-Encrypted: i=1; AL+hErFHNbHwbXrkkXtWJOQcchH7IUf3A+pR7EpTZJ/3f5bxJOJICtfe8hRXDTU2HGHyJMI1dLZhZdFpKv1F@vger.kernel.org
X-Gm-Message-State: AB4q+uGqdQmutFw1wck9CCNJ3q0K2Dq2CWTEw34BCynThE1wv0p+VFjX
	yau+zmRFpZ7ZoZV35tmXHRa2o7cgv0NQ+e/kYTfbebCiKX4byZI2/GUscBdQNWWpBnCHmAERBG2
	xPTiaKXFA1va+h5F5f4PgLyPB0nLzon+b51Bf1tWg60eeIrBdMZ5oiJOuXe1CxENb
X-Gm-Gg: AZFdTZdlVXEGG/W/TPUUAUKWNRzk8Xa/xBnf0c9pUsWyO7f12ZD8S8H00fJSLr6IACt
	cyiGKCg+khxok4PcbbSBXxtS0X5/XybzuP3hXpOMW0hatCT6qY4oOlPzYP/UIAeJtGGPLGJsniY
	w65+OXWMGctsGWHioEFyzOu7xcPuTVp+qSPiUNz5QEcIPTyLRd2iVMY+BxLJTlyRxCWxpImSCLr
	bW4bZ4SFqPFcKlecHfSYjdpMW+bxd3SKzbDAOyrjzgfhQXixHulyffWCMhAJzkYdNvDhKp/emMW
	OzoKlWoCCgHf2WdHgsavvVny3qFo5ZdTxOBBnLzTg2OzpU5wFbk3ZSiofHHwgavMSrSGJnZrnSD
	ThSSDx9Qbw4DKsCXHCG8GXaS6zVGRq0J06Y+PLTwQ7FLM8auruNTT1krr0twmV8GaWIcpyp8txl
	1CNpfC4eeY2/leXZOYtg==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917540985a.0.1797589798067;
        Fri, 18 Dec 2026 02:29:58 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917537985a.0.1797589797601;
        Fri, 18 Dec 2026 02:29:57 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3895627a12.29.2026.12.18.02.29.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:29:56 -0800 (PST)
Message-ID: <1b7dedd1-28dc-4479-9eff-aed2723e203d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:54 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v3-0-46dcecd71d78@inferno0230.in>
 <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX6MUfz17P8/r8
 9/FbUjzhYMaxjw3JiNHZDZU69wPA9y4AZGsvaB8vq4KGaOlgSmdibmFedo9ltgidQyPnIHSVeGX
 0q3IB1BwJoe1Y7jWFPYi4ITqkqHY6+BNgHbtCt7SQYY3S93GW0ALMqVEX/aXf2aqMX14SjPzcam
 0bUzWbEsDnvHCvm+LU/fVx9suEVJHeaRiFhAplAfujZIyLAlEDZusx3yVy4mKxvPfr9SS6snf5L
 dejBT+3t2V1fA6LdHRhkmFK1Db2C2VPcKJyM6gQZjqrG6GrNJiMV0XlTLq4NeJ4id/dWs6AKMxp
 A4LmHfaqMONYT2hz+a3oGwaX/1bR18dSN8hps0glLTXhQ/woLW0gcuNoQq5tYt7TMk+OdvTFZU6
 fLmfAVt/L38YZfwO13+mvzmIIOg9kkD37ysMkE7W8ujPVLtQZZhTKLwiHrRMNahrwyNL697uwTg
 HeD8wnBe2VsPqfMW+4Q==
X-Proofpoint-ORIG-GUID: myDjzVZO6JWXN0IkKV_rcI9c2X45yteW
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250b26 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=RIGJxbxSR6RGYj41-LIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX2P7KXvmY5DOh
 IkzVlfMAvQkYa+E+C8Tg1CGL0FwWyMdAYbtqHfxNOEILg3vwGosRnzBF2mx6UMZeIi5AJwFZRvj
 kCzDgb9m3jtKs2pOTBBKk8jB0bN97WA=
X-Proofpoint-GUID: myDjzVZO6JWXN0IkKV_rcI9c2X45yteW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041



On 18-Dec-26 08:46, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Please set .i2c_pull_bit = 13 in PINGROUP so the common
pinconf code can program and report the strong-pull
setting.

Konrad
