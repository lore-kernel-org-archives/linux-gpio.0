Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141002;
	b=c/pj8L7AzamNbBqMaJ6DdwyWFuGozay1Jb8fKGJ0R9bBex12dfbfUOlm2EADNIFmDqal
	 r9W5nhNVq3dQPRpD1OXXTOPauZ69UwtqJ59SxdDClJUlBcbQ2B93BTq/FLBJ87SQPXhT8
	 La0t/KBpG9WEL9tjGlJCD6KPp2vyKX4Z22vZwhTPhsVAYv5mBlueqfiqfhUe7Qp8JU58p
	 MQhm71GFq4VkASnfII5PR+0aPjwVy+wgkhaaXmerOY2x9nsFiUxCNDBSx3tYRv0QD+yhM
	 kZdRi3MuzhMZk8E2CEy4hE5fuvWQNlTStCrMjl534Fg/QPnquYrdSN/V50WepuIcSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VsBy673ZDgnsIAgcrrSaUSJ+DhY6NVjOBvxdFnmZhck=;
	b=L0MG+e9QaKnNRvIrBq+cxBSeno7lgEK91WUPnMH3M39hOqAxNtSQj+X5SNNPSKM1wiVt
	 3T/W8LTZnq9DI7cmMKsUdGV+EGdrs6cMR53QOQbKVxRqyMqpIAGiTEwqschDjBCrj+5Jz
	 HkjQD7xLmh5HpqB3Lao0Xuzo1qrzcv9YANv0wAclbXQJW9VuSljAJfhvqjuAbZTWCnqXw
	 5uSmdoTxCn7Iztx5x+pPX5QriaUBkiuqI+Ce5YxnUTjVoVMQlS0u8sX2jIgXqTEDQT+d4
	 1jEoNN1L926MChso6Fm2NkCmm61K2Q8R0Kc4Vfhq4VWF3oop2fWrEbBFIYDQ0bAkRKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWNkHarv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxQYhSsx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7517606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 16:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7517606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWNkHarv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxQYhSsx
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6o131575287
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 16:03:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VsBy673ZDgnsIAgcrrSaUSJ+DhY6NVjOBvxdFnmZhck=; b=SWNkHarvk0xGfhGf
	HHu8fhKpGUP8FGHgerR2pRl2+ewxBh9Lx8XR0zMz5e7NVsf7O2MjLS45vWu4bjyo
	vULOZ1Yev8sNq+G7+pR0ADPsVuK5SEmepgiQxKPwd6W0bMvjjODYNE90cFR733Ow
	9UVKHhDzks2CwqyNE9M3wpskpqVVqWYPqFlBM/9H+gE8q9TXn/0OuRm7qOAFKrCn
	KbogYuWRzGZka3IlnM4a8t/o1/WpUsPxmEoF1FwxxstIw19OVtGi18SDnTm+cVrr
	ojVnelQFHnucfriHaI/uNCj/wNT2I22zpZtIFj/U/b/WTc1Jb5QrdkkYTxKaqbjZ
	s/Kjuw==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa2294a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 16:03:19 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8626dd59f73so10994633a34.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 08:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140999; x=1796745799; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsBy673ZDgnsIAgcrrSaUSJ+DhY6NVjOBvxdFnmZhck=;
        b=NxQYhSsxss9xlIuW2DD7vtRY/Plx4bkR7MclN9Bde00ZNxNsxnE5iVKtpQnwbw8gyp
         7WKgOwgYT7bFOsSvTia83GcsfUmOoAPQnS5LHErlIJe0Wip3JjjpAm0f0gvWth20ALyQ
         VmnmPCfo/JnqsBdQLime6gjUYHpFm+4m+zf8tbv5Q8CMmY/+2d/J15teRAYUDpU6GOIR
         etOZbAMhbt7m17iPo/LVdu/ky5G7OJsai1OrXenRPgRP2xGVT27mZuUMD99jVB39UQnq
         z+TRcIIpeEK8hVHnJex5yMs7+YKLCOoTgcYxy9rM7wRxZiyiqjGi1ezky40xmIn7gBN3
         Z2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140999; x=1796745799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VsBy673ZDgnsIAgcrrSaUSJ+DhY6NVjOBvxdFnmZhck=;
        b=JQCK91Gi4XsF1+7oJc3IibIR+VSDLgfeUTddMnJ3Ciyv/5wtLkVGVYWjG8UShkJL8B
         XyUAYNBQDgFgAG3AWrkY8yJ/Q1RVc8SSWWRI8pNCHcv/ppIbdoJWTvtDpL2h6iENXzKw
         qD9E74giDZyCamUQgfIMzn4cKKRo8GopYPJiq2G/L8pk3NN57KfCO9McH7WWDAFdSaBR
         VjnsFJtpnoG0a9Hbdc8/MNo7W0ZGQUreEQ8hlGJRt9R8b7elExQKXwHhEWAWjrhQKoL+
         psQ3E4yk4zegPK6QpQJCmah19Q8rVobVSGkKV1uO1dq+sE1WxUiT/ukhGLe+PuZ3AzcZ
         qZzA==
X-Gm-Message-State: APuU4Z/8B6EowNWQ2RSI9M6TID5CE9S0S1Hs/UskMYUTCYZ6i+NdM6Uv
	LNOAELpEWvyzjjtR411BgWjmO6hk+TK6kbC7Ywp1nsIkZjnlaFRHH6StSENfj/LftHWJ7ArKVka
	97f8+/zV/EyqRsCPZMNOtg1co/catpGNlNHuqd+I8H2jqhoeCO8vMkl2RBcxJKu9T
X-Gm-Gg: AZFdTZfNkKlw55gsJfqvBx/PMQhTOBOSqIQZmznQ6E3G5SEzB7G0b1iirUCzp4ZuAoP
	O2q/oRU2DQ4EG0tQP+EXRMpBDyA5AnY1jjnjNLY2g8OvQVi1SrLBdSAZv8740Br3szxQg2w42WG
	aWXvASM8yf52baZ/54Vx00bK2uDYhfVX7A8iycZ1gCwVlyncD9twjfhTbjjryHAdQrbWQ/L6Fwx
	eLmKtFnDRYHfbRCAw5qqGnmKXwFz40WAKyRQit7pmRI23NEYmlkOrNsPnUNIg4JjfUVCYVvUEoR
	4bkLWTjG9TPZDFAIur8ofh+hUZ3a3QT4JMtPK+4/lS6o7NxpVdXnIIgKw471PjwxO8bxd5gw+yS
	Pd12SufcAWelHaVUAk7pEujabuytWEbTfmU+Bb2q7FAc44pwzxmhC3+Kys5s/iW8bjY88bV3dSL
	L1wxwRItfx6ECH0MDTTminDtvHnJY6O9tkQ4tYOuUGQNNH4mtmAfFxRQhgWh427zE=
X-Received: by 2002:a05:6820:2204:b0:71a:fe3f:82d9 with SMTP id 006d021491bc7-71b395abea7mr32366371eaf.84.1796140998717;
        Tue, 01 Dec 2026 08:03:18 -0800 (PST)
X-Received: by 2002:a05:6820:2204:b0:71a:fe3f:82d9 with SMTP id 006d021491bc7-71b395abea7mr32366274eaf.84.1796140998101;
        Tue, 01 Dec 2026 08:03:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm68163833f8f.17.2026.12.01.08.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:03:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:03:08 +0100
Subject: [PATCH libgpiod v3 1/6] tools: factor out line value parsing into
 tools-common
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
Message-Id: <20261201-gpioctl-v3-1-569754d2229d@oss.qualcomm.com>
References: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
In-Reply-To: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6861;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ytxrOiUpDJ0/vZL/OHAM56CY0CNnQTsnQKJ42yu+mn4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDu/BYaJYEu1v/NSAH2YoAlNh+oqhlpeQ5tg36
 2ZmYhWyYZiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7vwQAKCRAFnS7L/zaE
 wxFkD/99x5colMR17ZbLQvL/poyQB+6AmF3OG31UraoeuaBxyx02dK35Am+A90wDwDQtkugAt+0
 kQVQ7Zlf5zTH4opil0E513uu1aRW+Dz/APAqiChEcD/B4M7c7FpI8X2AzQ2zpKBLDDY3XYqvaq+
 /Zokd67EcXAzVA/ac4VfH14LrEgADFdaNrSw5M0OauQCsrGfN2zBv7tvlGK/A3YZPKvEHScAXVb
 88rQdnqntg8Pir0NUordOv3CxhJJJJSQjIHmGqSeCYZuZ/hErIXFOxaheSpHXK4+jgTF7Mr2aZj
 tVhJBO8gbkidDq2MgMemNiI1QVMxpPwWwoAxrZk2gV7Sep3af4kRfjaTCqt8ER6yzG0xKeUwOZ+
 QvhEw7bIATePDmEyPqWA5o4STXgSJEoKFODCRWQyvdImfD8LTsFxhhJLczm3tltAp64MT0SEnRn
 J/VZXvoExKwopLVuscuFVtjDp/BJON4vo7Sz3CgaRm+ZgIg4tMvSohKBIKmp1qN+PT0kLUXeT39
 RfO6uA61ciiFmlLoBqLISndVjGBfzIQhxb8+lqfek0WopKZ9+0MH9jZqgqJF1OBRHvfK7LSMgrj
 dQ6/sDehxHz/pBRVbq3/VsmqXiFcO+L2DfriI8H5+pWLL8VIsVhjQhScHzpifVde+I+jy2+XVu6
 KQUgw2scKz0472Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eefc7 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZhFfK3qdfChj_4INEGoA:9 a=QEXdDO2ut3YA:10
 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-GUID: lmpF3xapOZr6Xn5wMgNjUs6NQqcM4Ds4
X-Proofpoint-ORIG-GUID: lmpF3xapOZr6Xn5wMgNjUs6NQqcM4Ds4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX097Hh0+tuTfl
 DhRiE/UFhx2tUzpTbMgET8TkbGpIEcu0THbWte924tIygg92Wa14ycnkGPEL//695cb29RkVFvm
 VFjGdQ6xKIm8RQoCfDwk5TskBWThNTc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX96ShqBw0/71C
 hJAfu7SEV1BxnfkaoevaXAwGmphXX3zqPlBJjV3rL9gFzXRiFbJQCvYcpqh2kqLlSPq57lG/znJ
 wEb4FZRKlTijDo0HiXolqt38nGS1ICZKWLD/MQtjj+DBq8NqyDoJzjjQVXr/1Wl4wtJ+zWTTXCO
 R/MY0LffcgrbiSD5JDkwAmU2W9sLoi4aWIHX0PRReAnJvyx+EL639EoHEyufBNHwv+F2pyGQ706
 Dle/OiC8pBgcRTqjue4GflOWp1mGf/3jh2bXdj/+i1jGEBLfFsxgeBeWjufGIiefSHwMJz4oPWh
 oOJMhQDsyD5IcpuOsBuYKdEZbfKvyGzSHCfry5r1vM3/Bk1u+fuKXg2vzIsmEuHhQILUMx5jn+P
 u8oALkWVWgoLvNHUuhA8BM5BIuhPL9MZkVMIBeb554PeAvpC8QDy5gRotvBtfqCO6JldeQWF5qS
 k9Cv8Kl+ZDeoUL9ztxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

Move functions for parsing of line value arguments to tools-common so
that both gpioset and the upcoming gpioctl can share them.

Acked-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioset.c      | 89 -----------------------------------------------
 tools/tools-common.c | 98 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tools/tools-common.h |  5 +++
 3 files changed, 103 insertions(+), 89 deletions(-)

diff --git a/tools/gpioset.c b/tools/gpioset.c
index fce4a7de222f93121c99843a761c5308e021343a..87055b2e3ba36f1b5f788c21671514aab9f50152 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -227,95 +227,6 @@ static int parse_config(int argc, char **argv, struct config *cfg)
 	return optind;
 }
 
-static enum gpiod_line_value parse_value(const char *option)
-{
-	if (strcmp(option, "0") == 0)
-		return GPIOD_LINE_VALUE_INACTIVE;
-	if (strcmp(option, "1") == 0)
-		return GPIOD_LINE_VALUE_ACTIVE;
-	if (strcmp(option, "inactive") == 0)
-		return GPIOD_LINE_VALUE_INACTIVE;
-	if (strcmp(option, "active") == 0)
-		return GPIOD_LINE_VALUE_ACTIVE;
-	if (strcmp(option, "off") == 0)
-		return GPIOD_LINE_VALUE_INACTIVE;
-	if (strcmp(option, "on") == 0)
-		return GPIOD_LINE_VALUE_ACTIVE;
-	if (strcmp(option, "false") == 0)
-		return GPIOD_LINE_VALUE_INACTIVE;
-	if (strcmp(option, "true") == 0)
-		return GPIOD_LINE_VALUE_ACTIVE;
-
-	return GPIOD_LINE_VALUE_ERROR;
-}
-
-/*
- * Parse line id and values from lvs into lines and values.
- *
- * Accepted forms:
- *     'line=value'
- *     '"line"=value'
- *
- * If line id is quoted then it is returned unquoted.
- */
-static bool parse_line_values(int num_lines, char **lvs, char **lines,
-			      enum gpiod_line_value *values, bool interactive)
-{
-	char *value, *line;
-	int i;
-
-	for (i = 0; i < num_lines; i++) {
-		line = lvs[i];
-
-		if (*line != '"') {
-			value = strchr(line, '=');
-		} else {
-			line++;
-			value = strstr(line, "\"=");
-			if (value) {
-				*value = '\0';
-				value++;
-			}
-		}
-
-		if (!value) {
-			if (interactive)
-				printf("invalid line value: '%s'\n", lvs[i]);
-			else
-				print_error("invalid line value: '%s'", lvs[i]);
-
-			return false;
-		}
-
-		*value = '\0';
-		value++;
-		values[i] = parse_value(value);
-
-		if (values[i] == GPIOD_LINE_VALUE_ERROR) {
-			if (interactive)
-				printf("invalid line value: '%s'\n", value);
-			else
-				print_error("invalid line value: '%s'", value);
-
-			return false;
-		}
-
-		lines[i] = line;
-	}
-
-	return true;
-}
-
-/*
- * Parse line id and values from lvs into lines and values, or die trying.
- */
-static void parse_line_values_or_die(int num_lines, char **lvs, char **lines,
-				     enum gpiod_line_value *values)
-{
-	if (!parse_line_values(num_lines, lvs, lines, values, false))
-		exit(EXIT_FAILURE);
-}
-
 static void print_banner(int num_lines, char **lines)
 {
 	int i;
diff --git a/tools/tools-common.c b/tools/tools-common.c
index 4482ea5d6a4c6ef3cad3af2fb960d230e1a542a0..4a61ec672576a19a67b909603c83019fc2b9885e 100644
--- a/tools/tools-common.c
+++ b/tools/tools-common.c
@@ -115,6 +115,104 @@ int parse_bias_or_die(const char *option)
 	return GPIOD_LINE_BIAS_DISABLED;
 }
 
+static int parse_line_value(const char *option)
+{
+	if (strcmp(option, "0") == 0 || strcmp(option, "inactive") == 0 ||
+	    strcmp(option, "off") == 0 || strcmp(option, "false") == 0)
+		return GPIOD_LINE_VALUE_INACTIVE;
+	if (strcmp(option, "1") == 0 || strcmp(option, "active") == 0 ||
+	    strcmp(option, "on") == 0 || strcmp(option, "true") == 0)
+		return GPIOD_LINE_VALUE_ACTIVE;
+
+	return GPIOD_LINE_VALUE_ERROR;
+}
+
+int parse_line_value_or_die(const char *option)
+{
+	int val = parse_line_value(option);
+
+	if (val == GPIOD_LINE_VALUE_ERROR)
+		die("invalid line value: '%s'", option);
+
+	return val;
+}
+
+/*
+ * Parse line id and value pairs from lvs into lines and values.
+ *
+ * Accepted forms:
+ *     'line=value'
+ *     '"line"=value'
+ *
+ * If line id is quoted it is returned unquoted. A quoted id may contain '=' and
+ * '"=' as the value is always the part after the last '"='.
+ *
+ * The strings in lvs are modified in place: the separator is replaced with a
+ * NUL byte and lines point into them.
+ *
+ * Errors are reported on stdout without the program name prefix in
+ * interactive mode and on stderr otherwise.
+ */
+bool parse_line_values(int num_lines, char **lvs, char **lines,
+		       enum gpiod_line_value *values, bool interactive)
+{
+	char *value, *line;
+	bool quoted;
+	int i;
+
+	for (i = 0; i < num_lines; i++) {
+		line = lvs[i];
+		quoted = *line == '"';
+
+		if (!quoted) {
+			value = strchr(line, '=');
+		} else {
+			line++;
+			value = strrchr(line, '=');
+			if (value && value > line && *(value - 1) == '"')
+				value--;
+			else
+				value = NULL;
+		}
+
+		/* No separator or no line id in front of it. */
+		if (!value || value == line) {
+			if (interactive)
+				printf("invalid line value: '%s'\n", lvs[i]);
+			else
+				print_error("invalid line value: '%s'", lvs[i]);
+			return false;
+		}
+
+		*value = '\0';
+		value++;
+
+		/* Skip the '=' after the closing quote. */
+		if (quoted)
+			value++;
+		values[i] = parse_line_value(value);
+
+		if (values[i] == GPIOD_LINE_VALUE_ERROR) {
+			if (interactive)
+				printf("invalid line value: '%s'\n", value);
+			else
+				print_error("invalid line value: '%s'", value);
+			return false;
+		}
+
+		lines[i] = line;
+	}
+
+	return true;
+}
+
+void parse_line_values_or_die(int num_lines, char **lvs, char **lines,
+			      enum gpiod_line_value *values)
+{
+	if (!parse_line_values(num_lines, lvs, lines, values, false))
+		exit(EXIT_FAILURE);
+}
+
 long long parse_period(const char *option)
 {
 	unsigned long long p, m = 0;
diff --git a/tools/tools-common.h b/tools/tools-common.h
index 85ee765255bbba991cd2e1fbe6b727a9e998d47e..cd07530b8842be005a5875d347040f88e86a9bf1 100644
--- a/tools/tools-common.h
+++ b/tools/tools-common.h
@@ -35,6 +35,11 @@ void die_oom(void) NORETURN;
 void die_perror(const char *fmt, ...) NORETURN PRINTF(1, 2);
 void print_version(void);
 int parse_bias_or_die(const char *option);
+int parse_line_value_or_die(const char *option);
+bool parse_line_values(int num_lines, char **lvs, char **lines,
+		       enum gpiod_line_value *values, bool interactive);
+void parse_line_values_or_die(int num_lines, char **lvs, char **lines,
+			      enum gpiod_line_value *values);
 long long parse_period(const char *option);
 unsigned long long parse_period_or_die(const char *option);
 void sleep_us(unsigned long long period);

-- 
2.47.3

