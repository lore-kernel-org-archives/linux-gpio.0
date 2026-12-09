Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829546;
	b=2EAt1oxUnAMdSLW41XBmnAprluh4Oyto5B/nQlV1CVZBAOkCdSu6MB0RbzPsYslDZf1e
	 1Yi+cI19ldmVKAdKd1ejIybZgFfWeOcdH9TEOfEogZfE0/sa3r1cMn+Y8DJ35Q0lY8VTx
	 ac1rRwaturdo9gRUvFthcWZhjoHaY6j1mc8RZqUm4kMYlIFzcn9OhUgczXhziv4QVNCFy
	 ofr1JT2qIVD1ryOc4UAqkSfcJ2DqL3RJFoWQZ1cnNA3+hFkuuHYfRf95wkv8rCkdVsGS/
	 +Mp/lZGop+FK4tSmxg1e/wP/5Wa8qX4hfwY9F0dCdno2Em+OlqiVLYIKTV2uBQCQntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cdId9P9gq7QNXdjWjv8DOJQyVvK9rVMWCXrqoQ0rXrk=;
	b=ClYf0b7wC+wSZiKDwuokMlq1Itd8SZD+zQPmZN4EzfEdhxO+W6UnGTn03uYGICEjDrl7
	 kL6PFuIEeW4/wXMFeGpJ7LO9gvQN0gAovMkzcbl7AACz+OYOtK4mn9kWXGGS9MCxYdPH0
	 y9F47u5nW/cz+7Y8N4ZogSb3KaYdB7TtNPTkRLanwhBx4791dVpElVlyd+DKnV6rQ84gC
	 wfSSdHc9uKyyBJbZw5AqzQJ6MSVEuJVoi/WMLoPiVtbUcLboE36Ju3T8Reg7pWscDvSgD
	 sv8SdCnZUbhWMVdU4urnDptAozH5Z1fbKijM8E5mMR7c1+L7i0Mar4lnxgHvN2VoD6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zrch3spm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FsA/9b9U";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD57606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zrch3spm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsA/9b9U
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT7kk2235831
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cdId9P9gq7QNXdjWjv8DOJQyVvK9rVMWCXrqoQ0rXrk=; b=Zrch3spmQ2CrsZ7w
	u+xpBa4f19Xt8V0vR7pWopkci91z6xr5vZG7aysPgC+OLDMZDmO9Y21O+GaSSmwi
	mcbpnC7SDtuYyrCSLnH/lhBKwz8DJwYH92hG/wTbzo3G+MKvjmLWXKxDnpa3+utN
	fUWNHEf2rcnoAoe4qQHd3F5mkuhYDfAQgRg6q0JfT5WMnXrcypqRS6C94nU4YWJ1
	9rDcJo0WL3T+SQKfsK7n9PH2scuDxloewLiXHVooOAvOZa+Zg7nFOAg1M7Vy7EEL
	bL++kxZ2C8U7VjWKTAHq4a7fyvqFSmhcPRluANUDPabdLpX/FqPyf1k1j5EoT+DB
	0oYN7g==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck0yk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:04 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0245a9009so866620e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829544; x=1797434344; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdId9P9gq7QNXdjWjv8DOJQyVvK9rVMWCXrqoQ0rXrk=;
        b=FsA/9b9UU71/x9Em6gUNVax3/yw9pt31yWzloy6nwUNOgv9PUSFn4Ie62xDWHA5Xbp
         OEvQ0nY+1fFg1/rkK/mCdCjMNcSWBsvN2iGk5RkcW8hbJqrlR/0uwMr5/oj3v408/Ypu
         h8FZ0PUJ6GQWrDtc3TXvgmGQ51tlXpkgaXth0NZ5D3eDENmEAvtq1DzdASwDu6mjsyRi
         nDUqRnWg21qcpvR7H2SYoCKQzBeLNOstKXcgc60nucLiq4bu0JFJxRQNQLPs6RZg6Gin
         /mnp9Q3f/w8xSBO+QXzjiwDNJb3ml/5N+CSxIQjTWOP/lp3gY0u0H5uZqfehH29rREYH
         goGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829544; x=1797434344;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdId9P9gq7QNXdjWjv8DOJQyVvK9rVMWCXrqoQ0rXrk=;
        b=mhSHsNKiq1wAsf95xA3blbsI3HWIvPjQG4eAhzNbKbT7E/u6zYAv1hsWFMqGm7Q4t1
         dSbE5Nug6vaa8xBWYCStk3OG2jhpLs9/aIGOAOJY7tn92s/W+SCwZY4ejWhAOdzdO1V7
         HZQQ1+bCO2dJqKPlnpLU+IhMB7qQ7yPSCW0JBezGUm2YzdznUGE80+vA0A9D+XDvu9IR
         fah3oCwY6b8cibld6GFT29cwNe3f4SXMS2Vd7rUo/+Hx3x17Hou++exb8wmB8iZ5XSjg
         2udO/a5tC27aoPHo9t8LVET8Y+GoSpwKqt7H1NuU3v4GCpN6swQEpoWGxEvuPOck8spc
         qUJg==
X-Gm-Message-State: AB4q+uEWVStHGcPFPFjHjyvXOI9rgPBlCSZmpMezz4QPsrutezL8+mjC
	AlOXzNvJHp1XLsZfDtykKjTEtvyCxc2sRx/C0PTCYU0goYl7UQu0SHgdtsS/VqVN61+Q6U8xs8g
	WpTqmSSrA4r9Y1dJ1TjHL9ka4RfDLpI8gVqruyU81TQd/sOLQB8vWp2W2qdExieI4
X-Gm-Gg: AZFdTZfJO5P4D29jfZyAn+Lmt1o9OKxccSQ+EOcD8UtjF5yhVfhLIWoL6mKg0wEY+Tn
	+GmRFTmYauQLWjJkaOgwea6J1Kr8DUisL7EDSD9y4AebeZdDOZ5fo9Y5LiMyVGnxzTzqENl1BUE
	qGm/ooHKdTRF23r/NIRlrToXeFqQSL8+H1HPkwIggw+3ibkWDrgxNQyYDynjiWuqa2TVVRntv5u
	lIcv36zk23/U4UGc1LLtc27R9L6xE/pgR61vhbO+QXGhVl4iEHFsAuRpzEVN91J5tNXH022RwYp
	i2pDza3l6LpKtg4srBLFQTRoSL9EdT7/eaHFyI03s24sZwFGUqxn8sZp1cbUdiTqVnap8X4K7SL
	eFCTp2ys06HqBsYu3BjnphiTt6i1mfXV2VQ5Isfl0dP5GiO38af5u9/OQos0ucG33hdr6vK4X6P
	cied4g80pbA4ARqiFmX0txK6V0cKabu0S1o0yjzRvd12evZeYp9NxTu83B+SF44qs=
X-Received: by 2002:a05:6122:3282:b0:5f0:464f:32f4 with SMTP id 71dfb90a1353d-5f05335d617mr1226076e0c.16.1796829543964;
        Wed, 09 Dec 2026 07:19:03 -0800 (PST)
X-Received: by 2002:a05:6122:3282:b0:5f0:464f:32f4 with SMTP id 71dfb90a1353d-5f05335d617mr1226015e0c.16.1796829543498;
        Wed, 09 Dec 2026 07:19:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:32 +0100
Subject: [PATCH libgpiod 22/38] tools: tests: add a test case for invalid
 gpionotify event types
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
Message-Id: <20261209-gpio-tools-fixes-v1-22-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=944;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=FvbTHtg0nYPP5PiRVOcLNfjDBulSiToY/wy1Y7pvdx8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE9BRRL991jhtc/zolLxEhKaUzjrtJM07+Mi
 ldW2WqkX8iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPQAKCRAFnS7L/zaE
 w3JsEAC2H8zhaS/9Rn1DeWwAvX67PNjkKlu7vDQ/QU/Ma9ADjMg26ix8Ux20nLr0UtcOtqCkOKG
 xAN9CIGExAe4hTPUNoL6u69oOO8LjfZQWWWfB/43Se+4rXvxPgXRho8H7W5/XPxVfyZp2dSviN4
 wZIo+JR4zIIHAV12O3nH3EZct1yKtv5ckZ33pNtWCMwYrunnaNtbpls9AE9ZC7pZiokO5/al3vv
 v8VIyf3xAbL4q1ftAFg481q3BjmxjJVAM6xAtZByCGcOF/0t5Xr2BqNt/weQ459KZ8krk7Vn6S2
 /GNrn5uaQB3Ebk4b/Q12vDPiJf0cptA7GrWxlyy6p0VOgOVFJC3w4WAno9m4Prr3ZoX1hNGDe9K
 zzL+QYPUEgWvbdBOcwXpQ2FWKMJsaQbztBcfMaG49YWblOrnpcZTyJ+1G2+0yrk3UVp13kVs7r3
 VK95JHVMhdAnupKGMcYgVJj6qxr4Kv+/BOSnzsuFc4AzT3LtVFeuIxwWIkfy1Wed3wOgWmerH2J
 fsptOtZ/N16iBOdsiuZEIxKiU2TK1HSOloMNCZRsf7dIojNJ7IfM/+EuU7D56K+/YjIRsL/I4x3
 JipxSZxCfd6REovjAziU2OgGuCOMT9xJnlwjoLpV5Z672StJ5FcOsDIzM0OnmlfwbdorzRDbIK8
 mgGPbKiNIRJkvRg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: 6TH6zdkB9g5pVHQOPDmmtdhkDWXJn7PN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX1b5ZQe2yWaNC
 SeXlD5mI1L+NPu2iu9Pgwd+sp6f46Q7rNpYwgJ6KS9ZTzn6gvItsakigvHrPdzXbg6lu8SWdHMm
 FYyql9ed5hnfEudx0GcbayvWHsYrRCU=
X-Proofpoint-GUID: 6TH6zdkB9g5pVHQOPDmmtdhkDWXJn7PN
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b197168 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ZLBR-7YXa8GKeXmXH2IA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXx6LWrc7tcwHh
 CO7geW26RtdFS/n5WBdjDtu3fWdhNN0VRaTrJwb9y7ZqoCKoyT6lgQD1pJCCX7hzAsx8VA47Dbb
 3E5FzQ0KDaJqpVRufYcJCShpR2urzfbPNxTTfY3NE2VAIvTxJ32KBjdaTKbHv7QRmBj93uY9X3J
 BD9CGAnI9QfMKgjS7C+VQHSzgoTRmQFOEoEqzcLdYWxGFb4rJh4s89cR9G1oNTRtZJFnMCauekr
 ogU6dlmv/tvaB5+uXr2Bun8wJEY94xSx4ek/u8BYwVjmxDNMoOhOa7pufZzpGygLT72z7VP84oI
 SHB7SBuf9i7Jj6Kuf8BgdmftBUJwIbyI7r3MVk7VBHqjC2diYawkGbfBvYts3zrGYLDM3P8WZv7
 e0I5nzCOIvJPOcodYDEVSOZlHvJhw8TJX+u8bQXSUoTURTgbdW1+WOKdT3tlVPAnLB7FT573p1z
 WStvNFUy3YhhGF9cMdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that an invalid argument to gpionotify --event is reported as an
invalid event type.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 7e1ce2b780309f57bd651d497fd9c1c13a333e59..89b21d8b451724bf9824587d947009c055a42f08 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -2865,6 +2865,17 @@ test_gpionotify_with_invalid_idle_timeout() {
 	status_is 1
 }
 
+test_gpionotify_with_invalid_event_type() {
+	gpiosim_chip sim0 num_lines=8
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	run_prog gpionotify --event bad -c "$sim0" 0
+
+	output_regex_match ".*invalid event type: bad"
+	status_is 1
+}
+
 test_gpionotify_with_custom_format_event_type_offset() {
 	gpiosim_chip sim0 num_lines=8
 

-- 
2.47.3

