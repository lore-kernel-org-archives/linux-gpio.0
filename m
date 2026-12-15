Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329956;
	b=T9qr1VbEgSuYI4sBBdFZ9S4bchLOilumKcIELpCsQqMG5LTfe8F9G0wWR7vFNdYYoPCD
	 vkr28Bd6LR0N1xaU3gF4keKVRICqqY08XiL195dqqD285JIfR72S0/ILE5dzC3beG42zd
	 FpGdQKER5gOn39HWKSJdNR5+cQzid9Lv8rDPNoywMJTAmxuzjiKD8Wa86yGkbJuEy/6LR
	 mY4+KuXbUxSS/oDzYrsx900sYjZ2LW1FDxxeL43PzF48uq/4/ZWWubVWKtjjCFiirHJaR
	 hINXgrnF+K/1kmwKWmmpVKPi32dl5QmpegK/bdpEsWuOXlz4YYdpXhIO0TBHgewzSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=;
	b=BdasWwVuXSLSHELScQDG4snISJxahXQJdhs+1c9TForGHlKvM1bH3kXnGI3kdNHa1bk3
	 snxfKBezDoU7EkH3lUHibnc98H/bFyt1/aqokT9yHJzKuFfpsO9oaJVbOAbx9tvtrilDo
	 0Lnig7DKlLczTAKYTQZ8flRiLOW+IX+xyWLasWrTyCZJE/sjKbUrGqIAv2PpzAAmdtIsn
	 IdNqEHurzvyJA+CT7DPMT+dQv6Y9VhH2gUybG3XFQYph8tWrh3P7U/k6fuPHHNVe7RY+i
	 lFDxhR6Ks+3gZOsHXM96uBDRWM472/uc/w0VKLZmm0jj0kinWyavUFrVTes8mZs3a6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmn+fHm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1a0rWU1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8665B606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8665B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmn+fHm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1a0rWU1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vSe42763127
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=; b=Mmn+fHm3qOjGiKWO
	qeBqn6X7te/fsIoUhWpV8Cewy0yS2n/q5nBQ3HhB+9zSWNaa2cI8HVOqyUKDhc31
	DuHNy4QiEqwaHH9UB5yIn2Uv6w9y/ybL22Jft/Nj4SbjgzGFeIprjPvclA0pnZsf
	xda4YGANBSwslb8XMAWhItMXHqGp2OJvwdAstorTgBaFmuOgLaY75moqTfGplyIL
	4EguQXS1oubYfjgsEs6GzdGHEKQhjk5/DxGCzI2sPv6gziNy7jBcvZFR3sgDV6qL
	cq6pLCJw/yoz/xhvLwjEE8PPe5AKoo0mvdU7WJbnXa5jz3VuoE571hp5gdw+80zX
	/5+kzA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saryw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:19:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so8535781cf.2
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329954; x=1797934754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=;
        b=c1a0rWU1ArBuEdkKtwxFwMDrskTuXW3ouPsCgIuUDm2j1WYrJiGHdRcAvBVWUHuVMN
         inlc39CNXWGDfG4M6qnSmw6UZSwsvqWPgzMSiTUBy9xw4nKA9eQvHQiZFz4iaVGs8vZg
         jnV9JB0+C7I28a5l8QWoO1XTA8jv/EvZBB/8E413K9dx4g2XGHtrrG/OwLiB3LkOsi5O
         myYXSnbF2ou/PwBCtRQarnx9q4yiD85F1BEwnYppvmJoTV3ZFSAj39byrcmMzJBb/iqe
         eFZMAre8bzsnR/zJ1wBQ3BDS9T2kvfqs0Eum5OOR6JT/c2u+COCatu877pAdWWiyrOKO
         1vvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329954; x=1797934754;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jke7lJy4VUoDXuGUj5ArYGfcm+JW7lFcuBAeoe0OjvA=;
        b=VU8f5L/tziLuh3Rv+XvwsGIIK1h9qqUyyvt0yhNNU8fJudEZmTIaD5l1GBbYNENenS
         vpyx+nuxaoIuOL8Ay8rbPAQgkFEqKmzAKbbC0XhT/QvLBD5WJucTS39IvH0xGrQyeYNY
         RBxp1xG81+RmhO4xoKqVnLAL5JOgXjPFESG3e09/ZnJeh/PO4ORRb9xrFiIzHlUbxceW
         FhWBLMkmns6MwfCYY5HBPud5B8Sp4nnz8BZ3wlPbyZ2oZHGKLZVOqaYKX+Ugcg+KMsn9
         8pUIIGu/KS4qZJQBMTuto+mtPIuS/hdBBlBlwtSc5+IxuyPlF8AKjpCTEceXPUj+3eQV
         y8Lg==
X-Forwarded-Encrypted: i=1; AL+hErEhj/J+b9mjyhPjG1AHyuPhEy/Q+v1SpYecLX9q6F7OjW2quROGtr+eeusf5qI73k4UeUKX9sO0L8AN@vger.kernel.org
X-Gm-Message-State: APuU4Z8sP4z+c9LslNNK5Bmt7TS4a9LAXUn7DwNHLgPzhvI5FrJRZqFu
	irhjB5rtkxyXD9UEJfBGVAoyKpyoXEbTDRoW6pWMxjvuMvvSJ0y4xRWG1cXLZFjE0LEfuwT4d6i
	w9a2HUEOjjoIfF4vTF+ESQGpOH4KMgStsJChYf60VzmuiDn3TetvuhjtBGiRJBu+u
X-Gm-Gg: AZFdTZfw2csIdodQvW8JquntEenrGlJcXxr8sRWcF8c70bZUj63Bl6fU+3FKQwGz6J6
	GjtDncrnb87ZOcNKD/W5+wXT0kAEnp2GwBTKgX42+omWMO+ZIsza9N3yp+Y0uL6ict21Gf7rkSI
	yYFiBDUg4PIWTuLyQ7+llWtiFlFBlFJ28QY7taQvKiKl6tmBRyMFB4fCxkHoMU7jTiQeh23f2xr
	3RfYWDnrDyEB0RqAOa8F+z5INwZCr234d0SxAVMvgzRQKAAUvGTf8rNLaTWrLUEReMj1ECry7qH
	iF3AWHYf5bUXu1cOPAbLuW4x1nG1NUTqjalFt157oIi01i7sksUX65pYOeQK8RP2JwbSf0MGCzm
	7v4s766aKZTgfmTfuuiAbQxFoqgqIb/45LDk1dmDN4F7UPt3BnH9PeOTiIOqsEYJe+Spj9gTKvd
	fVmzwuHA2Z5mC9QfMqPrOBIoO3kzl17t7/3t2xAamrTAL2pAslQnTX1ifwCY680OBgz81PKBUI
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr27827271cf.6.1797329953875;
        Tue, 15 Dec 2026 02:19:13 -0800 (PST)
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr27826941cf.6.1797329953211;
        Tue, 15 Dec 2026 02:19:13 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm382306595e9.1.2026.12.15.02.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:19:12 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@bgdev.pl>,
        ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] gpio: bound the gpiochip ID allocation
Date: Tue, 15 Dec 2026 11:19:10 +0100
Message-ID: <179732994870.29899.17758088843360664531.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
References: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX/cIh8GciSa1N
 47Sp4LVQavZCokW84xURc9a0YNWcpsVY8QbM50gIREhrpq5D4EC6nvplARBxPfYC1woHluUkezE
 b79f5BoYwT0uvkVZZggHXgRpXiVyNjM=
X-Proofpoint-GUID: eCgZlYu_C4vW4TqQtG1XSAchCOGfiXAR
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b211422 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HoQ9bStf2JT8j-z7U8gA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: eCgZlYu_C4vW4TqQtG1XSAchCOGfiXAR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX70wuprMMdajz
 Q2t448WqSsc6wgIU6OVjwbcSUVaWoZJ77wc/UVtxG3HqqtDcZnNzy4aVTWWQ8w4cnL9RNbtIwSd
 mV/vHMXhsJxsR+Ewypf07uEYBqiZRFxoSKZPdGzpKXCnwPEOgi/XbeAAqACzv2Tn8TZPLeGIY3m
 YbF/fKnFwrlvgndhW2Fd+QRPgnpTborUt8lme+sRngGf14BVnSvIszf+X/vsaS0J1hV+mculboZ
 /sfvxmx6js3fhchN8I7rnrAoq0M/KULBgOUY0AIaOY5xhxmgJmnPA9keLpUJp8N4J/uxP089Iz6
 1c388aodpwOjQP5H58eWSOcQQnUuEMrdXcuTVsHr+FVwwLRX5Ylpenw9OgDwsnb9JKjVMEBzzyW
 SiAktk5u0NhpGD9cA4ELqFpb1y4Bwv/PL06rj9sA7ngHLvPvivSMMpDNCkExZ/zsSE6gbdDx1iX
 tZoTyInj5h7BlcmnOlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040


On Mon, 07 Dec 2026 23:01:15 +0800, ChunYuZhiQiang wrote:
> gpiochip_add_data() allocates gdev->id with ida_alloc(), but that ID is
> used as the minor of the GPIO character device and alloc_chrdev_region()
> only reserves GPIO_DEV_MAX (256) minors.  There is no upper bound on the
> IDA allocation, so the 257th concurrently registered chip receives a
> dev_t outside the reserved range.  Another driver can then register the
> same major/minor, and the resulting device node points at the wrong
> chardev.
> 
> [...]

Applied, thanks!

[1/1] gpio: bound the gpiochip ID allocation
      https://git.kernel.org/brgl/c/501d22d00db7762e8c80878100724622a0003d61

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
