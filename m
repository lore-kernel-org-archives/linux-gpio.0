Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829579;
	b=1qFJek40IOlZKCqvjvY9FYrpNYcKJjX5u8dWpm0ramrus8RIE4nhLicwzwV7QAIiAFGk
	 NElMeGyDxmNuRSaw9jfu7RHmemPxdT7/AOJ5/q1zz/2Im6Rj1UHrQxNyIBTbF6b+n2eup
	 XQ+CL+wc6BmXkTAMtVcI0jalwW9idsokXtY+TJ/moimHPcr6qls7SJmGF5sakaT3Ln/i7
	 EnxBebl7zc6GKGoHZmdy8Zrq1zaeH0qVXr+b7Vb2AczujPO+gn5afa1P39r3jQxZ/LwjH
	 36m1jeSF1bQZRPEFU2IEa/PYAVwQQ8pmROIAuW4YLhSYgJ9RJ8G484mll0wbTM0jjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZjBKwM/LrTI1Z0kQJMQ5nhK7eYMBYr+QOK9hCDl9jbw=;
	b=kxcM/OCAkfpHZhmUiWKf5Pzc1Y902D+KnrnBoXjVqBHTN/7QP4cUyqqc3UIj65TQHBCo
	 3Jq3FFpGu9ILBHcZxDUOAHlqhEskKRPNRGtTeovlubRhq47U4WIkC98wuwvSgZNWD3R9W
	 n/7G47LBuD2/NkHPdN5SniAlih1o7u+YyvsASYEVHMZUL5Ga/QjWN+2F5eosna6TZFstq
	 btoWb6mMpb1NP8DFWoPvqYWi5L1ntygng95x9RL0CIOda1yFRwrUke4Xj6vWSkRsqz4+y
	 EUF8NE3Q1tGCn5GKz6yNmSy/2iqV3pw3wOJT51kgF8+c39A30hOQCtD31aaqNEJ+qow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YlElz0m3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="J/onoAuP";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C03606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C03606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YlElz0m3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J/onoAuP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSMm3665755
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZjBKwM/LrTI1Z0kQJMQ5nhK7eYMBYr+QOK9hCDl9jbw=; b=YlElz0m3jBawZT6x
	m132q9lZLAX8nDgxDHbiQ39OYCkxcf/Fq3OqWhruGtNCKjqBxQVewv888qUHd0Lc
	4aq9uYAu+FnaLdDc64EUDCEk9VjHXQWlxlbAOASVbh1HVDQINpzBigdKN6h5sPYH
	HMQqLxi9POgP55qlYx8Q4J13xbqu/Ri71g20MbuMHWG7gc0s++QoIUqHyymAj+WP
	28lINt9xlvmYt/BWRey0Kt+q7Fq6nJiU4nvETLy3a18cJAeIJdzSPDaEGLlowpHU
	QNA6rHwUwAUERUypKPRdUuPYCZXwBrbAoohF+XVavGFmDNsiY14GG01n1A1HKr+f
	SRuu9A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aba34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:37 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f040f23d0dso360084e0c.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829557; x=1797434357; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjBKwM/LrTI1Z0kQJMQ5nhK7eYMBYr+QOK9hCDl9jbw=;
        b=J/onoAuPZTxsI1JwQq0Y+sjOF4OfXFRdJZbgbnhJ040oP/q78QBCwsbd95H8Z2ZP+5
         2bbwQAjLioe+myNGj3PClLpXHBQcSdC+EYS2HEipFJTq5TtymwcK4bZG6ci1MgOG0XZN
         wrbOAGUrQvRsaqPAeDxYAMMHPerytJIwWHxooX8ZyK+VNqB9zZn0WlZ60z000vECsI9x
         2MubCy5WHGKfTjIAaPMHPqlf3ClEtUagPyBWwmz9W25/WSxeUc1btWFoy640q5cOQHqY
         GbXO+lBYKqDnP6ikK1Es0Pvo3fNnL8UEjCOmZ91eZr+2ZBv+uSzHI89ofK4X0WPFQ4Im
         NPCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829557; x=1797434357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjBKwM/LrTI1Z0kQJMQ5nhK7eYMBYr+QOK9hCDl9jbw=;
        b=ZR4vutVSRdIcuMgNviOD7SxDxKsvy16v1oz0EE8z4wHwD12I7DH/g59712M6cKb0Kt
         67cQT+OFw/3P0ODQ4vP0RbvDj544xLsL/91gIQUTmTzOrdD3eah3lM9a18YKPIcOr0UT
         lt05021X6oy8WAm4+kCm1255PEifMdQ0fTimOvYMvSvHb6uXBWCxhjerJb2ASxNY0QRG
         roEhNTOsoJME5uqtdSbi9ddTr74k/0m4rAZU8Cisy7H3ni0fFXYZNoEa8F6yC21ZL6z0
         F7JeLdVRrpN6VxzAde5Pu7g02PCr4tedEsg1/O9EU0pi77pOb6Q88BRCZDaSP+35e+PJ
         CMNA==
X-Gm-Message-State: AB4q+uHXDbujN6OMCoz5zVx0bjZvA+r7BRbnchFo0NC0L12EP1RQFMZq
	jb/14gczrDRxM1nSlhbJ/l7ZqPAVITZn/bDrfL9o5z/B2PLHsfyf5VvTA6ybhYZ6u1Ge01jG/Up
	Ze++l91EV3dg1/NZ8Bg6YukXF+ORqEtmU7LTQvoW5IT6nzmA0UAUmBXLzRcMvCT20
X-Gm-Gg: AZFdTZc1mfZRyliNSMXVP2VRGAuRTzzOKBI5lZtYjwDqKKctdnjuSt/y7EmBLZQA5rW
	W//1IlqR3vcxQh6CtLAEd+eMDsP/r8e9InxuH683ZjUz4YUB5XOLRdwj0LjjbvVads7/wYTY5Zs
	bkeqYewo/I5EpBxX0UyAG5EqouTZi4alK1u+FAOLVcFn0UKwragJVRXdjBTYclTVVex6dgrrf4b
	Jl/qLBbcyM8SphuC0WM9ZRDth/TkLkRUJ7tYOjyoGram0qZhqurR9sPoEaEYSxL00dTg7/B7MS8
	NClqYunDTc5p8XWgiogMsEQ3G4swdE7OXec9qHmoR9DQJ/YphFqy0AT72P1aRQ7BtH2sryriXO0
	fCS43mjwsaeT9ZGizsjPKAxUeUjSwE0QtditGHermF3rFTeCHJUanMUK8lnRqP3P8KIuNOmOxeq
	KJm8dkyQAu8tOqo98YH5R0YyDYd8lNJ4LD2RstxGXKlQZ2EzSKq+hpI7Z9DTG/9Zc=
X-Received: by 2002:a05:6122:8f8b:b0:5ea:b1f5:a657 with SMTP id 71dfb90a1353d-5f053252ec7mr913724e0c.7.1796829557133;
        Wed, 09 Dec 2026 07:19:17 -0800 (PST)
X-Received: by 2002:a05:6122:8f8b:b0:5ea:b1f5:a657 with SMTP id 71dfb90a1353d-5f053252ec7mr913690e0c.7.1796829556616;
        Wed, 09 Dec 2026 07:19:16 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:39 +0100
Subject: [PATCH libgpiod 29/38] tools: gpioget: reject --as-is combined
 with --bias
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
Message-Id: <20261209-gpio-tools-fixes-v1-29-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1166;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=fnjq1s0H6lkMJ1aAG2z9bDZI8E26II8UPeqih0yZn68=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE+6pthcfi+szO/rMDqNi8Rb4wZAuDt14ux1
 kNLRIsMT7GJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPgAKCRAFnS7L/zaE
 w06mD/970rjSiyp7hXcG4oYhHlo2VJjPSeve0Xrx//utXLEx4LP63TrlNKIsfoGS35KnXwxE551
 JfK2cKFc1qRpsZbqC5mQZ+Ay/pd0JN4SBmBI6YlT+uv/+9yyA92hnG86suN/TGO/fYRyLcRWVAi
 LEPXJdcsIZh2m3kUMpJyGqMsOsMVVt6XsXGyaqghPE8JK+tUmN78fD8AYtHW6YkVidWtc3MJePQ
 0DtZazfylttK74IkJF/a7yYVy3FltfzOKKx1yylbFob+fT8aH6NkupRGAZ6h/99n0rUAST3ZKbH
 26IznITR+0D4cLr5yNUVkP+ZkpKxNfye34jlauYtus5Om43ZYDj3IbJfwKQQAl2IMCbtzmV+g18
 hbWy/XaT/4ViZpIGO4gqdMefiKFihVruQ/9hlciONwlMxnDXiH9QbFmVT3JBBMjB4zG2Tkl+5aa
 SVeS+ipavmSvGdubxR23nz2W8bz2lJwr/rWqG3cbVdDMG2Hn0RBAfS1zCkP1Inu7O5mGWvO1nCR
 9eULabmEF1mAhKfWeVBm//W3erhPflovbeSQyVEI/ShGCnMzziR533ztZprJSx2ABjxMb6NycRA
 rXVx+Lzf3RU/0O4790a1SpHJh2nyG0rLxPWlftZgb5XSypbkqGnz3TYsjqfUcAMRjh1GaSAGUEe
 J6oqSwyanEPOzGA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197189 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=UVCGRbgzx2jqHIElDukA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: yU2EzaQOrz_7lQpe_DHlpT8kEq0_tR46
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX23HRqNPktO2q
 YgEGUFIlibhk3bBpLAtcVt4kiRLLEIaYhbUZuQ7OTpoKCeyEOd7urQlsfEq86qUUXPCV48cajYT
 tTrwGUCVo7b/isEv3dp770zvwPVujVVswmcd8pgyfgPoz2N4HgfXDIASzkxPPREIVN4bxHFLOWv
 LMnrfe5WaE2mPwm/EnnhyIHkIyMCEML3qFHuqubv52YnJZz/xGMTtR+tHsuMc1xnpdCpAGC8C/7
 JcUp81KxDRxV9t7rHmF0iQcVqSIpb1dztGSjPKZ0isnSIBOYuwsATjIc6YW77jKPipz1P5lpepm
 7mga+wJioEGA3k58g7rlQdXwpS5q7pn35yRZNqrvHMoUQ1bvx9d4gCvGmabSYeS2babDXT/hmMz
 4gVjj/ZK+GxGlYb0j86WFYPyto3tBY5/kgkqMGpEKxFmVLi29SF3oEtrGVeGs3OgOWmh4IDnUum
 RaNLJNwJftAzgK/TRXA==
X-Proofpoint-GUID: yU2EzaQOrz_7lQpe_DHlpT8kEq0_tR46
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+aXwPWjMcb+N
 RG/GGLeDYe39HV56Bb9haZ/rQQRirB3w4H7eMLv9PY3PS30Z0R46nB7JvJmOVBTKMiaA4ybqdhH
 XPVzppzFbzhCwVH2hTOXQVv+uCVOz40=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

The kernel only accepts bias flags if the direction of the line is set
as well. gpioget --as-is leaves the direction unset, so combining it
with --bias makes the request fail with an error that doesn't explain
what's wrong:

  $ gpioget --as-is --bias=pull-up --chip gpiochip0 0
  gpioget: unable to request lines: Invalid argument

Refuse this combination when parsing the options, like gpioset does for
--interactive and --toggle.

Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioget.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/gpioget.c b/tools/gpioget.c
index e98e98e47e7bb83b4884a32896ecdb20419cda6a..b733af9f78231eb63632a4ff43d05e449da2cbc1 100644
--- a/tools/gpioget.c
+++ b/tools/gpioget.c
@@ -128,6 +128,10 @@ static int parse_config(int argc, char **argv, struct config *cfg)
 		}
 	}
 
+	/* The kernel only accepts bias flags together with a direction. */
+	if (cfg->direction == GPIOD_LINE_DIRECTION_AS_IS && cfg->bias)
+		die("can't combine as-is with bias");
+
 	return optind;
 }
 

-- 
2.47.3

