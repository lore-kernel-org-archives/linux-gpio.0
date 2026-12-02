Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201482;
	b=3UujiWdJG9bcHHLmD+MJ5VXQKd14Gv4aAujbmI/q6y3oOUo3aIt1GMcRfnTKHj+1CHfr
	 15XZTf5oX3Fdi+uTUe51yuSqBAJIauEDVZtC+B/H65SpXLizVzmsKnvWtFzF6dxVhZirv
	 iyCJes0BvI0tQYfwGMC97jAHcnbTbqN3fMUHXGxXENgYgOiJ0r4x/VI8LNgWXJAlDeB1m
	 eBGT2wYjEfRM+RkIfUuo/NX9rvLtRBM8toWS6v+PJQpQdXkn6OwvcvikQ0u74fzNUESo0
	 3CYsx2YYXiHGn8oRESFCdMEgpP2WoYBjLsgSRkTe8MhdpAFDcukU1QGXbSGsXSDcxoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1P3Pt56mDSuO1tmVLb8N+P/M8E1SbLWyCQM2AfYFjg0=;
	b=OIoSdPzE2CyN89XS+WrpktioxVbPFacuW47pYfil3tN8hTzcIhFn6xQN5z6WFtixrZnA
	 2oAWrRqDWSzFS4ipaJnxUwV3cTHUL5DEzxUUDGTbrV7U6ZcfY30xLsA2PyPgjqVZDIsSz
	 UbYfKzEkSO1GhY3YIq7RcumExAVe830NX3BnvSy82kroExZs4eBehhrz0oRoymZ+VoH+w
	 vZiPgMcMlIDEkjG+Pzy2Rhsv9LsjMZEDYhgPh4Yoidh0WWl5AgE8joW1H+fBbH3CG3D6a
	 XxH+lTISoFjJQI0XKj7K3eoVNjmI8c5/Pd6/4x/uPij0wOS/p9YkyZfA7Dlrni/0S2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJfAZbBN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P6TZEbdn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB23606A33D
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB23606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJfAZbBN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P6TZEbdn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAN22383069
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1P3Pt56mDSuO1tmVLb8N+P/M8E1SbLWyCQM2AfYFjg0=; b=pJfAZbBNGKdeXB9U
	x2SUuNvdlJECeQ+UVl6O3cELHuoivMYBflNMnmgDDaLz1CEl7+SfDWZPzJ8XPn+D
	cSeQJ2W+9JaobP1FtHcEZ6pjvupNqd3SidnvsnDRuMf9NM/rTHFPeDAT/i/zc710
	9EJz1Z3y2LCBiDqyu/inDbyuSBb4eA+4YfUp+R77+nH05LusI2jMvLBzoHU89Rl6
	Su3eHhZTtsAyUUWHaqUtLBeUt0obU+4f+NT+YgPgpwk83PATq8D9sXkwykyrJpxS
	RsSJ5BJkOsx8YhMXU0HkEnyl6PFgkZ28oP9HTSxGIDa/e0RrUHx3Wg/xZXbMqLln
	SPOrzg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jdyr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:51:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fcso486719285a.2
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201477; x=1796806277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1P3Pt56mDSuO1tmVLb8N+P/M8E1SbLWyCQM2AfYFjg0=;
        b=P6TZEbdnzPOptqFV4UhizsNEweEeas3aGfx26iPx74v78cpugamntReD36VcPPmQU4
         R5TH4t5kbAw2YfVnV3BjY5o1qyflEhO61X0jA98h3e0yi4KbqDXu88m+kxzul/3b8CTw
         AxP9UahDifw4PePOVeZATt4OH/Ll0mFDpBLttgfLMcoirS+yiEKtwMNw44wZUVY5Lfc1
         7ndZyCXMsGoBp63klf/hOl8pBmjd7hm4YToBMEu2/hIgSVc7QOZ7HrO+yEVnkt2ZsnOY
         YaOpdHxjaNeLqzLKgS+bqtatDgL+rtyyryOCpF8b3IzKkvzgT/ak1szRQ5o2pUE4CrIi
         DCgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201477; x=1796806277;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1P3Pt56mDSuO1tmVLb8N+P/M8E1SbLWyCQM2AfYFjg0=;
        b=kWiaPv/C12j8pKwbIqmTf7vfNVnvI69TI0ormBKJzRZ7bv/Hheac3fdV2TfMJxdFT1
         SlRUnG+6uAkMnE4Nslpef+SaKLg3Z1HPdSTCcQkbEPgtYaqOBkWhIMloPSYVO8cP6gfa
         TEhFbKEec8HqMLRSIy3zFbaMHhalyTgF5VhE+7wvJRCLXnJG8vg1Hx2i657pWEu1jav8
         mhtWEAn29b88IhKXKFv0601SqjGDcbksjSNj1vPbfb/J8svRYehCKuxLoo+u5gDx3T5w
         eoah7x6e6VIB/mhIPTrgKRTRti3t/JYQeRmjcYMEQmVZ3AzTL2VyDaHMCDhNSz6iU3fZ
         7SfQ==
X-Forwarded-Encrypted: i=1; AL+hErHnnGuB/Dq38joQPFmE+BdIJP2SOzTG08ik/EH89BmaAb/uwIYwHnNDUTNwQAUFXNIPZadeCQduYsbq@vger.kernel.org
X-Gm-Message-State: APuU4Z+XxPruQOQoIzNZYQcfoPLvaRV0pBsDm6PmGlwqbAUPEiDx4bgH
	8G8fezpkEt/iYqsLneThFj2mP121D+4sPYGSGLkLNixAjaC7in6rMSCGot5yEFJzwK3+Baygy6E
	XL/K/XiF681Pcdkp8L2OW7lW/69/IWFl4SaoL+LF9m9oBKDdBspKa4m+4rdyQyUL4
X-Gm-Gg: AZFdTZevhan+EKR5uHEWgWgML6rd6TffQxtCaRmf+GnBJpeJJmJVlHKByCBxdmnHpxZ
	bdNv7DHZO8FSZ7BrFn5UQWAXCwzmv08n8KkC6mHpJ/JNxdoGbrihYIvoLF8nuzyDXzVp4DN31wq
	HYaGxLjkCAXGsY82d49GXv8a9ptALMOnKyrDXe6GXC5tiFgnmW9n2hJBglaC+wLp2o55vaIelZT
	YWJezAOTXGCyQmAPwD2NYx8Scd+aDxYAN2jBNg6MDLsIzOVAJyTK46saAdPL/O6o7dSq2CC97lV
	+gNxnB6pdTLrbYDQnhp/ueAiNyA4pJXoiwJq4dJ1bFRax7qVfSCu3L0e6TPjo9pDShcPY5WapDM
	Srab8AJZgX5/fbUJM2uELsBoXEhnWyl01MMusaBNPF4b4P8jVbBpKwPjAqBCdo4LaAj6LhEcbvW
	51A1ddu/0IwWQQvTOBs98Z7gPOXz8WzQWMoBC/HcWQHxiS3G3W8xN7lj769eJz2A==
X-Received: by 2002:a05:620a:2988:b0:93e:c12c:f11f with SMTP id af79cd13be357-949bab3a1edmr7328812785a.75.1796201476966;
        Wed, 02 Dec 2026 00:51:16 -0800 (PST)
X-Received: by 2002:a05:620a:2988:b0:93e:c12c:f11f with SMTP id af79cd13be357-949bab3a1edmr7328810385a.75.1796201476554;
        Wed, 02 Dec 2026 00:51:16 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1071100945e9.10.2026.12.02.00.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:51:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: robert.jarzmik@free.fr, linusw@kernel.org, brgl@kernel.org,
        haojian.zhuang@gmail.com, arnd@arndb.de,
        Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds
Date: Wed,  2 Dec 2026 09:51:13 +0100
Message-ID: <179620147203.6695.3050905276168218296.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129094739.1691742-1-202300460064@mail.sdu.edu.cn>
References: <20261129094739.1691742-1-202300460064@mail.sdu.edu.cn>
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fdc06 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gTJyNXB5LYBp5ntLlCwA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX36jjt7HbIBji
 mjmU36xnTTbEfoRb8O3Ems94l+Hzk5Vz73EeIrqMVq8gL3NyHzZHPNiP0hRFSriQP3s3P+0VyBp
 6VCMq53IMQTqD8Jo4IOtPp7MnIO6IMQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX0o5J+sNFvDx8
 zen1/dsudG0eBwwA7UnGEkWoQ8R/7Q20m9dAxJbW6fprBhyjvwdNTh3ebSVuGndRaG3lSxeDjOM
 ehBVT1POK468Mxb57amtZBpucV9J0ljdwbzlFkAtAMtErl/tmDdAwiR/nXUyq8nHySajCx2njuv
 x/WnqL0lf77y/l8+KNIjU1aUPPdWr0krQe4tbjWNpGRWX00iyC/0G35rR6xfFlIw6nWx80xx35u
 8dwNKGk+Cneo7cduLUVafCFqq4yoICtksCtC3zo4W8yyMZxsKUT1CkliCAw8sKtl1jyVvMrMbrq
 CucnpPePDemhstI0AVKWDwK+ar9aQkFLH+z3XPeqZ9+I9yN/dfmRHAP7pglbAlRpwvpioVGC1bb
 jnPYirvUR3GjsUYQsZmE7QqZ7+2xip/lHFVqEWhu9eypsay+yCq0wDmhaFrf/CXYnYTEKB/xOxR
 TfSO8NgyxXCIzoam2XQ==
X-Proofpoint-ORIG-GUID: ONvyR3sNJo7uBRlEDIWT966r8w51h-9K
X-Proofpoint-GUID: ONvyR3sNJo7uBRlEDIWT966r8w51h-9K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020035


On Sun, 29 Nov 2026 17:47:39 +0800, Tian Xuechen wrote:
> Probe errors and manual unbind can leave the legacy IRQ domain pointing
> to the old GPIO controller.
> Avoid leaving the IRQ domain behind on probe errors by creating it after
> the last fallible GPIO setup step. Defer GPIO-to-IRQ lookups until then
> and keep the built-in system GPIO controller bound once its IRQ and
> syscore users are active.
> 
> [...]

Applied, thanks!

[1/1] gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds
      https://git.kernel.org/brgl/c/75bbc8679ef5512be6c3f1eaac9d08061796bf4d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
