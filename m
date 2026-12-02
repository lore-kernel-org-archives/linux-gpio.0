Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201001;
	b=5Xi7Fh5Vuhu7ZAVXlkOfbIapCMbGKywhByj2D5Hoor2Ni3aV1T3UrwuTuXS/Ext+O/dH
	 nZLhF1q3Bz7PwD4rK9u5W/sbBDLYNiPuEaQTWv3f/d71ut5yVcnJs97V3A4g8+7n22kDu
	 qPzzVznWsjNA39CNzMH1C99RkDaKu71+56i6ovCFHEc2ch+ykEHAFrZ25bct5LmjtsLHN
	 0QEasBFpmtQXy7foqYpPAa94R+bRDMiIWp8mIrM/VhMg8bBPKrzYWRWMf4qNgv5ZjZk8n
	 RlJB5AKueJsCpNLAx8QWD9yqMgsAjhZJKg1BEeZ9SDMH3JhuLUkCa2dYQfcMl12YvYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FUALH0Ey3sZx0cVAbrLfFW6/jXhOdUv99zNqVPgcuUE=;
	b=kmJvge60Dnhn9XiJO+LN9mPKYkcUyF9U/viMxY47g/Lg922sdLCX5gv2+wccxi8JKWGc
	 my4k2mXJMWAOsdbX/DHa4yd7TnRET8wgT1lQJNaf9Ar8OlhN1boQRcQqn13wd5LGJKDyk
	 gW6rJkaUUcDmOZ6xY8DO9RdLYKrfy4J2MSeVVb+k92kiVdVCRje4OI725KBE2suT/dzC8
	 +DnNzyUNCiEvWx32dcQXJHYwX53awSTYMUnhwzeLTj0POWcmS/uB8cWbzcbEZuLt29K0L
	 m6eyy5i3Q5CGSk3GKWYFwKSsrm10llPlx+ykI1ZG2U1Rk0iHcfD0vzt/+C5zALSaQrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsvFsYmf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7gvGjS7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B420606A325
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B420606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsvFsYmf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7gvGjS7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6Zi2382937
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:43:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FUALH0Ey3sZx0cVAbrLfFW6/jXhOdUv99zNqVPgcuUE=; b=PsvFsYmfJH//WtOP
	X1MeWlMOuMtgSpvOME/DYAhcRbF0LjYg0nBhElRPkwglPE9YsoQTCqm0o5Gu+ozQ
	YSY8U6z1lq4N3S66vUM4WRgwzOwwpwWVzeSd311PGWnqxos0Z4hiiKKNngvkODOi
	pz62o+4YK0F+Eq64g4qt/kdUHsPnDRlxgX2tiJKVgKqlllDet/cF4IDGl/qUeN5q
	3ec/eVzLTPC33C8zwZnTQyV65/Y7M+fAxHffcB37CcXeCBRvJ0TAET4VzA0/d0xG
	M+jP4OGJoVAwqvaZ0pk5eEuZUlIb+9olLQ5gFcL+JnYGtFK/XosuQlyd8t0SJect
	dsSpKQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jcxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:43:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so1686812485a.2
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796200999; x=1796805799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FUALH0Ey3sZx0cVAbrLfFW6/jXhOdUv99zNqVPgcuUE=;
        b=C7gvGjS778AqYYZ49Kv4snbjhar/Sm1D3zpOrd9MDpLfGpaTcTV2Q31soKjdSudnIM
         Co0aG3+55pcrqWaqz7ne6WDdlyBpowl4/jJ9p26m5viRXNloV+66TMNz6kQzdwvvDw4j
         gCpl0UzJs0ISPIk7bu63Qh9IrUQqOjZIDdJFbKTYa8OUp3wX/SZ+2c9Ubc6uPPgRF/DX
         snM/Ovo1AKM0ZyJ00zrIpvMiCyAYDClkZzeaz0d32N8wwDHcRPXKzHbpgNeD0EJlT//I
         O/BsgYaWCWx85lxsU5Eq0Wjn/UTygJQesusM63VznBKI7LpZI1bssrg+h6UibgyDRx7P
         G0bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200999; x=1796805799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUALH0Ey3sZx0cVAbrLfFW6/jXhOdUv99zNqVPgcuUE=;
        b=wXK9PdY56LMLZpq1WKHoI5VK5VMUOZ5Cpx1ejmnlocKSnLGL1ujqnpgtI8YPXfqFet
         BYEfVumHVVS/nV8NEHdm0jMQgpYvXFzdT1bpff4ylC2ZFVOs8UPmdLYx7v/0GMFeVBcC
         KD5qD3eD2aWl1Agj+BklftCvvVcm/ecHSpGuBIWhH1d9WzKxWDIp+1+ZakojmLpRjxmv
         6YsoAu4Q59Oge4tBwy4gVPH6bScttuWKciEFtOspUt3ncCyG1ANwCpXnAvYwMEwYU8R0
         Fs7DBxQUGgHs4z5MGNrMhb9/eY3c4TvqKK3IxevSKUHBc8InbPuUXUHyNqWsoWP+vNaf
         ndPw==
X-Forwarded-Encrypted: i=1; AL+hErGD55BoWrv1OtFeVRGd6DZvOgyQE0w5rFMIxOZY5FBMg9Z8PxEx/vZEGPBlcErFbmfPxFnRo5uu0FKj@vger.kernel.org
X-Gm-Message-State: APuU4Z+EMBmrIpcVMSdbyDq2iWJeE8hG2AJXc/2AOSxBPm5H+p8cUkqu
	Ggvn6n7Eubyko9QwzaUbFPsEiAGMTxdWlCBpYy3t01sl24iOMxtoa2/vUmO11kNhXfcmc4bNNuA
	iFy3UGkK1kaUYq+iQ17fG+up01Dp4d2rpwvJ7F0z52bX9Vd9nvWis61pcnMKA4dJi
X-Gm-Gg: AZFdTZc+SsModfwYv5AP7YhVgkYz2p4XRF/ujXQiUAs3pXzlInHhTBRLOsuSta7Ewor
	aEZQE5KraCYjQKnUWSOSziZF97rgPyN9n7M/odVKYUdyhimuWkahWaBM18ZWEoEwGoqxzb11zLY
	84jNS3RhE56AYf1XFZ9W+S6/oF0+ue8YFYrIGbtHbQOPd/E0qW9YH6OgXsQ5lDftUko7I6WWUJf
	dIOt/EIjEG0ycfqs27qkZoWB9g5Gxqm2sWBXTxhOwFGw29mP+MeoDZjugZUreNsUttSUXFMhqvJ
	Sp8BGnk67hov7kCMA1uuBe2J5/dfTXp0DLPf6l+iernPNuJy5TGCPdluedulQVn8+5FWkAlyKVP
	I9YGEPokPNwRgfZSt/tGvzIXPSDKVdlVAH6wKQwkwumAPjkbpHDo58y1ymFxsz92TpOTKV8OKbd
	qdZJLVkRImoDsXsno7EWr6sMOUU4lciDbGounQjhnLPYCO2QzOlz59w6sSYqfgXA==
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a0b4dba25mr3577699085a.11.1796200999115;
        Wed, 02 Dec 2026 00:43:19 -0800 (PST)
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a0b4dba25mr3577691085a.11.1796200996985;
        Wed, 02 Dec 2026 00:43:16 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm1140064935e9.2.2026.12.02.00.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:43:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Mohamed Ayman <mohamedaymanworkspace@gmail.com>,
        linux-gpio@vger.kernel.org, Alexander Sverdlin <alex@sverdlin.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Nikita Shubin <nikita.shubin@maquefel.me>
Subject: Re: [PATCH] gpio: ep93xx: skip IRQ state update before resource request
Date: Wed,  2 Dec 2026 09:43:14 +0100
Message-ID: <179620099172.5646.13601100001328738463.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201193107.1001032-1-alexander.sverdlin@gmail.com>
References: <20261201193107.1001032-1-alexander.sverdlin@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fda28 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=A7XC8b08Ng9XemIv5HUA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX5GaMHCJwH4SF
 JALp3TZ1eJI+AY1SCb6VFkiFOaQ16n96oGCPLU+GWUauSDh+VF1VbbC6CIUGETSqJ1JUEnNfta0
 bNknN5HMRpcs+N7i8YbEN1abT/aCMZM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX5uKk4h5ndGc/
 U8mW0aNqzazi3mteFZc5uE+2Jjj2s8W8JemwuXSFkpGN/6gW3k9P6aFZSwyT0KQm0Oxf7bdUcQS
 ooxE/QRYKwuhCBGfNozT/ytAG6Ko13oy1h4anKuCf41+FKnceKNr6InX8V8Aa6JNAHTr8k2ol/j
 D+qlZ067nvilQxt16saIFCb7gW+nM0UObxyGqFfizO/1uVYr9bb5vdhcN4mY4Tifkr49RO4t1mo
 lUB9CzpFkXZEnqHi4xF9E+tYUnmxmF6++Ljh7dDC9HHuRFkdU+1R/3JZOt3KE8+NgzeyDMevyGw
 ivzJRB+zhlPJbqUjTlZLCLzicrtqQVGs40ileeiSUnYOKLZhrKFvdzVLzsFs19AnIGqU+rqIUVU
 /ZRiryrlkUaIHOMdzsmybqN1x/B5r5hSIujPX6wt9gBN3pkeR3/xBnzslyIAEVROB+DvCqRLgFu
 TF6fQgRONUn0mvZ8IwQ==
X-Proofpoint-ORIG-GUID: cw65OhLioD4Qz_nPDe5JXw2eHOZltpvk
X-Proofpoint-GUID: cw65OhLioD4Qz_nPDe5JXw2eHOZltpvk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020034


On Tue, 01 Dec 2026 20:31:04 +0100, Alexander Sverdlin wrote:
> The GPIO sysfs export path calls gpiod_to_irq() from gpio_is_visible()
> while creating the exported line's sysfs attributes. Installing
> handle_bad_irq for the mapping makes the IRQ core mask and acknowledge it
> before IRQ resources have been requested. The ep93xx mask_ack callback
> then calls gpiochip_disable_irq() on a descriptor not yet marked as used
> as an IRQ, triggering a warning.
> 
> [...]

Applied, thanks!

[1/1] gpio: ep93xx: skip IRQ state update before resource request
      https://git.kernel.org/brgl/c/60ad1759793ba95bea6b84b55d2c454f5ad5a367

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
