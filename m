Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829509;
	b=LVfjJ0J8SO1GzlQPXlIh2s2peT217jLmOwa1wRSDY5GaefiV/Zb+GMiK+f7wb+f4uk48
	 r2s6ia7uk1mfY83j5F1B6+6z+cC3Kttbn4KmT7/mS4LFNKZ3dpxUPJIvQCjRlQ6lXyh3a
	 XyHW2oWO2I5cIng5WEza9pPScGCdzlxc8NCd036zXUXGWfPVLgt9fHjhFsBkjjDDWhxTP
	 Lc7RZcTL22VtT1EmGm8P0IwTON1typbaSyBv7BkaoeoeWqda3x6/9duC6UgL1iC4uf9Ml
	 2uMYWoWBuKPScvfNjfhEbsEoOjiXmAAs+rwMBO+aPMiYihOEsNcm2fIxY3MK4EQX2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Uizr5YX6nwXgCielwH//KdlyPv8mFE9ckzVGfix+KkQ=;
	b=nV0a3tjdPO4RM4vkSCH/NVJ9Kc3REcuxlZ2RJ+hIM+Z2QTZ9sulPDnadzWIzWBJ0oH0N
	 J00WuAsUgZuGjKUndmXIvafplDcr5KRP1MB8TS44yzC9e9NuhIjuyW31DCGubN9mazO+x
	 gwWHgLiVQXkqDgJynK7TZ1WWERVq7yDYyUyBFdNsVtZkN+hSAvubG8NHJJhOgqffq+KsE
	 1AmSI7lPXfYlQAsndeTz/rDCRGvXqr69SrWoJHNlgwsBNDAurHAC2bEotF28oQBHD1B4B
	 v6HvDHiYzam09PpZKZKUhq/HUjcr+HgEtKUX5w9fZOFCgBq0JlIp1aYfe1KGtyRdz4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IyBFYoYC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftqrGWEz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33799606A680
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33799606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IyBFYoYC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftqrGWEz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASm902234452
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Uizr5YX6nwXgCielwH//Kd
	lyPv8mFE9ckzVGfix+KkQ=; b=IyBFYoYC1EbqAtPjx7YPv6bCMyGFFda242eJB9
	bpw+tglQPNGetCImFMghSdLK1qhG88OFuisiPKlvCkK0Gi/6EcOLnb6CYa2sa8Qf
	RFRPacjAy757SsV6XRXAic/djpiA1NN+y44w7HfMkKj99If3ILYYPwvdoGxECify
	TSG1V1MEf6E8PNy8kwnDCRP+pMZyE6v2+CcNdwWerb3XY1tr61koAPLp0rQ3rGaZ
	P03vERX46BmBLNrrMYXeKPMTrUB8mRmqcVkL3j3mtVa9O/BChJV6nKfOuVYm73ud
	rHfroHuKMY66OHq0uHXWEdgb9WEvGcT5abydlBN8d635Lxqw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck0vk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:27 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so300673e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829507; x=1797434307; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uizr5YX6nwXgCielwH//KdlyPv8mFE9ckzVGfix+KkQ=;
        b=ftqrGWEzh8FABzZQXPfXKZ0FQSKG1I00oJ7yXNRCqSBqnnl0di38tnd4KmwsboDlJQ
         1B7fHMbc3Saf36D/Y2aowDquXeT7waMrYuOF1fEl4rsd48/DRU4hZZaHYa1Y2wnSX5HN
         F3/+vZHhlMUL1573jY/F9PiyROeZ6ziGhmIyW/0InhLG/krDxYscfMw1coB6oxtx4Yzm
         dXgHCcUyd5l+3metC35xLA4rv/2p3MyZdGUT69IqlKYIZzfWmdiG70BEU3RRWO8zoz9u
         eVS6AZVDEuE/PTA02iOiiilaBLgYJmAoCmJxX+piCeZ6tIrhpL5DPLZova4vqOXudirK
         5eeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829507; x=1797434307;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uizr5YX6nwXgCielwH//KdlyPv8mFE9ckzVGfix+KkQ=;
        b=XlVlPpVg28COFoaeo8DSPjno5i4F8L9licfRRbTtb5xvXx6jF36XLYlEcg7cWhXr2L
         8+yJLgpbWSaqlNhV4liTNk4+zCHb5w+gqIkr5FYAUPfzN6iYB2km7+tUrqx7kP8P17Eb
         Qu4G+nnXTQnYvl+sS40SlE807Y7zivX/vKK+FocIFIeLNYD4PMqegKs+xjORcMls6J3F
         CE3OlHBRm+of9Gds8n+ofHPcmZm/OFMycDhjbpkM5014lIfG0XtD7euLshBUOKKxVVHh
         A0i+q5ozxSGXtNeM6mTFHhucZhK8AmgiCECHoxzw2swDOGTPjBrMYARQbrACcj+KkjSt
         hkmg==
X-Gm-Message-State: AB4q+uFNaOAMdhfCEX4BkqA+E/8DqnI9gjqdE77QLgYGLfO79l9vRU58
	ayH8HZ+qPH9XoPFg1OLpWRrqGsLRDXpJ0lrlFabHggbm/QLuQJKv3tjIXO0/JBr/zmIsHiglu49
	+sjMXyuzTrAM6rOuw09gsYx1LfAC1hsx4tixDTogBsoOZfzUB4qwt/BgDU89GFm1C
X-Gm-Gg: AZFdTZf5XQ2amorlVldv4Lo29Pw3MmIe1r5Fq1GwPnrLzWPxxjwKP+0VGo7dLDGUyux
	hV8jpaPRRgQoelMFmAAS1oeWY5f/bps3tBWxLMpRa1y0pm2+GVGeUU/Rooxosnp0mtP9RaTwR/8
	UMkwHkc6sFWg6Q6vvQgNjcafMwETe43Z2xz7r/r6pfBO8ibNXAvuTtdRue4ciTaZTngbo1A5eFA
	0v5pGYGhy8Gkk/CM2lpTjUqefWbql6EljluYpJE+uZAQ9ZmCFq41AR48y1L4acG2Q8pMgXs2Jl4
	xdt/+QCl7pmNwfKCK2W27ekXHS44CqId678SIymNgPZ8u/3vggj88lsdV6pBf/ADL8KuTg3NcC1
	WK3Kv696C3QZptBrvtYQNTWkQOM0A8DL02sKUwJyxYJ+PWzBtnsKlTjA4zHx/u2dfhONg+HDJga
	/lwI60fwBkIcjQDI9FA+58aqN2fb4JqX6TH6+7nH930FqlxfAMBn2g7o8tFB/Bs2g=
X-Received: by 2002:a05:6122:310c:b0:5ea:dfbe:c51c with SMTP id 71dfb90a1353d-5f053252e12mr975630e0c.6.1796829506429;
        Wed, 09 Dec 2026 07:18:26 -0800 (PST)
X-Received: by 2002:a05:6122:310c:b0:5ea:dfbe:c51c with SMTP id 71dfb90a1353d-5f053252e12mr975597e0c.6.1796829505983;
        Wed, 09 Dec 2026 07:18:25 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:25 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH libgpiod 00/38] tools: assortment of fixes
Date: Wed, 09 Dec 2026 16:18:10 +0100
Message-Id: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADJxGWsC/x3LQQqAIBCF4avErBNGqZCuEi00pxqQDI0Iors3t
 Xnw8/huKJSZCvTVDZlOLpw2CV1XMK1uW0hxkAaDptMGrVp2TupIKRY180WyrmvQokcMLQjbM/2
 HqAEi+w8EGJ/nBXztCUBsAAAA
X-Change-ID: 20261208-gpio-tools-fixes-fa64080b00d5
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4063;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qhaTu0lrkfsjUICvFtjA5jDvI41nqsbIYLvYkYl4+c8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE62bzn2qMliMYWdYfEwtjiON+CZOlU3G+Qm
 fSgMu7b0qKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOgAKCRAFnS7L/zaE
 w3H1EACOvwezGkpRnjMGDW56YJ45DdYI7CUbBsy7D5fTKG9BtpiHCwitbdGz0pdCDUUVbkUtna5
 Fjtt9FkhoTxB9Jt/UpH4DPdtWXxoHZdhfm3hYwxqhuAD20y2dFmSA2D2j7OXqa/O7DJrYa9514S
 eRoi7yryZxmx++cxXCBdKwI/h44ACtLYwGKPb6WbqAvHwj33xvO4T+ZVVTTibc9ung+Wcd+NZyD
 pWtak9BfKobcRxv1lab6KC8wwlYDyXcKU0HCvIhzxw82hw0/NSAqPemsHMlpF3eAUPlmbwhiA6b
 4XitqZWZreDcEepBct/ngLbILpTEVpwQlQR3J6Og0rRSE7pZ7QnDqVmxpuOqlNrsd3jSCLh4jEF
 iOKANgbjZYyNnO+BQxa+LpG4dH4Q7EiGZqjSI4u5l5AJOFPCAztajiQbD+MAnGPApsaRi+1/JIt
 9okQYdZ5nRDDXiPZbyGT2Mw10x7DNfB1+eOixp+UyVAY2ILYt3fsT1A1of9gQGaSBU5iYeibFUx
 3d97mfLL5XWaw21U8M8biV/AnUZF2Pap7SATL3idT94q5So2SfevIKqHym7A3EVB6KAIjHErMfw
 STYjN7ZSqGAE1QFbH1YYXh7AoYaAFDf2uH0eJpl0r7W4XTxaResjSZZGm3hwHcIuMF+Xb1lHlvK
 QaLAyR05Scvs+fQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: 2f94aUxghrYSp1-sKgtI7NjxWscSDUHG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX7LqmSJJbCrL4
 2CbG2Gp3xJzG6TygJO54w2kfjq+zjfMxcfJcNUUI+eE6mqn0NRf0ufogwSnRn/3+CWisYJXGoyA
 J8e8QLcEpGBWLQAbivqPYLLn1aziZKo=
X-Proofpoint-GUID: 2f94aUxghrYSp1-sKgtI7NjxWscSDUHG
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b197143 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=HyFBooZgaE4GJbXxIIsA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX1X8jD8ENyqAR
 lz1cpLTnB0f3HaNtrjktVvOeIE/fdPXiIwYVr1RRE9TO6XXnonvNue/MOu5PLdGP/DadEsbja15
 Q2cYWP9iYSuE9CwtEnpq6yRhORRNJcqFVS0X7K/QsfRQf9bwmivymEF3Z/ryPS157ypLYGK6uDN
 WU4+GKSYMyddTGoskStuesIJGg/DyOzEdEfQrN9aNp4Gkb6tHKo5pB1HmNxGbQda3BSTevOlx3M
 uH5bexsdcxw1icwDu7ZCQzYzWqFezUyQ3r4RQfplYXUbpryGYAG/Ypu4DDjMcQFCGATX7iiy/DL
 ueMFtQMKkmspBuT8PmLIfndbzzuIbizYs0I8UQa8oyCVj4qWqXBGhJC69PL9XVOKI0zvip2tiRE
 xWwT67xhBlQ55M1LsJMunJGrZTAzUvO6RuoK5n2uG+gNIHXtIe9RfXAXKm+HkXXVbHUfzpvS7ao
 v2vbh1E2NcFfiVA6lOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Here's a series of fixes to gpio-tools. Most are corner cases clankers
found in my implementation of gpioctl that also apply to existing
programs. There are some fixes for gpioctl for good measure as well.

The fixes worth backporting to stable branches come separately from the
test-cases in order to avoid backporting new test code.

The series is big (both in number of patches and in changed lines) but
most added lines are new test cases.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (38):
      tools: gpioset: fix a crash on blank interactive input
      tools: tests: add a test case for gpioset interactive blank lines
      tools: gpioset: exit interactive mode at the end of input
      tools: tests: add a test case for gpioset interactive end of input
      tools: gpioset: keep cached values in sync after a failed set
      tools: tests: add a test case for gpioset values after a failed set
      tools: gpioset: exit with an error when a chip goes away
      tools: tests: add test cases for chip removal in gpioset
      tools: gpiotools: fix double free of shared line info objects
      tools: gpiotools: don't leak chip paths when resolving lines
      tools: gpiotools: don't treat a line as a duplicate of itself
      tools: tests: add a test case for strict mode with offset as line name
      tools: gpiomon: print initial states once for all chips
      tools: tests: add a test case for gpiomon initial states on many chips
      tools: gpiomon: don't print initial states in quiet mode
      tools: tests: add a test case for gpiomon initial states in quiet mode
      tools: reject malformed numbers when parsing offsets and counts
      tools: tests: add test cases for malformed offsets and counts
      tools: reject periods without digits
      tools: tests: add a test case for periods without digits
      tools: gpionotify: fix the error message for invalid event types
      tools: tests: add a test case for invalid gpionotify event types
      tools: check the number of lines per chip consistently
      tools: tests: add test cases for the number of lines per chip
      tools: gpionotify: don't limit the number of watched lines
      tools: tests: add a test case for gpionotify watching over 64 lines
      tools: gpioget: hold the lines of all chips at the same time
      tools: tests: add a test case for gpioget hold period on many chips
      tools: gpioget: reject --as-is combined with --bias
      tools: tests: add a test case for gpioget --as-is with --bias
      tools: yell on errors while writing to stdout
      tools: gpioset: reject --interactive combined with --daemonize
      tools: tests: add a test case for gpioset --interactive --daemonize
      tools: document the default 0 for --idle-timeout and --num-events
      tools: drop the comma before 'and' in banners
      tools: tests: add a test case for gpiomon banners with many lines
      tests: gpioctl: don't lose edges in the slow client monitor test
      tools: gpioctl: reject malformed offsets in set and reconfigure

 tests/scripts/gpiod-bash-test-helper.inc |  56 ++++
 tools/gpio-tools-test.bash               | 444 ++++++++++++++++++++++++++++++-
 tools/gpioctl.c                          |  16 +-
 tools/gpiodetect.c                       |   2 +
 tools/gpioget.c                          |  34 ++-
 tools/gpioinfo.c                         |   1 +
 tools/gpiomon.c                          |  27 +-
 tools/gpionotify.c                       |  14 +-
 tools/gpioset.c                          | 126 +++++++--
 tools/gpiotools.c                        |  38 ++-
 tools/tools-common.c                     |  54 +++-
 tools/tools-common.h                     |   4 +
 12 files changed, 735 insertions(+), 81 deletions(-)
---
base-commit: 462f13dcf959dbcfa42ab86a623ed9dfdc47a27c
change-id: 20261208-gpio-tools-fixes-fa64080b00d5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

