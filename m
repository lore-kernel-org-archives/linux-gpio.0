Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587898;
	b=zoOOWXu6torDe5jQGtSwE/vddckPUJZdupBfblY6XbwviT85xtjTwy0GmhXIyv8kdctv
	 lVy1Ehd22y8gr/N6x/3znxhCa/QGHH8gVouovgFUws7eC0seQXlYNfQmuLD2tHPXlt1ah
	 1QROdrFDqlk77+oJwT9hm2V7t3+nU1wY5u/jqmA+NwjhUdwGxCbw4oBf/7H4ClChrNGBJ
	 zAfcyUFEJl4IKVUwkXjXlVatzinCZ6SS4DVkIuGG0cZjhOMhCOWj1HX9YitKWuPL5Becb
	 J5XEEVTp/Qa5jiX7FLfVxpT1W6iRFUgG+IFij8QDJrvXaJozeioaBR6G7hmpBEr8e1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
	b=f/clTKM8/5o9XBQzYuaTDdBGipnZxjR7XX/TMhIYQtflLS/PiKvH0YUUlNUgAmvO+DkE
	 zCbjtLnVXk4LqdkcWEcVSk9xKpiX528R9TfMkRmt+1FFWRyvZJILqxPiA5syBrZJZAvyR
	 duepKcz75RTx3Nh+ShSmS4NpTqIlau65Vob1SMcWyKBpcNtkYtai/aAVqvwMVDyj0snRB
	 1T4kWP+cDGGTH4FGF9x7A3XodBSxLKzv+iH8Ilj/LEva44xoDziWr23+GAoFqGUbaQBU7
	 N2nb6AaEqftgZJyxJL2IgNYhOOlgq77M++W2yEnnh0BgaLZiXmbnwewS3NgsZAzBaZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7719D606A33A
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7719D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwqA1844581
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=; b=L3JdlklZx8/0aLb1
	H2qgebgoZyP65b6yenspKJBXCu7Z+c8UvWl2wWRTtgpNGIv566f+JaTt5+vQD05m
	Ttl7bXhhXMr86wf+Ayvtidr5rMpuhf85mW3LgzdQRCOBoCrTycrvFPFSJmTHxnwn
	CQhwU4skQ+/ay9pV3uQqn3toSAQfvqVhvpmxl0cdaU1/ik2HGa2D8O6V45EO9GJ5
	HJsI1kNuwo9Ezl4Kj2lRSzSv/JDuX0aMXOzrx6IZn8Ic+ajK4PZL8DdsMZaFcS5B
	vTX4FtS6TPKo3EDGKYcdJ9O5OkRmPa+tXXdfuvFrCmPwtBRyXfto99VDbPp21yPz
	LQeFrw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0vvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:58:17 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f587d5a2so2559466d6.3
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 01:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587897; x=1798192697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=JKlHFSmbbVSox3E/yPXeFxFVGvg0Ykk5qQegC5jLYYWZIdP7UhKAekWyugPS6n/IXb
         jONxzleoEK410LPNLzTg7oGH335kvOtZalg2TZeWm014Tga1hOFwGHZl1m8j+uvjLYZE
         q39JkSQOQDAkwZwfJB32tFi89zRixYsEUskHc8qLm2UMggzP/fxKhYi+0dL3ntvd1Yji
         PUKAlmTJfcgLZFblft7571gcLvPE8kKB+dRJkwdlJKeGE3UMXOsL9u0a+8O8o4Pcs3Xn
         sVU+nUF5And02uO5kvTVZeK9IgkfJnz5JN8kUUPnW5NwnAYKmtQsvJ9JC3aWS9VvJh8W
         JbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587897; x=1798192697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=cr5QNViNiQo6o2P9wsDVWPxMpIylendotIiRoipTWWD2jDIoOHGB16h7NcgnjWe949
         kTLaMcDJkyR42TDsZ64kizMpEd98qdVxX9gkSnn4LCHedV8CdEglCqDDFqAbJBqSgSUJ
         iq3gXvmJPXxd7AYKGBWBBrH1bGRPsq4b4yBG64nQv3AY1j6DOhiv5XfMvVuMH88kDYRz
         aFJHIy8cLC8Pp4o14Zqanq/deuRnDwO/sJnFMwwX1o75s907r8pk9+Pzqoe4iO4VzAxF
         +RP+tdmBhNAX+KadR6bsNPzAQgAz6YS1SmxFL53Sa4Y4caAJQg3SsYUYjU3T93RfpkVG
         K1Mg==
X-Forwarded-Encrypted: i=1; AL+hErFemY4MqFrMHVs2XkO1tvntDsNaP0aQ/o/B/xmzbhD8Fd4dgI/bggtkpExJfdmdhztP4UoX1rCesarW@vger.kernel.org
X-Gm-Message-State: AB4q+uGZUYERdDI2eSULvr9lb99JGLpP6z8kP1xZxhMoAdCFCQeV/a+w
	3qTDPCUCzyhmu9rBpZhVTNYvKsYItr8Gagw0Sd9NLwaYd2Rr4CIjxSpbMwS5GkBDnirOjU5KPTt
	cNm6481Q0gi5biTLSptvrnl3qtMxbj4XX/cjxDOetuy/DpKRkqdWUHS5lSkUVaNkV
X-Gm-Gg: AZFdTZf6eTXyuWaZVE9z4bxezlK+/GuJSlDN9XhyQKJepdr/7ykyzicN9S9PsKjzOdh
	F5iwiKUE3/eqEDTr+TN43dSwnnhV7JCF3l3I3T/YaTYLIokjY9n3ka+5Jlf9hx6dh28G3AQmMVn
	ARORJPz649AdoDHT6ropObxU/QnsfG4W6x/i982QSH/USTPThUhwCTkD/PIpAQwj2b16hBossBf
	CPn/qD8IMePDZ/dz3ZZzoIxxWdVxAmid96xvU7GGFibNoxHVhyhJ+XuKmzj6OwSPSzieyMpKGSd
	MaXFzHQzFvHoSrurcdmdxhjt51DpudXn9bu9MLVRZtlH2rfJ3LX+gH89CL/NcBngFpPHI5rLfGL
	yprLWiMGaZznU0UFDOZyKl6ahRt7TLu8qakSDgSTrsDbnvPYx0cD+U3mIekAWJj+T/KSVXe3Ysy
	kPDFt/+Q==
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710887285a.4.1797587897081;
        Fri, 18 Dec 2026 01:58:17 -0800 (PST)
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710882385a.4.1797587896398;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3789796a12.31.2026.12.18.01.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:14 -0800 (PST)
Message-ID: <b2225d02-e976-4584-93ee-cc30ea2efb41@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:12 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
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
 <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1NnL7Q0gO5mTrL_MoWIoMkfmXwFt4HCq
X-Proofpoint-ORIG-GUID: 1NnL7Q0gO5mTrL_MoWIoMkfmXwFt4HCq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1oUyXDEIJY1m
 h+nk5VYgnozvLt+AdQ1JnsjMyuUn1Bb4qhDhsxHTuCIDUyjs00xX1OqpFgDZILmU1Gzwts7Oe3n
 U2jB/wGXT4j1FotCDoxgKEWVgVKNYC+fbKY0iaK2r/mFefz+ntQbHE2E1G+pvUY3CfBdrEymnez
 wUdV6tv8V7NxF+pTqvKMpxSFiu7O//9ynsg/+KIF/lZgecH9pjAlFms6/Q/g8K2AhtSfrzQ5GE1
 BrWubJXVI1GlCQXJt5ktIWvi86V6297wmPYKa41Y3nWEVdeO8BnP7p71z/YgcPWG+Xnx4O5q/gs
 8YEMqZUvmpJgvpB9cZISpde2odJy87+oHwa8L+X7grqV0RDUdcdYFH85LNncPzX4SmwvvYg3+ZY
 SdYBgBDiXSvh6W4XKydiMbNr1a2C1/uPV5ofan4OQRLdYZ9mwmRNB8EN+wd7AwSKXIHk6iLRPac
 PwuKYRi+di9sv1ZTyKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+Zag1FbbJiGG
 c/A92rWNkuy9avJoh7J1ZH93bHHoA14ANbk99LgelEgeTeY1qOwFpxeoUY4rIojowq+NDPH7wBB
 iUb5y0+TS8g880b91gNXMtqsF6tJA8Q=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2503b9 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=oDBlyXLoEaYTYYZA4G0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
> fire continuously whenever it is enabled, waking the port as soon as it
> is runtime suspended.
> 
> Trigger it on the falling edge of the start bit, like all other Qualcomm
> platforms using the GENI UART wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
