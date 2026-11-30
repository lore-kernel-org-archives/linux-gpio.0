Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051480;
	b=PmYtta3pYWg3twae4Pw/bLCNGHgSHzqQNuEpxdgyKMMer5771htrhe3xYtdSE7awrXXP
	 +Nr2eAkyNQ9IhgbHDzlZ5n8MLw58Xr7U1ZSCDDH1qfrxNI+EdAzE2zpqysSvSANo0ruNX
	 vSiFHWnXnS1m9yi6O1PtMDiXEmB+ZESni4GUEDYIbsjbuSPbzmI4k7YtW1QJGcq9HBawL
	 jpzYL9NLwS0IRr1yGGKLLc2uzR2opW8HLdbH3KNURRpZ6uXZsoSMY2hCNQZ8gi0lZliY3
	 vFchLHH3re6HcC9KHVE9KfEoT7D9Rg+0XF9eJ1szVvcEgbNyXPUEVONOGlCjEEi226w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dbbd8zo/Ft38zZEjRwEMmje+X9ApZ3Eb3NNH9RSbrjM=;
	b=xCictE57ieDISPtIvV8VYc/SjH/94u2WFqakAyIi4PQBkZmPGpCoq90vOoEh6fUbzWlN
	 WCq4qaZZjsb9ouCqTh9wiLd4W8JQa/qOFeyiaYmDMiRt2b0waLh80CoResAtiUmlaERac
	 yXF9uoefLd8N0VAPVAKmLsgJ54nRwoSWYW3BTDH0Fqzuml1/86MWGMwMTWGP3PZhtFoO8
	 aizN8Da3tKZl3V28EsHvQ+Xcpuo7kSG0HBpLiLFIJvFFkMynz7jvjmvXwKUcukulGxno8
	 pgihe9Lg0KtALo7j9ZQ0miNQzdo8wOizJ5PBItjYfBPcEqiwIjqkh0Z9FEimYCwkIKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cWX26ErI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UG5lo4fz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FCE606A31C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 15:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FCE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cWX26ErI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UG5lo4fz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8EBg1056926
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 15:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dbbd8zo/Ft38zZEjRwEMmje+X9ApZ3Eb3NNH9RSbrjM=; b=cWX26ErITDHxubkg
	1qMw3zLRBvkfE32GcIg4wOLFLZSiB+P5lHOSVaxMyq85DxU5KmMQFwu8Wl6YQUfR
	3vcmzhq+DkCYHDKDE31K688ncBybhKM+LhELqiGcPNxzPejJHvGRObjSZKjCYKTm
	z/L4o/vkvN0D5nvt4/o122Xyo0auVUe3FLDHXBE2h9I6rG/UQGv7/0n/PaogjJXL
	sanMdTfD+URNgB0TdcYOF2Gb+aMFFUsjBsvOEiggbLCwTUx/yzBPY3TqhOCU0kJF
	wEs4mIwOQgo1EdSqObTk/JhbYETMYjPCILWry+GYPVm7QTtpWjZ6idgH0TGu1gix
	VRyI6w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhvgs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 15:11:18 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f033dc37cfso99560635ad.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 07:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051478; x=1796656278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dbbd8zo/Ft38zZEjRwEMmje+X9ApZ3Eb3NNH9RSbrjM=;
        b=UG5lo4fzXee4c8R2PO93ubfh3mAWbUj4yoRsLygU+eKN3xt7V4mqbA4ktAW8waHsEN
         qG0rqmwyy/yUht91P1Rho8Lm+vA3FuJs4h0EM+V7STh4ywh/k3t02FLgVZpTdq0naUAv
         HAeN+CbvZjGRqPFnHvvLZsBrxqtX3X3GVp8qjKf7ebd3QCycztMjKbhSLBGqCQs7mtGg
         sB8G79VFLpFqYTENkfyKAv+WRco8AmucDxeR2fs7a54QYyGGc28E5P+IGaJyp3hB64bC
         1P1/5FBKdVPA9uRMugjrHXHZ41cx8Uw7w6N2ZUmhLMmapsCVCyGC8Qdq/rQfYR5FOP/F
         Eiug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051478; x=1796656278;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dbbd8zo/Ft38zZEjRwEMmje+X9ApZ3Eb3NNH9RSbrjM=;
        b=f4J34fLZ33VHUm6lJeZOd2niQR7gjf2sLzp0oNciIQ1B8tvtfi7zolrk8l/ovAaa8J
         YbL3ZRR/3vVrRZp7+fQmL4rMqfwJl4XJsw0udfFiR/2yxtpyUJetlgo/taLb4MblO8U0
         9ScX7CuA+RCGX8x0KYCv2MCREH8RXVnFsu6qWZ1QbiQmOp2LbyzSn4LKeI1Wdq4WA/aY
         8mHIWXdjI0EXt8bAFJ3kuxCeI4aYHnn/C4t1ObtFTMmE2RlhrySjRU4Y5852LVJ2ar9j
         ZTJT6fJvBfA4cDDDAtVUqL6Z7OTU8DkflSUraqc7QuK6c3BZrGngirDnaVSotMPvKVAn
         St6w==
X-Forwarded-Encrypted: i=1; AL+hErFR/+fQafz1+ZS2aNCYqTfGgI2HaJpzxI//J5aCvV+xTYY4Z0MYtUcaJ3NPIFoynS3ZiuvnHU0Qxx7T@vger.kernel.org
X-Gm-Message-State: APuU4Z/2yQ8dGiFE2rzIZj1tI6FSzB1fMxEWx8+OeC1Jz8h5XZPMDt1h
	cJDvCESnuWxlAph1Qd4rswum4ba5XtVd0vA5NKOWTzsrLAqFckJZzVP4usKzJE3EEkn0iir2Oub
	894/NHY2KCJvDb/7p4MDj4VTT+wmXgWxOfz+OxwozjcJsjGNIojI0YvUks3HA/a8MfAtyo8Yv
X-Gm-Gg: AZFdTZfn/fXJIyzo/tTxvaXUO//DLgjarNpbWlDXZnNcky1OalA1TvgV1s6gIavLvLc
	5Z6DtJJuae//4KG2d89afFOL8ojWwGHrrw0PeMXdqctkteTk4zbyTtLZApSwUtRlzqW5TgUOs6G
	qe1jpkII5LByGe2WwW5dYhLSVFlAg917seeDq605hOJ7qcNGfuS1Vk50QUaC7o9yKh1apE9YOZN
	neHWr8aXSiq3dnQVFs6JwY5qlg93EhhrYuaJm8B/+oB0ljQ2QgwyXolhPjsfW3qgXqbzYK4toek
	Obsqb3mfWgSkxHQNQOwjb763JU8h2yo1cG8TEMmPKAl5jY+SAh2xKaFLL5BON3gQ4iCJvOMb9Hs
	F31zFMF6/kcmrNWFdd9in4uiGvVCDIgXxPaGZsqpCJcFm1s4XC/yxQuXfVBxNltVR/FB63YU0vX
	0l
X-Received: by 2002:a17:90a:ec88:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b41c7b6355mr31935897a91.5.1796051478005;
        Mon, 30 Nov 2026 07:11:18 -0800 (PST)
X-Received: by 2002:a17:90a:ec88:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b41c7b6355mr31935827a91.5.1796051477294;
        Mon, 30 Nov 2026 07:11:17 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm773838985e9.0.2026.11.30.07.11.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:11:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org,
        Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] gpio: loongson: Fix potential use-after-free on unbind
Date: Mon, 30 Nov 2026 16:11:14 +0100
Message-ID: <179605147231.34306.14374027021429218200.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126132802.4091101-1-202300460064@mail.sdu.edu.cn>
References: <20261126132802.4091101-1-202300460064@mail.sdu.edu.cn>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX055OOPbWoQie
 3bLK36UEbKPY+6kxXazSkKKuX1N9F+hQ3GQ7P3qw5dOEdhTIDug8nfV+Tzp4QwZlXAuR/6Ic8ed
 4drFxlRRoWWRnuD0LhQEYXnf45qFCM+iSJ9nLMyB/RAK7j93AYF1w6j5yJI8nctIJbw36LP/jQL
 SeI2JNBs358ARtn87PzkfPRSOBREqIzhV7XR0yt9pKpaWKqKmaTfdAbPv5D1KvySE8ve00mgs0E
 ITHEQEQ0eP1NMlwiQMFSDNDzUmceFYGMBOTW1aQQviTHaF6HhUQl4wI3KLPeI6i8u2Lv4Sb08dl
 j9azvZBRhzgXgbV1qu7XtVLBTUUPlfxoBFkiym6Nxjz+SRmRF1i/rGxb8T6U/zv3oX1XXs52QLv
 reotgDAvhh6GW1fYcozn6xn7AO5WLMz4L2jfldu/99JfUkHdfdViSRYfOYF1kbIlZZ9p2Fky29k
 Sbn88WedPHF432G78Iw==
X-Proofpoint-ORIG-GUID: EfoLSTBR53rnxePHDlkVCXrXDNi-Bw3k
X-Proofpoint-GUID: EfoLSTBR53rnxePHDlkVCXrXDNi-Bw3k
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d9216 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=AM892WJNH_pVWEtHrGwA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX2Ck8gHJTauYt
 7woFZsmMJ3Wo1QE/C06jtnrRHekQ7Fbg19Xb7JEE+ZECkJT2FjIMvIpmWjEgEbf7BlC8jXpvMoy
 9ZOWTCuJRWsLZhZxvN3PFCfAyxrbtLk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300060


On Thu, 26 Nov 2026 21:28:02 +0800, Tian Xuechen wrote:
> The GPIO chip is allocated with devres but its registration is not
> managed. Unbinding the platform driver frees a chip still registered
> with the GPIO core.
> 
> Use managed registration to remove the chip before freeing it.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Applied, thanks!

[1/1] gpio: loongson: Fix potential use-after-free on unbind
      https://git.kernel.org/brgl/c/d2e2a5066bfd638b7e3edbbed64e9ad1f0f37822

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
