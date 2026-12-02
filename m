Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201374;
	b=KKNTuX4k9Unp9bt1zUvn/9OQIQ6UQ8dy7i5bA91yJRuh9uRiLsJ19Ei4p++6cBC5bAsO
	 Pn19NvHG8csCejgZnqWJwA/8QtgPx2luXuGy/o58lcewg9yEgFLHJNpJQJG3TC0Sf+/YY
	 D8lGcLAuz/Zjd+oYJDp8lVSdsRSck9wgUBsy7FYpiZ5QYc9891YotXKZAcmFkW+ym99Mh
	 xsYiOl0VQskbomEnOOLF1/w0CKGA2U9txtx/3A0/H9FUNcWb1zgS3/Vu+EnPEM5ZCZdJ8
	 hXWmQY5qfFZYNfzvBjXg/BiC1l2NJOuy3hPJhtD66az3vyY8xnYL82eAErEorsJRDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
	b=2TJctIV9yzWPeJOxyMcc8gaNvjTVPEeRC5G11dCVMQoxdMBITik1+pkNwH5HqOdgSPjL
	 O2GD+Uo3NQfB3+o9CiA8sjijORmfih/+rUZGjQXMbypzLnSLcZ4KlIlM4hIk1jv9OPLrG
	 tIXpTI+gRFPWvtfcRLm0zKLHKJsqfX37llSpolQB1SCyE+9kepsY2AzsCH18Rl/3RMfvP
	 xVJf6YPST/Sv8yh+WJq1Eu39i3wduKu+VuhR0lh5HrN6zGQd5HbiT30t2LyGSLwI2L4HN
	 JcXy/Veq6NuEF6EUIe0Y9bT2L3YtKqI6CggOle56yMoU2PP/Vj95tysug/tuYB6sgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kx+A1t8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+pYlF0S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3C7606A6A2
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3C7606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kx+A1t8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+pYlF0S
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJTa672436
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=; b=kx+A1t8C4R0zKnhf
	Fud2Xv407VZupyE8VNiaf+QxdralOV+4r+VRPgDZdI/eQm7BnJyqPxKWBTRCB+p+
	3xIX7ncgkzoz4xrRgpQY2Y9yd/ZN8y/2AODr/dsi/mpY4DRExTb+IDIlhnALx+qp
	K6x5lKtwVxMxqjmkkIIoa1zz/elCbnoFM6QOsRF58OB63rpnJdTOEn07E8k+zvVO
	+dcBXpmy8Za65l5a9y1SupPxz/gMi1E9XukQpZZbGheOEypegTMILduFtcmBKjbB
	I8AOpPZUCxngJmO4Ws3SKDI1qjSEnNjFHJZ/mdGwuq9VbqjAz6cIznhebHzOvLkw
	iLKELA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2n79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:49:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so533198585a.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201367; x=1796806167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
        b=b+pYlF0S+dk2EywMSJDU+tnsdAdipW/aJWF0ORd6X8zYi2kbcAaR+WAFSpI0KKXD/m
         2W5lK/YhG3SuZTqXuJ4XxcrGpvjFXSYTxoABBLEbwP0G630nhmz5CrHuB7LB3Zj/k7o4
         iOGNNmUi1wUosd8WfYUXIoH5LBhvUrFyyKN3U8u+BLfldcXbK3fbb4gGEXkPpOkANdTn
         obhVwhA3RzR+axHNZ4GqnpDYdXUf22OwDpKsAPWJY5WubyIOLrD6RquOwcDqvpy5M5e3
         zqLsHRftrPIj+eET9lGgDNjD2Sj5pFeUwq+V2HB1a8yTV5Yr9HxB0/2+pvOBAnsNwo48
         QdEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201367; x=1796806167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
        b=BDjA8MR6AuHffiaW7YyjPcFrFZIl+yTB7Q6nfrhhNOFmanHOiK99JTFqY9axTRO0pR
         icgr4iJZHFaZTv1ptLGUIGWeN7QjmqayfowpL0qKQQyHBfzQbbrCEBXJt+OYPYj6H7df
         uRHjnkvtt5L5fzkoSe2lmCxr5zZaE9rW3HS9dqW5r/BUqklgPiRd7GiJcGaqKklfFlV3
         fOq5qMsQlUGrquF4PQThmg3iFQcL6CX660LSAxtJi2bvmqwz26CLliEpIIa45d/hXNG4
         uynodXcP8airrQOq1PqKpUhK04KMcjZ2QDsoJJ//g4zxI1BUffoVk2s+Aoom2m85Ybs5
         2U1A==
X-Forwarded-Encrypted: i=1; AL+hErGRso72BcOZn6eIu7D044ukzoGalio3EJ8fYyER0D8fKVP/Gnz90XZr1A+iXSEab3wt9c7zaaEqTECq@vger.kernel.org
X-Gm-Message-State: APuU4Z+R24TYD1Y/Ftvzb9YC+sf73CNhhcj6CmfFKCq6Fh3E52Ob1c0V
	vFpWqZM2WcBm8F1ob34n9djet0fK33JanvFf3MigvS7BBsTkKtXQJpIfdp3YWPdSWRrMv+HCn6A
	8m4SgUv7B6J/F77+hge1b4eGzPD3U1idJtVCLTTxp6mtS3vrZ+mFm6F64wDDpoZAL
X-Gm-Gg: AZFdTZc7HTgYEZBAEjjGG1zgRcMNawFBT5gvazL1tjwKWee/GTdofHeLxzzEIY3Ye+8
	D4bSv1mWFq53h13lye+4pYEQ93P4FCj8Qmjp0do33NLG0MZv4iywmDDcxoTqSVDoB/xXt1ZW+OT
	9IHseRoKCciRiVDOT/Erd5rsQU3bePrqFj8xmOdnpQcnFVoq4g1AZ1FsHBnIyqZohDR3j9f3+Ti
	E68miLzsH2SERFlt+ELZiFutFMoplO0BXInRFT/cpH0DecXQ03bBXVIVQ9N7a9pK9XmSDrDhSKU
	JHczsBm1rjvhr56Fs8tSShKiPc5yrKA7seoMVmGmxsDnYhRA89g7L8c1/VWuVKTa5l6Jb74raZD
	O1qlZ4kXtXSHQPJrvMHBbUzRM3vYju6BUH3U9pKD7hcQNebnSkANiMngmVeiZnGD1DimNmV/mWf
	/wx5a4Rpf5Ljyag7Cp2Le6XOxpaCDB+BwYlBLQYJ1F8G75lxeNOoSnCJT1aZsaJg==
X-Received: by 2002:a05:620a:4041:b0:93e:8c7a:bbf7 with SMTP id af79cd13be357-949ba8239d3mr7523835285a.10.1796201367389;
        Wed, 02 Dec 2026 00:49:27 -0800 (PST)
X-Received: by 2002:a05:620a:4041:b0:93e:8c7a:bbf7 with SMTP id af79cd13be357-949ba8239d3mr7523831385a.10.1796201366888;
        Wed, 02 Dec 2026 00:49:26 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1130456895e9.3.2026.12.02.00.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:49:26 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: report the right dev_name before the device is live
Date: Wed,  2 Dec 2026 09:49:24 +0100
Message-ID: <179620136189.6287.6119785848166482195.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142649.900883-1-rongh7426@gmail.com>
References: <20261201142649.900883-1-rongh7426@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXzizKNuH1O+8+
 5mqbDWbUlRZ8TLH2LQZ+CGADaWCif2dicsnJbXah7VaIhVHryuIbGaUkRkGle5IHqRO+jAlUE/J
 6WzVshXoe+yn6zXsG/s02k3wceyz8mI=
X-Proofpoint-ORIG-GUID: gGA_ZkZ5E0CtNniCak6K5npZpi3KLjG9
X-Proofpoint-GUID: gGA_ZkZ5E0CtNniCak6K5npZpi3KLjG9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX6DrieK8UDbKK
 mv8DaRVsuWghP0HUH/j7BK8ddkQt93xq/4PR1Ok/kdYgqisJvaiY42W+fewvHUES2sBbuTP+n9R
 w7ypVYexDEc6RHeV8dRWcTb5SnrUsc4sdOiTAyvEwg7tmrznV0HjN1OEKcBSclUIkJbqPuuXuBS
 6FayFso+4D1R7cj6w0DilAu8TR2hPlvO15CSz09kA35woAfn10P+nLkPFE7JrP8GH1R2Ryb/yZu
 EXCymXCeu3usbMYTFLD8YrY6/wIpxU0vKvzpTq1rbjBxY78Jm6nhUCBzrBR+VcSCMw6O3Ju4T1N
 k9yxWiY3UP8cyyjU9bemGKJLR2Sj8aCRUdeG8aCUI1oJYnkGXkcaPhnVvG1fKiDE08ONGYBp9LO
 Ri0COLrGJXpQgQTrpJnxH+kchqHB0BI2XnyMf7rlz5xG6tVZfXB0VX05lvQ99A2kI0I6F2HJ0Er
 I2vgtjWXINlgNnDmXNg==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fdb98 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=GLL8IEqGTuAPwJzE:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TTez3qQKwk4051itXFgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034


On Tue, 01 Dec 2026 22:26:49 +0800, Lin Tzu Yang wrote:
> Until the consumer is enabled, dev_name_show() prints the name the
> platform device is going to get, but it uses the gpio-sim prefix:
> "gpio-sim.N". The device is registered as "gpio-virtuser.N", which is
> also what the lookup table built for it uses, and that is what
> dev_name shows once the consumer is live.
> 
> The wrong name can also belong to a real device: with one gpio-sim
> chip and one consumer, dev_name of the disabled consumer reads
> "gpio-sim.0", the name of the simulated chip.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: report the right dev_name before the device is live
      https://git.kernel.org/brgl/c/232e5dc3486f9aa4286579e9c490cb31e34d1bdb

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
