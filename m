Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051699;
	b=jrrBML8Crf3YUxbpt91a2vv4zFMEe/lB2vj+0pmV/WsLKSFLBiZzMHx6i4pGcy6lkpTp
	 qHwR6LQfyk6jB8KOLUpmpMSaNnyg+X4H7AVrOnvTiGJgNRtM0ms8ID96f/hC6yVToof4J
	 WDvF6CziTyqzfxfuNI0ts7LChDzZcvrDrMMBbJ1qlpYXMOxFXIe6u0RQ7GWI9rkIx2iaQ
	 nbkWznwEAXDjRsK7yiSkik9IhhhIWVUJXuCpognFmiNTZGociVC7iFZIIfItVphQRs8NJ
	 HtUncIMC74zxcl3/s7sexxkzrGrct/cP5bfsQh03F5TjV+hHIhO9XMW8J8hPHTFbveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051699;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w4Ni903ijPCWeiZ3dyS5W0FBEn9WfPc9jjtnf4qIvmo=;
	b=vtoSXfxxpCVVUp4RBGWh90Coi7a6YX3DBtsdEGoz8ty/v2fNidw9Y3kxrUpyH+tqFbpE
	 +4yJTfA1O2+01vvSZTswVSIJrWtoMWfixvIk+Ty57WxkiXPwBCzwogrgswTmKDwxgDSgy
	 VmcY5vybzIlacIflswVdFI7HzI+j+choX1wGeMghXrNNBvf3OL/Zp+kqZS39vwUuGD5Up
	 1uwxNy7T8KK9fMqr576ztFeJ5HIbA6vtgWirZGck90WfZ1sKpE2c/0dsJBGySFR2JPsli
	 Xz0bbQWc6aTJgq/i4Ph5a65S+nSxfRyQIVMU2CSzsvIg+M5dG05yKSWPSvBDusVgAQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMbhtmwB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GETmKOr4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5940E606A325
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 15:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5940E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMbhtmwB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GETmKOr4
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8IUs2348525
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 15:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w4Ni903ijPCWeiZ3dyS5W0FBEn9WfPc9jjtnf4qIvmo=; b=OMbhtmwBBZHCIE1B
	yAGTNmHsgE7xwd4IY/LadBSsbKeV0YZ088p/f/VmWG9kuIvgYZ58WOOSe9qSyZ4E
	IMc2qytg4z2/2/nlbOewwZ8KpOLqLYyZo3om0it8wd7oaelm3dmrzekC9GH9hPIz
	S3QpiEDgfw23h9zzFCnSGSKsLBhCEO/KwZVE4HG8x9phh1yIrSCecqDJxPzxhZdc
	BqN+v+drvO2v7acS6ITptS+z/Jvt+24PIruiGE2b2BLSP/oqzBD1llg/z0IRNuPv
	T7MoK0yLkiVVZ/DQ44thxzLSA98XzXvW9Jjin+ig3Xpuz60R1LNJce3pCY3Y+0Yb
	Ei+JWg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793h63f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 15:14:57 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4bfc0b441so135098057b3.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 07:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051696; x=1796656496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4Ni903ijPCWeiZ3dyS5W0FBEn9WfPc9jjtnf4qIvmo=;
        b=GETmKOr4KUZrJildg5HYauuJRhi0f21ur7CkJV3GMyJYNouMkbEyeo2aeYIab/xxoT
         rn8EYzd0urBYuQ3BE9hqq5FMgJAuakdxkEK/WwoKj7BT1f3rtw7ZbLv085BtkRWN5CLM
         wHAITYa9oL/KdnVCCA4zE4ISEOOIIjtPPlPuK4vAvL1McMzdFfKltQfpC7ROFX/LPQ+s
         Zina44hp4t822iPTArvAQBDA7PDqvYLa0BFhOoVqQidoYbK1PgWzAstX4iEyZf4gdxm7
         cOil29di2O5t9yMNXYLn6ZYJsicVQCFlHTeX+yFsUVCNpSsINFcDhjAXjUxpoQXl1TMq
         SPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051696; x=1796656496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4Ni903ijPCWeiZ3dyS5W0FBEn9WfPc9jjtnf4qIvmo=;
        b=cbzNEzRYZev60lXUQsaWFxzIyGtjwW7W/qcjV5vlcoh3geW07i5AK1jqim5pHnfDIw
         tIgJI34bH390WM3PbIXxqCN60KIPIFtJDMl5Gx79jOCFI+AWigexMR2mDloFwg4MTkD6
         bdOwb79GVQFdfERw8PCw8toGQumdWJsMqx0yjCy3vrDAle5owazAhNZ1haQGNs1buQXi
         g2zkA2i00fE/uqt8XrI1dW5pQwA6LWQrZ6PJPrPVcLallgR25rI9BSxfbeJH/3CvHoYY
         /sd5eXDLZs3lQet3lwvRrCpDam+4x9RgQRSDZIBH2s3o4WyBmGz3VETnhj1/ltp5a9hJ
         G8eg==
X-Forwarded-Encrypted: i=1; AL+hErGoITU0BVlNxUzVhnEEo5mnRGyP5rhL52tai87p8qQbPe6EUgmDPTh3cMIyTWgbTOVJHL5uP9C+/wIF@vger.kernel.org
X-Gm-Message-State: APuU4Z/zZKx5xJvnr232gQ52iCyzDWw6p1l4nDmmdmk14/FOiFnX/DNF
	SnL9EyDJnEuMd9Xl5aqLpnPkgGRXSJg/65iXuVP+u4xS7RxAymhf2R8Z8dXX/fzwSuqH3he5Fa7
	4XYNiWEZXplV4SDrI9UKTxeA3Es4yenIx0PE10+5e49xn0BpWkeqHh+sJChC0sUYs
X-Gm-Gg: AZFdTZclK9Srcpm95U48EDa8S0Wkz7FBjWXwNFjMBTQRMzc0R8qwidFg5tjJDf5nm6K
	6kOaqm+g8jP71RLXlbMOHAdd4ZZMNWVMxEFuGGy7hzS4kOADqSRHn9P9WoxXwVz63xxq/PBbtZF
	XjMd42UKGIj6PPJr77z9Z/TCkpu2X0FVsrVD2sO/Etyyn3zJ8evaw7gheknfkhJX0VJ/MznXRwC
	e6ySyymomxlrY3tzPGr/ZsL0VlnX0gK8anBRhmGrmDaiScDd5wKFvjsNQLLOgu717O2mu0qH2in
	FHM95kK3ihVSx89eAHRo6zEI571oqivFT+rrxzSG/LF+UCnvO5KJnmRM8pIh6i7IMBQX8w/R9DX
	pkddowW6uxPOWiuj0t0WWKHvOgpPlkSuVpkgiN+FjvNmgp2ogJHP4HdCDWapW8U2KwP62/P9joV
	vY
X-Received: by 2002:a05:690c:950c:b0:8b5:94b7:2c47 with SMTP id 00721157ae682-8b594b77e98mr36293747b3.41.1796051696571;
        Mon, 30 Nov 2026 07:14:56 -0800 (PST)
X-Received: by 2002:a05:690c:950c:b0:8b5:94b7:2c47 with SMTP id 00721157ae682-8b594b77e98mr36293367b3.41.1796051696149;
        Mon, 30 Nov 2026 07:14:56 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54499588f8f.45.2026.11.30.07.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:14:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, pjw@kernel.org,
        samuel.holland@sifive.com, maz@kernel.org, atish.patra@linux.dev,
        wesley@sifive.com, yash.shah@sifive.com, kamlakant.patel@broadcom.com,
        Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-riscv@lists.infradead.org,
        liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 0/2] gpio: Unregister SiFive and XLP GPIO chips on unbind
Date: Mon, 30 Nov 2026 16:14:53 +0100
Message-ID: <179605169159.34803.2847151191127248059.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn>
References: <20261128110229.875394-1-202300460064@mail.sdu.edu.cn>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfXwJSsQfIQANLF
 Mfr9QFlIIZSy07HAVvoXC33KoU30KfPMjpj4iXTXU93Ul6RIZBDdQ5z3RZy7P9ktOnp70tK6h8d
 vI7nwrai6JR/1IkxXbRnBQEdU3MWmTY=
X-Proofpoint-ORIG-GUID: hSzPimrUmwZuhHhOOxjHOVLbWzs-jDd-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX77UQ96X9a3+u
 kWJafl53WCB0LDHNx2USvCA5SZOVbszk8ntF8I2B4zGOaHhysIoMReuxbcqN9NLV2VWFrIwXD92
 YKPh5V5p0/1mKzaXhpjjA3frn0RvZgIPdPLdc7QcaynWUQj0PMap0rnUu6gsFBUZX8R4kZhvUtj
 ttc8/rnls7d3vHYKDz5EPDYcFF3oX2KpAHYyFXpkLbuzc3mgw8IprXO70/4Z7IeuEcPSHBQKnqX
 aqtMvlf5uRjmRnSvJTgBMz9XML20dJTexLusBhkPvwwXMYJDUdMu5LXW0vxafzbQOv32aJ7kPQ3
 cfogsXsotHIhy2V2N28qzJ5TRGuKC9ENiQ+TJN9DOMl6ImXS+V2AD/8Jg32KqE4qe22ut2umqml
 3guxarErrd57CqIBhqu8+kjHrNmhePEpYr9Q+DdnGtabcYpYHbYk47d07h7+RllPSadEwxRZwjg
 rm7C6TyM5pI4XT15CbQ==
X-Proofpoint-GUID: hSzPimrUmwZuhHhOOxjHOVLbWzs-jDd-
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d92f1 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=FB1k9VDA3apSeS-fIacA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060


On Sat, 28 Nov 2026 19:02:27 +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Pair GPIO chip registration with teardown in the SiFive and XLP drivers.
> 
> Tian Xuechen (2):
>   gpio: sifive: Unregister the GPIO chip on unbind
>   gpio: xlp: Unregister the GPIO chip on unbind
> 
> [...]

Applied, thanks!

[1/2] gpio: sifive: Unregister the GPIO chip on unbind
      https://git.kernel.org/brgl/c/842e752b40bfd8c5becab4edef14e87194abc88b
[2/2] gpio: xlp: Unregister the GPIO chip on unbind
      https://git.kernel.org/brgl/c/00d1323b10c6d34d7b47fd9a9da8026c6f43214c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
