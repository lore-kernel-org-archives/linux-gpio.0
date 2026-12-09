Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829534;
	b=AzVDSYl1ZnFRl8WITvkwcPgC33TxIj9+W6T4BP/6BBH01U7OKRBO1tn5UtsNk+yu8hM+
	 +Hom+ohEK9pk5tjlSpc5YuAxuFJUHGzX2cyGGzF0QfvUjjZCicVjnBiGCewqkyksBQ/J8
	 UIpfR3BR8xTEFedrcm2KOsrBtABqBax8NugYe0b7V2XWTKPlbDHTNIyfA7puBLU56bPaD
	 R9nP6KmYfdD3gulpSd/+zyY/gry8aMMpaN+yIM5LcjzbBZPGLUXPLVsWn3U+sgTpDoxN1
	 jbxTdJzFW/wdKWeV7/NTUy+4uWdDV6EQzNuiibAntStV5tdsIqHPkILUagI/A7AVAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PrxAEeTN2hXDTVIg9am1HRsdKhCWN33pTf+eDHYD8fQ=;
	b=3BSxD7m4B9CsC5iZ4sMqDG5xyBw9ZYHviRNeRQtgSjpxcXHAUG3HJYW/Q8ijoTa8Cqqg
	 3RY+oIcpaXHuHvTnHmBLF/rKar0uFEwXxLi/KbYtSUNp/IQHcjYdTuFhDalyLEg/FPiyt
	 PrOLy6PcE7v067cOeohzlMdxJ5w6OahB7ZVvDz+AGPBQfw99GrNStpv8lvMP7uEMu2Mn9
	 nD9wri/J82NN13vce+kadopEnmuG2Q3+UZr3IZeKyZEAvlNHOgNnHCHpK6MBvX1uhFNAR
	 yfwiO8wj8cIihWPVMBWTLCdJMBlda1liOGhp3mTnaq3Kp7kQ5yliTTApS8e/dEgf0vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKy5JBoO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OA7EeChs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7DF606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKy5JBoO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OA7EeChs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGil2019493
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrxAEeTN2hXDTVIg9am1HRsdKhCWN33pTf+eDHYD8fQ=; b=jKy5JBoOHpSPmJZf
	l6RNM0hIbpRKUaPqzODqhg8uHfCe7p9OtYp3vDh/f297W4SnutAcqh5TpmYrgjxr
	5IQonklibf7DRu72CPtbCwJNnkk6dpyGwcVp+AX0uUiTakv7hhaj/DPkfWElb6/W
	QuaDsDOD9XL0D8aJ62oc5WQZBMbK8ek+N/z2nRhUUPG1cpvrt9hl9aP/kw3q/2p6
	ocVIjBbF2IzHCfe1iat/t7uA26eRieWVMsk+cqpC/0+nQd1WAxgtVBGOKg2gVBrU
	HipKAuRh1KgskfDocjMimmst4jZopBjurSYEFKLDGFGKk44KCDrSSXrDbHRPSHvu
	E6dbpQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn89nx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:52 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c82cf2652dso277745e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829532; x=1797434332; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrxAEeTN2hXDTVIg9am1HRsdKhCWN33pTf+eDHYD8fQ=;
        b=OA7EeChsPP21ixYdk1UvRNF9SoEH59rEwC9PVoKhfpPSnKTG6qMbTzME5A5MKVSsf0
         Frb06Ck+7S1bxuSYnd0nvOfWcWie/ZWD01l3bUUV8oED3cI9oRK/CTIllAe2Qip55kwF
         tV+5ViBmkSpjpcDa0K8TvWnumUSdUOqXkJQPYWemfJqWsqsRXH1bv4Abx+HTADBxEhmZ
         KhKGHEez9yX+rvJRKPIqeDVih3Q1iVwKBcNoaHRHaRcVVO5uWl1tofSZNQHTyFf8h8vv
         2vx0NonIqoz9Y+K5phHH418XsnDz3ORwpo/gYuCYSA8gGJj4vVJEIw/e2xrLcllPK+fA
         h4ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829532; x=1797434332;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrxAEeTN2hXDTVIg9am1HRsdKhCWN33pTf+eDHYD8fQ=;
        b=A8xWdNv2VxbpO+90sXFEYyY917dlTXS2T6X9FAVgXV661xGcYVjQKisG4/1OPOIQdq
         rOxqoSmnIYu1U4YrAJwy8/IBQPrzEZ/aV3mewrPgL+bC7ODronMvjQ3aSjPiMEaxQ1rW
         vWzM6bWhZF39Rxa8ZY2Lgh6C0Z4HNnnweP5WkVDAkTqkEC6PTQJKS7c4cRp1RfNujphF
         Fw1ZSPg+EMaXr1UipBLuFaG9KvFPPyLs4qy+sroZ0pKOpKf99kApEEd8zjYdv+i0nnFe
         1tfhep4Pj9+Q07CJzsldVXACl0qf/TW5u+nzLXni/BT4JDxJbkIXXVyNFrEutGrrnMgq
         5Ofg==
X-Gm-Message-State: AB4q+uEmeFyCb32S/5y/TU+xxmppRUOHLJ+JAOchIH7y15Apgi8MNIbS
	cPq2cV4opIrik4GxKJuGKAYwUbrxGZ2eAVinEwdOETN+7T+qusigtPZ7cUd6SrWD702+HmdY7BR
	Z08AyCEtCFSjrixkQTjm6CMrX0SKt+IdfJXbmH/HLtog8BKkj/udWlloAM29c89to/CTQ4dVM
X-Gm-Gg: AZFdTZcC6y/WIWv3mYveGPxomTzmJ8GsDQBVgU/5gC8zDANWDucb06LeuyVyTLKrT92
	+7Cc8H683Rc6udaDCVkWT5FjB0S3RT7haz6ZrjCu3UYj14RsedZ7kT01wGxsbJ1vr9KpIyYZqyA
	lQRwP+6CtNz4YbEw66C3/mOeCREgNuAH9lqNSi1ZGGV+hxRtnvPBFQJ6no/rvQh9hEEd7gLe0Yf
	Re2wZVfoMeiuUg/fRRIj3Ps6yd05B+u56p1ndniFj62CICnAK825rQaI0fmeftAu2ghXms7Nmz9
	aXQOaoP6aWQGW+UD1fD5OgGdLxF391E8BuuQeCigYq/AZIn1RQ0GGsR5Xi1EjMo/i3Mo1NsSsIi
	HpzZiC0PVRauxtMdpfxGQ7FoG5cVt1Z7rhEoKrXcWxJMM/1AkavANPUCb86gC0PkBDkoiaL8r+E
	OJv95xM6W9AyB/WwDVPdasB/EZ6n33Nesuk3hvF26KnThD1I9mg3kj/Uv3yZW8q2k=
X-Received: by 2002:a05:6122:512:b0:5ea:d14a:ef8f with SMTP id 71dfb90a1353d-5f05329d3cemr956510e0c.4.1796829531998;
        Wed, 09 Dec 2026 07:18:51 -0800 (PST)
X-Received: by 2002:a05:6122:512:b0:5ea:d14a:ef8f with SMTP id 71dfb90a1353d-5f05329d3cemr956478e0c.4.1796829531455;
        Wed, 09 Dec 2026 07:18:51 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:50 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:25 +0100
Subject: [PATCH libgpiod 15/38] tools: gpiomon: don't print initial states
 in quiet mode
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-gpio-tools-fixes-v1-15-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=947;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=tJh+Lkh2KVuzsbHLT5SAprzWuuah0IIcE2HZ/7bWcXw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE8y0SYczE1O+mzHbJdSGjFtaY+5XofVojK2
 6lzL7QCx/WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPAAKCRAFnS7L/zaE
 w+FtD/966FTTBtLFHBMiX6g5/L/4y/wibiP1AzCjYGbSPbrh5paqhj1NE7naQtL6Y6feijHhiCK
 GS0EomDM3czJ8Ul9wCLIK4Inw9Idhvu6ooj9GEPjPo3xrnPCdPTpr0LjvUMiLjrxO8Ni66nuvcf
 9ypmoGrV/XFQC1zJY1qyLDk9fekUp/dQk0g7GIRZZofZAox/10HuhAke1+7gbKrv0Uy7ik6j/UA
 Pt2/+l8W4JcRZf4p8Aga7EbghUOLT31pjhNGf6I/C2TcfrUriTN2OR0PLS9Y+WDphgzSpQtTGwW
 U+eJxM5+1v1k5PsoKI3WXCw0db/IGfgnDobvTKuXVVUeivc0W0hzdogLVptAA7WOHdIUcMDqURo
 B31mnG7AdLgmTXcZqU26ca3IDSFyoQZEEyimHPXbg0xTWYG7McWCqqQKKZDGOPVH5eDSUwHNGJv
 2IWomSdsjxJnyJ6bglwvpQ7vgo75yvTIto3gW5Y/l9oc7Uc7aKaj8cE4YwtT5muUgnc8RRL4cD/
 5omQCSqq9gJguTl+AJzP4OU9jPDCoocaz+ISXVXOuI59iG2IyLhlExIWf6nO6BMmdK/Kev/AHDL
 9NAbbaWd6Z5fButY/plHaq1mbeCbBy4CQyIDbyCipSe1hyWsMAHSI/RzLBd2juzmJxYeEJZmhB7
 wX4WnmeOhRmDJWw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: Trg-szxkKGhrRijRzJGSuIvFJL1s6klK
X-Proofpoint-ORIG-GUID: Trg-szxkKGhrRijRzJGSuIvFJL1s6klK
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19715c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=veUeYXsGtLfSblgQTCAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8Bcmocs2q7JQ
 QCRc40/9K1K4WK4M+IGTfeLksThXPWcfX82V9Vf9ty0SuOqaUPLTZQR5IBwjfqecufw4qFeAn6B
 hrEpKiHhPqrmbknSGiQesO6FJXUqodA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX40E6cwqR0ord
 atPYqoUbZbZmaZt1uSiLMZSYLFCxG8FoSNyV+eCja6rkxnKIpA6RV1Gt+wANFtUHHxdZCbHo4z+
 xUXQ8Wd6uRNzzqPiN1bLXQxppBzUJMnJNJ3LWnXjm0s7cdQXDiAzsCIjGJTNh+w89/GEHO2Eb2P
 192uVfLuv7/pCnJi4GbSGYTBtjt8nIr+ZL8pYBGj3brbYleSMKB+aHQOSuLCdbKjqWj1kwToFyA
 /QNKElDfK0G9tjJ4Klv2i1hnPFQAbdIcR21PyQFl1fv9RTLfcioZfykJnAQBKEy2ge5mNkQ3PVI
 liIph9PVtM9/IQ12xVRF8mqyyQyXkyMvGgVc8D0ZWIKj3Y1VUTmDCz1cSMs3xhFviGIZhVGsrvH
 ocg7mg11vZbN4dpVWW+7bjY8iEF1wQXULJ3Z8RntXvLGHdEyE0qEErWvafa5BCXT3YP+MeCWtwx
 hUqmjyE8galovW+KweA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

--quiet is documented as "don't generate any output" and suppresses
the printing of events, but the line values requested with
--initial-state are still printed.

Don't print them if --quiet is set.

Fixes: 39a1b67b3a02 ("tools: gpiomon: add initial-state option")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiomon.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/gpiomon.c b/tools/gpiomon.c
index aec465b436ac9f33888a2b2908f72d1b244c58d6..184761d84ada96102b41224d52ac8ef725671ca0 100644
--- a/tools/gpiomon.c
+++ b/tools/gpiomon.c
@@ -382,7 +382,7 @@ int main(int argc, char **argv)
 	gpiod_line_settings_free(settings);
 
 	/* Only print once the values of the lines on all chips were read. */
-	if (cfg.initial_state)
+	if (cfg.initial_state && !cfg.quiet)
 		print_line_vals(resolver, cfg.unquoted, cfg.numeric);
 
 	if (cfg.banner)

-- 
2.47.3

