Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587884;
	b=kWQo4mURMuHR6ecVNtFvCVK/bYpb6yWbIUfzOx1Z2bAdyg9Gn5DszUe1bE225JHbnM8k
	 WTJLC+mUKLcqvCtdba3+IHoakalhEx16JO2aH7PqG05GCoF4x4N9luUWssdsAd7DrMuKn
	 TgdozQnDPYHFR8a1MLBawKwya+kk63w8l6p93xOih69kzjL6GrIhX6y8SJPo64BRrYkak
	 vDQT7/YZZCRhpTv1bL3bdUPxa8JAX9lBiP28pDZFS6ArAko7QUzSoe+TQwUBMzU1IYpen
	 QyN6vYKWcAFJzBlTdVpfBk+4hn8avAXKdH3TSkBCYjJhaRz6ESvPUlLMd5VydYzv7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
	b=apSmfE4lneAhPNmjTP+s4C+dDSL5GRNs63SgyIlstzD4SaQq0CpLtEj5QuSVSVToug/A
	 rdYOjVf18uV5MmnS2vF/zHwD+U7CfMENxyWWs+e1+jvKdmIp1C1GFoC+GUeHx5E3MieEg
	 Wm9N5uczi2X880RUQkUjqXWSu4c3AV9yJOM0rNGguuTXOwvez0Yd2510jl8WObNf5P+1x
	 Dh04Lfwh0H0qhbC74L1Pn0Nz4PevglDoANFxktY+S/cP2z5WBtn15TdDoswy1WCn/Zlu3
	 WSBcvaZ7fnJ0jiY+7CPmBUbhfckMmKgWoDwG74yaT/JXr67UKpslKAxxKULG7HMbJmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0783606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0783606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5T03189083
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=; b=GLQHKTZvU2u4rwni
	T4TFWvSvyxoh2DgsZlCiLuJ2p69Z7AWbMBhcQcQdPJUGf9mNeyb7eBagYI4ZZ4fa
	vf/U/G5iWSvTfZGmG0XOT3/3MHLTsZC2y4d6wkEXPOtxrhV8w+bNM5agd3QX5R1r
	4YDH63Rs1vBWokS+0d1Tgf5bpsdhU/r7XDbLml58DfFGfUUSBMsq1ibOTE1Oc3SM
	VuaIDbixgTM8j8xXzBR01ajUiw/g/B55oVVYhZtJJ98OndTTPhNsK21ZlFxu9N40
	hcpTquynVe8++9dXpwdaERaIi+XTS7ERhcfDQ8YXSvkZjofMoRENsHCGcdu5j2sR
	c1I2qg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f587d5a2so2559306d6.3
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587882; x=1798192682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=c1ak3MEZIcHpinTlfyRVY/mvTc1sCtw+12XA0vPJsy9/wZe05+72t1/FasoRMXuFJT
         HMTs9ohbqRk3WUeW64Mn22cBYijeTAcXNTytC4t6g0/qY6mYQN7WjWXFfOcxiz/w5Al7
         7gGF+DQSSnelxEFFDALuapwdSwlkSVzQTqETYMBLkXSGmdsQSMR60Q7dFJRPpFIW/MhN
         +Ler5CXLb7eOK8RwKHmoEsvLO1EvpIqefQ9VDnDQvvvf5Qqfsjy13xFz4YYS+hiyqBjF
         5iUc64yv4zucTk2ygk45NbORMlFvvivH0EmYTMjjTsnYaoT07Dboh9hwIFOu1Lj+6lbh
         2qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=bzvi6kCuhC8R8Hl+xpRfzRsKMQsot6g53Ous5c6GBnhKfiToQLG+MSBKsH1mpfHA1l
         Gg1pdzJpMIkPsUCNoaI5nG9z+Dbwqvu3GixWVUmgumFTziiwQUMMLtxFvw2KnXy9bAdG
         Rje5VN7AHdbAFpOY1ZlMrQKHKYg2wuAzp1LATqAYY+zjXEac9meXM8TSXMcwSe4+0MaH
         07lt3yOSoXlB6JZYEHt74ap1SberRhSNf7zqKjG3Bcs0/OUF/SPjkb75nqRc5mSUrAzi
         6A7Hrjs2Mebhv0xi8KJUJ9oknqo5yl+eyhs7KPVFpzePRZBjbc7CXrlBilbRBSfhn/cG
         auyA==
X-Forwarded-Encrypted: i=1; AL+hErEyzsF/iiVIkI+P0CPil+JaIgK/pjc8OxEyGZQgiI4400fcyB/jdAJwsK7ERwDwopfbSPBbUpyZEVGM@vger.kernel.org
X-Gm-Message-State: AB4q+uGFqc5f7gxgmCq+e/jfxcFb2xNGXg88i3Owu1rVZI4J8TW8/6YU
	/6kw/yEBtBbHwvEZZISGgx/mAIY7OMEtBMZJ4DjZjOwOIiEldWGEgoPBkYuN7dpNPxMn0AjXeAB
	vfD1w41kjlVfwpw1qRaVc9gdi9xlnMNjnUfYH+mMMQbs5XAsy63dBV3Xn2RkaYPvw
X-Gm-Gg: AZFdTZd/tDobCaBr/pDt5dxGjuLof2kgNhzbYVTKc4YL54wcooiLzbZ+XSedJ/y5F89
	PE3s4Tmdn7Edfk7ayytP3xPuYWJF12vdeLGhYaJ004GqjShgz/D2/AfNo6eCO/cvxWh+uhAJMO1
	s3uge8IpkI3+NPXaBchI6M+B/oiACrd8KHcFISlOoFxbxtOIW4C3BMQb/IZTZcsj6SVj2MRUlGV
	/PhM9l7zR0nXvaEmEBPpLrCeDJJ9Bd6Ot3Vl/pX4RYiAH8AZ0/0z97ZrQntKqFv7vhoezxiGmy6
	02lGfPwM7MJw+2JOm3tJx7eGJuTQhGNzZicS9AQSzuSW2OoTQFYVUUn8Z42wGjC2PJI0ioSYUTR
	NQj7HuDSbdJ5u4XU5sVP1Cx3kz1gF1cnSlAGLxVKOALeehm68FgZ2PrlkDkWp+dU5KF1BPTqSPV
	seWCBK6g==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804484585a.2.1797587881967;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804482985a.2.1797587881623;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1563898a12.8.2026.12.18.01.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:00 -0800 (PST)
Message-ID: <6661697e-1d91-4644-8317-73547e37f198@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:57:58 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep
 state
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8HLBz7EtzknN
 78JzHNoOZMGNT/vSnn2Qf1Nuod1ZpEuKMk7bsttDBNiAETOvs9cSNzgSyiuhbefLrDvS7D8YjFD
 zZSzE7Q5srxwoknwBZqT0u59mWUgbGc=
X-Proofpoint-GUID: aQV3bwCX0wnFpSrWe01knFUs4te2Q9Ve
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2503aa cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=79uk6wlpNP8uZgNYfaYA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+5hCP5OAZIZA
 qbL+9EP9t2jfENjD4xVUHACeCgPtiACSh9YWYoYY28DKo8fcvcLgpWJ5rGCQG8WvhLZd4oeVmcF
 MFyJxLdseSJDRwsHaIOPCqEHhYhXeVyVoCqo4G3Fe8XLuIvLr6w60sHhjfaj/qT0l/b3uUifE1H
 PP2guBGR2BcBDL0ycxEF4mYtKlcMu/yfpKonBGltbWUhxvAWSq73EDQEduxCimbib/W13g/G4Wr
 StdgrKCGXx49yTUAhF3+bX/KOCWhQgHmjWsndkgNdofoGXUyxVxgwSqV6g5rOAyYBHAFPw55WEL
 waoVJRY9SVb0SaUoIj9YWKtn1jRCl1XqAPS64YXtmr35r5jiAFzotM8rvH0EIUhdm2HECfZyLtP
 ZYzbOJtDTqb76PW3CUJyOLVYaqh1dTBXUkI5TigC3P5heIxc0kict9p+9EvtHdbyqKEW5kNaVUN
 uUnLSJXYXZxEwZLoObQ==
X-Proofpoint-ORIG-GUID: aQV3bwCX0wnFpSrWe01knFUs4te2Q9Ve
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
> Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
> the port is enabled it would stop receiving, as happened on RB2. The GENI
> driver now skips the wakeup IRQ in this case instead.
> 
> Add a sleep state with all the UART pins muxed to GPIO, matching the
> Agatti and SM6115 boards, so that the GENI driver can switch RX between
> the UART and the wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
