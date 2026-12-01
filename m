Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140410;
	b=IfUbRcy2aBShCO/BzHd9jZ+dFF13QDDvkYtxfrgAAO8OhKBI/HyLDxbYj73pUpWCh4iS
	 bPl08E0ZuUL/JDvnb0W5iATT6F/qvhSL/CTgwwySm9k6LOo/IZSpLmt+HsUOA0FLT7wdE
	 4sv3ViblIJyPpUv0XSzU/MApAWwOVEodwo+r4Qtr7XiXOjx28+BlXEwPn9BJ1PZOCgK0d
	 rokFcpBy5rlukhATtxx/Q+wQUJ75hr7dgdiWuFZImyZOeGF1CXaPJXBnTQydNKLfJR1S9
	 w0PPgQaRJ5PoIedXvthYdECWWy3CYrqZ8d7KgJg5DpCnJIkWjjAF3Uw8yS1Phf/aghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
	b=GocNlXgEUe8WXQ2fy/wQYhZYLaQtP7qc60n1vTQ56fZ4YYDG10xRKU93m98acPZufNKC
	 9oXoQ0sN4E5c8FXKF/GLtP0TzNDjd5pr74EWILRe7inbMfTxSFGghALmUqmdzugXLbyFL
	 xhgzmQeJutAmfqNyDrku4tNSJS9X1OwIhpc6sg1CGCtu81Yq/1yjocvcs1Qg2GBRJvPJ4
	 1VMX3jDyKmzwGQDoWxVwch+76ftZxL/AcLw4n7Vpbqt1sxdwOHnxr8tAWIWGb2cnhgdw/
	 iy8yGuySU87ifFUs5xY24DFLpgGYz7nBL7COzTLDHmjsw4uw2QjKnXSeN4RV0DtUekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=egyMQU+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhA0Ek9b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9BB606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=egyMQU+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhA0Ek9b
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Hh62931660
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=; b=egyMQU+VtjtnPItx
	lO00sfKrmANxEmsFbMtr/PwTsY6OI/XJM94Ba8IIoNiNKYQO4hFDnbtFii9vZ2MW
	H983vY2H/inRj3od+SCllBVWZD/7xVA9oqrnPuCQMFYp7OPUUdKFTSG9qonawhP+
	TG41UbtxJNvf0pLUH1o8Nq6RcRIJT89XLfIwaOxWYhyvVed7SuZPM1++9fz7SUbB
	OKZPJwE3SDM1hRMDeXIl8VnYkdz+DQbGv53XEr5Dq6zu3gr8VzLKCE5AwaYXWEs/
	IS2jvCvrOT5E6t+MCbaQnO2iQosuOeWIR1vb9Kn5NLunTVI3rze9VZOb842rvXss
	4i1+4g==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb634hv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:53:29 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso501459e0c.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140408; x=1796745208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
        b=GhA0Ek9bCBqGehLo9dv7qMJ0CDlBV/P1xg73jHVqWIVxB5UN1VhWtqCVvkVD7bYSQK
         SRatTiSMaKlaseKmy2ncxtvllB1vp4oqc6/1pLU4VUKzK916vmnbptl+A0CiO12ohlL2
         uJ9lZqHpYJmPr41rdFv82rDPfzGnUoEQi1BIkMSxkFMDp37Wxq/LcJ/fq6g1/ffT+3Ev
         RIGn55OQAR99Nc4pfxpbd7Sg2xze1j3dYYf9iR2zLQgW/SiHhNZqOVD5S5N97+YNhSn0
         t1VBhvcYjImPG8JLcpZQHZuHRPke9u0Nl2rnlqYUzYWdeyZ09pPjkr8nZ7ckE9CuNqdC
         yk0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140408; x=1796745208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
        b=sZ+LjoTlnuoHpe5LBSxJOqmBIHrQ0N4hed7WSLSUPZ/57a8o/6Evl92SgF/L3KUWtj
         S2ky0hka/WBndSu9Yt50tC77JfSjqFeGrH5/mSEzlUO0XB5DeQtkHaeiLBbaAhx31Ybd
         9L+qjRnz0w8u3ZhnDdNcdDBuSwJFi5uey5SaO9x90LaFhmCpzvPfeHU64J8N88I+VjUw
         0dAypYhkJoHanTe7YyM6G2j0EP/QRTBBkultKxMIC7nwUNyiMcc+gjgnsSDpf9LwtdK2
         iGu/WP4IqDlfdK/INkSEyJKDiVAjxluUO2FSmSYAWavFmUVELh+x5T/ztZf7WMyjj+cQ
         /b4A==
X-Forwarded-Encrypted: i=1; AL+hErFWZPVRtCYWAehXslk4WpvI4Q/cmwIS3lzE/sUg7yKOCexEKWxAwfccMVqkXELgqzcUXWJ1A7t2PcAb@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ezsd4slBhPdY9VL3+nt+0Gq28Zoervwxtt8aykF9DHo5s8PTN
	i9t6LjDIyYPDqCMQrtViNqbJ23AXLoInYqbMK0vDVLqZjGV+u1H3o0YBdp0kq1iRzXedXPbB6U2
	5Vgo6je4PbUbHe3sLdfbicRsDOd4GdqAx0CDea4VKDyOYyg2TgEXzz0Lj07PbJrMh
X-Gm-Gg: AZFdTZeWXQ7DzH5qCPL8UcUvwjB0/xWRhLzcQUZ/ONFw/ax5f96wpQ1Ao670nbHuraE
	hVp5qHF5HnOyHUD/0ySxG/tH18InYuQ8FzCP6cHtIoQx3mO1sD2JeXBTvUGNrM9PSavIPI37mx/
	xNkE4SsHbcBBCDPTzDUV8IkdOw1+oOqAxYyNgXjnDOzn6mcARxOLDsL8uTInmxszx8Q8cqaQbNZ
	sJmPHOx52thgWykU9HmCRyFU6QmV5TwHfm0jQEqDt9nUJghKNbdZE5yyqgkYyJg2Z2RR7CdejJo
	/RYNhNZi9tO4NchxMSyEqj5Qeg98b4oUzFwX6FkS6iI3ymHGcc7IgDJSEi+2U+BKE2MdN1MlPUB
	6D+uZA26++R/PD+j4mcUp/fXIs9Y8+/E+CAedor2obR8IdiHohT8T/nzNpc9/mLvSFtpzrA==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29328190e0c.1.1796140408342;
        Tue, 01 Dec 2026 07:53:28 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29328136e0c.1.1796140407879;
        Tue, 01 Dec 2026 07:53:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:27 -0800 (PST)
Message-ID: <2a447b5e-5465-447e-b5ff-8a7fb9e89f2f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:24 +0100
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
Subject: Re: [PATCH 3/7] dt-bindings: pinctrl: qcom,ipq6018: fix the pins
 pattern range
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX5MeAZW+AYxiv
 Hzav6B9UVt37owJGxkRPBHHWNHmHQgV1RkC+F0D+elYR68U7sQHjYIoWPeVcoXgvh/57xFNyQay
 S1DAr0D9CXPUuv2QoXb64ZskO6xCDpw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX3sPTGaVKmSbe
 jvP8teJ1Xo3nUY1/1gZ0g1UZKOX5Gxt85jyesHCnEUkTpQU2LUD0E35+UbHmn5+9bIRNymg8pjG
 S4AIboVWZ8gnfqUCIKjeYwWqFpzNcti7gKtNADMuiN5AseZs1ODMi2wyQZEPcTawJPv/2BbWIwl
 3w58zqBYMfgVjEsleOOdMJBfUfhAMybf38acs856nb2opPFVLzsIVRM2XxIgJxuJg4jAm0DizOc
 ri8TE6Z6GVltHHSHhE062qudIxvxprMwzkFAgSw4eAt2As8Djq/OOGizDqLD99VbovGpeqgIGYy
 PMgryT04BSHOK0f9eFIMtDYQILSr+N/b6A/EUKorzLZ1VjSEPIATLBtY9EX5tL/Fl9+9rA/zc1H
 2o/FprECLixgQQVyzLeY4XvLctBI+OwhJT75YJE6eoMx+TLvkAer/AbSdLlcEv4QUXFdXQzbI8W
 UznoDBDI8moS4BfNTvQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0eed79 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=8fLUPrMjOBglEAzZzx0A:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: GeFQ-2XUwJLxd4MafY9ukmxqJxhbgJf9
X-Proofpoint-GUID: GeFQ-2XUwJLxd4MafY9ukmxqJxhbgJf9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The IPQ6018 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
> to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.
> 
> Make the pattern match gpio0 to gpio79.
> 
> Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
