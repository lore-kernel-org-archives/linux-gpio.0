Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829522;
	b=HTaDQJNC+9ze1KOJ5wxhIU7oaJUzrhrWqaf8tvOajnPlerAS+uBVfJ0hS+GwKB8APeGI
	 pPP7OvymFz3hCFfH4sqJA8G/6DwL/Q0zYyTlfBPRKApSN1f/dQiMSq/SDDSiUrA6OCXBH
	 WcEIIlmpH/uX4q84o0u11WB9y0ZGBH2Xb2ip6Xey7WA4Jdbe8cHlwS3gwa2LiskfRg20F
	 uq1aRYs0nQdRsEMqKPRrUOAvdEUw2hVSvm7B2xgHGbea0U712L/AtzYfLuzALrKZfLdvd
	 Q+Me1l4kpjIT/nMGEsp6WTcaj0C2FXjsxSo9MxNTntyQrlrHRDdaslAEMLR/2rLMmQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IpGHH45H4Wt6sZaRu1q7sI+qRE4bVSn0QGLckmBtdNQ=;
	b=NP0GXjqs1Eo5czFZqTXrRehp3dGKYqjNTcBSl24TCyKD4sJEFuxyTF/etiyy29pf8sR8
	 joahXKcDWQcaM3c1hZvu9dwv7M7SOVp0TLG8h9+D4dt4twzsvAZka0q9eBu4aFGD1iW89
	 A1ODFjcylEAgIDFLvgilinIm1gsrqJivkeSZVQ3TVNbP23chNQFKOGfmpDN3SFC2IhjBK
	 ejBlPo/DQwhwAxb64d1IeNl+NubWd1hZSUVYgUycrO8TcTMl+kv88d5PIGXrgv3WLMnqY
	 LmdhcUcRqN78BbSedcGXF1LccfXFvnuxsRvQn7HrTZWB4UoHSgf/7zIZ2mBOJj9a6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JWc37z60;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLrP9Az6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CB9606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JWc37z60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLrP9Az6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMG4Z2019486
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IpGHH45H4Wt6sZaRu1q7sI+qRE4bVSn0QGLckmBtdNQ=; b=JWc37z60yECk1OLZ
	myW158iylX5ZNaAA/epVwtblmJbbzVWyrIfJ+5R7IzcNtqmNTdyxGyezayKo0j0k
	02YHiERZDhZqM+DHw0BbJ9s+WJ2LhotGyNfRGCoRj///MwauiS3CcV9TgeB8G8za
	Xc0Nv2OFzenguLWy7B2d1yuDTP+B31Kyl2JIAoZm+CbTWaxZTRZDF5RJj1heVnw5
	wfx43USnncLdrCvvfL1CsjyinJ6KT/tpEf7NpCDnKxxbUQPVV5erOuGShRRUhm5I
	D1aRLwwvemkzINp8ZSBkV0RmYR2uCZ8+2aV3Gpa9dtcbJITSAGJVjF4kL0OTuI9H
	WxZ9IQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn89n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:41 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f016f59024so230594e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829520; x=1797434320; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpGHH45H4Wt6sZaRu1q7sI+qRE4bVSn0QGLckmBtdNQ=;
        b=aLrP9Az6vu2a4NAAxYedreuluOd6/WbTjJdDi70tbY3oMQsSGBI26uBhsx2Jlc80Wy
         ItMAz6kMCLYHVPHieJC6qpzLFUVt+j0pI84NYDJn8fMg5+J63LeBNvmlxS16oPNATB+q
         Mc1wzG0V7OdOJmRjRtdvrzdrWQn0GpebiUIHqFSGBmjACjUaj5Oe03nu8N+5IeLZB5nf
         Prsqim9pJZo3fsTMVjxVlkp7o7zNOxQ5xryo/6KL0pa42YhWly7qK4RZcn5fT/xxLXnz
         1dzfNTKHNvDSUW3KEBxNnfLlx9Ad/Kvd4fbXCw0s0GPr7msX7IZdiZqdmSO04zHltpYP
         YXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829520; x=1797434320;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IpGHH45H4Wt6sZaRu1q7sI+qRE4bVSn0QGLckmBtdNQ=;
        b=LB3s2TLuuwbW2bPJRefW7iP1UCThLPCQ2y6qkSoGwzQEcINzw8GaxtNzbaft0f5TKy
         gh2oEDbkY7R5oQKbKU3dE4gyak0ITmPVok5xy16TCWnk9x7QO5uDd14r0MVMMcMTTi9M
         l3LK4UW95DGkWQPUBwhX3zOfxfYuUmToZuV4uixQ7DzZTEGM2hcFXc+r8eUwGzSZPoko
         iImsj5NM63gLIaxei0PhTv7q4luIsolH6v9ja8uLbB+KqD7vs8L29nI3xVxMPA89E1SZ
         G5Hu5qPtHBElxUMMvrhENugKbr/gXxHsGymCL0Vs4fYWUwMoBCarINV4lsWedBP+5vET
         jdNg==
X-Gm-Message-State: AB4q+uGzLZUZgS/A5vCRes9iRTN1ZMBX2rtYxrYhjYe9jvtSSvY7fVS2
	0cGP0UhAAZBwSgjEBYbv7dQrl9LSsuHdIREtgXOdjVwOoTCYo6RfSM4AwV/Rrf4EGMOUjbB5I1z
	KMF1Cao/6XlGzqQvEKKNk56tRZfWbdFxzaPid1QGNp75a59ip9qcWChAq1JK9+by3
X-Gm-Gg: AZFdTZfb11DWqrY6q38DWUHbiAhqZCPaIRz29axDNMZ7kFvAmf620KZD0OpWOWzxqa0
	4HFYxiQSFu1bpf+GfEdBLSqcpFur7WLulabmpjATpDdYNzlyuSP3ctv8gbSWTUOyvKiKZ4yWzXA
	JQQdeFPgC3/Rq4zDh1GQbJz1es2jSH3AGTVA6QL07f3klMp7D9/OmopbBw4KgYY9zW5JApjfMot
	w7X21PtjMYZzoEHpaUDKMETzfHFJaFeJdsfcMV1BQA2bdj7hF+gU5AIUVoaPN5WVmAcKdvVpVfi
	Ccv7FbMIE3T+TxHDtvCvtHdRF9KVPwLK18RZRku7JC7kRJN20tAJ4AigeFj/Kw0Vnqtgrc5vh7U
	NClVR0AW28++UEv8WK6h6vosDLUdHO8aIYH4mm6WQwlx5tqI+4a/x7e+feNBev0t1aipmxgdtm3
	18WNeofbQ5SjH9C++1RhsNgv9AOWBBirukrAivccr3TiTxlXNaRsZvoAtRWxGl0q0=
X-Received: by 2002:a05:6122:208f:b0:5f0:3994:62e5 with SMTP id 71dfb90a1353d-5f0533235edmr1036718e0c.15.1796829520209;
        Wed, 09 Dec 2026 07:18:40 -0800 (PST)
X-Received: by 2002:a05:6122:208f:b0:5f0:3994:62e5 with SMTP id 71dfb90a1353d-5f0533235edmr1036705e0c.15.1796829519791;
        Wed, 09 Dec 2026 07:18:39 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:39 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:18 +0100
Subject: [PATCH libgpiod 08/38] tools: tests: add test cases for chip
 removal in gpioset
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
Message-Id: <20261209-gpio-tools-fixes-v1-8-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2OHHF4oUNtUoQjgKSQEVutfsL2AkT/FN/glAotIs6O0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE7Rk8LO48ptSrhHIul2s9s0cZX2DzmtJXsY
 ydfUY4E+dyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOwAKCRAFnS7L/zaE
 wzQkD/wNauiRn0Fw+QyG5gwBt1tkxbnXZ9C9Yz8/HDZerVCwEdFyOBYv8pKAGeTrQMEotirl0Wc
 lnS6w7VoDLfznQ2NwVkGRHFt8BYvP7I6KtBSTRCUtVFqy3M+DGDhBGZMkOWTJs7kSkswjswGsT/
 eHVcf7X7DqIjOQXgm9Jd8//KFNWs5vLR4pmfzyAjejxQrP6/DEezL8YzvD/KrZQiHAXa4NoorFw
 VlxALrHVoVJIJC5XQEKiPJsJDxXGb0nSAXKHdiujLUr6qPIvkJH/hwaL6BrrwtLRVTVAgHXpfKt
 Gfbg2PbkieakfXw/G0felQVDs91nOn2dTM9pRFRwN5HtCvWVNRJHYWIbj6KdtG1vUq6AG4Vm7jJ
 ezMFb9tQCTGbL13Aqvl69SixjNzuqfXPfvvhwyLtE2Phy5xnph12sNOuLpIzlyYMJsqLMvPV5HO
 ASIhWBEMrhFwPf6l34bM33QNyHnIGGEnvcZH/FjVGnMt1AQJRmFf6W6Vwd/Ur1PjsbIlKIyRjb4
 AbsAKvuVEJ/Trh9ptwHRDdsNCHkdKSe1MvWz6pDMX93bBpx4CIINN1+Kb4N4i2bgHN/EoC2SWSw
 EM1R2N+hHu/rbeCoJ2W/liUTsti9VeM8hmrwn4KIIC4BPJ//tOcNBBqmMp9RdbQYADN87CfdVA7
 80EHeFqI1ufZwuA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: _G5gQHKta6YHAO2K4O-pyfwbGiToQ8qf
X-Proofpoint-ORIG-GUID: _G5gQHKta6YHAO2K4O-pyfwbGiToQ8qf
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b197151 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=eWM1Fqkd6GleOqtNJzUA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX2EdYugUPdAHB
 AYCl61qhHVYfJxLX1dk1tXApHIPVkKAEt1sZKFprWeHa3jy1PZ/0QscZRAGnxAntw4WDuPau8ak
 hHdRw8qHVrZkZx6R6Gx79z5l/aro3RU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX1BMUsPklRkte
 Y5DTjZxQhHGNc++MwOi+6BVUIRUFcFwhHOVh2Mi84Gsi/0rL9tSYVIGTQw9Nmguy5reCybH0LWk
 2m8HubXnVzYBBQ4zB3bR1gjezieZ1xXizlNt1rQYmP2th9Ouc1aoOTZd7N7PzyeZTdzzHU3pNft
 5yVBbsq5Gkmr9YJBsxcd3xh80gFnrYCrG+v8NJHH9enZf8IMrKapal+rOvcBV+hzRtUkPBptyHR
 TL+iMjW8RzuPTA9kX8NnNtSW1EEldFfQQxhkWz13MtVIuiDC4FkAdhE011o2w8RFmc/oX1i+Ozn
 gWj6s/fqQkS4QS5l1ANJzjCqt4Zi7FPbmGDpV7f58EnsOE1L+N22DMpbBUi27LUevanyZjrpLZx
 /JJC8ydX3Gch4KSX0OZ9eQHbPE0xOpqD4dZ62eVygOEDoaPTwgo7gNfTz/PUqNIekLZTYZLGkWu
 G7dxBcCOzLtEmH+JQqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpioset exits with an error naming the chip when a chip
holding any of its requests is removed, both in the default and in the
toggle mode.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 321c4972a04f4c9f2bb017488cc1311914124b1a..5aec2ad043cd038aa2fbf7bc3153a35b7514a739 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -1517,6 +1517,43 @@ test_gpioset_with_lines_strictly_by_name() {
 	gpiosim_check_value sim0 6 0
 }
 
+test_gpioset_chip_removed() {
+	gpiosim_chip sim0 num_lines=8 line_name=1:foo
+	gpiosim_chip sim1 num_lines=8 line_name=3:bar
+
+	local sim1=${GPIOSIM_CHIP_NAME[sim1]}
+
+	# removing any of the chips, not only the first one, must be noticed
+	dut_run gpioset --banner foo=1 bar=1
+	dut_regex_match "Setting lines 'foo', and 'bar'..."
+
+	gpiosim_check_value sim0 1 1
+	gpiosim_check_value sim1 3 1
+
+	gpiosim_chip_disable sim1
+
+	dut_regex_match ".*chip '$sim1' was removed"
+	dut_wait
+
+	status_is 1
+}
+
+test_gpioset_toggle_chip_removed() {
+	gpiosim_chip sim0 num_lines=8 line_name=1:foo
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	dut_run gpioset --banner --toggle 100ms foo=1
+	dut_regex_match "Setting line 'foo'..."
+
+	gpiosim_chip_disable sim0
+
+	dut_regex_match ".*unable to set values on '$sim0': No such device"
+	dut_wait
+
+	status_is 1
+}
+
 test_gpioset_interactive_after_SIGTERM() {
 	gpiosim_chip sim0 num_lines=8 line_name=1:foo
 

-- 
2.47.3

