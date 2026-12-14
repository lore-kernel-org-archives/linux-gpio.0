Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241833;
	b=OE7j67XKPgJX/vidQOPrFLzKtGY3KxGCZCczDT1xQfXmUh6nmzLiR1g1TEFdWRekXZIn
	 hsSLj1Ct4IJiHLoKuyKopx8npYbuSxhxDx6OSMrkKt34WU6/7/G18yCwiUkpj7xWny+yJ
	 xhBxyF3sNyLgQMMBacMrWHjRbHbh3fmTDCDYaSe4BZ3fFbgWldUyss9VNPoEoOtarCrf4
	 49nogDgymuDm7dcBJbqstqMNYMsEoNZiA0gdkOapQSzKGUPT3SpVn8Ad5UGcpaJIBLOC8
	 r7V6CPnTTxVkhT50jaYvnhWRAnuSqmiuVBgPee4JMsqZwWEawaMYSCiNT0DW1OHrLvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
	b=KXLF2rDWy3FaImLqUow2o5TAZ9rAqcHgzzKLbxhLrhx819TVdH1WddKMhjGCNIsUYwyK
	 Xd7DTB5FurjwuKdzZ3V7S0MxQfmnJZxZIultBcnP1WyJjJZFGAWQgs7PbH8AmUQ3SSr/k
	 J/8nHBOIs5PsrHw3tnKCnFUHWfZrNmxslyozOVPnlNhQkh46aGjMmcrW23FdKqTsrfd3u
	 ZLm/rJDLw/g98zcQBXgUWqhnPAI5Lfz7Pm3z2rhv63eJGGOo8YzowSKW4XINPgtkpfz8H
	 HffwIKp7Cx4S/Nmu+DDiu/1Sg0d6IuYgxp/SNF2ll9WPLbrKCtUvogC59bpcUWPKPjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNDSLfli;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7595A606A327
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7595A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNDSLfli
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9FUXM1688725
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=; b=YymV3ZwtiW3RvETw
	n+sfjAoPrzgc3pdfp6fmVICZBi+IR9cI8rLS/UcDe0Ftl+zJSiVIERDgZgfHm2TB
	ChH1nKJlk+wltRNtRB6jk867zWdpNJO6ZOG0fBG6ENJ7U/kPCnl2QsnYValz9NGi
	NUSaQjXqL/I07B5oRw6UJyV4zeTBRG2qBW/5LRGDgxeXHYrQJHrGMX47rQfmSGwU
	5Du5F23sxqrvRTebRq+xl3TAeDRL7Hh6+XPPkzT9E8u2+v6Ib5vMD0RbpEHTxbCt
	NW3SpEu9SALzjO0vmXYzOihluqWGWfqIYJ9Dw2NqROuNdunfemG2zHhs5E/jQ37l
	GO0xpw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu84x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso9683931cf.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 01:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241832; x=1797846632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=cNDSLflih2kp2p1A3nKNqTnRA8mD8TrB2BvEKimly5OfUp3Jt5zIgheouzlj7W/04S
         SfBuxPXbXp/tAH5OhRKgcK6zY1BmeGw+BbrtlZfpuYcYamjDXr1cntzO2Y+u+RxM73Lv
         jY+nvNarg2LG5mVf1ucJYioL41lqB58SvQNA5d8yYZT3kXYwB2V2BZe35xkDI++Thcfy
         xu16aLpyK7gus/rIdnb6jvOm/B6CPDSx+GASbk/KJavw+/FdoIShTzQ+fh8mkTTBXMuy
         GsuXiv+V4jWMzHBBBdEVzox6uvNt1Uodh5SYfqU5ChE156c/zoZ2nBEkdPFkBOIkoxhT
         3Ccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241832; x=1797846632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=IwkXT+QU+WwYrmi4y0m87ukSChNTyZgcwkVGCGTs57FCZW0vkqsdRI4u3ZC4h9Ek51
         C5FhFlyqfboBy0Ata0VTaLqiMhw2Hlul8wclwNiMugOFyYEA2fm57uO49ixYg4MO5X0E
         QS4y5cmR54ZdXjqJnH9zOH+2vThPh5X4F95AjRf80cMGOaZikw3xZdwgaWIr+eLGVM1V
         CIQzFuZBCa/dSAHw6qqvRd1Tj/NfAj/rDD39lcDt3zWicqaFimjOWqizbmzwBQbywW2v
         DBYdV7Igi4pjGEyytyDjoN86o+ueb5XZc2OdfnyNIIijU8MF4XwCCQMQxgJqSJBSMg3h
         rNqw==
X-Forwarded-Encrypted: i=1; AL+hErFw5gSa8L2hu2wlbQVh3vbOqPtT/3xTfxlsRD52c5TQXc0G91T0YTQkTOyVHSp9+J2GBGBD8EUkhtQc@vger.kernel.org
X-Gm-Message-State: APuU4Z+RiZ6k217Zk9LnVgeanV+F9pO9kRTsfNvoXBuw3BlRtTLc6zT8
	az/f92JSBFRxdyLhYCP0I6xu/WOEaAzfJlGnu+qwUIQ8Fub4qzNrAJADnyAFMumDzpgE+FsIVX/
	zMuCOm14KpSc/fjfvNvHHAygtkhuVSFqF1YP1Nu2f2WTw2u6FBJq4Vkjq8trEnAcu
X-Gm-Gg: AZFdTZewlbpNVFSQrufEtfnqZs5Lw4/oHL1GVArdoSm+019gjhW2EHRmfMKoE5g7CVI
	Fks3Imitmc2izn954gTUoZeslLFwCuO/A98KgNtwPCcapHXLQugLWxS7UAFpX7SMk6apufcFKxe
	fE/dYwjBA+dikVuCBsmbD8Ncd9fgaHGTukGXk8Fv6UmSCtfbhWAKlbi7MlmPr0vMmjT+Jn9Cpx3
	99qe0jajtWJlK+xxm2WKp79RWt8+7PRJ5R98PkeT4QiMUAHMpbdywcSTB/4xGasc6BjKr0wtlY2
	aiGf/DtSofZw7ATPSQpR1kQOUfNEzoWt8LR08oGSeZHL00+lIh9PEBfzu4kt12/MZTqYGZfOFM6
	Xpg2C+Qq9qdFLYxcU3pwJaItYyVdkO+gPBTAMIuvW1UEA4TornBUaiHnDamVeu+9g8mQghGI=
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512471cf.4.1797241831611;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512051cf.4.1797241831160;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a44f3sm155103266b.45.2026.12.14.01.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:50:30 -0800 (PST)
Message-ID: <428ae413-0021-4d95-8000-786b1bf63e90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:50:27 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX2CC5Os85xlQY
 nzAMZcSecHbGzLkKjEP7FHyr00UBdwIfaMQT5FYuKWu4lkzkKHhr59BwYFsg4PB1zh4R/OY6wxV
 Rt4ln1fdhXo1MPJ7XnTFbyR4uiH0pDsxW9NS69GEmdjJzi0nqtf20EBODiuNArUjrnpRtWdW/Fy
 TcK2wgmRC6XZjasKiAVghUTyWByUn4JMpYTBAGKfNB5Pna5SfP7Ou2d7cvMGDgVQnH4Xr+K5J4r
 +vapH/WQEuMVtMrNHcepZMDZboKMGPbLjOHkgZHMHLeee33TOguSnL4liqjBkhf6UvMB2gUNI13
 bCz4cjHIIPDMi6B1ycxb/PEA1WGwIIiYKmfwPNiJW9Tf6kX2d+Oi3nFL/tinJkX+9+9L+V6wTzU
 qxO6KXVkIl8t09O5q/bNkUsf7qOuRpdlH5lCu4NbPyPax5l0pJJ+gzyXma7yC+mOhf/JaMmv8Cx
 Q4IU+9dJfqYGu0ennsg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fbbe8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VL22DS-8x3szLwj7B3oA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: VADacIUu7TVirC0__s001Z2v7nY3im-x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX8o2MLKktubjP
 gi+/Aqtg1ri6dbWKsCfvDJeFw0tDdGbn2YmU9lovlLvRE7VmR5YA4tBWGnDC+mgTI1aPBvVvdM/
 tA6gsy2CXOorX08SH9sHcjwowIliLsU=
X-Proofpoint-GUID: VADacIUu7TVirC0__s001Z2v7nY3im-x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
> Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
> it to another function. The pinctrl core isn't aware of that, so the owner
> of the pin silently loses it and can't get it back by selecting the same
> state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
> the wakeup IRQ was stealing the UART RX pin.
> 
> Warn if this happens, so that the remaining users get fixed. Once that is
> done, such requests can be rejected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko is unhappy with this one

Konrad
