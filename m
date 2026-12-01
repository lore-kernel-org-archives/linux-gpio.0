Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140395;
	b=nImj384hXeBhJo9pPf6LrM1EY/KEhQo4lB6AaapItSTnH/zDvH1xl7SAkJ2tFns49dv1
	 gqhr4HNs686QhOMtdiRav1d7ujZgjc9NcpYqhGkTx6TSrj69lKUinbwjdQmu8iUp29McV
	 x9XDDTXf2JOJC0Wsp2+VdQVCCfBcge6O8VgGbnWaj12Mh9cDOgl6b9eGOSYzHQbY9ovba
	 F7GDtRn8vAiBIlwq2UnvSZ90X+Wul3I62A5V1zlKjmFNHkpFjEI1mvhJvbBrJRiibaIgF
	 04JDQKtydsdnBsA9hL831LPVsipiU3Q8vrmTGmtLkRi5Zv38cOCRZwTDKExh20nAj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
	b=Mata/PK4Xl7SGkM66eei+U5G8Ccg4rTWzHUBt0SDd9mNsKvueGlsyjobaev4zgiUGWoz
	 LbsqHbPPg2XOtNspTYb1oeolO7SL4subf5geMy2Qd7O3xp5ZxKAjkjiPhSC9xvALDM5Ri
	 sJOTyGi3jNv5EKY6Q9awZracZHGRZrbbPP1nEW5MYRxOUO97jMW62ZSAzvILLb4MHoCFn
	 1EE9aZhGlyG8kFnvGjfCYcZoCK0su4JA/kljNE2R47ZYZHqKmjA2W3esuiZ9Fqr6nYxHS
	 tJcWaatf7QcSHXLdd/wOTsiT3CFFbKJh8MLrrpmKNgeRlnk3kLuU+eDZOrDWG3Fb6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3FvuPSI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUb7pggE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA00606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3FvuPSI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUb7pggE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7MUN3650087
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=; b=L3FvuPSIYukST2+7
	zRjeMOEN2ujDZq6S1YR4+pzC+71TX+cG2ugElaEMlzli+kPBTWtD3DtBgMM/KVBE
	fLEX2KWOMmidBGwixnfj1q//J3BhljNZXym2K+gahgyHMnFpBS2EO2p86KjKXyEI
	M2MS5QNXzVWEPMLnrZ0oWX9YGYZiKZAGPxaH4+d/Jm58o8viwbcEvhGObc/2rV04
	hOmSQoo7q/I/2IU0aRDc+OAnOCybnw7KPH/RvYOwJ7c5+N6uqeiH9/hew1+66PWc
	4qhxKOlK58YmElaYkfJRe0/PohBkwsy64CbRJgVsraWM6oPHw0aD7JmdjX3V+fzp
	1DrkLw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hwtv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:53:14 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee4ca14454so541743e0c.2
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140393; x=1796745193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
        b=QUb7pggEENGJ2NtVb5cWykrfMvSSUlXcZr+EY3OZkW5KNX57+R8EY9+VY+xUo37Epc
         MiC4AS3RSsl/X+DnsmHcdV6nNqHMxpIh45ueELzgqZyn2kzagaVlGoRGQ66M3Z1yFKPv
         /XtM/gptbqWuvPMx+4ccMy/pxXU4xBDadxs5Lckff5sJbkWZuGCsvjNeAR0ml0u9CEmX
         jTJvXAsg1yz3cYuo5wqYo5O6WedUNNyGNSxRD9ObAsTTqqYDRfA0gFVz8WP5X+pQGBDn
         mDise0ArVJi0u/Hkv1/W0FC3FOV5blirVTAOeXV7+y9LRh6uJlzrP8mkxixR69gjgDCA
         E5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140393; x=1796745193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
        b=n1I4hfZiGFto6BfZGPFDf1rrifkpwdnu3m8tYLE/4+LN+3X7g+K3n46aNlxsewsC7f
         amrtAIdV35A0XuJ8AQ8iRsSoplN3q/mNs+dg0uxNgmaDxKj1Mm8sD7zf9ctGKpgDGVq9
         R4Ir84jSECdQFtkirN66J84K5L4GLMcqF8/OyuTQu4bPGAAwIlqQcWdpQCYlpP+tyZM1
         ggOeQBOPkptBuXHUsCUrhKhX/xu0VJ0zUotq0Xkwe6oFItc2Mjo2lUTYN/mmnpYyJlbI
         +vhlpYfif4gowKbRUJTkcEHe3F7MQuRod2JvtafntO/h+hjabQRzmhctkKeqSfWJf6ch
         RTrA==
X-Forwarded-Encrypted: i=1; AL+hErH/WGV1AHwmKbhLcqfUH1xhovAlx493Xpn+WbDgo6jOao3X57Hc5RFilf1Nk6fm8M7PZHQPzwVK5ziM@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZA2Ws05xKVJ1e82atq6jQsN8YZd0yCWoItY4E8/s1lpPJYwvr
	UUn7kaArVgyjUM1VkHKsShqnniZ24iApgLUBb5sdJRZB1jwk2qr/jLVtsOKSd/eNF1220boFNYk
	HF0/DOBloej4MgTwZOsmdfKtm7VJsOZfoUV7rYT/LZdZvEkQyDU1bd+adsmkP6YKh
X-Gm-Gg: AZFdTZe3gv2fLTio8O5VFewQ5uq+YxGIC5f02/FcBX4oD7gxYqTZvofteCbcZ9wV0af
	xgX/+hCoDUjf2FRSJPGxfSKBQXWb5sP9kZOMlWKOUVWMxDPfg7/8HVha5JNx+WjDjOfy0Mi79aQ
	XzVJpAdSw6aSxkTc+Leacl4pnIDytfS0UBbODl4O7Eybt5OF0p5VdpHbMOXNuGzhnRAFJcY8cpn
	oFUzKX+JdF3sPZ2AxC8fr2QShH+nkFcW0IQbS/zHCgpSRbi3zacHPCVxEHEjk8PRqv5gzw9Pd4C
	p0cq4hzP5VwGpl6UyHxWb5PSDuF2iE+XFYbkBmZk/FjL9Zvx7d6+SqDfsu1XvYICSnDpiM/uaqn
	rzgVxPcvXphKy7aCs4cz7wjNsBJrqC/WD0fAxS7N+SJuqiAxHqm1vnwmJvh1R/Qd8KYjI1g==
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr27228742e0c.2.1796140393398;
        Tue, 01 Dec 2026 07:53:13 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr27228682e0c.2.1796140392880;
        Tue, 01 Dec 2026 07:53:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:12 -0800 (PST)
Message-ID: <4d232225-9653-4864-bfda-f2ad846484c8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:09 +0100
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
Subject: Re: [PATCH 1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop
 nonexistent gpio167 from pins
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
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: b7VfcH_PpnXJ6oo1hIYDfUCiVYIx2s5r
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eed6a cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=2fITKrXlE13NVbvGS0gA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX8+T98ZRtdXrO
 kI0tduBKA8nnLA0G2aM0hbY2L721EeJW9lnDGtVRgskl1FvRdrh7G3w/rEor358TOf4ofogx7bX
 /FAN1TZLhXlvdFi+kC9w9X7Gpp3AnLY=
X-Proofpoint-GUID: b7VfcH_PpnXJ6oo1hIYDfUCiVYIx2s5r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX318BX6nz8Ahc
 l1VjDiVTBmZLSMjwBCSdPosLxqq81UG8F2Vm4xB/nkF9Zm9QiaPghajs+48vYLOooj3j4ou1JOR
 HZXUGdfCpI+cqYP02q4U4KbU6jgAjdqqQmhw0rS6J31sH7ZYIWCpoWTLJsaCZ+EGiipYsDobiQ3
 LVT5vAaAqpadlgc42kA8Cs8oGXQiu9tsVyYx2fD4OrFIrIAus1WgDaTUF0495/4CCzu2Wvg3hOs
 UJR/LwOEU8BOTMDB7w4Z4skNlmuw7DlPI+b/hZUwFn0Qo2Rd/UhhQRzbwI/j020PZjRxGwKQWls
 XgXvkW8Boo3oFqmRKdNLnTWnw6vo0KYXVHjM5r4JoPRv5VY2ii8G5dMEtlOxu91f0QbzijR+q3j
 D+DHYXrJJ55ugvppvJPZDgLMuBkyhm8mQDS6jtCT4zzIbu3NlpfJ6anj1Skdh8cEp0QHubWPZ5v
 P8IBYbjSy3H4gtHnBbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The Milos TLMM has 167 GPIOs (0 to 166), pin 167 is UFS_RESET. The pins
> pattern wrongly accepts gpio167. Limit the pattern to gpio166.
> 
> Fixes: fd7dac34fda4 ("dt-bindings: pinctrl: document the Milos Top Level Mode Multiplexer")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
