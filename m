Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635239;
	b=J+GC0VZqBsDpQ8DFhdz+z8Okc7VLGl+CvaLU/hGEzkKYhu91VjIxDApc3rHPNCgurzP4
	 vLnGaXeGPlV+XWxYBvzrtsQ6UFCak3vCEmXZn6Wwstc2aYMhny8qcaTTaz3yleOCXgdJt
	 23lnPmYET9ZdrW4ZXqVxWKgz6uU3ecObyzkHYaegpevJBEysVzlL8Pu/srXGeL46wQwu5
	 9NpTQvgTwM6zILIF9LE7Rxgxh5lE3DhTabjc3O24SAj6XXeOoh7ezKDFA+TH7tz1zKqu+
	 2oBlLqr5c7pQjlv7xPyl1ONTrz0jIV4i8/GxfOZJrIz5AvJFCb08cjim0hfmYVQnwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
	b=s4kooyAY1MgJRKOcdVKGZgPlGyUnwCXSvSGh1lpTZqpcg6HBdHMy+2Y4wqWSkBE35dwx
	 Edq2a/TqrMcQLrTHBTgG124xaNU4bwt1U/a+EGFi2pE8MO/HddbQbT+/ao/BBe0bmW8UM
	 Osot/mk3eOn16u6S0t7zl51uD3C1QkxBHq4MfXluXwPQbi2TuXaKY1EyRDnhBHB3wQLf7
	 EV/6HzcdLA4fFu0uUNWVGtZvrZ17M3K/S+ahog8fWyMCzQ0IGAyF7WiPbm2TDM0zgNdbm
	 bmIGFWn8cBtvg/X6hDxv79HNfMIWQtllE+0eHecy6QR6jDhRDqN8/PrAYjEVLDrfliA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDSaN0Oj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqsJ05b1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A928606A31F
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 09:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A928606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDSaN0Oj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqsJ05b1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76js6I2839523
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 09:20:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=; b=KDSaN0OjGfcmaWMo
	82Wkswihuv22Cxi+e9bw8efAMopywyr+B/gMzhucuOLbGyL2EBy1ERQPzTjLuPjD
	Ul36HzOnpBGjuqN4ufc8th2zXJO2Rya3HnxS4erovGbUEZkVrPmfF6j8X96ZQ1vo
	I/gy7Ofz3GsFwtzdII/fKm6QO89z4DBDqjTf7Wa+JTeFPHJ0361ISXNldpHui2tP
	mfBvnjNQU5tHFdBHWwZ19hScJf9y0E95k8EIDSch3nH2zAI9tlpkCE+M0yagisFt
	P74NP9cG1sIHbsonYCOassvaqDPcP2B90vO/XKI04etQQ80LsBf0kpTP8l9t2Sa3
	Ox696A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56n05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 09:20:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so445979685a.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 01:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635237; x=1797240037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
        b=gqsJ05b1UoL1tcRCFvujxHcJP8Xjsx/+xRvjWcS/LcqJqSn7pPDhT0EgWjOUDiR6Ei
         UVVbxSIJxtIj/6CeXas9fHcAulARZfObZqRHvhXoPbMfOZrlh3STjub90dmLZOJE6Atn
         YqfrIO5nSEZgaHHo3+RBAduq+RWRHPaqjecegRwEti0XkP1FpioXy5qwc9YlMrnCwX0A
         7mHd0qHWjwb3u+ZJ1LMi4tMyc6lNfDT1+apYUUBJtbbBFYWI6ZUAaVbPaYahVQ2+DpQR
         4of1jsH37px8liLT0jBzWe1ChrXChvYV/JLft3I08X2GjR09JzGf8vp7ecEat3D4Ax5K
         6yig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635237; x=1797240037;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
        b=VxpRlEMw/uacJ4csWyL8w/Bk9BbD73IV+uR4rMj+HQrqIliood2RNgFALUowape5+h
         p4n6NMNLHFbcY9IA2P1tZcCtLOKS+VPaVglfor0PNmoKplXLef6RNV6WExqz9goU7lLn
         OaJJ7Ko8c//+DxqQA3EijXSuf36+RDLH5x27usZypmwY0A5wYCJp87+oOOBrqHh9sZw3
         6p2XmWZpCeKFkPADbXuFXj8y8FksulSG0zEjPv2YcwGsFpOM06aZmbOR1UsM9DhH8il4
         MyVCyigRF/XS7FKp1/aKI/jwx4qBiYoERblmCW0TtEhofNZdwGrj1JQxMMS9IwBZY5pO
         Tirw==
X-Forwarded-Encrypted: i=1; AL+hErHQAzqxXtLwUu/OZdd5aEZGkTMYLaXNMMJmvFxS/uAc62/hjBoWjsW0WGHvgGb8JsgfMr4OMmkQSYga@vger.kernel.org
X-Gm-Message-State: APuU4Z/6drdrzR2ZboLOoLIr46gnnRIcihmSUh7YG3RKQy+9WNnKHsW5
	B8sk6Ct61yfBiPQ37OFCz+dFQDCH/ir84FgaQqY3QntQuwQ2fDzCN+rN9dBEHfZLJhhAgeKVfm+
	GYuf/kPtGmtI1Wzmtqec9tzUZoaFhNorLSTj2b9uxe7QUBFefKnS1QY3wzDJUilyP
X-Gm-Gg: AZFdTZfu/ALAndbwR2wt7l380OxwVViTEXnuomT9Eb/XxclO9P5adi1aefs+URDn3SC
	w+p4HhEP3JhT2jPmAjyaHZV2+hC5MBIEzJI5y+MH7zI40SJLd6KZPg+ozTkXM0oqa/i3PkAAHl0
	B6qH5WdpE0o9eu79amFwCj/Nra5ip2k7tr0X1vYmvF4rELfO1MP4yFnbcae62U/Ws+Rj3gORtpR
	HfbupJOnxF3u8F9NWQgOwRC9MrR/xv/XgLg5BVhF0bRIldL9mcCtD16FuSap1Fd6hsnc6ilBTO2
	VbwrMtU1vFfAieQ7cAXRojn+3/atk2/BFHrjsAblUU0wAs50zcwKZOCidiO94OuRVSlwq+2rW4S
	Nj2RyFo4pTZCirejZoqkT7u3pytnSWPZRuSVMuzbQi1A/VfDyyHUQK6kzHphB1n5BHYrrQQnImE
	Vhqmok8oRLAtAtNjWKG7v5uRWT1zodIDvEjVQh6LnnMxOhNYZDeewGUfmNZA/SUg==
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr1330041985a.50.1796635237478;
        Mon, 07 Dec 2026 01:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr1330039085a.50.1796635237018;
        Mon, 07 Dec 2026 01:20:37 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm414718865e9.15.2026.12.07.01.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:20:36 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        "Maxin B. John" <maxin.john@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Mon,  7 Dec 2026 10:20:34 +0100
Message-ID: <179663520849.10240.7190331176264017051.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206192201.389134-1-maxin.john@gmail.com>
References: <20261206192201.389134-1-maxin.john@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXzhAgFlVNMlZF
 ypQUZeNsZ/xxL6dyRzDb5SdSueMHz2NAlY6b8v1GDEfLBQIowJXHDryutpV24oyRghzW0LlbDDY
 YLV9VOwtNA1hZKFgb1aAnIIy204R9oc=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167a66 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dYhnL3_TdsOY0o5dF1oA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: EUMsPMGIr0Bdx8DO2GDHpSsMT41XmsT6
X-Proofpoint-ORIG-GUID: EUMsPMGIr0Bdx8DO2GDHpSsMT41XmsT6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX1r7g7wv8XpPY
 rlf2dVNECK2kMRYF7JpApCOY+9FOsTQvsn+QMhfIuwQZePAXLvffvmT49O4ttKqAtF6PNXiNzj5
 SDKApNyK9Ghva1k2huQ3/kkY9xrKgTli1zLw6q2HzTaujlHK2QPDmtHj28XdVLdKfiJ4071CmeJ
 r8RzyZxmgZpYPMV8MT3H/AlOfpd6STaupCriesW+tah3C9/2r8O8YkK4HanOpKnYM8ctHhPfoNk
 9DOq2XRH6OzC2Celf90fldPqfVNNl+hI8ztyXwalrYEOh4ghRsAAYLnemLUL2uIcgxVEW9bEf9/
 OLw+RY724w7y/3ZsWS/K+s/Mf2w4snHurYqOrbhjpM7ztATcMolUTiTPVkHQqWlPiEWkQrYZbKj
 Yar86Qrw6jPt7i8UmTky2xbRUUKR8J0Rm3JNS35kct88L9V+ZOESC7Dm6Moukw0sz5abFLfihiV
 gLT3Cxkk3B+4SjM1low==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027


On Sun, 06 Dec 2026 21:22:01 +0200, Maxin B. John wrote:
> gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
> to allocate memory for a line label.
> 
> In for_each_hwgpio_in_range(), the loop increment unconditionally passes
> _label to kfree(). When an allocation fails, _label holds an error
> pointer, resulting in a crash as the iterator advances. Because
> for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
> top of this helper, callers of both macro families are affected.
> 
> [...]

Applied, thanks!

[1/1] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
      https://git.kernel.org/brgl/c/a507e6f0eccd40263a05b2f64f885050836c81d6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
