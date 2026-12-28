Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455095;
	b=UKodcKeSkZIhzOr6r5cF4Oneu10Jn91NqoqwDA2pjkkokDpwVuIVc7cAZXwtYUZYEXNw
	 Ojx1/oZEaC5B2mDAUFwYKxA8YDkKr5Ipv/sJYm8QCnlMuWKlo1jfxIW2JyVHesMV3lrmW
	 DdXOtcjr8sLeOJ7ds6Mjo3uh7nyPIcs7AlFoGwK3Bc83dqsBAFdEOT6vQh/hziion1Wws
	 yijbXYSqqAxSvEvvPVVwXYaEHK8zPTHlTwNLILyaC5sombZaCqDfwuqzOHjKpnF76dGtf
	 L7Ta/gAzyzpOPZC8uutdDr8pu0B1QQuqFWOjXL/RWyWN+xkPM7NP1uc14K9ApapAZwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
	b=u5Z5mI9/XFF6ped57KKlqE+bi5l0aSF53I+xUoN0Q9M569hpFgSMpolVRqoUYUYjTVNy
	 8j4w91NPiXzUvSKQ1blEZOyT2NnR0Wh/YSyreSSj1QmTvrURITsp+ciO8XtZWreZG8Xhs
	 LBRbFuKPL8DY3YzRiKidOZ7YEV3F4MLmG2za+/fNA2ZBEI1jqF9V64YA7m3zt7dFcuKQV
	 yYTOIOt7aghK5/LkdVgx9Wzf0IDlmpc5WvXpa+MycsqxMXdMaRyfcOUMGacmEy2r7gd0r
	 KW5osoSDbJQXIfNn+jwiiFIKPFPSfCTTbURVfyIPFbdEAFVIUwcyBLc9TIcoWtfBlJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D05606A682
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D05606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pIo72618357
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:51:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=; b=TjLadvqVDkcSLy6I
	PL5IXSaW+em9RynHfBVnJFKQSGcwtsv+SPloxAqQ+CUb7hF0xomHGiC6Iq+2h2bd
	rL8tSMPgLWajeMS7sUcDiOiQYLBBmSFyu336YUoQSP2rVjVS68FLaWE1+4WiDLdW
	I8I4l3ZtGUhhKhpImX7ULLNEj8Ez0LqXvTg+kRmTFnwKyIrsqvhFKA5PKNAQYGY6
	t8E1CwMp4hrIWHDoS3h2kmfMpc9NeRO2OxqQ7vd019CeC1feXDBWDRAb5psWRuF1
	Y54AU84s8enxKozlsPGmM7aYzD3kJNUyuAleneUqFtJt1nQtcq2qhysHwcLKe+9o
	IzidSQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vw4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:51:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so5765557a91.2
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455094; x=1799059894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=GQpcsHVQ+rlKBxDW+SJPeABin3/nDcgoxDilmWl3Qjtr2KVmUjeKsl4VRZpJRfz0EF
         GO4EdMt82jBZL2jsZ+Mt9NHzGjkBKjI8RArsMsfz4mxxPPQLRRxcImAdd4mUe192S1HU
         tRd9pqxWRDaWHlHf14KG7UVJzcCWj8sfT79ruk3ZMdItJowodm1/4Ee7xbmX4QTR5Mty
         2kKU0G/Ce04lD/oTiCr7hn+yjwtJfaKSiNZSzOOWSF6aHDphBFfW8qo/tTk0GUqe0STy
         46/eYE/AisCRKmS3/KWWGTuo73Em6FuBXKdSFjiib8p1W+MqA/rRtS/L+56OmyvPefpp
         J1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455094; x=1799059894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=pnvym1vdt2MksCOsfSx0LVYrhlT8UgNt1wc66KIusOzTE+pgf2wsMKyDNACkNn5Bi5
         STb0DTmuGHUiljN2f1ay+Wi+/eUEu90Es0DnqgdeDEI5YUtDGLY7+kbU1N78ErJ5GL7p
         gVlxHlOhaXoSN7XBIVyk9KxaEMO6Kv9ABDkYI2fZc45+Y0QXZm3wzc/Y5nbrLsy2aR2M
         pOLgrjNt1HaXwKr5tfMsogvelPiUCIS4cZbCvMDEbuy2HIOR/0ajRc9zOC+3YVM1R+eR
         D1zyfFJyOCZsdwVY2wVojOCBumRz6vBSvIJP9NtOyahvCgWda1lJjZoIdG4H27CmGOoW
         ybCg==
X-Forwarded-Encrypted: i=1; AL+hErHkBO8X/Ci8gjGwHHJNjhx6eTcdL2zsA4WibtRgCJRBlJCFHYyonkfgp97nkCanxrNH/1vwdrkTK37B@vger.kernel.org
X-Gm-Message-State: AB4q+uGBbL/id/uKZrmfWr6zWinvZfpNMRk2q1HJCyqUpNJ7wL5Wm/2a
	wWUE7TRGhsB87D0ERHD7kpBrZE2XW543Jqxbk2iv91LCTuaqeqq32EtCGzVo/S7fS/quwX623LK
	iz1EVZGuxD+pmRN42ghfzm3A8TNxsKNY7Mkr20w8G8qCTewrO7Ta9Wp4e2luPFnsi
X-Gm-Gg: AZFdTZfrre9TsKGQpS2P4giDaratkpHc1PIQ5zkteWT4XC7ap9CZfkP0bAEkaaWYwbT
	5A9XfkcfsJu40BBp/trsr5GOtLLr0ZiLIWWEp7jcKy8Bk+Z+SRbBmBpGuoQydUIv0NBEj2azYtI
	rHvfsrhogzKVOzhXBZMg9Aiz8z/TuMvq5n9ORb2Os+D4krpk5QMUwHRSIRkBBJvlQD9ZwpYUsxM
	N3KU9/UB1xdjdpq8b/iTUV+A8xNmqtFv2Wvm9JVvLsv01PpqvtJkuCUGH6cAuM3V17MvKg6v0L2
	/zBNeS+lg6t4utlXuR/Axl/tyx69S2AXcmYMBJvqKByszsjxLAc5tsFOUqCWJiX5b0NM6NJBAJ3
	e4Mfy4hK7/g52jKqFVOI5qn+nnfq0vL5GIed2vTFd+B6oVvu5YfPfvncVY/rsSfCJWqXD0bmSsP
	HrFR5YkCY=
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432147a91.56.1798455093794;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432125a91.56.1798455093293;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm18050980a91.1.2026.12.28.02.51.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:51:32 -0800 (PST)
Message-ID: <9a9cafdd-f24b-4748-990a-e0a858867741@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:21:28 +0530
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
Subject: Re: [PATCH v2 1/3] dt-bindings: pinctrl: qcom: Add QCS615 LPASS LPI
 pinctrl bindings
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117075100.272535-1-karthik.s@oss.qualcomm.com>
 <20261117075100.272535-2-karthik.s@oss.qualcomm.com>
 <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b323f36 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=RNBaOA7U7YlJmn67oloA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX8m2Px0wuPss/
 DO81emxJsJ/QZ6E8a69g3Mfh/p1D/gUQnzHBTAwSfKvBVVHPIN4A+q7VAE3N2Oxgfs9jsNSpAf8
 NTAWZYqlAqe+DMupiU69ua+jTRXEdUe72/nJiVzIC27HG/3C3udQbyfTF9rjc9aEhUD98aIq2yQ
 +/srrv8LWb+zFZFCCh0atJdD4uEBBsCnLrJ4z03ybSdyIbuzA4JdocH/odJpHNQsPrhamt16wdA
 2d2AtazMEOl01/NtGtPjcUsRYp8cF6SYcWH5FjtYrONaDYQu9sKGUamJ5q2qarVQ6RkmyC9/3F/
 8xtf5H6FQm1o2zWYH003abMWqRa0qliDnkE+IZvY9jRpszJWW52/dEUBYD5hUlrE2tdxMaJb+Gx
 4lkwLOpFpa44hVwNwTuWMJRr1kxSXwoYL2eq4bmzbjR9bPBQzfOq3XJTTXwwHn2y/VNS7xARlSF
 xLcRB0Gw0px8oTcKLmg==
X-Proofpoint-GUID: uiq_iPQucZ-fOLIaXsDSodlVAu5-h26H
X-Proofpoint-ORIG-GUID: uiq_iPQucZ-fOLIaXsDSodlVAu5-h26H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX55jGT9g5sIbd
 gA76rhem6EBZPWWtum5nGA0eiMI/iNpy3bDgoJK5AV5Q23d9eCf+gVgrMGXpgnKeaHsDsYFNAcK
 6FnnYUbtsaYbtICd9pFXfKsnaTFHdxw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042



On 11/17/2026 3:51 PM, Krzysztof Kozlowski wrote:
>> +      function:
>> +        enum: [ dmic1_clk, dmic1_data, dmic2_clk, dmic2_data, gpio, i2s1_clk,
>> +                i2s1_data, i2s1_ws, spkr_i2s_mclk_a ]
> It's the first time spkr_i2s_mclk_a name appears. Are you sure that is
> the name of the pin function in the datasheet? You won't be able to
> change it later.

yes, this is the name of the pin function in the talos LPASS HPG.

Thanks and regards,
Karthik S
