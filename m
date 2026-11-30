Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033818;
	b=hYqGmoAW5KuYmkxV8sfkTDs8s9Hlrvdi8yEw8pGTUVP6vLH3WRSiqeMjsqnsBYkMb20y
	 7WtSbZhaa8SxxmfU1fLDV3RX6y/L7dM80od1nSYP8ubBfk3N8FosZb2LnGo9WfXQSEagz
	 Kh6hgxKn3I5aOLCJsYBZMOFy8Q2KcLfjuyccJoqBaiq91zUSQ9oXOymgYMO68K6K2ZfGW
	 UZz8Zsxlmhu1Tf6oTSffAfIorWu6lTjPSbKSvKpk/yRHYfOrQylsSnuc4pQB8N6bvZYRc
	 lXmHhGsvaXMYAAAIO/7OOujFOAqMOUAmNUIcRfm0cWRsPLok7jtppvILPjT6O7PmJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
	b=3670xUO67m2f8x/sQjTEs6xLAydFbE3GChkEf5m5kFxaxCPToxT3J0K58JSsgQrxGYnr
	 a6ncG/D0rxpgSV/ESHZdSz8ildjmyQLxKXwRIlrZRx/tZBspHaoldoiTak9NPF/a35NsJ
	 h3oQsa1SOHn3qsXXfwC3Almvlu3cbbEd+nUFod7JOBc5OjrJW9wgsQtEnEV6AfbFNxxM9
	 VYyWAsAPsWyX4okC5WcNw1WzxdIf5SuswSci2oKo70Z7wuk/sscPZSBG+LG+672GC2Es4
	 fHeKeCGQen3/MDMidq1p/OpPjdxaFacRoxeHEEtYVgiQWG9JA6Z+CTihyqvhalALVJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37533606A320
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37533606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VBX5367338
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=; b=BC+8kRI+UrT4J3hu
	8SeJvCchRjWVwBqJ4oqgZcxQlaL12uXkmjBcdpWkZxSDLQglm39Q0xlGCpEeP/KP
	vkcCqHvHS6Skm8Ps2BWxkF8rGJq/pt0y2ibDcnNOAvwEDrpNBJubhraifsDbVKSI
	MRZdiG3FYKqurnf6VN0yTDEFylcRvxIFV4Q/K7F7SWhbZLj/VdF+FEd5PuOj3IDL
	r9FzF2N38R96VEiBZ4o1nE1XTpusdWvyFiB3ZxdeZhl41ddBazB3xc4DUgWuBx0B
	L2DDihOWfhJlgxCL8hVD1crQiEHrvvIIqTTcdISKf1/MBi2MUpHBgU6zwIfaKHgt
	S1N0hQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1skc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so960497485a.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 02:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033817; x=1796638617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=TkU2qPuQ5Xw7JNhT+RM/NfhEmOJEbbew2vp/uJjac6t02dC7l94IBURwugNRBRcyn4
         PJ4hfjxOaBUIanbWlcHYrJJ7TstDB8ahZIOs6kx5JNyu49wHy2jKHVZ77ROxBoFE6XgZ
         amWqlCA4+UdSO8/KywwKQK+SGB4kwoxFQvnP680lvE/e7/6v9uz6N12L8SBm7bOgx1Am
         Q2auOjgmf2f50RDVuZWLsmN1znmGEjZkNsG2jfot+wDW0Bzutvp1L4uIO4wVHPgwaKSo
         ZmeJb7LpXa+49JEQ45wgTsGmNt9XWyJ57eDV0y6Ep3E4vPhvqhy0CZXJH9n1h3UTZIDG
         HKZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033817; x=1796638617;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=rWCU48OlXcUsizlw0PhSLstbr3E6z7HGtLZEDiC84X5YcSokLn38mxlpE0feX5mj35
         rN8EBnnvTurdh+PhOyO6m8+DZjXcUG3gcKwMj3/cGQJ+aKx/T5VsqMhJ3ejcSHhTFOyZ
         G+i4SAeJA3VlfTCQDuQkTpKioOIx4xBdMx31IeSbHsqL+CViLzXgJYyRTHUZMX7wDToi
         lTkYZ/IOn4gJtqfwpWrn4i6GcRf7UweP1fShqnq8T9LwnEAAi+7DQLom/IF9OH/SnNaJ
         Ct6uPqLEPuOey0kNuELAbGeXJ1dTYYVdvmBEQt76FMI2v7L1yuovOFbXTju20Xley+Z5
         8/EQ==
X-Forwarded-Encrypted: i=1; AL+hErEY5cgLi5i3HYN6VZihAM12ngPMzeDuB32NqJQirjEm/dSSGQgm6pdfdiwpSwO8rVufHu5yKtJxdXb9@vger.kernel.org
X-Gm-Message-State: APuU4Z/OjRPcPB5DVkVEuEjMSGRUN/5L1uuRXmdN/gyu7s3cAJ4E/1XC
	Wco6nb0VpgRbllMlSNm1r7fgH4VLBlSKvgc2OwmTnpty1JOG9hBiTaoYcH8FVI8JWPKtEWPH51N
	ITmwOU0RgIl2lZOW2uPL2lifr6Yejh2wZVXnJXC4HDOSpX/mm/SXexO7dVbRZVi3B
X-Gm-Gg: AZFdTZc6MyaGjoL8C0Pq63NQAdALqWFM87FRBbKUaQBhC17ZZLfngN8Nn67ML2hw1sw
	IcB9nJO2iVrEob+9H6Y/9ioEZBzR66el/kfuNKhbp7oP84RpYf+pricIuVWXmHTOCoVgTFTiE9l
	kQJXCRurdjJMtbmmBL20+7cI3kGLdereF2bA0iyj7ep/a8c64l7I7cx1rehMX3t2ZHePdM8Exoe
	so4YE4Vf0oHT8ymfcry1cs7/IAjKVmTMsrrVR6igzlOfoywXK3JIG9Axywpt/jtyi5uL8DF0i+l
	FfpRILCowNEdHshxyjN4VSoIZwx33I9ezEKfknZawvKNn6Mj0vkOKxtOwE8lTEltrBbOTfnzir0
	mRb2W8C3Dmqp8zxb9fcHT+CS3Yj7HxVShvwx+r5yVlRWaGVpbTFUYYA+0pDcf70S0JS7KtSbt+n
	8aFkp2hdubwwLu+yPPPs4JIGl4zVFHG9tU6y4zf6wSmwlUwRX27+10WwzcsWN5LQ==
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799393185a.48.1796033816558;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799390685a.48.1796033816077;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm960347215e9.3.2026.11.30.02.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] pinctrl: qcom: Add the Molokai TLMM
Date: Mon, 30 Nov 2026 11:16:53 +0100
Message-ID: <179603381041.18475.9152826261752552037.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
References: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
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
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d4d19 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EqrbEwyczv4Pcu1UhXAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: jm-NFPrTSUREOlB8n9g3tKO7Z4F6rZJ7
X-Proofpoint-GUID: jm-NFPrTSUREOlB8n9g3tKO7Z4F6rZJ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX84IJ+pDUbASc
 kkgJ8j4WJF7STJRjrmJFmmLCqnpIE31OrJhlwUhu2LNXNZyK5VV01G1GFInNL6UbZPvbo9iZ7y1
 M7NLq0GUgGfTIjmI1RQyaZ9sHc5MGdiAFReqLiw9kWGbhIJaJ3bxTsrrZWQC0tQhCwAXSvRjQwQ
 F8ICjbGB8Mh2j34yDGtvPFK/Y07MSbp2V3XavwxRg6mMjyxEfUlCmZ+EVkGY49j8KJm7tYf626x
 mWE4xFDhziU/2ov5Ee7Dq5ieGwdAb8xjkZ+iUVBLSIxdZ9UKPuFiQ2B34mhzx/+En3HuG7zd/DA
 lX5y8ZQI4CkncBCbk/IRFpbQKSMPMm/F36lKYUCWHJnCDlxoGW2jkYzsbAN+1j8sstkrGvDdBJk
 u03214P0NiGRlfXSkgTToyDx3xeQ/eUTkP8RvvR1EBnO8Hdnow0SOPAa1OlT+dPraNMHwOTEwQj
 lnr57U+50YM9TJ6pqrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfXzGOmI0tUAHnv
 UYNlTFKwZoLGhAGceo9OysdMV+MIateOw7uqWCHkjlxVwXPhePvafRsFkf9XyNsdrIfepP/LSk8
 p5/QGWaSK8riB5bPew+Gu40WgAEelOg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 22:21:56 +0530, Venkat Yadlapati wrote:
> Molokai (SM8845) is a Qualcomm SoC derived from Kaanapali (SM8850), found
> for example in the Motorola Signature. Its TLMM has the Kaanapali register
> layout, but 205 GPIOs instead of 217, the Kaanapali pin functions on only
> 29 pins and a GPIO to PDC wakeup map with no entry in common. With the
> Kaanapali tables a wake-capable GPIO interrupt is routed to the wrong PDC
> input and never fires, so this adds a binding and a driver of its own.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Molokai TLMM
      https://git.kernel.org/brgl/c/80320cc78e49d7d718960d0ae150fb7104c92612
[2/2] pinctrl: qcom: Add Molokai TLMM driver
      https://git.kernel.org/brgl/c/9a8c5283696715329c3397cfc7902b109fa2cc26

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
