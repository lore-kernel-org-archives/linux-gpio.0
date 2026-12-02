Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201561;
	b=Ha98yKhFEgw25C6wmA51SudorQbsqT2qKKg5W4c5OXh0aKse+11LkkP+NQZi4Ea6s4wH
	 /0XQDL+k7IHBkgsEgN3P3Bla7HdA2wgJeqn6ZZmYoAU3a2DRwKP9fV6ATiEkauEWea5X0
	 joLpNXvzFLlgS9yIgTX8+m1uJ6hFmjv6QRQx/sWgnlnmslKQX4rUKcQuNjxX8mIu0tVVu
	 PtrjyqVEXoH3q61sjqMm3ZVbQg5IQvmOQVueVaeQunLJECa6fLykh2sHSFNIN8+XvOf8a
	 Rfi2e4vXAm0DFlufdkqAIuFqfURcfBLCvFEHF6mfgYH1Dz03kqBBfBKMYc0J3Uwq7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=;
	b=zow/CZ5Fnj7l0Sybmkivr4sijDGAexT31g3P3iN9Odh47/Vm8ETQuhpjlCyO1fHJ8767
	 B/wO2AyXrTs8VEDUbzVjLKVR11y12yCruUWFD6YwpfrHut/UGUGQz8w5Vl/QV5o+r2wB1
	 RuwFOgnkxMot6KJP+OyYe8f3kD0YpeAs/epGYJZLwn9KZzl31E1wV8pth4JUI9L+sWjUi
	 /DaHrZKWs5/hBFVgCIVMqfYjI1h81HRcqNaFFvQrEvyKa0MEsRITqgdLum6m+akUYLH0A
	 d2yJm/4883CTSAFChalSYn1NBeRJ725M7PLI8vAfkJMinJWcAQJwP+wwPPe8XbD2v0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+wa9Pn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBhHIPhn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA38606A68F
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA38606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+wa9Pn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBhHIPhn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3go854729
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:52:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=; b=S+wa9Pn8fScteO3h
	Lx4mrKCDPEkcIWtitYdD8/3GoAL5zuoWMi6Koy/vH6p2wbaTLsnIlPYymHaE8gzf
	bO9a6Dk9/ELLf/1+UQsMjuEpxJw8y64+IfVJXRqUsBI5hASyieV6rmPdfyftD4ix
	yTYKDMkA0y8y57WDG0/rX7Y5jJ28QykV7oqhpo6rcIOj6drRyQBStw22RrSIRzS7
	VvUc5sU4SjjZYEHKEhKWwUWtYE0vtpB7bh37/uYuLr8uVPnll0969Ds4Pyfsv3Mm
	urk2LH7crzJfKi9brPL1x+U5wZM0kau0zGr7XKCWmz8gQslP8oBdVh/vnZMhzAlr
	8LS2fQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyaqrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:52:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso410600285a.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201551; x=1796806351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=;
        b=UBhHIPhnCEmF++6QWxXlOpbR7dSqoKGpKFVU9DNIDhGrK0rLlGFXd0++vtt2qp4EQ4
         lHKePZ/iogJIndwVaaqWEGjjN5m8al6zQL7BasjE/uhNNAY2Zq5PO9jDvsjzD+TpE4A+
         TQet/ek3S+wP4G+s5EdRt5UaTykCOE+hWRHl+ur+vX2xpG84ET8cPtdT7vvMPpTBRZ8w
         QSJyBLndhmEourt+KaWIZlAO23vb5Lswop9lVXPhca+I6jMBem9hv/L/8GxozMIdbVC1
         9zUOeotTIYM/zmNFcCbTKpFDrMwNBsDaZs605Fwl50zLxDJXRfdVyI47t1m5hcGuS8He
         JYVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201551; x=1796806351;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEQrWxwXaj9El0Ifozpa7lIB7IEjZZij79m66lYVvS8=;
        b=YPcKWW/Mw6Lyyju8/iOfwYBJzYO1c5epYPV+sEe0q7jvsYPpvrNHL/m/FTbPZSbq68
         1qFTvoLmjghElTexl6+HvPvh8DWoBXZuoC8/5quIMOgq/ekmLDr9hl9LDoSJYBJLBL6Z
         mcubz7RIajjC5eeKvXnMVvm7yoG+sI8L8pBZb3SLopb0oSpQUwy3IVIV5oynYxTnbRV+
         iBP3bNCQtJ5cyeewe/q9Fd/Nhy902rOWs9fVon2kn5IIZ8l8Prx3ukkAZa+HrNQy54Rf
         FqZ/qiRbOayhxPfYbECjDGHWCToEZCCYoAo7tlVPGj1wrJ4QLyEAYdA7tMdEing6gArB
         G/tg==
X-Forwarded-Encrypted: i=1; AL+hErHuuSlqHIGze3Ihov0JZ+Gu8CN521g7nFdBLqXzBMxbir/3clFseSRaJZ/KiH4RKtPlf08PrWQmEsME@vger.kernel.org
X-Gm-Message-State: APuU4Z8ETo4OxjmqlCfr9xjtlo3dC+C0RgkqaK0r1BwPO3lCng37h7g8
	Iklk8PRL/MqoKdr3o8hA+mvkb9wRX4t+RqUYdmw/OeOovLgFbpiH4fYEYRMVg0Bz2cCROYPIgq7
	VwSnbaw+8YkE0X2YfYkwfb3mAxEWwlBrMNOJvfSj4rRndGr5EtAbM4UgX5Ls9wBWr
X-Gm-Gg: AZFdTZcZT++K0kCMAoSxNlblOLwQRfCgg4ZWtDMnpvAZUjWGoHZ4tNvjqBWwebEq90V
	ONUzCFcm0F49f02oEjJMx4AkvOtevWqWRPSXEH8/mT3GkCkeAhHGXJFLcooFOuaESuPa00iBxQe
	KSiEcbdRaOBOFL1ZOX7fVdVo68P82Mi1AVIIaHQEksqPrs5jZyBugMesHxnhKxmIroFQY/1oCuZ
	tghB5ER52LTZb3Ltvx/vF3ctd5UcTfnIgxW9NAbE7rXBtyjU5bNplo5lMd5Hvt6/S5pIYt3Gi5s
	SJWtF90kjipjD+adzvgxOFXp0Nl3RnitJst9hEQolBYt5aEVjGpoPKm54E0UCv/Z/UByKm/rjhR
	u83NoVCuOE7soMyMj4TgQmm76yvi3x4k1LeuoVmae6BXEhf4vgjEQyxbNeDc7xR/72duoIK2cVN
	sgZperHvrAdL35Yxs18QGwfeXPfkpZt6i/+QIFQS1/kr7B2L4Jo1m5874e9Ac1aA==
X-Received: by 2002:a05:620a:28d3:b0:93e:c12c:f11e with SMTP id af79cd13be357-949bab3291bmr7352746085a.74.1796201551360;
        Wed, 02 Dec 2026 00:52:31 -0800 (PST)
X-Received: by 2002:a05:620a:28d3:b0:93e:c12c:f11e with SMTP id af79cd13be357-949bab3291bmr7352743885a.74.1796201550905;
        Wed, 02 Dec 2026 00:52:30 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm73585646f8f.0.2026.12.02.00.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:52:30 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, paulmck@kernel.org,
        Zqiang <qiang.zhang@linux.dev>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpiolib: Use srcu_dereference() in gpiod_get_label()
Date: Wed,  2 Dec 2026 09:52:28 +0100
Message-ID: <179620153259.7024.1196814595281330256.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127023123.28459-1-qiang.zhang@linux.dev>
References: <20261127023123.28459-1-qiang.zhang@linux.dev>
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
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fdc50 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ej826w3iFZJ7LBreMM0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfXwGVFZjW81J0j
 wEs3A33Zcfj2rpRjkvvreem9G0dZxSvtYLjk7hjx2ngzaNEeQhwTpRZ+cClSgcm2Y33ZiT/ZjgA
 2L0mb+MarqOzrWd+GOirU4C2enN5+iQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX/pYI+FMLJFcz
 NJhchw/7qjK+XMaa7zKM9Bmv7XnuAc8OWSN/lLtBRFXPRMi7Ebzv9GJmPZha6KlOcFTIE945Uwa
 Tu4JlyCl1+Dur9RtvK2tP4x+jsUuDtCrcRJFEAOX9VkHjp1xWvT8I6Ue3ThfhJ7+o8v43xuM34l
 Kbc3ffCzWPhoT1Sx/qmEOTQIOBkEKYQZljvMKlgfLuFcAOnZJP1baubKQv6jUWghfSeZSbqWbdI
 Dd82tl3tnTOyhWWs+LfqaEUV4dFBFLYsltRf6CTC0x0kMN37HRCJoP3ZuxUvr+X2yQK51eAJvy5
 tjexga6Y8tNEt+1n4IfSbr07rP+TtTIiFViTaqACDz0TjRv5AY6TdRET72rR0fEEAYqZxrgMm0S
 wgbEPp0+Dhwbr167h5ZCmZrLuLk/O2ckRtXcMYXdJrAi673+O6BguDN03Yo3WkL1pqIhUTeuBF9
 2ak58C8e+l3ImP8Yvsg==
X-Proofpoint-ORIG-GUID: SRQaUpSAwVS1SmJuCQTERlKZ1MzQlkP0
X-Proofpoint-GUID: SRQaUpSAwVS1SmJuCQTERlKZ1MzQlkP0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035


On Fri, 27 Nov 2026 10:31:23 +0800, Zqiang wrote:
> The srcu_dereference_check() already evaluates 'srcu_read_lock_held(ssp)'
> internally, so passing srcu_read_lock_held() as the extra condition is
> redundant. all callers of gpiod_get_label() hold the desc_srcu read lock,
> so replace it with srcu_dereference(), which provides identical lockdep
> coverage.
> 
> No functional changes.
> 
> [...]

Fixed a typo in the commit message and applied for v7.5, thanks!

[1/1] gpiolib: Use srcu_dereference() in gpiod_get_label()
      https://git.kernel.org/brgl/c/0e320f0c98b38bcea61b4ccda1bb1d929342b8f7

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
