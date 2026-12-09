Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829548;
	b=pVmuf4jtyEv5oX7EfhyLCDzq31e/BplujDVKh8LwZXOK929Jap9KGpFoJUdW+usi/IB2
	 znXG9MmZNHE4Ioq91f6mvBxLqAjIFzRSPV9XzEY7TcY6apSFIiGfYna91hwEdlDXAWooA
	 dqWY0iWRtLaPdy+ztJ6OAkkJW+RcrgnJWIDYf3GaD+v8YlLSl9Sd5ujDnxAht1MwBhHvD
	 5nFptd0+w01h1x3XmJKqdR4kFes94dSgfxzRxqoC0c6lhYLiBTTlxzqpWCtWU2r+ZsiDp
	 0o3PEyP8GV9mxfrkv9G2P3iOtskPNzPLWrx5P1j2fZMd7Z+8MSFfLnpzdH2zslqN2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v8YhAvwAEDOOGZkRS5/gZVbwSXom8fWVIB5JGpqFulk=;
	b=JIVqIN/zIAeIhhno3z9b2QRxUgxwL6z9EJlO29KDAk9utTZvVnBWjAdonC8QNUlGlkla
	 lHQfffRefTJV1evSKYzD2/qGEq4hAkhGs5AmJJ71WveTXr05mjPgQbrM8s2if36gj8+ph
	 r2BT3AWBOxYYzjWNSc44lWOaKMmigtkTTOaNtU+EdPbBciaQ/ysT9Xcy/nEWHuaOipF8R
	 Mdn8bmuxmq++1XTXEwNjqES7L8BMgrBNijkXW2GChYoztWg0e/S45Kpuvd4/La3K/zEKY
	 nHDkd4mLcwZTRl5ihPAgT94iKX0g5sAcbzi+/nr3mGFpviWSCaqAg+gwMqDqVFHwGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbNGn7oh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQjHH3pz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB00606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbNGn7oh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQjHH3pz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEqa11063631
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v8YhAvwAEDOOGZkRS5/gZVbwSXom8fWVIB5JGpqFulk=; b=BbNGn7ohmroCJhNN
	zU/kY/giOXg9aZhjC65VBJI08s6rO8Ke5C+v/im1D6xiw1dxlh4B70h0iJm3oAgj
	KDnWmAztg8yTX9XOs+kqcu3WHaCZhc3HlPQQnfHBcK7ujRhZvuBq+A+w3dUnNmtw
	z0U6QyZCNOuB23TnGzc1qpp+Jhn0ngJJ7iulPwxolgSgbSv83NDV1snIyHd70AGH
	a69Ephsbed94mwgiZR6aWWxLGlSBSFWG58QVY+zn6uA2rWYYPB5nkAeVIYE79RvX
	twKqeruu1zJzNxPFabjmjU2zBsp4x2itTKk3RCOGaCw+u9RSFV/3S9DhArHhM489
	PFkIaQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs41h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:06 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so522986241.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829546; x=1797434346; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8YhAvwAEDOOGZkRS5/gZVbwSXom8fWVIB5JGpqFulk=;
        b=VQjHH3pz+t4kd8S1ZCgvZZxZ31qwoNot5uUVdse5hvsNAeX2+XMTkjLX3mv8WYDT5H
         JPJlIg5djJaasZFzkAZevXAA6wDPyFYl3+axQuSJJ05Jl4mPkNAov0FRgjSCAl08BOgu
         Teouurq+VnhWGAdXgG7vFHyXXvmmA3gwNAbc9Uwpkfd15iY23R8tX5bJ+FOA5TXhZBj4
         asQrimxJTayL3U2cmiqumJcmJvLhKEoKB10CcdJxYchN1zyCI+xIIQsPGxUQy6SBIAvd
         HLrI0zJ8Vylth3fvfmmXhT0ktz4IGQKncm7ANp6e9SAjIk/KqgwuMtCNeYPOV/7Uph5Q
         QijQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829546; x=1797434346;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8YhAvwAEDOOGZkRS5/gZVbwSXom8fWVIB5JGpqFulk=;
        b=lV2Qqg44YRIaVkWY610GmXwmm5QcmQnlrNdFdt44QOmsFNc5oMZBlrvE7aZUewvGQS
         9q+4p8/MV6LX8+WrTw/EYpo2pcClLmO883xxlzvDWSV6WpHqZWZcO33AT+R2Ls3KEa6a
         tXNnMaLLRuoy0jCbJAwdYaRKb4ID2qAF+mskPjaPIWqF+rGU5GtxDUgpeKNGHQ2qZSoE
         CxZk5/COIekE4oNwPrniqNDJoOihq7EVJR3FKqpYaOaz/07w0TpbXlyFh4A4wkDSIoED
         DjD2qxnqNxutuVdetfMqdToV/n+dxU8vYMKnNg6EdPOdIDq+yaPv/fErjByVw9BucOWz
         Edaw==
X-Gm-Message-State: AB4q+uGxjhnvFP76KhdMgiq+TJoHCWTmLuYXdIq8cxX6SU0DTSUJlSE2
	xEYr9+xrsxRS2QT7oF54jYmJVm5B6tZWp9i8xtgOc7Wajs4o7vs+wdGM9AXNaIvklShz8QqPpSi
	RlxRzAilNMgCRiJK6wY9GRFAQt/VYtgiRmelIaL+w4K3l+3aw1XZC5Y4eLbjHO9eO
X-Gm-Gg: AZFdTZew8sFMEKRITB0dsuUbUv/3OCFx1V34OV712D1A2ew7KSRur4ZcqX23/kymgFw
	teIhwM7JpI+iDeaEvmJ4gbTz17ucTuSbchcEihbQHysqJrqq5+YMf0j/X0Th/IVHH7Mj/8MkY1R
	SlDKiGifWN0fJFtv0seuYg+eM8DN+bXlLIkrvJaxfpgEifMJiXtBwAAGxEwfAkmJQDsnIA0qxL/
	pSj14GV8tQU9OC+HT+TjME1W5Nm8rv5xsxVHFfnQA1Vp7PrK/yEerBax2m1XNeJXT7CISIXU4Kr
	BFcUbjJRDye0JvH7zNZBAxmjNWKG0aI+daux8VudTL2dcEqz//uVlN6PR+mq2XjI9/pdJKB4LPr
	JP6DmXSVP5e9QTvXQyij78wmsMtjy2Q+magpBh9+mdfaLE1psjn3XD4xyhFaJcDOfCSD+HsZM0F
	alMNK/2j4sJjD9UJzWgIpNN7uC/iMKVq07+AMRuL5x8lBM6zKg4uz9YzyIDzfq6+Q=
X-Received: by 2002:a05:6122:178a:b0:5f0:3f0a:7862 with SMTP id 71dfb90a1353d-5f05313e023mr1176627e0c.2.1796829546173;
        Wed, 09 Dec 2026 07:19:06 -0800 (PST)
X-Received: by 2002:a05:6122:178a:b0:5f0:3f0a:7862 with SMTP id 71dfb90a1353d-5f05313e023mr1176599e0c.2.1796829545688;
        Wed, 09 Dec 2026 07:19:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:33 +0100
Subject: [PATCH libgpiod 23/38] tools: check the number of lines per chip
 consistently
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
Message-Id: <20261209-gpio-tools-fixes-v1-23-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5027;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=JnsBrt+ge3q20Y2+pwFXEAjSX/G0wGmKs8c7JcAZzwQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE+OYVz9X9IiKUpg738orIy+1PCYkGhL92We
 g7BPUpR8OaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPgAKCRAFnS7L/zaE
 ww86D/98jMoMvJNw8W25GSkQvINZHNUIJC6wlED1xrDzlc516FBUffCIaVvzgI4YMfl9nZkuPBg
 qyVkJtJH+Dq1Hy28qh/wFSXRm9p7L2clH5EmQVgJAwBaM47DdsoIRABBfx7gkUsfwoafUCwitvm
 u2NHlnJgLsgbRP5b7aK0DkftV6UC5u4yR4f3vzHVc7Jvi5bEXcQ8N/gItmOdoowgiPPSTVhirC8
 pf5POf20YfgxkDIjU/v3wixWiuTcvCplQUA7Gy/LYnE7qPhUhXpSJbwJofar14Q0fk/ViwBaSTr
 +HcCCqsvBz/4OdpTcDfRpxnkt/LYJKmTTuOeCdrScBMsylR5tiqRsru8j6Ei5ND25ymMMFHLvJw
 9R2pG80Wdypih3XAtZtM6/aVHsskmNB+Cr5WGwKxRNPmBpuEtXeJQO4ceQHFwwfxcLdexhlPmjz
 UQxAp9SkC9EsGLwRs/JE2HFCcgn1zyvNAXZYrYWX7we3Rp7cVfc4b2I5suKg41FscEq7jD/KJZ4
 Gcs2Ih/nDvefHZifAZK1KzEQxhgFwuD3qKN/fmilr8QsOkGUKuBU9RObBLxEk4jEv4LtFCzOuFz
 eGiaA2wB4Q2InnNxLPdKCKKNxKgComMAR+QhSiertARp3/cXAvbCMleXIun3wF7wYpcQ3m5xQ/l
 27zXFHdEeoGIAZA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19716a cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=4Dv49AH9nI_ISp8P3UIA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXz8xAw5aDjVDT
 WqS0o2E3Zj2LOEP4qzOrp9y+rHWKEnV6cg1+S7+MI5819ONTESecs3R2wL4/TlkxA/caumxXLuO
 CJhbQvGrURbsjDFZsPEXxL3m+y5fDdA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXwCKb7XJyIOwy
 jz/acUcksv1vCc7+N+w4YV5uGfPyvVH/jKz78UHFgcwcSjdRrBPwZXvnYCTXc1ZVQnPW/JKaKn7
 oCgrgMSBwmIqRkPYlwwzLeCBQdeXu6xMsBuTbamDiTtGvjWdLBFYREdtcaR0HcIgw++BErJieBM
 vT2rKYCqvgxslpgVZn3qDg1Fj50JdW79/uLs9jlZGX2pxysvmsFHCULxvrb/Ky9GQ9ls78NY0Vm
 vdkjBYPEiIeNG23kYJERikcQd3KamYk3LYkuDtDG5+07mdhCvno4BxpZKDv1aBOpEEVw8Ayx5Uf
 G2xol3VCWbA9Ws8USnIWl5N9JtcJMvKI08Q40WcskP9HyZp9GkGR3kcasVuh1KtE8Qp04qGwgG6
 5DFG0YSYBE2Avc/1mzt0/a/vf6hZEllM/tkkcrpwpDI/MrXsE5pCrxoz0QCluX+vMEFK3vUzyed
 2Zt6l71dg20iVY0ElXA==
X-Proofpoint-ORIG-GUID: 8t5sRNN_YybM71w1aReSGQdj-XI3IWJ_
X-Proofpoint-GUID: 8t5sRNN_YybM71w1aReSGQdj-XI3IWJ_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

The kernel uAPI limits a single line request to 64 lines and the tools
request all lines of a chip at once, but they all handle that limit
differently:

  - gpiomon dies with "too many lines given" if more than 64 lines are
    given in total, even if they are spread over several chips and none
    of the requests would exceed the limit,
  - gpioget and gpioset only fail when adding the line settings with a
    cryptic "unable to add line settings: Argument list too long".

Add a helper to tools-common that checks the number of resolved lines
on each chip and use it in gpioget, gpioset and gpiomon instead of
gpiomon's check of the total number of lines.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioget.c      |  1 +
 tools/gpiomon.c      |  4 +---
 tools/gpioset.c      |  1 +
 tools/tools-common.c | 23 +++++++++++++++++++++++
 tools/tools-common.h |  3 +++
 5 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/tools/gpioget.c b/tools/gpioget.c
index f8c2972e7a525e2d85208df2c9ce6d8c1837f9d2..f0257129c060abf942dffef7a7e870cdab1e3c8d 100644
--- a/tools/gpioget.c
+++ b/tools/gpioget.c
@@ -155,6 +155,7 @@ int main(int argc, char **argv)
 	resolver = resolve_lines(argc, argv, cfg.chip_id, cfg.strict,
 				 cfg.by_name);
 	validate_resolution(resolver, cfg.chip_id);
+	validate_num_lines_per_chip(resolver);
 
 	offsets = calloc(resolver->num_lines, sizeof(*offsets));
 	values = calloc(resolver->num_lines, sizeof(*values));
diff --git a/tools/gpiomon.c b/tools/gpiomon.c
index 184761d84ada96102b41224d52ac8ef725671ca0..007ffd0d8690224a46044ab1c402deba2cb87f84 100644
--- a/tools/gpiomon.c
+++ b/tools/gpiomon.c
@@ -295,9 +295,6 @@ int main(int argc, char **argv)
 	if (argc < 1)
 		die("at least one GPIO line must be specified");
 
-	if (argc > 64)
-		die("too many lines given");
-
 	settings = gpiod_line_settings_new();
 	if (!settings)
 		die_perror("unable to allocate line settings");
@@ -337,6 +334,7 @@ int main(int argc, char **argv)
 	resolver = resolve_lines(argc, argv, cfg.chip_id, cfg.strict,
 				 cfg.by_name);
 	validate_resolution(resolver, cfg.chip_id);
+	validate_num_lines_per_chip(resolver);
 	requests = calloc(resolver->num_chips, sizeof(*requests));
 	pollfds = calloc(resolver->num_chips, sizeof(*pollfds));
 	offsets = calloc(resolver->num_lines, sizeof(*offsets));
diff --git a/tools/gpioset.c b/tools/gpioset.c
index 4ee8398656df1d5ae8ea0314a805e37ab251f1eb..d9979689df90fb18a08bbd6ca1df75e245e73adf 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -893,6 +893,7 @@ int main(int argc, char **argv)
 	resolver = resolve_lines(num_lines, lines, cfg.chip_id, cfg.strict,
 				 cfg.by_name);
 	validate_resolution(resolver, cfg.chip_id);
+	validate_num_lines_per_chip(resolver);
 	for (i = 0; i < num_lines; i++)
 		resolver->lines[i].value = values[i];
 
diff --git a/tools/tools-common.c b/tools/tools-common.c
index 1562b72053991ba759d620b55fdaacea77411736..820d5080d8f74cb4d5e2cf98c85ee3e2f354a2fe 100644
--- a/tools/tools-common.c
+++ b/tools/tools-common.c
@@ -802,6 +802,29 @@ void validate_resolution(struct line_resolver *resolver, const char *chip_id)
 		exit(EXIT_FAILURE);
 }
 
+/*
+ * Lines on each chip are requested together so make sure there aren't more of
+ * them than fit into a single request.
+ */
+void validate_num_lines_per_chip(struct line_resolver *resolver)
+{
+	int i, j, num_lines;
+
+	for (i = 0; i < resolver->num_chips; i++) {
+		num_lines = 0;
+
+		for (j = 0; j < resolver->num_lines; j++) {
+			if (resolver->lines[j].chip_num == i)
+				num_lines++;
+		}
+
+		if (num_lines > MAX_LINES_PER_REQUEST)
+			die("can only handle up to %d lines per chip, got %d on chip '%s'",
+			    MAX_LINES_PER_REQUEST, num_lines,
+			    get_chip_name(resolver, i));
+	}
+}
+
 void free_line_resolver(struct line_resolver *resolver)
 {
 	gpiotools_free_line_resolver(resolver);
diff --git a/tools/tools-common.h b/tools/tools-common.h
index b142c7d441030a54685da042de7e8d9c7c43cc03..eb51fae9286d63e9932a82027c60665ea6e77c05 100644
--- a/tools/tools-common.h
+++ b/tools/tools-common.h
@@ -21,6 +21,8 @@
 
 #define GETOPT_NULL_LONGOPT	NULL, 0, NULL, 0
 
+#define MAX_LINES_PER_REQUEST	64
+
 #define resolved_line		gpiotools_resolved_line
 #define resolved_chip		gpiotools_resolved_chip
 #define line_resolver		gpiotools_line_resolver
@@ -87,6 +89,7 @@ bool resolve_lines_by_offset(struct line_resolver *resolver,
 			     unsigned int num_lines);
 bool resolve_done(struct line_resolver *resolver);
 void validate_resolution(struct line_resolver *resolver, const char *chip_id);
+void validate_num_lines_per_chip(struct line_resolver *resolver);
 void free_line_resolver(struct line_resolver *resolver);
 int get_line_offsets_and_values(struct line_resolver *resolver, int chip_num,
 				unsigned int *offsets,

-- 
2.47.3

