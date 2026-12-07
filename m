Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643744;
	b=vXyTLNvFwas1My0hDyCkWDVMzCcaIidkjUlUQf4N8z23vcRmXgP2oSEwqZA4ZBgNImXX
	 8x2mh5AXj8GfQy/NWfWsglBWmqu+ADeRF6EnivLmgmwx36QHSQkDulT93Mge4iRNIffL6
	 oKUWoqhO4OXoVIkI/BMOQu079PbOnUg3c3lZmYUqWIpUwB9a9pfh/1wiYzssn2yrLNLXq
	 jIfQv2CY3gBceqz6XKiPhqvN59hz/A922d8YAhEvJx7QeGuuQ/EpIiWKKcfnOSX1zDRrc
	 9WPGL5Hyy2OSThoCxN/nYrGscWMJI4DhMY6pelyo6+BFIYE3TDP/MbW2whOs+QhDfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
	b=J8AIUbkxw2+/f8Hk0YXL78R7qCTtXeFD3WXNTvLWVl/F9RJcVhS4DePtrjFZZXdk4PYQ
	 y+u6rHBpvpmWL/H3FnKGwIExruRdIJ5d2P/19iHEqlbh74paC0F0H2GguNtBWmy94svDP
	 ElzmAuAaUcKf1k2QZtsDd81o1L2Tbss1U2t1yTaCtwwfK1wIVzGBp1nQVCMLLodlOYoE0
	 Zo4KiqLqOlZCOpAxH3POKo/luumn+RYiWSvgKr+fFf4tZjshATglcRnK5yanIvzkJm/Ly
	 cK46NIPyv7A8ys7z1v1gIKz+XyQ0uuRjjzohKu6a9V9Uw1x0/MAS4YdWKwPyqa+Ir4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ixQQi/C+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwfWGhH6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E35606A324
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 11:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E35606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixQQi/C+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwfWGhH6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9uu4162282
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 11:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=; b=ixQQi/C+iWfEVb/S
	56eaA9cAIvB7htFjoedkwApF8ectWgJjuoFNLclcUtYW8XH15kD9WKKbyJ3aiwHr
	Fdzho4F4Z+5VGCbRid/SbxXWOtyfIv5x+N9QbdfDF3Uu0grsoxhwomC1OB4LEAjr
	PKXoTQomwe7UPJUhyAwiItDXi6yL4IJ2bwLJXkgsEwHXLnq020nToEWBcwU29w1a
	cT7tItbxCe+jHkbZn9q2Jezd2pFrXtec54S4W/eCiMhW3ZklzXVDRCcbMRl2T7Vm
	a9QkjBV5IqugE0lkxAZqhg1ydo0tdHEAg/njIo6Ou/TGrNZacMC1WeY4jw9mDdSk
	Z0wUAg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0c3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 11:42:22 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2e7fa9fbbso2034736137.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 03:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643742; x=1797248542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
        b=kwfWGhH6xDPBXQnv1hQd8TsE6mrsXoCUSP03C4llKn/Nda1u2dZRMIQL8RJSr79/6W
         /IlM3lTvlkYks4aPNLLz1FVJkvYrlGRGqj3hzZwWcd5fTWYyv1RX1FLPofLRP6OuOA7k
         ghU89z7IJdvoFszVF6XbEskND4OdZ/O62f+5WGoYolyJ9BLR9Q4iMEHLpS/hdDxlKg+3
         ZG4Wr3gMwVMMMyLocWbSJrypCO3mVBjZe2V42YnmPqgVdKGwkDvRrDY71k2FvWtBA9x5
         +YH4SHBPIwW9+XANTJieK6D9i2Lj14RrnJCAGxWZLB7iS3uv6M5H3G1/cAAawDR8RawF
         QwXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643742; x=1797248542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
        b=Iz0OjaPk9bca87zzvdrhP8jvJr9/cMNUPqdfnJ60ApJ0X3W3nIUrJyJbjN9QFS7EpD
         slyiNwdSencY9nfBhHWwxI17zXRzq8XeKEmHNBIhQsz2tYoTt0N6iWOwXQCcVVIZybDX
         Kz3CWyCbS7DsSwNBWnnvyPYT2N+bvHqGnFra5iwESEHRKqE5rq+c7QMgCRdIgzRJHpUU
         52k8gZMHoHd6tnzYIAGFfl70sdFe3qe2+ih7LQrjxHucX8qIAUr8ivzG8lfhm15oWcWQ
         eTB30lT1cyZJAckuxIaRnuMU3APUvX4RzB0cPJIKm27n6v7MwLAOFc7+jSQCC6ta0nXu
         4wSQ==
X-Forwarded-Encrypted: i=1; AL+hErEubzDUXylWBYN3P/6G6bLtiTNif0MhgvktVyWZYwlh1oWtUhzo02HnCe00Y0Sz0Ul9JXOth0hFKjbg@vger.kernel.org
X-Gm-Message-State: AB4q+uGlSSktjBgpsNaVtpmyslB0xrIuThstnTA/+N7+i+KqzrP0aFsX
	7yXABA4NAQOppiINHzi4ksYKsUsfQQ176jUonHXqugdKS7zX5aiaSzXS5YXG4AzXjJISF2OD2rD
	xenQ8IJ5ins9xt3kRQtIEjQm8ynE1S6J/yGUNspaAPxYe7NmbZVoMc/UH8y1t2xbR
X-Gm-Gg: AZFdTZeJ1on2TSxjrUTpDaemk4rkH4Nk1iGsFZDMAyuaFHeknioSlRQFsv2VMfLZo2f
	YfL+ZiT99/QqynAr3oZb9CyCCb7oGAD7aCuXKQKdMmftVL8xqkkHbidTq0p/ITM4aLoJ5rvWw2T
	itKeygv3IUsBr1QqKV+lY6GVJbWyA01953A3T/kWVJ0NXyURjTcrICfS4M96wmv/tMbgupiOi8M
	CWgO0zszP58c/6BGEjG+afTasWjxUpbAoRMUBhDCQphHXiyWHvNfXJlfjjXHAQW0pxf0ATqAZQC
	BY3ZumdPrJJRHxrU8S4zgHf9/X9KIDe22nLbi5SVpp0T9tYQPuE+la7Q5NJFbnCzIZdb4vJDeDT
	Ms0YljVX5KqOcORIRq0H55mpv8XUxXO60HGSgRwgqx6dCm+2c2EYMalPs/1TaU+jGUmFCnPd/C0
	8QnP3HrA/mz76satdVGh7v+DPR/sS+tbvsvnKgeVsmL6oTTW//B5rzzUu+vZV9lA==
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr6757730137.45.1796643742174;
        Mon, 07 Dec 2026 03:42:22 -0800 (PST)
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr6757717137.45.1796643741720;
        Mon, 07 Dec 2026 03:42:21 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm22522715f8f.28.2026.12.07.03.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:20 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bamvor Jian Zhang <bamv2005@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] gpio: virtuser: add a selftest
Date: Mon,  7 Dec 2026 12:42:19 +0100
Message-ID: <179664373652.62083.3240730755580026691.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX22hJ3fmOuBbc
 cP+PNOzXdBS8E0P4mZWa58ee4REM4JJ1RwxXqpXmmxt88cdAN3nax6xXJwG6+GHR10OAKvvhmqN
 PYA4gnV1UPVUJMJZXDb7cusnXRvA/58=
X-Proofpoint-GUID: K5t-5d2EMGuzgjd_Hk3d3WDLf6fL4nn-
X-Proofpoint-ORIG-GUID: K5t-5d2EMGuzgjd_Hk3d3WDLf6fL4nn-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX9Ewo1BHQEtNL
 O26ZuA0aVG2qRmlbfnuZ38RWmAQFA+qGemvsUPpr2qt/5ISNHIgDs3jz5mDRG/ulh2Nq5lsjbCH
 GJlyZOZvtTY5QC28JK5mWSqn9rRP6fffEnIVRQNhkOTRejeo20BPf8XPkw1rhr9cQ5ol3soOjaB
 +n2T+FTeNr1RhuwWi4TmNX3agxi3/T/JBCEzxcjx27oq8nO3j8fGpj8HPXhGkPK9hdEBPbVlgCq
 2aUKCXCpMWtIr/IQLRrwUqB5QmdgYN7wKCQWMAE1rSP64435KyrGVbDN2BQtCoN/pfm6dCNXF6h
 5qltOTLgM3XhjOprr8aJtcFdncwdnMo9Opw3OXHo3qaPg3Evt7tW0uRGBpvo/gvVUTI6uHaBmh5
 T+NRggr5wWoW+DKyvT0IdnKNEakVPwZz5l7DrnPC7YmgdAdrXGznCoFBawash9/8DBHkl7GH2Xy
 /h6XBhG1DiLdZxIXshQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b169b9e cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SGp9OhRWwx7w_kg9oLgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036


On Tue, 01 Dec 2026 22:27:01 +0800, Lin Tzu Yang wrote:
> gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
> do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
> Writing it turned up a documentation mismatch, fixed in patch 1, and
> two driver bugs, fixed separately against gpio/for-current:
> 
> - "gpio: virtuser: fix one-byte overflow in lookup entry key show"
>   (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
>   test 2.3 reads back a 4095-byte key. Without that fix the read
>   still returns the right bytes, but KASAN reports the overflow.
> - "gpio: virtuser: report the right dev_name before the device is
>   live" (sent just before this series): without it, test 1.1 fails
>   with "dev_name changed when the consumer was enabled".
> 
> [...]

Applied, thanks!

[2/2] selftests: gpio: add a test for gpio-virtuser
      https://git.kernel.org/brgl/c/f3c951d7e36ee62feb2f386916f2f7e1161d97ee

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
