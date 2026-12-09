Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829524;
	b=hu0KY9WrPM8iTLLZcNC+VWlezueww9wVg/SNfOCbtqH1PL9pxBXYeTNDtUREveI5WDzU
	 VktzpJx2okysmNeWAzYJq22cqOO8xnJG5l8m4O9XjuwSkB2Qwt+2TV64z2uwQAmNXDtJF
	 +l6T2O7WKGfGHFNHmKQRflOCR41b2a0tTkO9lPAqT+KnGJMjMVC0wn5pbH/l8Iw2minUx
	 s5AXTTaFSUd0fMFkRazTuffEHmE3KLl9dUFCUxyE+4iMHWdfpLjHQ53NNXCG5WxpuLUcE
	 ppx8v+pQTYmoEC6PpZ1UfbppFJdG7oC4IBmUaLItJNFmj6M3J8jCh8jw9j9xYsxBFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gVFd5o8e/Opq123uWq0uUbo66LyCeYnxkXGRNwhfxts=;
	b=BJgvfSXprS1QzA9RdOC6If+78AjSkIbupAWuTIVpL9IePrc0IcW5yyjFz2p8xW9EzuKM
	 rQjSpejWbqL+fnhz7giG7WjyUquVFEWfQwxOjS9H6DKnRyOPWEXRWrF3enpFxNDpXXR2I
	 xp0rZ7LvEzbk9TWyaSWU7DL7kLGWD9MmLFT55w0II8SJNgBW9Pv3pNLvC9ASDQsoCpoym
	 d/PUaK3MCs00D1MEqR1hSLA+ZOdwZTyN5NZJ2hD5K/yPqJvTUyS0Eq+gWSbJ3Bu00f8yR
	 AYiqUAl3ZloOcIT80BIFyaBBoqNO005DMpcYp3oaQFOLyAmghAjCdA0WAqGNLUWR5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYxAcBnu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYXP8pPw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEA8606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCEA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYxAcBnu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYXP8pPw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmPC3088611
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gVFd5o8e/Opq123uWq0uUbo66LyCeYnxkXGRNwhfxts=; b=SYxAcBnu2Xtdudk5
	/BjaPbz2uiZGCHF81/Lz6pVCOvNsY2/5wBvLLsEYRmPJe+Z7jUa4oPdB7eTp+YGJ
	tSM5rCtEu6A9B/8/wvaBnbVBjyTvraNK6JGzpFZ7fEcvQY5BfSYtr+d8HBDHiqmM
	Z5YAArjY87HY73Zf4wdkV/N3cDNDg3o4jY2LO0GziVR+tvCqs2ehTNUg73QgeVNn
	hmBtu5QyCPVTJilzXIJSeWCxs3XZn8XTYT6Hd77ZySGldolPq1zB7MG7DcNh0TvW
	I7zSqdJxKReklqu/CqR4Hsxmp+GLyopliF8zslruD5l6Qdg5HqGZIJapzkxEf60g
	1D73qA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t8j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:42 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f039529bc2so573691e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829522; x=1797434322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVFd5o8e/Opq123uWq0uUbo66LyCeYnxkXGRNwhfxts=;
        b=eYXP8pPwMUccw0s+wPqG+UHw7t+Dh+HFvsoSkj30BfzXr96uSuPpwEXuy1L6CvkwMs
         r1XTiNJlvaKZ6Y/5UtERMQKk79G7XWfTGmZ768o2oVwo0wFrCo0NRbiZSGBsluwbpH+L
         jEbkbTkfYuUrB0Hbt9HlYJQAnBL/bz3YJ4wS/WbZThSfFeX85Uqi58pqq6U9NdFFFOEc
         Rkt7a1s+xNrND9mcaJRsudbujMfSdXYQSCWQ5vs+8/yEovJnKxgyme/ekdp/YTDvBpY+
         1uSKnYXJ06+TwiX1ycEMTGRg1zAEX2DXQX8NlQ84c0g4eHWddiQwSemeQfi+BTSMEaMN
         0x9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829522; x=1797434322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gVFd5o8e/Opq123uWq0uUbo66LyCeYnxkXGRNwhfxts=;
        b=CZKl8TVLIsEZ/ImAi7Zsz+hSsq3AmO6yV0kLLvD3gGhK91fUF63lXdUqlWDHzM9VJK
         jo9qCJuxlwuIBH67aLY8WNuK2+9+x/D0UQ/A2wOSIae/sTnTs6Z3FFV3spJU712TaxEK
         5pPr+ijlJYUhC9b5hnAA5jl04GhA4BZ324LKFclEbwSS/9ZfXqr8rgH4u8lamIs368V+
         jn4Yk9FBseypm/n3wEDUtF0RdmldiqaD6uzGDqe4orGQs3bLaGlteTbaCjuh0a7vqUXo
         UTJzcFU6PQ3kyGyCFLCXbkFMZ7cSNVJga/reAYsNC9AS8DVCSVuPKVhywaMgolhZ45Tt
         LN0A==
X-Gm-Message-State: AB4q+uHLAHrH2pQcHRhmRWjzmG/Ygiup6G60u7dAh0KK/bOpwPDhK7bc
	y5E0caYSCasHRlUSjolZ4yzZtYQHhn55EVSZA+CZA6FclTNrL4UI0WPaQZsw6GExj2UjJNPTvKw
	zYfXlR1+Vu+XqbEpNAHeDwnrrk8x0sNzYcewjngk+5fuUMsHQs2LQk+5fGWMFN8GH
X-Gm-Gg: AZFdTZedjaLG/TZFVxIUK+BNoritCWAa0nAsL+Mwv4LT/8NYE46lnM2L7ADE29sukIL
	9O92QaW8XclNVfC2UnLqGL5tdzTELXVV41NnfloFsyCb27rHRTF1D+uJldBIu579/YbIMNhglNs
	YdsjDxafKPoECEdDd/r6wpuHRx+qPaPdO6ABNocE94DBPjQ6twedH3MAbfXlhB0dWZHfYZDfBRB
	7jZaW9JKD7htqCfXCMfP1YPBUfGG1OT7IyaIDF/QrBo/oh2d6CmkcVOOjaeIj7qvVQmskxWrQ2Y
	728/Kaj0ln9JqNuEKuusQjXzobPQvIKYhmQ2aMAeieHdCdmbuZq87/ncSs/exa+qX6FuHy6B7lR
	issil+U08RzTUgCwCn3YPLaHTm0cAEzEoK+VDY3eHvyakIxC8JeALebUrJ8V8NjuqiLfW3Fyfx5
	wAMxkaABUBMhqkGInTX68YlqrAEZAgzCpu9Vr9OneLms9hm35/6pYzwPISPi0Q3L0=
X-Received: by 2002:a05:6122:8f8c:b0:5f0:4edf:9e9a with SMTP id 71dfb90a1353d-5f0532f7808mr1184088e0c.16.1796829521934;
        Wed, 09 Dec 2026 07:18:41 -0800 (PST)
X-Received: by 2002:a05:6122:8f8c:b0:5f0:4edf:9e9a with SMTP id 71dfb90a1353d-5f0532f7808mr1184055e0c.16.1796829521332;
        Wed, 09 Dec 2026 07:18:41 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:40 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:19 +0100
Subject: [PATCH libgpiod 09/38] tools: gpiotools: fix double free of shared
 line info objects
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
Message-Id: <20261209-gpio-tools-fixes-v1-9-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3023;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=6n4ZJxerZTwpwGA3Dy7Bz9ovyDXeE+6EbVNY8cRkBcA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE8jccJg1a2y1731WQ423+ZELcfprWsaJPjq
 ogC5ViIi7GJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPAAKCRAFnS7L/zaE
 w5ezD/9KKvNMYvkVS/v4A5RyGWIywLMWXWT7p5ee2KMRDIO7RFVmt6ce/dAi7ztMqyD/N8rRIXD
 sCH9L+hQip8a4osRs1ngMDEGf4qKA0RoWY57GZKz3CwMGwZt+LD3rKSiqAlADE+NJ3miD+xVvWJ
 gR8ocWXN2LBeO/ebIq3R4w2dTeIVHsNGqqcHjBCwZpMBA2epxfmYuUljQikpxiay/K2FH8nksPz
 4iJVQ4z2+8GoLJcYM4Ahd2bT6Jmo9QvTHzwj2HBoM3v94UeDHV1pnrCWXhHNJa5HXT5Ympvq0Ag
 qEwHQRnb2Lnw0H4vLZ/D59h7HX1WQczHUVK3Pd+fAAJV5DQVifsDH3NZBIEcEa6BAQAR9Tb8/Mf
 PRTEiehZp9pTzlEJm1Wmj4jpybpnr7DuMfAoAC4skk+x/whNiI27AOkCLscI6dJxO1v3xXeidWz
 O0BPc3uqOMa3bN1frQOF9iWBQuRDn3vYrs7hzepbZWQNqdzYUomLCuve2NrsdxLUJ8B0UwzGaD/
 Bmc3JQ23Rx5g6jliTsDGGVsEFmbSLOWLiCh3rNqJx9Q60UVGqYbz/7iVNW2u17bPHE/0tI3mzZY
 Rh3LBJcJRkV8gu+FHBdpRGmB7YQDsEZ9LdIZMh7Dnt02rlj/jJSCP7F2+evKDbqGeNCz5VrImTV
 1XJD2fXGEoHuc5Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: BkohcAfxEyjbjjPy03pnyyjQ686ne3UM
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b197152 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=qCSZJ4tX5l4pwU9EFVYA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX4ZZ95KwvZ9Sb
 tkAQad7i9U6i3StAnUtwZIQ98fHnGmdFHOzE59dusZkQsny2yNuTy2NZq1/WseGbPyh4O5bee0D
 rXuDzAjNqJeI/PD2gPLQ9xG3y3uPoG8=
X-Proofpoint-ORIG-GUID: BkohcAfxEyjbjjPy03pnyyjQ686ne3UM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzonkwbHvEsHY
 UpK6Hw9BPpXQv8l3BZEPwrBLnCLGwSLQVQdtaXVyPbeZyOaSqFZCCGJZiFlbb3q5+wT8+MxYkJM
 D7//PCdOf9XItkGCLPqOAgnhVsBQi9TLomTV5yB87SJCplrfLyWKRbfB4z0NvEgsG94d3HaAr7V
 fqeXKgP1zep8qQTz90MrmEKksZlARHgA1zKj7x1IkZ81HKchbUQpMyzESTGBLgrwJf4iU1E30Tz
 sB1S+ZvHyL/D+G14RSoNF3Rj22F+xUboh8sMBIqeKNRhCX/SEKFn1BDFhw3woBkAtl+6sdT3qKa
 39/ReaA+kYRKlbIHb7pLIB8IaCBPlxCbmSuGaSF6YU8h5VOnrJlMVSWObISfXjG43RIV2tUaPYa
 zAXzOStTi/fKCkMgBH26wIJydu6DQgCnjbZM0s8PasdxH8ZJNRnDmv4ZdHyQvhuxwXXOd9f9KjT
 m/l7Zp5g0NT+LDco++g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

If several identifiers resolve to the same GPIO line, for example the
same name given twice or an offset and the name of the line at that
offset, gpiotools_resolve_lines() stores the same line info object in
all of them and gpiotools_free_line_resolver() then frees it more than
once.

In strict mode, resolve_line() also returns false when it finds a
duplicated name, even if another line already claimed the info during
the same call. The caller then frees the info while the resolver still
references it, and freeing the resolver later frees it again.

The tools die when they see such lines before ever freeing the
resolver, but libgpiotools is a public library and its other users are
not protected that way.

Keep scanning the lines after marking one as not unique and return
whether any of them claimed the info. When freeing the resolver, free
each line info object only once.

Fixes: 78fd3f3b62f4 ("tools: provide the libgpiotools shared library")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiotools.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/tools/gpiotools.c b/tools/gpiotools.c
index dda36da888b94098231e977380aa38af2aa5069c..e8f77c9bec411ac8c07b8ea1f64ea31ff28e88c5 100644
--- a/tools/gpiotools.c
+++ b/tools/gpiotools.c
@@ -211,7 +211,11 @@ GT_API bool gpiotools_resolve_done(struct gpiotools_line_resolver *resolver)
 /*
  * Try to match a single line_info against all requested lines in the resolver.
  * Returns true if the info was claimed by at least one line, false otherwise.
- * On strict-mode uniqueness violation sets errno to EEXIST and returns false.
+ * In strict mode, lines whose name is found on more than one line are marked
+ * as not unique.
+ *
+ * The same info may be claimed by more than one line if they all refer to the
+ * same GPIO line.
  */
 static bool resolve_line(struct gpiotools_line_resolver *resolver,
 			 struct gpiod_line_info *info, int chip_num)
@@ -242,7 +246,7 @@ static bool resolve_line(struct gpiotools_line_resolver *resolver,
 		if (name && strcmp(line->id, name) == 0) {
 			if (resolver->strict && line->resolved) {
 				line->not_unique = true;
-				return false;
+				continue;
 			}
 
 			line->offset = offset;
@@ -357,13 +361,21 @@ err_free_paths:
 
 GT_API void gpiotools_free_line_resolver(struct gpiotools_line_resolver *resolver)
 {
-	int i;
+	int i, j;
 
 	if (!resolver)
 		return;
 
-	for (i = 0; i < resolver->num_lines; i++)
-		gpiod_line_info_free(resolver->lines[i].info);
+	for (i = 0; i < resolver->num_lines; i++) {
+		/* Lines referring to the same GPIO line share the info. */
+		for (j = 0; j < i; j++) {
+			if (resolver->lines[j].info == resolver->lines[i].info)
+				break;
+		}
+
+		if (j == i)
+			gpiod_line_info_free(resolver->lines[i].info);
+	}
 
 	for (i = 0; i < resolver->num_chips; i++) {
 		gpiod_chip_info_free(resolver->chips[i].info);

-- 
2.47.3

