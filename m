Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140459;
	b=oWrK/AFEVU3V145GkyXBll2ON1YfM05PEp02Nyqov7sORTV88pqsM25uxHfEWy2acdCt
	 vrzFOqsrEFPO1yAfgME4HNKh3tt4Bf3/iZRQphPysXEKRLW/A0XHx3EuonyGAel2IJ7tJ
	 vNKaZQQMQ68DleX1iy7OhXoph3KivrvfH0ESRp8s0PBWOLT9x5n4sArsRwC3w2IQ2liSW
	 TcaF+u2WTYUafz8Ws+tBbpYK7reeZIQTGkB4ZhqA/kpTJtJVF41a0Mh+B2h9ndQy6LZ5D
	 hPDKEVST3JvC4Bm809XM18P/jlNTDrIAZTvbjeGKG9ZhMZ15oTaXn5SLGccLLo0IJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
	b=tqZHGj7AXYpJIAy1voc2QiMcFP7V60Y+LhTT1HAglCUdJXyEELSfV4ybl0uTZaExUgiK
	 OGe5PFQ99Dc7gS9E5xWDvzNmaufiSq4Arc/qQgwtqn7nM84Jg2f0a+O4Hc3W5+Ezro3aU
	 pOg+eUrPnGEBzwUoTvGZvfgpp61x7znZzMvjrjlH1e8sFn65wwPtenf2/C17Ul64/q4YX
	 nV47dsWt+H4bNdspu0J1/FNnGk8R51Ozt5EtAFeZpQ4//oHvYNvEhUSZiFopPIAxqBEd1
	 c2cfZgr6QAM6kwehwjE8qS3JO1RaRaszhyi6AjKovGqtAKYuh3KWjbkpr10FLsEfb8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ea+hMmwb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4uLiDI9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE9F606A32E
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE9F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ea+hMmwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4uLiDI9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oWH1996827
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:54:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=; b=Ea+hMmwbLIaSfPkB
	zhhrBsnyV6O7SYrxTiZHIUHX0sm3e7dWBQZBsZgLAfKpSpMCKY5ZLwaq0LHgrsHt
	OZdcRcqiTIbgp1JQyHp8tFgsT8pfnIVMIiZBDKbC8X864f0MLKsUGIIqRzRIyqvW
	Qy5tOTFIe76DRXr7buSCb/fa/RbWW2PVlJ9Ouj/iNnRoxJcxxvScK8yqHhryN53U
	Jrg2HNHJEIXfBRCWckwlFQucM/teicZq9hNy4D7Qb8q1fXiWOtHonpKHthjSiYp6
	BcJ0pOk0uiL681hd2BW7buM96o193vO79DzMbD9XfVZ8TBSGNFTtHvRfDWwlhqEi
	t1WwOw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm3n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:54:18 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ee002e05f9so483439e0c.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140457; x=1796745257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
        b=P4uLiDI9O+sos0S0URyew3OlDhZa76cV2HT0Lww9FziSAnVkKkNajHfMcq8YqT6ids
         AKMklCyJhu5zk3UYSRt0lKNb3dawMN4K6orbL/nnKNXj3kSkja1WX42Nutyxuw231fE5
         UhL+6dAMyRURERswB6ZtfhEdWcJ5YhOn5hoT1JhfQHXcO6lHtdZgfIG6Ph6ZcY6ohXjX
         J9AJ/LDDbwC58FniYEB9jtDoSkSIiphdd77qJAbb/aGSw/HaZTgn/9l1l7puWZqZb+Im
         MbxylfhBvn4fXuoTxcuuK7TZ3BtjLkWYaZgEgDhGS3VPJ+eov0MgbagCxsbxUsbuGnpk
         v3pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140457; x=1796745257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
        b=FxpXpba6PsGDjGYZqiK87soXsxiodOVZ4SQDcZLnLdVAiEp8gWGT7+NG4kYKQBOeii
         yIO5dDGSG8Soo1mcfdO4GHPi7eB5X55rRIqY34tHeJhTVIavw8SjVwYBG5LVxf0HMo4p
         4oRSrqR1FdOCVwbrTNIfLoIQ0EkYdk+mbOFXIVurk2kBxo/UzgKZn6tXI/SPw4lTW4ke
         2xDMKVT/OFCmLm6sjm0tf7epXUfX/opKPjXDdhRqAizBmNhS93gZ6ibY9KKOBF/GgPiz
         GpcxUuabPq/2U9K6Al6h579HMzz2CsnvO2DzPlVFGznA8mrD1QAksiv20XaT1kzuxKcD
         +12g==
X-Forwarded-Encrypted: i=1; AL+hErFwDhR4Fm6iJ0zZw7ZySzOlIzOeVAsB3SJnj4pOhqOfKCG2cBRi0kJrg6ExRDQh0raBmUzpKYcgeUz6@vger.kernel.org
X-Gm-Message-State: APuU4Z8JY5RUEAtAWp/M371isbUYAtPTVyiz7HdRAR7uuHQex/92NoN8
	vQIHd3zn2eV/pkgo+iWvzikbJtiTPlz9ehKg/so5OQPuasPd8jYar/KPZjRxi4ut7hFP2SW7vr4
	fGHO1fI7THfbJXv17l+uJNVifTzcs8Y1fd9OACq4ci8vN+cjRccTAJMe6sFRzJZ5K
X-Gm-Gg: AZFdTZdTE9Sl8FHSZNoJlHOqNispm/dR6iSWsq9UiIIm6aJCz5IxjN7sqI8npe9LMvA
	tr52zbcSto9OXbHjxRSWoDyQqGoGn7Z9DsXDDqJB0xxMS2jxxvTxKZBnw9/OoynufSereKu38Ep
	qezLcQmy9/35liLWrioKAreBn1B4SP9G1WfI9zDpfbJFYoz22X/Ja6LIpFfrWzQ50So/LvUEz7C
	P88oXwbJ6W9iG1S5QgZCW8EySiM27gaCOoRQHgz+9c4iNpGAwxBSBmfuLOJUPFnA/ksiwUqvbqZ
	c1aCIsmKnHxMz8nMAcSy9vE2gfeQ+RNYcaUrC69LYuimQ5IO8rtTCu0t4DHubt7lth9ZIkmoMXk
	FDY7qj7+vBvYmx1BL8GcQdmuv+3REQg71vhGWNtk+uSp5jjrRPdfpbDhWtYaOfY5HIVaHww==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29834122e0c.3.1796140457449;
        Tue, 01 Dec 2026 07:54:17 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29834055e0c.3.1796140456901;
        Tue, 01 Dec 2026 07:54:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm2044990a12.12.2026.12.01.07.54.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:15 -0800 (PST)
Message-ID: <92ded902-51c4-4ee8-8157-daa67793a8e2@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:13 +0100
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
Subject: Re: [PATCH 6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the
 pins pattern range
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
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eedaa cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Qy--tIpWSD4LXBOp-1cA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX6GoQxeXJbWBr
 kSMKX5X0SnivqQny4j+ewMqpRjyouZNo+oH9rta8aYWnD53OHnDdoo9OpCQfim4PAI6spxygioj
 mcSaVg21Q3KtalKHTYgs0Jwc7pABJHo=
X-Proofpoint-GUID: x9R_2SPDLETDzJ6SMqoC8tq7a5lOwu3x
X-Proofpoint-ORIG-GUID: x9R_2SPDLETDzJ6SMqoC8tq7a5lOwu3x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX18ApEtCwYOVj
 4exVD5t50hEpxsHv9+nY5w3whU59SYf8KFg/RzLc8rw6CbjfDbRAgoTZAb3y2Ls9iRwJ2jQf4nM
 FYe6/1o8GLpOL12e+1B4unUXPHSVVBVTKgFEjWe/EWEguUAot4U+W0v0gW5kBx74abW9UouJlNK
 Gkc6UXsp4ukTmq35Jsyt3EGiBMALLYJlJOtq2YYhaYGK6sRELbi8zkXR0tmNUZ2C5mQuzDQ5aav
 2ccyVp5CUNL98WnTUVbCvb2j+0JnUi2ehq2e6Cu6YzhzMCXkIdvX6KK0xSTtCc1HIp4BBXl8dQm
 iNIqugm8oEDJSX33+4+dQKolEtQSRvQCJI38bCuBXAy5BqHTRYcB77E5ZBaMS7ATPEvMh9MnRBk
 S6v+VD+sqX1hNiEHfMMLLO2XJY1SSfEG8ePQElqR3wZNH5CVLQHF1E1uBC8mzlk1+WC9CemZAvx
 5YSGFJt2bRV2GNvvu+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The SM8350 LPASS LPI has 15 GPIOs but the pins pattern accepts gpio0 to
> gpio22. Limit the pattern to gpio14.
> 
> Fixes: 2b4e7a87276e ("dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: add SM8350 LPASS TLMM")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
