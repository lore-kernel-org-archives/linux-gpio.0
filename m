Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419325;
	b=EPLtl80l54hlAgc3cTYTr3a/oSY47wXYrL9GRCU+PPq4tCiwYdBb/InkKb79yZ00bU5G
	 y+gRlIQ/GNyes7SKD/FujSVyxfK+IKEE5UAl8mxGvUN9Bq8mNHVW7yhPMS4SLenFr3/PX
	 tBrSdKYxnM8JbCeP5dt0KIePDzlDcXtgq7oSSFe6B8/RwxIvdGa9i/T9PIIECeIKHAxzg
	 hwAjgwa2wU2SfzBfhIqXWFou7EO1idhecHXkw8/ra4ffvC1xgaoRweColKkBTSV0pY9Rn
	 X2YIf+Ynkz0jD8FAqqRkBxt0UJ5w0Qh7u7ES2iipOpvHQLBAU8ill7c+PXElCEhqW3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
	b=e5rmYeN76WknehyhkDNUK0E2PG2NcSysYkVEPWuo21DRSQxmzp8jER8CM1ABiLZX6U98
	 WkmqzWI+ZERbXiZB6faWmD6O8eL19Vjr58AgjPIBT8+sP0Q07z2GN1nnzhnsL6g3J/LDp
	 pm3gI7mfKEd3DCkN6rg3CSB+rNZe0JS4R4GJHF19uk7po9BgQfciL4JuTEFBFCITr2lDt
	 //TPiYxvfujUtFYCXKd4roH6Hm+SRnqycvfehDXaCSmUlFb9I+k7XFcMxST5aW6Cg95/X
	 ldWGHO8bjiPLrpQteid/4ZjUIj49O+CsFvU5b89am8lOII2bj6YDsydFOf542mCp3vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1PpLTWK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwbukHSj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EAC606A320
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EAC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1PpLTWK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwbukHSj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB01i7019682
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:08:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=; b=K1PpLTWKZBf5qlei
	9g1q0HndPl7WGsXh9ySVgz0tD8AnbfT0T2qUxzTQtgibxTgxtmuZ8hJkHnSDihi3
	l3Is2ehhWlroLNasVIaaMSrvwKjj/M6XzpmaHL/dgfx5evefaVEvryDzOQFzKz2/
	Gw+lUoE/S3HQTXvI6LbHC5yZ40aYHXDVebhqfeQ7Q6Jv8nfmhlr4Q+L0ivbYJZYR
	8JoMvMcvm45XXauhlxy3If+3HY6U9jZzTcukL2I4YVGMq2fcf6mV8yV7ThoDly9Y
	Hv432QIgKf9qflYTLYZxYqHLOB8+5na5qdCQPFN424Dpx/nvGYPu85APMxD8OoSH
	utMOyA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr1qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:08:43 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a182a840abso29711241.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 03:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419323; x=1798024123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
        b=PwbukHSjrs+kJ7/ODhwJ2kURLVTIW4Ti9DP9SESdDb2mxBksk2Ecf0N1FtzE+jU8LQ
         mq6GyH1rXwEAW4COps9vhBqdE32PdXjnTr6MeJX4r/U/x6H5TPJCoCaB49f6ZVLteqsz
         N2XfHt9dMKrRPZrFx2PScgBM12cmcg0P4zaBkqphYAbIlPtLyz0/4s+ykQ+Ag2WnbDua
         DHcq6TeB8rBnGNdgL+nV1f/4F/cVC0y+tZSmh2Si6FXZdVQ4PSKJ59Vdg2N6A/kdgiX/
         TNU2MaPmCKQGLX3Od1L+L867XU45geLtCWF5GsmJMfrgyHExb9FdPUvlBa0J2mMF3YmK
         LBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419323; x=1798024123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Uzi2jwj0wjdPI0tK1pXOvAoqes3ZjwoZPo9w23ZCVk=;
        b=hNi2m1rfG2aU1wHIwat3QT6KeYj9eohs/bYMfChPmPkYrfLZCucLdPvhI9QMnachH2
         v4/6xxUHqnWHUNnPGOfMECbnM3xOO8QGdwcsagakm/CFhxCHH2diBPgb1ZLelS1cJXrC
         NLmq1mJ1LZG6O0I7J6j4SikmlPzQOuMK7pYkuaPchulghi0OpYJgzW096N1AAmS9O3ml
         UCcCAcE5Tpz/qcgRro3KOBQufDVjHtDQfhaoop1WBP/g3jzheUBhlZF8IZ/JKDK5jRZd
         i7X9FyEVsILR1G6nL2UCPW3yQX60aO/fScJ5r4Luy2KKl6Q71BLu+hVecjHakE9JH7Yd
         5TnQ==
X-Forwarded-Encrypted: i=1; AL+hErGraBeOkgip/I5cCeEdePRgidaEPbi8wFGERhTgCPJ1tsrTfKJP3Z0iRa3UCCjxUqlhwDiamebUoN4o@vger.kernel.org
X-Gm-Message-State: AB4q+uF6lS3hx8qedbrei8aIl6xYg4xRW9An4p7Sf8NVB0h45fSVK3Gy
	4pLb6A0sa1+i4GEIfY18cO7ehxXPb5iQ8xA1Kckb6YdCDCCjcm1ogmTpGbRhRcUxDFBeSzVF3t5
	WsM+AE/Ihq5Q0NceTVzYCfarsnNrLDolJ6BfyFBVD6Z0mGyMMTa8ybSOOyYDaeA/k
X-Gm-Gg: AZFdTZftOwvjQXzHrRcR1kwTTX0rkaseafXD7EAkg0qCfdAnsxliNnOVnaqFrRGnWbi
	UQr+KRLL1ap1vCfXLek6FzmdYcTYUxAKhm37v8wiIDded1qWMEeRnuBxzNdd25vop0euZbA+6lB
	woMeH+mQu1eIcf7j4chyAcyUX/B4NyjQBSYvENW/nBcs7bGYaGKrAnh3OxtILpx9+Orj2xN2gkY
	u+a3b8bvcSPQvtm49e6tCRu6JBX3syLn1jc1MEIKIwVsmqRjys48b/KDZyP/DgIRFQJSwI8HPjD
	e+e7SJZ6wdQhKP9Cv44WGxBipbMiauyvKeX4uakV32ZmEbPST2nSnkwMC/I+K4wDxlxFBV8GPfZ
	AtwmvwKuG0mOnBsB/ZgqjbbZiDUoFBNOh0SvJ1TrI7tXdV+hutlp4X+es+jTda7AjZDMTmxRUNT
	rdzsnkOQLuuss=
X-Received: by 2002:a05:6102:160f:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7dbd251f3femr497710137.9.1797419322862;
        Wed, 16 Dec 2026 03:08:42 -0800 (PST)
X-Received: by 2002:a05:6102:160f:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7dbd251f3femr497705137.9.1797419322341;
        Wed, 16 Dec 2026 03:08:42 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm4895535f8f.33.2026.12.16.03.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:08:41 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
        Masami Hiramatsu <mhiramat@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Masahiro Yamada <yamada.masahiro@socionext.com>,
        linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
Date: Wed, 16 Dec 2026 12:08:39 +0100
Message-ID: <179741931722.16139.8228337106984083079.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com> <20261216064457.101474-1-shanshanzhang711@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22713b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6vTdB_si73LppL2W0vMA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: tY3P-6whJCLXwdq34dRKGqwwfrUU54Mp
X-Proofpoint-ORIG-GUID: tY3P-6whJCLXwdq34dRKGqwwfrUU54Mp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX1V4P+gwnyagV
 FOW2Y17cho5yzEx05+UfGNSRPbmOvTVWCRSRkXKDKR0D68Qr26qtRNhC/Bd/VidRyIpIainTDW+
 60ZkYWG9w2w1fcQz8O+y0iw+giTmAJlKzu1p2wf88iktzsOrq51b6BoSHV/dECArtI2QFSsOsxH
 wprhgT7n8VSf7ERcnlKMAq9pB50m7uM2ljPTvS3Ix+M3y1t05d+y2tbmEU0wSL0GEE4SPJmjM0V
 b+sqMAzeH5jMY9KuqEjFEW5cJXX4GlAH746QRPII8BAq2I7Z1oPCa8TOp9Lkr1Ve73FauWDunaF
 6MPKtJfn5iBFnppWA93S8ej2nhNj/iozL6S0liC7msKk1VTuPGoAJw0AgDFF6lHmz+hzdeunGC6
 bgoTfA4nTPH0B70i8acYjr1FnzKt2Y0oNnjZE9kn9cmEWSs9sOZ7ykq+3JvB9P/WtB2mXl4w1vb
 tzOIBcQtuIuwqWRBLSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX3sJZb/kJCaeS
 77UW0mb1/Fex+5b0b48/uvshfcqD7DrkNSEYiONQIT751N7U5fCZgTggvK0eF1mQ/XqbDuhIWwS
 9bKRc4VaxNr40DTcci064URE6v+72OE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044


On Wed, 16 Dec 2026 14:44:57 +0800, ShanShanZhang wrote:
> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
> 
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
> 
> [...]

Applied, thanks!

[1/1] gpio: uniphier: Use raw spinlock for register updates
      https://git.kernel.org/brgl/c/27791b886049fc664dc2cb1cd517807f0895450b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
