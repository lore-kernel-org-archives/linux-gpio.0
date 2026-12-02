Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200932;
	b=WE26bs4mLLuM7CUNPlz3EJu1uSQtoFdOBTl/obJHfwk1N1JcePYCvsTOHh4lLgtuT/bR
	 4suZUD3R4/OS13Cmlg8xOnFtH0AVGhxdEK+7LgDvD7pjTTcrVPtX3vwkNSArLVighXCDO
	 eW7HJ72fMuEbzxl9QlWrQwgMzyW434Ra1QN2FC6zvp2kM6VcH4RRWo1ojd37A2RFDaKdo
	 qe1S9LavIgh1fKip4JonhWuyDSRUbDT4z6kvTtYa/g8DgaV3nFw8t03P1aZiJMVL0fpph
	 9AKuP7QVZYuv+KI+JVWQmm956KaQhsOMAtWNSV5lXP2ZDKK3cdgqV1CEe1i2M/LuRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=;
	b=u4HE7iOmuYi4RrDxa8LMnfOO8DIo084SebYV2rXrRugPdOBWBbRAtd/hPPbxcINP3t0b
	 jXflTu5qZal8MlB/bIWy1JVAZaWfKORsPmDaSlBB8SK0OQ4iIxk0I816WoS+djbcuKVOd
	 7xg5ze4m56yGu0ToQTG0f2IXdiImZJprTmaUR4dxt+fsW4wESgehH8nimMSpmtUaajIHs
	 wjv81cEI6f/R4aCU67GbWQxVHzlvZiRZ87hAZEKrTz9JYjCW+AfqHfjfi91BjmAaq/6A9
	 iiSAeKDH+fQgHDZPjGYYWmXiBFjlD91W6KjeD3uBWTri3LMo2XBiakEO609msCCBzvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXFX+q1U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoUW9cb5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE75606A322
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE75606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXFX+q1U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoUW9cb5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBPJ3684823
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:42:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=; b=dXFX+q1UsjNoeSmL
	a5p9mL4jRWFHxtRSacDieTGRX+6LoDWnNPiiOm0yldTNelMAHVhnoBQvDwbOo/mA
	lCmMmK/rdAL6K3Div+Z32Q6UKZo11I8OJwnO6LT4N9CWdm8s9BPW6lLIEE63Af8z
	NhgqW7hjc/qyOGzyBadjiW1USom1Tk4UZoTf57HHfPBG6cfi9cXdQqvuKtbeh36F
	XcmSpvCtJjTj7FnkoodssgcLTsrKCQCIWkKtoYX0RToYStyk6f49AW4EuI0F1b3v
	V1PP4aGifDE0Tk+vRUAvOUbOUmaIN4lTnFfIGh4Czw8Khm4og6XLFsIVX3N2Up+P
	1eEwRQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1an59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:42:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-944138ed63fso1382034585a.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796200930; x=1796805730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=;
        b=DoUW9cb5O5so5OAd2v9gH5XJ5Dc9yybzOddpL/TRpcIBdX/hmnfU/VwY4YQyLIpeHt
         ov1HMJ3tUG6d42qaUJ/tEm0Wewt57gPZLYbm9in4wLU1gSQHNHKmTeabgbYW2V8adQ38
         nqw9MbmFb4NCpVrtagcZMWr3v+MQdaFRZmyr5CAVTZCEGFpOQD8uZ94DrAjELQmNn9ad
         6SLc2p8vLLns2pg/t25jJA8tRtASuj6uE0H0TbVXTrmEM3FElrKiGyPoadU3LzJsO5V4
         vSqfX8TXkLmdKOly/Y3WArq8FVfAJw+Z69LtzsBnWf/MFxbdLJxT2jCxNbR5fyiP5D2E
         idpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200930; x=1796805730;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=;
        b=0M071kS7tae+EpmUY4xtkGsJTxZXChJqA9Ci5XnEtl/yeHba4Q9wVIDtgbRYQ7SHit
         lHyyAbhckPqj2ChGSUs6/hEgSrXLJ/52JrySP5CIvh5U8Vp2NM2f1pf1kq4uaI6Fl9L9
         Z75wogSoQJLKvC/YYrs4lLj0+K2htjLdOW3oxCl4eMlZrX9niD6RExwK+B5b0ojP8auO
         t1YZdiUel6haPo3FqIDwTa7Be6J4V0SwjxQOgF2rKq0U95w3gItlN0emezBgRMlKRAie
         uCUFRz2g/tK/YZXyVIWu2r8u+/3R1Iu/gA3brPoauBwPwzJrMitXSs/u2nq0G+lAz7Lq
         aG7Q==
X-Forwarded-Encrypted: i=1; AL+hErELM1W8z1XVeay/Zeq4V4Mvsn/zYY8KJBVstYRlqohWfdeM6J9Oqv1yqUsXZH6qH6n+bNjpuOM4TU9F@vger.kernel.org
X-Gm-Message-State: APuU4Z+aygcYMkEaujp7P9EiDa2HwCz8sMjyBBWGEXX1usY7ELPKSHsy
	YuY56Bj89rjNXANPLNYvPB0LEXGcMdjgU17Lwv1tP9KxJaeQWYrdLZztqi5Q0fzRpe2RANDfl/A
	8Y6GyTcp/imPtFwkk6nqh2dNE7ejbX4VSzB3NhbwpebRABH3lJJ2F6IuG0cRAei7P
X-Gm-Gg: AZFdTZeax3Od5gnxwY1mPuophSgfOIDTsJPkeTy/5hpQjzVpSsxr5WwxGHznsKZnj9I
	FOF5b2UOcztlWNh/0OYihc6JlXgylqYhSSa86qbyHaqjyv1LQReOiS4vm+D4sm6crhIEQzzhauZ
	SBOhv4q+I8OAPFSt4zY7gYRf5aWVe4oeAFwD9wQKw6TuSN+otVOA4BZNIpYk4ZvXYXy2PDMW/vf
	dB9YjN2Q/qMRy0gqo6swoUEkWiyHRsjkhcIxdXd2Gd3/DORe3wqNm0xFa77+Q7s3OeQZvzygqJl
	KYORixsQ2/kSk7BD5KrJKWkigCC5q1x0sXy6Xqcc+IJn8LKtUIHMhmzpu8Wjo5frhVncsQIEtjv
	PtTDa82rhSmP2tDQlByJjOiL8tHqUso2Y1ZYKc+Crfp2jXQcmmqNHbCctkqPazXnaKCDWWZAHo8
	L+
X-Received: by 2002:a05:620a:40c9:b0:93e:c12c:9b6c with SMTP id af79cd13be357-949bab4f742mr6950527585a.71.1796200930302;
        Wed, 02 Dec 2026 00:42:10 -0800 (PST)
X-Received: by 2002:a05:620a:40c9:b0:93e:c12c:9b6c with SMTP id af79cd13be357-949bab4f742mr6950524285a.71.1796200929768;
        Wed, 02 Dec 2026 00:42:09 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87048133f8f.24.2026.12.02.00.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:42:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] gpio: avoid undersized array bitmap in get fastpath
Date: Wed,  2 Dec 2026 09:42:06 +0100
Message-ID: <179620092227.5511.3924706814819719823.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
References: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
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
X-Proofpoint-GUID: oS_mqUKBLcuSigwwbaY4VFajAKRETAaI
X-Proofpoint-ORIG-GUID: oS_mqUKBLcuSigwwbaY4VFajAKRETAaI
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fd9e2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6I-L-wE92vNqTxdErCYA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX2DBcQRedLt9y
 3aO5vUYDO5tcrtva1r4h2GdSQRJQAgeXsiyMw/VAOAMIIeYFDH87yjzn5zR9O1qjOF/XSuVGiUg
 rJ+c3FG4b4yLjYgrsKizSoGQBUJROQZ7ZCfG6lKuEyj641dq404RM69/UfA4c45FYLbKnDJ34Rd
 MLg5Z56mT7emDzELgx3cURmL9ZD5vtXxPdyYqllPSNKY25TDDNOhvn3SYAfMg8Es0+lt+i626dZ
 ouhOOy+cMAzGo4Bzpk+g89ZmHz9bm/wVFtB0+JLukMaMkHO8NG/1XDPT2BNGUIFP91jzAIewQ9w
 I1M4Zv+dm6W4EWMnaPGLWUYsw+FR34oHX68XuVSPpwMTusKzs9SMkam1oRKEwXR5ZgTMTYuYkp4
 3sYCs4AY4P13p7iEBguS70IDghd/Bx0HjPFKPy9SftpTlXGKjn6VjGd6cROqbaclBeVUnhVXdTP
 2E7EnC7Hwmae9P/pbfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX2o5553BuGxuO
 CppLpyaX5kspd+CEWP+5DHcYU8EQB0iQhFJ+ClS5793MQq8hc/0AjnVhzZNuibB3jTSdc9onBgf
 nbHpbAAOYbEjcoD9l5Lc/foAlN3GJEM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034


On Mon, 30 Nov 2026 09:27:47 +0900, Baek Kyu, Kim wrote:
> The array get fast path passes the caller's value bitmap directly to
> get_multiple(). The bitmap is sized for the requested array, but
> providers such as gpio-sim process it for the entire chip. With a
> 128-line chip and a one-line array on a 64-bit kernel, gpio-sim's
> bitmap_replace() reads and writes two words when the caller has
> allocated only one. The second word is accessed even though its mask
> is zero.
> 
> [...]

Applied, thanks!

[1/1] gpio: avoid undersized array bitmap in get fastpath
      https://git.kernel.org/brgl/c/f8e9a003d08ed0b0d536836cf6dec454eb544a27

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
