Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131385;
	b=l/12RWeUZAqeghoEx0GsNEDUlMMhaMRjhzKOKQHip3PVMiLggLYstDqwv2GNVg/H7qiR
	 oKyUrotnoPn6XyWoRFWTqkTfZZKyDGoZ9NNMOGYZ+iB1uvI13Hg8OBYm6n5CCxzNJZjbF
	 6wljg9qMitGBU1vomF/tUvteNWA0TiojD4ATqXkkQCLvWdMifao0L7jhy80CTK0XMSqij
	 338Ee4jSUrwpIKtlYax//nf19qOhPCvaz8zNSH9OYkaW9q6w+ncPj+eBv1LQbeFtexpY+
	 tM87bRkjjhBJJMPcYxOtdXIGZSZ9Z7YlyaF9J9B2lPREBI8OjeAKPmNKVWGEc5ZPYDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=;
	b=ViMCKgdQEyww2U7nE9EJvJLKaSCrniyxBs2fvAiKCrj9Ia2RzGlCXco42SEbdJrL2QqQ
	 t40/Oj5QBXGJG+qT6FDnLXsSqB7WRJnZJsjdFFqLD5sg+VshVUjRhHXQQy4PhAeV6cNdm
	 WZNmneee7t2Ol5XZ4edNocEdq641PCE3rm/AF0ZTQZTIsgmz4HL32I0ARQ+zKaeArIj0t
	 aghSOt5ml9R7xJQbCfN89bgN+qMEPSAuiZUzBrZOlpZ9yy4oBTCdZpO4+T+BFShDe+c6X
	 kjrtbVkZ07xwtbaT9g/xtLL3nTSzPTT4PEthThWD4/UlRXL0Z9CnfBCsR1AawfF+Z1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ex3nPEjW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Azo/qEF8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4806606A334
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 13:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4806606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ex3nPEjW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Azo/qEF8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1VHm2471002
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 13:23:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=; b=ex3nPEjWtyuAfF3b
	77LP9ERfKhrjIEq/veHRjdZ+4/5wBTswNqUdBgSIdp/ZM2MUMlqwBoIRKwABUYHx
	hGyYNIcqWEqXG3qRvhpzWiGU9CYQsA/+bEIsQRC98MKqBCanWNHZl0cBWfXjQpL/
	SNRiwBCRBh1/uQmbIqBsFLxjVva48ip5hAyBZWx3fxyzo3YBaRq+UxzZ3vNsdd6c
	LyrB8yax1spQOF5bKh5J50uSsAtULIm2fz3UOM58qg5NiFZ8gv6Ym/wm4Kc+gVCE
	hdYmT3FIJXPJi2uvMSTQ65bnKs0h5kkoPUdTckCaBvUUERQdYPS8iaXfw3dPYefe
	DTje4A==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32x1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 13:23:01 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dcb5f084cso21019171d50.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 05:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131380; x=1796736180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=;
        b=Azo/qEF8/sdC3jdADKJFTF1EScImGn2bKJeH6b+SsjYyTNk0qnYko4dl12AFnbfhDr
         wHpNLseRvQobiGtjGLT/bOaanT9/7tYHUMoqQmrjZCS9rhuz64JF0KEzhL0LHLhHIZ4X
         +DxEJrq9Uf0XrC5Hc6DAi/IVK895Wam/pywupNWPwQsLMcEWfglpDiIRCfuvwaKGkQnI
         UTq2P3+c292Gx8uOELk6Ip1HnobwfZ4iMoeS2lJFRcKFtRO4tg9hlOmopcjefUc295cL
         p8rDxm3V/YqA2XiMjcdqxN7s/kn3FY4c6TNjvaLc2rnN+IBgB54T83moEPqtAk28jGw5
         rcdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131380; x=1796736180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=;
        b=LSjxtjosoHAgSJElVL9PDBQOl+br12vJBflHDWK1ZNw+edjS2lg97tzqbWb3Z4tbMx
         avou9S0UCPFLiFLZYA5676wZzNBrD2ziMsuEG52Ux/j2jk0os6ku6J70/RuQ0nMhF5ZS
         GKAyP87Ddy9B9mii/77ISiEqq5uhV9gZgMpsE1OUFa0H1aBJI3sZ0qsxMp7xvUjlI+OW
         hvy9LbnRjb/71lv8raTnDgMqEj1Ga6uCHOBhAROtiqb91zC8WMULdzBuM1Ijl//ppYf5
         pUF8JC1JIr8bap8uFAMDYq/Ju4R0rd+FEkx9YXXO4L4J0gEyddnWYIbqWifnjLAANOte
         3CEA==
X-Forwarded-Encrypted: i=1; AL+hErHCPn0UWU/+c2/34xTvPTk+2uyX47guGjqbpvNPv8aEOhdrrODEfVUN+Y9LM4wTL4dyqmu//drJ0tGf@vger.kernel.org
X-Gm-Message-State: APuU4Z9TcJxPe8XAZkB/iGUWVLUpoDtjkYv0ILSgIV4Bm5iJhbLkWAs1
	Pg/Jeid1YNxSwA6SpbG8LBjmyh1Di/m8M2dHJHwNQz8/zzAqwNVpwZ1tzVf4+1yddvNz/DOpM7S
	H16WtQuKmnboyPZOU3Px08wJo5R6VlkhumHDBdWDP8A2FFbv5lgydAQjo5sM2vSmGiEYJr98W
X-Gm-Gg: AZFdTZc8FfDRXVvV03EOcZjBCMlLD3Zt/0mfDGOKixqTjUEfOShxtNlM1CbXbd4zRf8
	9JJ4z+3i2Jer1Q+OtbyYhQfVSel2vriJKT/WnqJBJDwSMZCc/kRprhdag5XOc9aW/mwGE1QTZnv
	xaGDP/AXSVuOqpwyDywiCkNVppkxV039G5en7NQ210shn6OAEpnQsIgQ8hH8xoYNhzB/2IVLE7U
	/Lzq2PldXRWSeXinHx1GZCSDMJHQoSQtzvemPhsgfsvyLRRtyngDK/x8q5wkkvmdAE/xL4RF1EZ
	qA8uvLrFjIo4fYshGaZCCsUsDJXEWXeKBGYPtIRmnpiI7KjoBeAwIk/S7RiTyA6TnHngXOHtuyP
	R8Zh3HeusrbujgtbZnKqUou4GStelCF5gzPu2whyH2Zlae+Sn7UWieTM2oSnN8peS/bPE4py7oc
	q9
X-Received: by 2002:a05:690e:14c4:b0:67c:1c64:45f6 with SMTP id 956f58d0204a3-67df441f114mr14848006d50.67.1796131379771;
        Tue, 01 Dec 2026 05:22:59 -0800 (PST)
X-Received: by 2002:a05:690e:14c4:b0:67c:1c64:45f6 with SMTP id 956f58d0204a3-67df441f114mr14847994d50.67.1796131379375;
        Tue, 01 Dec 2026 05:22:59 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm68132563f8f.6.2026.12.01.05.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:22:58 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Peng Fan <peng.fan@linux.dev>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, virtualization@lists.linux.dev,
        Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Date: Tue,  1 Dec 2026 14:22:56 +0100
Message-ID: <179613136802.25010.3446452315639368151.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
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
X-Proofpoint-ORIG-GUID: Kuu0dAm7NQN3WolEl8QXLMj-ZOpYKOKT
X-Proofpoint-GUID: Kuu0dAm7NQN3WolEl8QXLMj-ZOpYKOKT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXzIfg1XcwL2Q1
 cTiqDYz6uuCbwLDJtJ9jL7CtNQSGcUYIHgdpbuBnqhiIVjbVglpJpzw+lPzbpTQjx1hUUlal51w
 G/X3tFECU2+1ELXD8mixWmhuaMavDvrKToAduUiSVwD8aNsML9l/t1RgVa7Bc8Ln4kC4GsJyBYp
 ORHBja913sPoxyq9UqnTXzuzw/vD/rUTbz0Pwtn8uN1m45IUA/ivBpkyQ0mDqlZdN4CQXHqI7Nl
 V1J4NwgEK/JlhHDeMMWfxd4kUC5zLrgXkyt8aSml6VjSWC/E0AV5dff0NyDFP6DUtk+mXK0tt5f
 KXdnoUcO/wvBKSQLCKtPM+0kf/git7C4dX4cL17kMsuSaPCKTQfe1qSnfINFSyYcHgmc28euVbN
 WIq3YIC/7EWAwkrzzG0TuAUhr9xjGxkHCoAH0ZrmADC2NcyGC9ULO7QJUeEefRO8gsFiE7UyYyD
 VExnN6Nin/DyRlfrqKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX8nAVRg61Wu+m
 whht0MPoIm2YrfLJgDU/BMSuo2GGFf3rSk5wQESvhGhSygLK88TkhnDpKP2woogD6VjZlRgsSjv
 Wrf6D3uk2bMIkAfHyYopXKwr7oHuPHk=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eca35 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kJPpp23-W4PuzNBXwuMA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053


On Tue, 01 Dec 2026 13:21:46 +0800, Peng Fan wrote:
> Use the scope-based cleanup API to replace the manual lock/unlock pairs
> and the goto-based error paths:
> 
>  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
>    whole function and scoped_guard(mutex) covers the virtqueue add/kick
>    section, so the error paths can return directly instead of jumping
>    to an unlock label.
>  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
>    around the disabled/masked/queue_pending updates.
>  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
>    guard(raw_spinlock) with direct returns, dropping the 'ignore'
>    variable and the unlock label.
>  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
>    raw_spinlock_irqsave class.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtio: simplify with cleanup API
      https://git.kernel.org/brgl/c/b07cca0071f050fddaec1d0ebef652eba6263934

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
