Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201053;
	b=1nto2KauXt/ZE/4+xnJA1Tpektt5PV4XYw2oq59neu1SV6pukAxPsXQDiYP+hCeEQvV3
	 NBqY7PQrQExlv30mRebOcd7oggcTrSuzt7GVbzXxQylzdNiWH46jAa4w4sC7DUT/nnWa4
	 fhNUuxCSOky7lilj9QUhqd/jEWjmsXT2zAQTL31dmapdQdUrxO9V0eB4JMvr9YlDEcjwu
	 c7OnFkZYPcRPj9gVmtmA9yiNSPipfU8k9t/90vRKEU1LQKzA5fF8+LmRNQqiKQGx2/Fkn
	 EzdUj6kDDDDyVB8mHFoe9NxgOyfezDhu1guQ5EZQzxmPkeAmrpc+Pv+Wbj8KGtxeB/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
	b=goWlRn8nKNZXAHEIQInA3Yw0rT5mAIzoAqW5rge6CdOMZTAfACDl6e5kX2Dv1R92TQ4Y
	 gxjt/w2Qny88V1r9UKpu4jUOOy3P5MTeTyZn1Vq66iGc7Mo/fGRZtn4jR5Hupvr8ennJS
	 GTyMmuDkLEYazYJ5B8w5K54t0pA7nPpmvsEyt8Kysi+x51qkr17si1HRpxcDBtfLXNTXM
	 bF9sxGW+WGnHOEounNlaUgEJqjt//a6tScZDo1j4VzlTIMhFC6Qc8lgsgTN67icXApYvN
	 XfZSc8FZwm5I1ByIXxQjBo3488v65p9hKaKngSvT4tAFfR5Qn8D99o/hG3LksVc6fWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdTC1OnX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMjt2sLt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D828606A31A
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D828606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdTC1OnX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMjt2sLt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCfu1566422
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:44:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=; b=SdTC1OnXn3Mi14DK
	SPM4VZBqutdjUzN41NwW/JDs8ktAcpY0StFA2xedoOqMfg6tmYdDNhcZyKC0x8kX
	/5p18d8xbNTgWd7yNH0G+dFNJ6d6vkUB3m2GS6Tgjlu87XdkkBOW7ireskjkuB8W
	R1jm4X4EXZ+Nn6Muwz0TvL1B+c0ushAwKfXVeokXK9/EwMcBuM4TyohowyezD33f
	/vJawBVIuhJBkbR5gjnLJmOgODitTv1+jrd927D6cAwFZ4fQBqZY4AQwPolTzE5T
	RKCBlXnID69d0DSUS5ZAjXTw15OW3Z12j7+PS8mdJOJaTY5GLBuVhustt+ZMvBMG
	JTY+XA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8akjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:44:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso1735559185a.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201051; x=1796805851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
        b=WMjt2sLtd5EmIPeGcbodai9d32VWrBo75tiFmoor3wn/SKeRw8xbU8qNRAOKxOzPTI
         AafYr1+S4YFwqoGCJSIii9vWen3lBx9vaU9RnIedHs/vV+z2+Omf1icyulDbnmtKIjyf
         +yzT6zAhBT1qTmQeTeAwUhAL9yHNPvQMrzQZCz9aNcNk79fP5vHomCi/or8z8EMWoV7s
         4kKlKilgYvU9yjpeoxJkFIDXhQm+HjLj54PpuCIMvT2uSTQDf9ECQ8nhugBh3Pr4dFcM
         KRqZeCHZkpu6V8PMfu4BSzT3FWPUwghFPlAUeYpk58mxv+Pvn7OdUSQaBb/G3dL/BRvg
         WcoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201051; x=1796805851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R4xH0SnTclyUOB+CTKyMGicFNmj0DkrHn+gHK0aKto=;
        b=hqKNT3gjtNLzYucwzIHlVqB5LAJnF2jB6G1D/refoCiHD14ozzZqgi1Zsj93g0YS87
         XARcC4ZMd7lUH4LqP1nwo/eyLcTYSpNj9p/WN5Yan4Ah4ylDhwJ9+IeWCsLCLwETJh+t
         kMeig7oRxTuBLZJjXPg0iDSJPgFe2xSShvVLSu53GoW9sXJrZcfOSLGesD4btQSsNMvR
         bzK4Vbdkmq4XdyaJv0H6sjPEpGMTwckXpc2hmreSMwkxO/v2gIdI1luG6DZPOtq6kTrR
         rILESNz3paVAdy6gqeP0FZqcOOWhfOvxo0w1XWBlGd9qUcjlDx88FeyVktd89JFKqMqH
         maqw==
X-Forwarded-Encrypted: i=1; AL+hErF58a4UgqmjVjfB7Go9Vea8gXQY4BrQoYlWHiN1G2pep3XhuTcHch5kA41LRXqqjHrXGVEGsX+R8qlL@vger.kernel.org
X-Gm-Message-State: APuU4Z/MOocSWu3y4+dhblcNPWLnEuv+xw3XXs3pXzYEie/rA5Jwr82p
	2KzSSw2cryfRhQVnv8C8QLIqI59u5J14c/nxzWWAiI599FIGXzWj/F739ZsKm2yYAqOky6ri/yp
	/Yxa4emjIA0KypDNanLYuLTq+oRO7wNne/bd66HvU6O8JotmmvE8SaWOJyaWndDwC
X-Gm-Gg: AZFdTZfRp55xd0/V6qtLOv8Si7dSOpx1TesDb1rrGLCC/VLKZt4PQrel6vq9z7paR2h
	XnW86gWJQy39ckD2UnwbvU5PXJQNpIQ5QEqC5nqs6WQPmUn0IvwCATnCiip4SFHYgpOQq/PdhwL
	p/W8bqoy2+N5JvDCUBiehmiJ3HBkkxhquQd8PUnb1fy90+n96SCHbeMk+1q9Q8PLtobMQz7rTAT
	R9lnJ75T/6lFWg8MoIvwMOpVX8T+/4S2uOTT41wfLdanL7FaSpMRCXxZNSuxaLqaWmL8BJYNDFv
	rfmF/yi2CcJp57ha0Fy+3fDFAp2PrhSbw/FHhvJVchrjdGZU945bsz3APQegpBTmGiKE36QORDG
	iYVCEBQuBTEFvqcbUjXbmXKbKj0h0nzduR5PbW38Tty+AzHP6Jb1Rw2huXGTbvXkBE3awAu5WuB
	haf4qkmfYSDN2s+JxqsLxRrjRezgkTNBp05LsCJhTvNGgL2s09G2sEfDl7KG98Sg==
X-Received: by 2002:a05:620a:6487:b0:949:9a8c:7052 with SMTP id af79cd13be357-949bab1577cmr6362723685a.70.1796201051475;
        Wed, 02 Dec 2026 00:44:11 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:9a8c:7052 with SMTP id af79cd13be357-949bab1577cmr6362720385a.70.1796201050991;
        Wed, 02 Dec 2026 00:44:10 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1702283465e9.14.2026.12.02.00.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:44:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Wed,  2 Dec 2026 09:44:08 +0100
Message-ID: <179620104642.5811.13679014746531220694.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201024151.872725-1-rongh7426@gmail.com>
References: <20261201024151.872725-1-rongh7426@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXwKFRmkKevyXq
 o3yZ1iai78scvS/Fjp5GC0gUZtohQG1PpHiU37i12euxoQ9eGvd9+4y9a8+fg1Jr3UnfYwBpk8c
 o2FzjVhu51Mvkh3UCO4n0URufCtC9bw=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fda5c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=qhrrS3U9tUgfuVyvZU8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: dBH9y7lG8oFu09zy49hXi6xIQFNwXgUZ
X-Proofpoint-GUID: dBH9y7lG8oFu09zy49hXi6xIQFNwXgUZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXyaqF0Zt5UMvk
 PfcvJSx5KtH7XM/wy1A5Z3GuvA7s3qq9OwlCf8zPJTq2GL+MZYFgXOoUL9VNbtaAEUf6BLvY49M
 LlUr3afQftX4it8MwC1PPgFtEUDy4UPhaKr0mtZt2NgNgtUoLXVwxAqdEzIurfvbQBKGfgHJppX
 fqpGf2HzbWoYsMzxxkd88SNHnbFyAGdwKRlqFfHWMIkSagk18n9xGbWj+rA9kM+6NrJVyymnPkC
 CGXPjkPVzXfw1B17dKVCaf895YsBGlRgk9T4p8qh6VTyujeL7LJllMMZNj+Z7Vzme2nEXl2H/xP
 +tbXwC5Zw3d8IlqXd4+X31FPOQnJlN5V/Lhk8uk4FCo0MfbutFU2yqgh+876VDMHClMK5+InJHG
 pVe/a9R2Kwn7tSu4/amQnSmY1wXFD9OeI0gJPuAlKGkfNe2Df4T+Ft/BkFWZFXIbRpn4XKKHKNi
 LnT2tzrksZdMihN6+LQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020034


On Tue, 01 Dec 2026 10:41:51 +0800, Lin Tzu Yang wrote:
> The key attribute of a lookup entry is a configfs simple attribute, so
> its store callback accepts up to 4095 bytes and keeps them in
> entry->key. The show callback then prints it with
> 
> 	sprintf(page, "%s\n", entry->key ?: "");
> 
> With a 4095-byte key this writes 4095 characters, the newline and the
> terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
> KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
> attribute is read back.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: fix one-byte overflow in lookup entry key show
      https://git.kernel.org/brgl/c/b300b1532925ead6b1faed7f952c738dec2b9f68

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
