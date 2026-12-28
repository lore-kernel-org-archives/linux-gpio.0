Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455005;
	b=NsRc+CGUpOgEVpgcg87uRDc8VlnL5Co7clx0K5Eu6Eb3qn177qqitj/GUQWW/x0wVkIJ
	 DwW0HkSj9ocGOKUrptP7bxO8CKT2Nu12GlXVrrSwmvsv9N+FIfaObNIrwwnKrbblYjyEz
	 vV2RW+QbZlYT9YqACQB7QbmqPAb64ONqFQyz/xjzg1GF8KDnCxs4AAxUtRJIaxvkDh9kI
	 PaBDxWHkzT8Or0xCxRL/5xrjNqNRsgIjwRGUl5LxlfDULw1Ad8QSiuJEEwzsAGpylVPdP
	 7kv5AfkB8zgOVLkXZggBdyc7wy7bffcXaFnrOHsRzJD3nyM5WpOTHpeTW/n5GXh1wPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
	b=x+N9V+blzlBsNLGpTYj85C+WWN01LpI/vwZFcmQbpq4TF6R/UUTBz+6ci81D6jxu2evA
	 9heJ5lnyi1vIrJqD9GY/Y0jdfnR2y5ykuQo+4stzOCbcRatgElTagrn9o1Z/rOkaRT4fw
	 gsQSxKRWZ6t52DmlbhyKG5eeXmOV6AYMdB8/jdii0FNahZCIkVB2AR/ysVyyXjrmFW9tx
	 PPZ19+kNL3K1gfbLtj5On+ZXqT2XmI7yspPCdU85IODcHOsFYfPbGoOA2M6fE5pdAtgWV
	 MoLOqSk1mPikv5u54fMDFHRdiydqYCxz8ZGEqCIWKoWDctZv0m3k/bURO/APMQcqopA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30219606A687
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30219606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pH1f381445
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:50:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=; b=K9TMOqkFbKNRHNUg
	dX17pEkKo411rZf4sxBHsPc+x1dmPaWE3CK5AjYcyMl5GZwMaIHmyMq2OkBtIkrL
	68Z4ZjqRwaXeGPTpjqvMgpPXGyvU+5OzpoExSUuU4Fys52syOWrM7AC2yOXQthUd
	zbNFWPUrmUkN+d8jdmiKtro5b6Af5El/8ZgueTvf/ImHB2qGmaINEPEcYIvkSR5X
	L4oTnoe97/MHE6vHlGwjClmXyl+OtwNCqaKPaYyy0DdhCCyJo3b1LLc1OBb7eb90
	HAKKrSfkniaFMa4JBv3sdg+YngoHDhuv3yXFcIcfEtlmYvd1WXcFT6pj4nrcARYc
	iHqfAQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns4wce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:50:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7c862f4e7so20304925ad.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455003; x=1799059803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=CoILMKzeLcw7HtkGZRVivMoJies1xzqSeNGDDYT8DRWyw+5amZsjFWo/eaYfo9Kyzv
         1MqKVlDcvZpIi79SzBxt6LPluyEiLhwq0j3t1ByUs0JhN/L65aCrIDj8qYIoTbidRicx
         BOTZ4cVrwxHPwVAMV30wKeq6R2LuzNZ7AjrMeE2kxIlbTB33Uw4dhRsKPLd4/Nzi/VdQ
         c9myRr9UGzKKwQm6cxF+7uJgZiRU2wMv4JLynkKg4/Ybu2UM/D5/zZuE4+6Jtk3jRxuz
         SY2MQp/iDabA0CgspXiDNxFJoIHzvzdBJGLlL1iukAGb3dV94qoh17UE6KllIEQcE+it
         NhSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455003; x=1799059803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=BtgXCplY7URlD6K/FirhhiXsjxwDo2ZzGSSmyxHm19byoPB4xC5TCLSm6yGeL8jjzZ
         km+iqqJ0J6aj7mb6juFxU2tsUF7G2u9pPY5TvUWxR+BpFgwt+fRP9OinnRF3idMWp1MX
         0gBUFDE9TTQq+4B+kJnJG7HVD5Fn44f/B7HGVfuiHolHqv4jrES829C93Ti78RDt1i3+
         SW1B4P7V2pUq9Ht/mo6j6qmBzOclzs1vrMqdL44cZGBPSWkQO6rNHCLxYJa9slqOmKNF
         9tNmZc/u5z9G7UBAI8lDqb586DHW0k7uoh/9YRa/z7lfxi6lMlU4jADuosphUEwuHtHP
         bv4w==
X-Forwarded-Encrypted: i=1; AL+hErGw1k8bm+gecnS4l7gxouGI4dYdX+XeK+SXx3H9FbgmtUmCk8JIP0UxnmASPs69LptTe8SlTHQusRsK@vger.kernel.org
X-Gm-Message-State: AB4q+uGFZKunXtqh8K0sgQ5ja/Ms3RK15YInsGI1fiImwiAg7sKp4yrH
	AtsUWqS/GiHTi+Rt+P65T5m8vVA7xL/K+OacpX6ryDscIYvoZ0wLQVUNJvb9QSxuyYbIDaVmGVL
	LswGwKc1vp5/ozOqYkFor2vWgqL2qRifCeAWxZfUukwxomG7lx6u0vkkU/cK98e/n
X-Gm-Gg: AZFdTZe+TpRmGXg0I6Gnl+GYZ8uMp3RVJ6jOUbyJfiZQFGzfS7pXngTBzOsl58BaPXa
	cYQoOf98ieB5yptCaTk2sJ62s3awa70/uHvKh1PLvWI1M+T2vah4/oyRzUhL1sgJZ0gXo96LE+O
	5dowXIdPa4p6/+Bfo2lYOSRNxBuTko20d0UebYclUFAzkeh7oNYGVc0/gclroqFprWnZqTXK3EI
	HUYo9rX292XHNzzjW4cYnVZpb4M2h5U417HjOIDh7EpkZ7j1lJ7edAhkGn+htSX5fzavR84P+Ax
	ttoITTGhM6KIaLIn1h/naoKkDwsHCbZtwWvjj5tbqqIv9GHDBKZcHT62SZCs4XHD7IducwbTMYT
	adMIspOuVHaDPoLP4QxsUAteUdaO0E6N7HZaQS9vXVXppYmYIhb/Dn69QBjlx+q6+LHUzKXnrYV
	U5CCwJrSU=
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646355ad.24.1798455002942;
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646175ad.24.1798455002469;
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm168412895ad.40.2026.12.28.02.49.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Message-ID: <50ee76f8-76a2-4a5f-898f-438cea2aada1@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:19:57 +0530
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
Subject: Re: [PATCH v2 2/3] pinctrl: qcom: Add qcs615 lpass lpi pinctrl driver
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
 <20261117075100.272535-3-karthik.s@oss.qualcomm.com>
 <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX3HURbUjtp8mo
 JRg89MDzK2txZeurmgc0qbx9xs4TPp3DZcOvXRx8wzBYkSPAQ7R5dZ9rG15wa1h3Bm5QfxrGy30
 Xe9vN/D8070n3UB2YVPLl0xtGgEZ9rM=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b323edb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=b6kyUEhZgIY0Ic9KEfIA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 0I4obBs2Yk7fE9qwMiTAK6Wl59XUFU3G
X-Proofpoint-ORIG-GUID: 0I4obBs2Yk7fE9qwMiTAK6Wl59XUFU3G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX3Tee8jfqhpns
 /LhEX+qhvUfTaqktO9riHVfmzHcozLBhMRCPuEO0cRw8ndkvtLDzQXiJ3xiwcissLXjX+6svp2J
 hfB8GjEFJwWjNJI8OhqyYrYHkb1iYXs24n+oYvaXpkL7CFM4Uzd+P9jz+LImSHFZxCsQVoM9bTA
 Vd2oY3hqiDLjR2obEuTkDm9ZMVxHRiJYaMFP7VemwNmfgnhpp6VqfQ0sLhYt+vhKnqV8Gu9cG0t
 elQvkWY+6Bq7G/icCyCocxRz/urg7ECXFF7dTsfbCigG64NULGjQZnhO/HXbGZlOJIbAT2JSM7b
 BGYJ0iBtQGpzWUGFqurUogRcXXDeZndXguvnKDe/fPrCmY07eWSKzy3U8UmZTFR2E74tqLaU5ol
 wtikrS2+iAr5tD98J0BJ5YmwBfG9hsxg3w5PTHWUMjJDu4ssTYRNR79KeVdJIN2oEoORxHJ46pE
 22rupzMOeP4tTrygfjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1011 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280041



On 11/17/2026 3:44 PM, Krzysztof Kozlowski wrote:
>> diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
>> index 707067b9251f..abe7155f209f 100644
>> --- a/drivers/pinctrl/qcom/Kconfig
>> +++ b/drivers/pinctrl/qcom/Kconfig
>> @@ -72,6 +72,16 @@ config PINCTRL_HAWI_LPASS_LPI
>>   	  (Low Power Island) found on the Qualcomm Technologies Inc Hawi
>>   	  platform.
>>   
>> +config PINCTRL_QCS615_LPASS_LPI
> Why breaking the alphabetical order? It's not really difficult to spot
> the next entry after this one.

Sure, will fix order.

Thanks and regards,
Karthik S
