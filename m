Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329350;
	b=QPaDsfSDdXgdi+GHpeph+VccBSi1c2zEcDObdwUc40pXj59ygZNA9BdMtxQgZwZzhnvX
	 X21b6hwA5RgAVsTs1AF7Le/ViZL3RcpjM2Oa5rYopPBbH7jcmNhwaSi/KBg6Y5Eo+HRN6
	 lpa9YjdPjG+PoftY8+n/BCd5j6bYOsFRuqxKA8WuThb9xbb1Nbm0hwUU/6PNJW++xea/Z
	 uF7ozldg+anesbJqPrILelUO7kSbhCZZkmynbCqki6RcFFjixTh2NwZJzTM5W24IUbkE/
	 IQFFYom4XeEbTI7y6W2K1r6R3t59+UBwN3FTeDM64OXt9Gw+geIwH2b9m0BvWfHWqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=;
	b=JgX3PhMaln6NYmO4kzUqZDTN8bI9uDsjdypJv8hRvcQdPy79DN47bZETLOFC6xhoMOE1
	 eBToeOwwZa2eDdvSRZM8g0PwgpcjO7aFUC/kn9/npqYlZcshfvzhszImWYl9vR9/ZUnoL
	 bkzMA6zaJEWJ1XNvVPLqqzQd3CyEf77c90kNc3y0dFJ0liXZ7L7lL7MvCoVFctSbi6i3Q
	 QhZ4ezISbtLLglrYAGCyQcPCyeXa2TClzvzG+0vschiz2AkIb9rfkD7LOIxennUwEo8dJ
	 CHI9wA/1wYkx/0HHpesqT+4k+J3ff/agLJJjvXjryJcOX3QlQpFzZVRMs/NHCEml22w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pw+SqlSa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ebo+zHqa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2450E606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2450E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pw+SqlSa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ebo+zHqa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckf73917485
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:09:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=; b=Pw+SqlSabaPIyqZ+
	YfrDFSVsAyYxBY7KF9OAeNcV2Po6p0syDVLNjJz6P15zwBJNIlmSkRixT38mJTFi
	SL84kinzrz1B/fbOEoarwvuOCn+l6wSimePwp55xi4gYLmyteQtsQeKc3Emjd2kY
	v+H57sHn9Jo2Qn6G08W6BRYV3cdzZeD5PGdxiukRSZJhaRK0OX5vPCEp1qzO37Do
	+2DNbcQgCkQw5D6LgFB44uSrWhNkgZ20Wug7NAOv64D1ObzaFaokyhIDQwUvqp8m
	OPdw9sKemxNOwmVT4wkfcSIQzrN+/TyE3aYVVSOwl5V4ySmYpWYN56q7lfy65u1b
	ynLCzQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrqah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:09:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55bb7f70b06so14683261cf.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329348; x=1797934148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=;
        b=Ebo+zHqa+CLZ5+t3Tc/6PN952VdoWRnFBhj9FsACcYhKUCDyvw6tpGt35Y3nZlwbZ8
         UYxQaKgtQKce3M6xH6scOHVbzrcFe/tz2S4DOUMsZ0q462TGnfGXj+lpF3FVDeUvSb2z
         XsmBYNSxcsNspiaCm2llvW5FhRWMaAEk+vHFmGunxvl2bm0XxTiCO2Mo4SvKeTmtl0Qq
         zLHrlAOlrlxVRAkDGJcJpSW/+QChRJ84uswct5O+BPU5Lq+vzD/Aho6jhc8rdaWdfIvH
         X6azu7NCk7cAvy9O6cyKrgztlQxEHK73JC2eMs0kuwDhHflg8vPX5glHmSeQPXhRZoXV
         Ocgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329348; x=1797934148;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7bZQKImRSnA32JmjqbXZbK89hjLyNzByT6COCBlRIg=;
        b=I4zilRWyxyNXCtHj6D7+hR/p1Ge+iD6sebTBrdashI6US3glw9lVR0MG77MquOgOPk
         pXdQRxeSIwQzRjdYvOrfw4QK5l16IDMNUbzh82As1d/CePd/h6pZc3wxfnknayaz/sHD
         Zj6z7gawqGqY/WpJ3QHTXT8zMJgwFYVUlItsoXGMoqmAtSrM0Prv6ZObbc1qtFAe3W4t
         QyeqfROgr/ZlXiNpLI/NQ8iJmLd0RvkMnelRTg0bfTL+p43NjhDd47oNzlqIiw5mGxnV
         vgCCUJSoXDVL26IGw6B1FUufPg5TNPJpbeMb93k6bk5SHkyddOCaVTXoBAknJNiA1D3v
         h7cw==
X-Forwarded-Encrypted: i=1; AL+hErFTvMK7WU8DJwMfX7aT4dI0jHYgHvAwspf9PiYn+brOcXTxm0eBDsBCJoqL0c4MMq3jlnuCBSzNCJb4@vger.kernel.org
X-Gm-Message-State: APuU4Z8IhoKwXWv2327kOdLeKQCrzmg4vMwZcDN+wKxWLrMvynHcUqYV
	p4Y3ybqPHN5oVo/fm6kADxXK7CwqkU35VFqCTx2orz5yMby9TlfBZOmDIZPZtXcx6Uo8OUg9Ub+
	e1iwsQBiOKJ6g2CgS1kXr3aSOGcoC9Z0XJNK6dx1+Q+PgF/Hf+Rs7v4aemR82ewN7wnnyhL/T
X-Gm-Gg: AZFdTZcYYY29eqaj1MnocPm0brGTgfPPmWa4jIsadrw855FmYiN9JCtwkHmxL29JFZB
	i1DnjSVXAnkYWrXWm2SuNCO8enxHKnQABKn/ejaaR+x/CooXeB4zyT/PFLPFVjfJUxqIshU5G2g
	ZvCHjQm9QBRs1DJQHDr9XEqBcZRNQu/xP/Ba85u4IDRLVf3hPeqK+qndlQQfdHFZKH3XnW63ZiH
	y8SEW6w5aITnW6duIQ7+Sv+zDTmDtf7+q3ceTd0xYvFt3TDp8DryxekfUTx6mC/ciro+uGbJB/O
	X5hv4U61FbbpvmfY393dM82ZTCT+YGRzyVVLmmr7xmKl5w//S4b44NZfdWqFu1Hzhd3bx6RtXZb
	6D4ZtrTGExf2X7MZCj6jN9VO7FxAcdk0QDZNveWANGB09Umnv5n3bfbihtHddf4TqP4kdp2DHdC
	EUtAkCm7mg5q+en37J0UlPVTTYWv2SiIcLKsH/1umdrfuY0HW9oWMG8E7zSpQJsJQxlcjBcx8n
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr30773651cf.37.1797329348208;
        Tue, 15 Dec 2026 02:09:08 -0800 (PST)
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr30773081cf.37.1797329347377;
        Tue, 15 Dec 2026 02:09:07 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm2580802f8f.16.2026.12.15.02.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:09:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        linux-gpio@vger.kernel.org, Imre Kaloz <kaloz@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        linux-mips@vger.kernel.org
Subject: Re: [PATCH] gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX
Date: Tue, 15 Dec 2026 11:09:04 +0100
Message-ID: <179732934168.28878.15853109950573906196.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214114051.3127-1-kaloz@kernel.org>
References: <20261214114051.3127-1-kaloz@kernel.org>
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
X-Proofpoint-GUID: 9wrEKkIZRYD8dx12vYsotTgMBLdbSlFs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXzcD+7U2p9n47
 nIctTAAsZovkJ+1MmmLGYJrVv5TRZdyeFsakH7rZ2petL2DQmmVWdoAuus/3cYqxPH9XLuJRezr
 t/JPn7jugk05o4XLPJIgf9E+dHJQKiQ=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2111c4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EU1xhRmdPObgvpfblvsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX8sOKqTjeiLWc
 P24d8KQiRGme9kdcNtvhjJfoUyzoLrszJKBDz65IfAlTpkN4nGoBFkvfDBT+csUxZo60v+2jYml
 PsC2+xtHGe17NmS1bmAeeyLvKsdJ4i7Un2re/fRAbvF1Tu63buRpJiuD5830G1Q5l/6mTLKTU2U
 muYcjYNGy1fjQrvHUd/j+M0RNLf5veGXuTOi+tNktpLNpKTtO0ZRod0l8fGyiSNFQ/WK+MfqkOy
 6cd4j76B3Bg0wM2XOYr9EjrBzltEcZwJIzC0+scBMvmsWrUImeCmeq+n56sWjqCv1WFEoXpqW7B
 33RJjXEHlXP+8yDPlWzvRyv13hFvLqmEzOWOLUo20W/s/fxFhEWJmfXzvTzfly90y4Dz2nsE0Zi
 /7wFzwP/HEzGU91GFbCNHLHkfzqBvnwqDalwfeb+nAvx2KMAGmh4X6Wkxx4/OXYepTaoVv/LBmF
 7ChszNOjtrbiHZIPJGA==
X-Proofpoint-ORIG-GUID: 9wrEKkIZRYD8dx12vYsotTgMBLdbSlFs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040


On Mon, 14 Dec 2026 12:40:51 +0100, Imre Kaloz wrote:
> These chips have 24 GPIO lines: TX_SET, TX_CLR and RX_DAT are 24 bits
> wide and lines 16-23 are configured through GPIO_XBIT_CFG, which
> bit_cfg_reg() already addresses. Register all 24 on them.
> 
> 

Applied, thanks!

[1/1] gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX
      https://git.kernel.org/brgl/c/81ffd922ba6e763ef3cfea8919abe7e845ea2675

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
