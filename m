Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829568;
	b=c5oUZL/1wjSBIMSKcAWBpcNfjlwGq8LteCgKeDvqZzQbVklpcHnoMYs+wvXcGamr3R3B
	 DS8LfBkCke5I58tMTAUdyaPLktp+Bptk2SaBJssc9MQO5cL8hxJJDK7J0sS/0dmafmxog
	 QgE1sJx5qVBec6uNsaqIEbjmaHMzaQ5eDZkesInRXsnTGpUhIFql7cpYQ5FQWWMhEpR0C
	 ySyrx59p6CONdRMnrEO1ooP6gxzUCSW+2G9jOvxIS00BA1G6kBMOGbYZx9L3e4T57yAnH
	 LjJZTY3GLeHsTtmAKH0rjNztS/DHP4WTcOawLX4YCeb1ocY41Z4bflNhsbRp31ciShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8sWaW/c4MF+ar8EhhFK+f9vyIrGFXeINiGZFJCZ7LCQ=;
	b=xEZJ2/FMzVyh7aMcxQCEa8Yw/R4x6vVhinqxDT0C75jdbzMtZva4gFLIxSd0EuPduBbd
	 xTSVr6Yx/YKkTeocdpe7ff5Zcsa77grhcz2IufZR1bDzVsDplUUItphcg+o+Q8G0TgNea
	 iFHSPxSL4luASQcrT+nw//Ex8SiiBNSsBJs/y3h3feMxGFqPZnZZrIM/7e8OF41MKapeO
	 CCQW8y4e96hfrWrQAQnwtCZqq9SqQJ0iPuYR1Sc1NyuCpXy8OJqh2qZKQLGq3PxpkPlW7
	 HATLLLKwFmLFz0jP8Pf5WzhNkuWjHluk2d5e9fAr2AC6XEqnuDOsPEF/l4PeQHdG0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeDsWCy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwU6IEiX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DA6606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeDsWCy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwU6IEiX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMInr2019549
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8sWaW/c4MF+ar8EhhFK+f9vyIrGFXeINiGZFJCZ7LCQ=; b=mHeDsWCyDWg/AO/j
	ihJsl2d+UL1v66xh1tl8ifPgM5KnA0SFiOrQCWfQdHS3HUXJQxhGcZ/fZbTujFGj
	yiiFQ1YVb0JYKE1jczDBcIOaskU/RGo4w6PoeZneoxcbQY7CHKw9/r2KmFrNGZPR
	sXTLxdzkbzJnu0Wqy36MlnZHuERWQ8EsW7T2PTJKRrGUlZlR6i4WPRmqKEqHSgWz
	a2MFAvmp0V/EyJg/TnJA3gwjD4a6+heYzJYj8/1bUT2bZO5iBOjJvpxYX/fMe5R/
	Lo3xSXbiqZJ72Ls6VAiQFurWU2OPqiVOGhpzQa/5mk48+jwLhl8lo9KUZtQytMqr
	XGQ6OQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn89rg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:26 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04c3c2d61so274005e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829566; x=1797434366; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8sWaW/c4MF+ar8EhhFK+f9vyIrGFXeINiGZFJCZ7LCQ=;
        b=SwU6IEiXCWgEm7ul3AVFdqjinxwWs+NQ2uZ60ZQ3rpkpe9Xs0/ET0IEMB+sR9Er7sS
         0QhRHPjWyUSkxDHrxAgIWFMQPW+xYPR5YlG+zr6rBLyfzfJagbufdV5zq7G3yNBq8mme
         EUugjVgvTE/cKGE2ymbDQHC5uMzYZM4q02hKbRH/szq5D28qBl1Oov0+qjM0IWDeSxdx
         M8Wk8JMsMfaDCFMmWQKTPE/SzGCer5rBTBBaQPDwh5460z8zCfquPLZwIbPVQSI7MvHV
         IEkrC5OAuRSHKniFITcRLCxWTovEhGVdtYYcHXBQA9yNLeXGILa5urFUks8rImN5OeWJ
         cCNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829566; x=1797434366;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sWaW/c4MF+ar8EhhFK+f9vyIrGFXeINiGZFJCZ7LCQ=;
        b=R+CbUOYmgZ3ZmOL1Of/dA7XDIbFL+bNQqy5kOOMymJn4gt/gx5AhPd8sgqD9RnkyuJ
         HezztsIGZ/flFIFnXhsQMffUn9wtJzqmRBi15uVc78ZY5PFtPbYEUSMr+v4Qm8AONXTY
         msTCmt1D7BUSuqxmLROvh3KTa5BlWeFUcHov5+NjmkGwxxymq2L6mLl8JYOd/lDc/q1f
         uoJLlqmg1yt5WOcOj8lfUSD6UDc1d2m7fE5vcwRxuRiO5f4Bk1moo6033kgG/jbBRxQx
         0DdFSwXpWLtRToDtSTJkPxzgt+iNx41A/tqwZZMw0/cwuuQFZ4F3ZyObYCMTXeDwe3cN
         D6IA==
X-Gm-Message-State: AB4q+uFBKE+Bsl2Q6HHWFHV0p39Nk552kpguDxyF2aEuTySwqoV0BJ/E
	VH6iFj4E3kpsvOTD3yqgRNTmIXxIakcHssqDGNWS7ty56JFKp+q+r0JtPTocRossbuMgT3eJ1pI
	rHvfDWGFC44oHzv7EBIxDpePgP2ZsSnBsj0UbxAOdTLiFuFLprCUuUFUgxY5ZKCwP
X-Gm-Gg: AZFdTZdQ+5eYkQI+hvrLSe64B3aVGhSs1Vv0UXEzvWniZkuM8Bp8J7VrY1YJJF/MM1o
	x5VkyRumuHWCxIu+/5QF5RDJOf6PzCGPzUtLqNeXb0sHoQ0nBXbfW9TDN9GrMtd+NbVb0nW4twg
	Ni4CdDBcGShkl94L9Vqghn+ERQ0EMS/sXGxrtFYQGiC2SjO7tEP6faBlKEomFBWt+a/rB/kxvK2
	LIGrxVE+XvMdkrUBADsk3Uq6gfrYEuIMWFQA/NJji7NcYG3OO6GigdTu5okhGxBrfKTZ1NIFVUv
	df6YltZFZaU+zLSJ23bI4W5SdATmYffpZaE2vCnQvOdmw+OfqfkjFTMzbdmW/4Gf2rXl6sfnwTl
	HJztorN06hVaOJPk4+NwjAT1a0TfbLDgUI1SV5cavZNeQ10Q5ZikopaUBChkAEUPIZ5TiJoKNkB
	kVNY4NJxVeqzO4fy2QkEld/NEGELNVGBNqTID5bhKZeLyf2y+ycj+jnTi1sRTOW+Y=
X-Received: by 2002:a05:6122:e16c:b0:5f0:4596:8a1e with SMTP id 71dfb90a1353d-5f0532f61e3mr1015893e0c.8.1796829565734;
        Wed, 09 Dec 2026 07:19:25 -0800 (PST)
X-Received: by 2002:a05:6122:e16c:b0:5f0:4596:8a1e with SMTP id 71dfb90a1353d-5f0532f61e3mr1015838e0c.8.1796829565292;
        Wed, 09 Dec 2026 07:19:25 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:24 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:44 +0100
Subject: [PATCH libgpiod 34/38] tools: document the default 0 for
 --idle-timeout and --num-events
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
Message-Id: <20261209-gpio-tools-fixes-v1-34-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2541;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ateUKQTUZ4bYS40T3k6ekrWLUm5N4znBwywL0QT3/qE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE/2Dm1I18UByvujqWyvb44zc4GO9aiWVpCj
 WTyHx+TNNiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPwAKCRAFnS7L/zaE
 w9i5D/0XB73SzjmwqicL5RCtYNvFW3LkdYfsohOi566/k9Cmwzff6wUCZbSy1AHQefTPbJCaOpf
 n4yERbOL8ZiFnEScnw5bEsOOv0uFbgIDg+HUvdzQd8ry6g6JOMyOyeTN8F1ADptBvvrijQf/8V5
 BL83/Zyz3K9siOfcqrtPvVM3A2RGYc+U9lWlXVzXqqly5h/4LLSRIdABJ48YL2GaV1KWZSOQAvm
 Xu0j2ZBoNtj5k9u841ZUacAvD8xcLwInGlnz312Wvy3j18TnDDwXIAppvlD6r1a3HdLLuohkpYE
 G4t2G9MC9aAShH1LVEKByAEaRUazyYSjvEur8uqp8Q+y39b7WraX/l+1SDYTjydFHygZpCutaQ6
 AbZuwWhCKgAAUDpjDtkEFxPV2GGyKLx6uFiS65tpXrBzzrF+ChwBXen00PNVCcHPQna9ge03kp5
 GEgtJWjOoh+9OwbTaxtzCH9d64E9G50CiVEuICtmPxtcGJ/MEehVElg61+rBnO/OJ/xyhSgQbr4
 0ErB/YxFZ4jUbebOYyVUUKXIiyobfjE2CcAty5Pnm46qlOQzT7+2lfr3JcJ971x+utFd7RJ7jGU
 24GIkmvM8nTnk6UO72eaL1hv3nPzQwAFxRsZpC/LOvtHOCKZIpi/OS6H6BDqheo0oFPNoWcC0ZC
 Wgr3kYq08rqgduA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: x-1NQmJ_fleWWm0HkAkpyYhwhjf2FTjk
X-Proofpoint-ORIG-GUID: x-1NQmJ_fleWWm0HkAkpyYhwhjf2FTjk
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19717e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=4em03WprpjDcdF2_WhUA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX35b9AsGv6sdt
 vXY6MUHsDxEnlLzLAGOJmWJ/7enMEq2xFWOv0J9+ssLDt4S2TuROIPQPkOrLoZIgEikoiEDIn0N
 GgYOGbZcVtyxcMZTP1L7jvcfPf8WXiE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9Nnsj1N+kzAD
 MjskTNDdQUvFd1r2o9+uAV39Za67xRSBezkXWUGwgNFAGdcfGLkIM7nd/fesA40leKERD6Ahmwe
 EqPZ2kgojiHMeCVwvmJJA3FIGkdYfnZWmDod1rnBw1+gget9k7SWJ/XKg/HsOdv4A0biTUnbMi3
 Um4hxpAx1p7krTtbd2Q2NhQkklF2FREbjVKUK/EHvmQUTdevibh9RN3+4T4h+hJWFUycREmifxU
 WN7pft9i9B8CERqi2LfjvisHQ5vECRLc4KSRqyszPbRMudVST06ZJB/3HoPXhju7K3GLHuLANPZ
 6Nj4ExKaVaMNxEpj0sKxxw1hjhZ1d/Eb0diHWP1jq7JyB9MMUSRyjwRB6a5lSCdK8YYZxa06flt
 j4VbMynPBbEFB7TYUc45v/5xo2TGQzUIXRgHjVUpLgZBDYeqTThmhaS0vwqrBwnnvhNQ+5aG3w2
 LrJdTBI4c5tZ07Lm7xg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

gpiomon and gpionotify treat 0 passed to --idle-timeout as no timeout
and 0 passed to --num-events as no limit on the number of events, which
is also what they do by default. Neither is mentioned in the help text
or the man pages generated from it, so a user may expect 0 to make the
tool exit immediately.

Document both.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiomon.c    | 2 ++
 tools/gpionotify.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/tools/gpiomon.c b/tools/gpiomon.c
index c37f2cc81aa27fd703627d3e27da2d130a261eed..e523d92a51a72f5d15f5a5ae983b9a31bbf29f5d 100644
--- a/tools/gpiomon.c
+++ b/tools/gpiomon.c
@@ -63,11 +63,13 @@ static void print_help(void)
 	printf("  -F, --format <fmt>\tspecify a custom output format\n");
 	printf("      --idle-timeout <period>\n");
 	printf("\t\t\texit gracefully if no events occur for the period specified\n");
+	printf("\t\t\t(0 means no timeout, which is also the default)\n");
 	printf("  -l, --active-low\ttreat the line as active low, flipping the sense of\n");
 	printf("\t\t\trising and falling edges\n");
 	printf("      --localtime\tformat event timestamps as local time\n");
 	printf("  -n, --num-events <num>\n");
 	printf("\t\t\texit after processing num events\n");
+	printf("\t\t\t(0 means no limit, which is also the default)\n");
 	printf("  -p, --debounce-period <period>\n");
 	printf("\t\t\tdebounce the line(s) with the specified period\n");
 	printf("  -q, --quiet\t\tdon't generate any output\n");
diff --git a/tools/gpionotify.c b/tools/gpionotify.c
index 38462f4d071aca8837e65f551ef00118fcdcdcab..351e8238fba904534ddebfe38e48cb910fe50575 100644
--- a/tools/gpionotify.c
+++ b/tools/gpionotify.c
@@ -46,9 +46,11 @@ static void print_help(void)
 	printf("  -F, --format <fmt>\tspecify a custom output format\n");
 	printf("      --idle-timeout <period>\n");
 	printf("\t\t\texit gracefully if no events occur for the period specified\n");
+	printf("\t\t\t(0 means no timeout, which is also the default)\n");
 	printf("      --localtime\tconvert event timestamps to local time\n");
 	printf("  -n, --num-events <num>\n");
 	printf("\t\t\texit after processing num events\n");
+	printf("\t\t\t(0 means no limit, which is also the default)\n");
 	printf("  -q, --quiet\t\tdon't generate any output\n");
 	printf("  -s, --strict\t\tabort if requested line names are not unique\n");
 	printf("      --unquoted\tdon't quote line or consumer names\n");

-- 
2.47.3

