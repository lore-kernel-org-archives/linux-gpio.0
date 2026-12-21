Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833035;
	b=k5DhbpajWaxCi5nN5LZ3Juv5Mqn3IHgqbqDLnFsIdLMwkS6c2FKUG5/JYQ4OR4UJ2zp7
	 li/qatZTZQ7zQ/xtFI0S6w01Ma9dYcAHfgnZKjJuXC6o7PmU+B24wkSDjqDojR1ZAxBv0
	 kg5x+l7OZ7E6khXSaIKJlp81OmTlVIerkYO7t1EXiLGqHSyYAWHKbWUXoiHnSY/XNmadd
	 1eNZ1+QIZKHZiwAs6iwDknYS4O1FTcv0SSNeNGOpXjUcM7I6BcXHPS9EADeVhQuRm2pYH
	 ZZ+u5oxY5ZD4ris3LtisVSUYIJry6HNhgM6vWgSX0v7L3m36xwYXZjFrzVKDFrNvc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
	b=Hyv4TX2syObc2u0FCkGD+77lDSRsR5Tk25mpi0OAglhHjzfWGh7Jo23srIaplHjOxXdA
	 8WnYSvQJtxoJEn+qNlg4iRs8DNBynK+Vz3f3Qbt7DbvVtj6VT2D7dOCeg3/FIats88/KT
	 eb1NJ+7B9kvJpUOpNAxVpYAscAWztRvp0vR44Mghnaq+oe/mIDWy8M9Fah4O37weB68dT
	 8UccDrp4k5bwmGOfiD35Br2cf2fVxg66jOBXArwtaXMQZePY9XuTu87LewGZQcoJ7rUGg
	 P7LFmTFR2dc7qz4WfQxVzdQfqB6gl69O51ePvYl1JKoJa/S/XO9YUUlbOMmCWOVlbcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgSukmm5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19C4606A337
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19C4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgSukmm5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL627Rp3319084
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=; b=dnQ087wmpKpBi4oX
	bEmvnb2PbaWYJ8sxps7qKGRW294naqbrUOa6+niJXN6HvbPINoJFoYwov9PB/Yrx
	X1z18mJSbgIA1CbGp0TVJuG99VZCXsdAC7t7Gg8GcW1JLwyEooing6H3Pku6Vxo5
	eQjgfTX1wDLPNIJB9lYJTMxh164spW8kYdFeCH+aNiuWerUP8VTmZmmBy6SlZkeX
	sXIFmyuXl+m9up/DEGCatdLQGMcqvWD7scwAbK7lfZO1Uci5LLewrXPg7qpDmZbo
	jMkcUzZYVKvXIcg/Yd/OTBeGzemE9UFOHZHGd539tVgtUO68itzwWExyLH9BptlO
	NREEow==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r06j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso3944022b3a.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833033; x=1798437833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=DgSukmm5nvyxt8536pt20ABv8Uf020huaph4K54OE1JqsMunGQFt43g6OeODxT14v2
         ffC1l4wbckCRUBEgWIiODYeVpTSBqSXb3kZLrFASKJwplb3mpnBQLzc2DJ0dQ1bmN3Ir
         5c0TzWF2R8ZTIJ/Eoj0ej3jq6p1ir48POUbyPptHn5EHnx2PurKIwkAC0WOEWOOc5F9J
         2UiC+wblQcrDUebt+h2nt+Q7BFUi4WO0PFMrNYQfdocvPdfzmB3s2glK+tx3E/Ngyc8z
         o82XcpMEsk+o6ReLFnZaSeVBfn5OKCKDI/PmFxn/sS8mRRF2gVr81UtjpnFsqsI03E+E
         YtYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833033; x=1798437833;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=LbKZUen5dmW/5VMUL9n83sEEa84LIdhFDmW5DPTeiR6CUuAee472UYHcCblYAaR0cZ
         zEUfMP1XPb/vXHSGcAIY6I3qqjWR94SciWsAG8gUz52nzLLP+Xo3XUucXEP66nxjSyDt
         QC9u0cpra8ifRsO6BqVRK8O3rYVTE2A+fiPbUpi9Er/UqPDjtrB2D62EhezJxMczxPzV
         KvrBFru18e+Vi7e+TuEUIxcaAzEMgzhOmHsk+VwF3NYcc7GElJMic42mZLWkMfHgxOQs
         K+Lubd/g+OuA3r/dL5JGy756Aqi93rwtD6ZZvcymzjrItZPp8+Tb5rxzyjMT6TfQFZHu
         ebSg==
X-Forwarded-Encrypted: i=1; AL+hErETA76OFgnhHJt4xl1J32VNSvA5ND7DY1SJbwQ8Xbap+rkZZ/+Izh7/NTEU6oMLpMU3kFTnDsZjXI1j@vger.kernel.org
X-Gm-Message-State: AB4q+uG/psmvi5xA6AbRw9fc6QxJpWTrRIuLjoQ4cPDY9m1dpa0wmOLF
	Fsev1lEuSA9q7ESIHYbZrNdDRda7sKQjkK4OlPfG+ZDdg7L/jpuM773XU07ZYNKSpeiFusEph6q
	Zr2XU8y6k3ShlcE3Q2U2biyMbtv2CwZRtRAT6J3MGskawNd0br9PxzVN3l0ZIsobR
X-Gm-Gg: AZFdTZc6RoiVXaPNQTDa99k8d0Vww42xnOz54AIajeI5Wcr6pUwIhiiOTf5CWcY8gJP
	iQkQeuRVOpJDxRPXchRwSBPprAYMoLCxkJzYKCUehLthHokPaGDOdIls/+aP0iDxaHg2Ddg3JG5
	vso7CVUIRZDNxJ9l8Qqnb3c16FZ5wz/9rBC1T+bUk/NkPEgrOtTc1EGWCUHEhHRpRNghcEX9c32
	I2Ssn7PyqfylabT8ndIKvgOPUg/1qSBlJzpeEVR4xvBrmRlDHXFKYC1BbLyExOpNQtrbuu+ZWdD
	cHe8e5K0QatU3OZyX0LXxngjfM5hr/J96ZHOlkHhP0u/C3mVcfj6ttmtiPxlNvBaZ7WTZ2dNrTp
	vt0egBSFwA+hh32G0l/sAWMLV4KSzhVDdC490zw2pz5A3i+a2jj9+XB7C6uAZDc1kxav962QyXa
	hcjECb91quJr0=
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233685b3a.59.1797833032524;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233647b3a.59.1797833032089;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4479132b3a.55.2026.12.20.22.03.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:03:51 -0800 (PST)
Message-ID: <45f09d1c-b9c3-461b-8f6e-695857e256d4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:33:43 +0530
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
 <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX1mSVbSpaONlZ
 PliGjZWOI1PrpuEizXTqGMSjwliiR0Thx0tydFMYK/9G1sX9I0Gd+Si0ZAF8TQKjd7P9p1Vay0z
 2HJR/xTSsYzrbRGcww+NDK5DHEdJKnQ=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28c149 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=tBlJTpjxwcjxoTm78QsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 6S9iuQ5fusWtsLTIq5L-TSqWd1RyI86e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX9gjQV5vknp8a
 mhPVyFKU59E+TzJP36Davvv3Fo2Dh1YKY0bEqR6Vd8QWWHzJSYv9ChoetVuwh5A+vSp9N93/UBu
 1wrUXVo14yiDCZ5TxT1Ot4PUGqeM9EjJwsgFxGUm1+W2C691jTpQlhbH/RHZOKAqDVX0A6FFX6a
 ayzlYTox4LeGCr99aJpW7cYLF+Vwn5kTjWteC7GGY02Bd1SJt9bMIFQb/l4/Fbg/1gis7SyvklA
 1SeIjIjyBQpr9/nBjRdM9FSENvyAPT/XKRwN+J3+N+mQNeBMw8C1IUoY+5nbilL1Io235oqJWUt
 F1C+lfvUsy1IrQ/3+FMwi7lxr7sfPyHkhJ8QLzCIKa0LsGJfxjZ55TkLIgcP6lsmn7WAmCWbV/g
 SZmt2y+5q6N2HSSo9SIqioIIV9SdgiZrHm8ipAyuZAnDvVlfubaL0oyOuyKGwycY56j9Lj/1In0
 If2kBCSEU4s9iYapPMA==
X-Proofpoint-GUID: 6S9iuQ5fusWtsLTIq5L-TSqWd1RyI86e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016



On 12/2/2026 5:48 PM, Konrad Dybcio wrote:
> On 12/2/26 1:15 PM, Konrad Dybcio wrote:
>> On 11/23/26 8:51 PM, Taniya Das wrote:
>>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> --- a/drivers/clk/qcom/gcc-shikra.c
>>> +++ b/drivers/clk/qcom/gcc-shikra.c
>>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>>  	},
>>>  };
>>>  
>>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>>> +	.reg = 0x20028,
>>> +	.shift = 0,
>>> +	.width = 4,
>>
>> My robot found out that on shikra, the register reference claims the
>> field is only 2 bits wide
> 
> And on talos
Yes, my bad, will fix it on both Talos and Shikra.

-- 
Thanks,
Taniya Das

