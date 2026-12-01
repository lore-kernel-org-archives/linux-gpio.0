Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140418;
	b=rbRC2sbNs7yYKqtEu9jq+Qvr4W9OQY5mmAHxQX2qAZVLQXPs6xHoKTZSZOm6TZlT04/S
	 YkROQrVT45oB0mVUBRujgAsk5haH4ACBFskzs1c89n17MaHsrLWF7NHJ8kdkcVnRKCAfa
	 +ocRF1uHpEESWsS78DQL7hL3ndSloYYieUEqMbRHrdvVOg6PYga+AUXCTgbVoNnDYPY2o
	 skc9GF/VWr3f0uAkU+Ok3NHASRuorNd8cu0hT50BHeXaaJQRSo1P4jO0OlH9FcI5Pvx13
	 PRplQJrTGumdbUpXwt2bejlWrFGDgTtLqjCSNKW8gDc/jH++jo2fFO51Pw/tPL1hrHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
	b=RwEUuFRDFO6T/VwrDE3RkGNPA1gqtrv/p6IEluRHg/x6GuB359Yliy8cqnEHicSlOBd+
	 RckQIbmt1cZrXmFRZ7O2Y9ZVi/S3KO4xrnJpTCaW00QTXo3jCY25ztk02lAGo84ql2z4h
	 FiOGRt/8MPWMi47MkkMekpv6+PBhdPMHA6bnoOHfDu+dIfNR78GIFJP6u27p09EHlR5NY
	 Wt4jhOfju/v0RFGqkyCjWHLW0wQn660WNdx3esD/WvWnyNP9cqPFWD9bBkBCqBPZfMeVK
	 ssPcJlt/CUcNPz5EC0QroZCinKO30lxfC2vkE6qgAIP5i2hofKQABGucL4pLpufcvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmjIDqAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2+GwEYP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BA1606A322
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BA1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmjIDqAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2+GwEYP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wD01451518
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:53:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=; b=XmjIDqAS6bsBnZad
	i1mRYweeWviAitEXrM11V85Npt8JXJDaOZeBHAiMqj/racxjRcK557avu/QKkA1C
	7FOttUfFUuKr9JTGUdcKdelDXNI0Bjb/2Z5HYmRh2qzMvjZotHvkf/faMAJ2XO/r
	PwL48QDdcaM9mrH4bk1RbNV0xewzeWbUuuHHk8n0NIixdD3lR7883S1Vi9DPhvFB
	4X27mXVhhI2Y7Ldi0oYRjjz12RGWAtchOihEByaCOYCoQADShVsVZaRrMU48vh07
	NY4FmU77E1XUDMJE757mbW00KOYEAWhBFsCVgURS7F+Ey9Jeb4/ziaELU0QkUELC
	zn46iQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2ta4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:53:36 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso606803e0c.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140416; x=1796745216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
        b=b2+GwEYPQD8pJXHgohmC3EgTxTsNRirjzf9aNMnBlVZpRJ9j8TLGl1dv/2CZrxNdJG
         8JfIHjhL7xgMkaP80s6VlBRio7e3JMfY+HSehuQ2rCF7WuVL0IOZVyTaO/HA4LeGLMcD
         5/GecLO0AeF+MfVPR4kffv4DQMWAq9bmjnJnRN0wcU+dS7u/tegwOu9A4mGD6unB23c3
         mTrRMVBvZeAe/XraWsFYDCyx1NcL53XoyMTNKAH3Kj7tMkI3SKY3UEllVAqd33h4L00+
         HmtJgEKY1VpGGgeB7zpjRyZG14lYL0TpPM0VcJs9q1qQOWN8HoPk8JUXSXyY4VTHBMQ2
         ASKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140416; x=1796745216;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
        b=vBh9pmX46ZmrRigRDDwUThfjCcNOBdtbm8wGnrK6k4+d+Us7xnUPxpr1t5AWXJoeIz
         pGN7+n7tR4MXeVY2Xh1mWQ6Rrvz4z3kf4IliVdMTpjkB5srRlaUsgBhUNHmEjHXKg6OA
         2SDyxpQ733jlAHI0TZR0P3oENhIZTaKD3Y9jyzILcx7GMSs79rSUfIISedwz5fI5PNA8
         3CifqjluMgObaMYnBopfrHqt91jWr/C+JmSX4LQscrg6S6dCN/fS2uQLab7uPVb0whXL
         +/ClsvS85gCGQK6Rk2F/7QDNWq/Gn1lP5Pi1q56czclHiY/YX8yc6TPrX9zL+NZsYPJk
         ZAHA==
X-Forwarded-Encrypted: i=1; AL+hErG6eElBahfgq+5jADnS2YE/P6fjWACWIOvvraKH+LkmaD5mtxafs3WPHHTh40dySpbsoZuDoGA6ceqt@vger.kernel.org
X-Gm-Message-State: APuU4Z+NrmIaL7KYEudsi4dA5PrmIef00yKOuG8v/Jx/fQaSinDzZX8V
	2KX/DRi8DrWBPtFIhwVahR5jYL9fmQADXn7j1Du8O9S+ih/XPGMdorWP+6fWTUk59+fS4xkquLw
	LmYaHfvXEXiiGBVz46TfcFhRKU3g0mvf+ODFyC/T376lYJLgnI6P5HyjfPT/oOGug
X-Gm-Gg: AZFdTZfZp91mOpOzcDVx//AqAHcfNuZj0inESYIxq03iMHEmIq1E1BR1vqn1GW5cQak
	SoTBMhNTgcn13NEfIorTHIZnQzI6VIM94WEY9AQoYWNLzSscB4ESH7i5vriPJtDpGOksXx8CZ0H
	rK7chm0mCod5klVQ/mQ9/ow8Hvt/perUPrNEy8Zmahvz+xOj0SRbN5ywjuLnihYMF4zjY6ISfif
	qD8sSAIxFvSGH8rsGlLWY4bhlfPGc5kAIGzgjMdwTdpiYBI3LPmalhbS2Md6FBEkzYtse8wI2kB
	6U0ZlUDDf2vXQ1ZaYKl0RPvV81HPmtWezSMQwS97qmo1jgj/2UOjTOBgi+kIOFeV6tByVVzCX7G
	A50/TNKGXk02eQ/4WSVls5ycq9lQTWCDckxtXQFfRs2PEwZm9YU0DMZOZJ6brjladWo8vbQ==
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr26969146e0c.4.1796140415758;
        Tue, 01 Dec 2026 07:53:35 -0800 (PST)
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr26969104e0c.4.1796140415338;
        Tue, 01 Dec 2026 07:53:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:34 -0800 (PST)
Message-ID: <1d3e8ef8-a778-43a7-a830-ba8f7c56da30@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:32 +0100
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
Subject: Re: [PATCH 4/7] dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins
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
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-4-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-4-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX7aTdpLbGeX2X
 5BU9+9Yy4cZJeQF5SExmnzYBaXiv9XfYhHmMiFkMVIFYylP8t+DpIbsG8GA1fp06+4xx/d+Kkdo
 3GRe1IabnSRaZkdv8G1HNObVJCEbzeuvNiBeA2suWvyfnoPI2WgIrHsDVf7uIu1/aVb/gHIZ2R5
 SVxXsVHL6GN/NDFoDS1pGC4G9YKkUDcZ2IfsNskivYjGqeSgwK4fjOhUSDwsgta1j99ZEpYjNcd
 YUluZc1/OWUCThzMIBhcqDAb3LikjCiGKuqrUpJDGyuRT719ZrWRAiRRuwic5ldpIVIe2SgsUjJ
 byHOT23YYKsBK4oLcgizYIjGLXv9/VQZWcCqY5+Ei8IsW8jSjN6SvQiC1xXhHEpQUUz0DXllUNz
 8aDY3K/zQLCHJ+wjq01ooZ/DAsm4lfqlslnLSQeohvqTdMG+5Bt+wptC8EZrLQSex7ohEJFiGfS
 GzrHcbSb6ty5dOwq5vQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX1wV6yFFlFUvE
 d22QfE34ErUmM10C1XLV1tdY9HwZiZXkWoAMYYRIQmavDMDrVbwt8mtgtoEHsdfhXOChK5J61Xb
 YwDDk1pC7EQegKYrhum2vgiea3OQ8Ps=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eed81 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=8fLUPrMjOBglEAzZzx0A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: KOXpu0EcfjrlBSrnDMosmkZ0tRBAO1rS
X-Proofpoint-GUID: KOXpu0EcfjrlBSrnDMosmkZ0tRBAO1rS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The MDM9607 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
> to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.
> 
> Make the pattern match gpio0 to gpio79.
> 
> Fixes: 832e6e3e9d49 ("dt-bindings: pinctrl: qcom: Add bindings for MDM9607")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
