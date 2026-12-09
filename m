Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831418;
	b=r20Xr312qPmDd1g6NsNuzw4QLeURPjj4H0+UartbYWZPaWoeXHuLpVon8+mPjGfh23xy
	 k76/aTW0lcxUdE4ptoigYU+PJVNaXnYGiWncxEHet/kQ0DuH6gnfpHV+lXaG3+ep3xfoI
	 2yAjW7B+5FrYyg5lnDk1Qk3T9GTKt3n4FAKYjte8cVdrNZmV7LL53P4Zup1LNCMgMnoHs
	 CuH/li5AqKBkC2qO3wL5ZlCztocYHV/nDcbXDLtNA92HgY3oICpNaXr7SBlfWBGXvBvvW
	 vi85Hvp5i1buHWWn60d89T7M3v+COvwtMOf/lqwMdkvfu1smaFg6SjLWSvdobA3QtzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=z/JX5/ccBLxajk/9vEWrazAvz71mNPlvIXLh0HjhR0Y=;
	b=wGDt1XGZJ5CuQ05iACScE4WhxYQXfSHMWafLXicLR6zarHajgjWE54Hp+LD5oTYHhkrm
	 KEa7DCjBBE+9weTDT35AjE3If8WHg4V+4i05R0TuM+YKicPd9YZVkQNiesCvys5FFSIi1
	 Hn2Jgvwy37y26BPdBKKYXRskPoLWdIgD16M8+X8HmYn0kovd2UbZPRgNz9OwjGJOAqhbK
	 YyiTr8lYwt7Ouc05B534Z9M6HMqgyIsYI8yvvV8zq9LPkK2cxHzl7hUZcCZt/owJNfP9s
	 9xss9hxvaLu4DBwwHtERxIoYTkqxe0ooLNVU+1eEIgt5Sp5gP+BZvP24QHkJ3B2vbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p73jVYkj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EkU/ng7y";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B1D606A681
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B1D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p73jVYkj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EkU/ng7y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASI3J2324485
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z/JX5/ccBLxajk/9vEWrazAvz71mNPlvIXLh0HjhR0Y=; b=p73jVYkjkiMyMWCm
	y8t4K+Kk2QMkhyv0dsLvYOZGjfe0v7w6kcq3SEiZUecK75ErOO3Wq8bnL28jZebF
	E5ooCU8FrxD2WAt3QbjdXzpwesnYslv99n7aN+Iiqekt3gqrq1HyxBp+Y6EavThT
	tAcLvuRfe5ULkPGtmz7Wzp8U4qTQkpaBMfmPS6Xc2VIqouZsuQ/xA9AqNGXS0aXA
	2JVrYBEAWn+zzomQ+IBqkxMr0qtQwfH717bK1hsxhTW/82xtofBmkmG4tc++dkgH
	8w/gZEUKQP6b9z3DcqlA9kEBj5Uk8ajS3g6IMhc1A9wUZhjws4TtYuZq4VFfBGNm
	fRl8TQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amj2jv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:12 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99ebf2756e9so152819241.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829550; x=1797434350; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/JX5/ccBLxajk/9vEWrazAvz71mNPlvIXLh0HjhR0Y=;
        b=EkU/ng7yYkYYNC46AfGfAdQrJrfhwkSJCzyUGIyVxARxtDKVK/Cf+8lf6nNsZ3wI8g
         fusd1JN0qSQ1RhRVpggIOMEh0pgnPrXenvkqP17eMyGaEiLz2IBIKbzH7TXUC2ctaKhj
         HuTVEb4c5MJGoZPfEYHkF01Zbuus7izMZGnWmpq1Czfy7+NCNGP2IdocjRXde+t8R7ct
         slMMg4ldB7wDmKZ5kVZPVQH1x6aM2jbx0ltlf+RtwBYLt4ksA/2w4KLF90qVzy08WC6H
         mrUZ5WYy5UVsfGkCyiGLbzWJC/qkjtpKGgVowfMsdDaqf2w5dkkfaMWOWfUH9WtZ2YTx
         OnGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829550; x=1797434350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/JX5/ccBLxajk/9vEWrazAvz71mNPlvIXLh0HjhR0Y=;
        b=JeukdtFUcHoEHP21wuB2g3XISDcJCjzjN3iJ0aaO5yAAQ9hrs2Qm35ldeMEqlVDjQU
         HMSrsB5P5ivcreZvPI4c437DABqu+c4PvH+w18vGjG8dQe3DGAk/QFjxOAypvCyvftfQ
         v/RPNpHNsGfEpICdvqiED4SQKLwnXBPi6Dhmky7gYj2E/5ZN9vp3pb/j+hOtzZCdGN3D
         iEXg/dVRID4+JiYNKHn+hZxD2IKVBSFpsCwSe4QGUSoopjZVKdEs8+1jsarZDmehN/uB
         2U2eDF5p1v3g+t8sXBxHmHNaGxzOKdjwa3dsie4XcGGjXTg//mYslZGQSKCkJypIq0gB
         ZT3w==
X-Gm-Message-State: AB4q+uEC8p8dBuSysz6+bIE3wQBRxW5QN3zYJFnlFTjrOMuMxVCS/wIr
	1z3gXv/0qPncO1PHIbYYk2BKXWXmzP/hR2lqdJlexYMnsdRTF9HqaOUwZemtcvnZeCT4BTHI4h0
	BvZEh0PkobU7/m4cCcvUgf4623iZ3xRKiB4qQMlGoiFWKT1Gu1zjdUxQw+KlspMWk
X-Gm-Gg: AZFdTZfCMzn/t0D0okBKQZfmD4VQJxxhii58UzFUKKxf95vbse9fugli8w2un+LLbyU
	ujLL6MJNH9ReMaLx6V4Gm3HLE81reDfUJpvlPk6MgrSfstu4lXDqwyD8thwomcRkD/w2t8aZzAp
	BGQBdZV4gl+4RTyhopXqMAXjt4dv9OU6Vz6YTw8G62E/pQDUqE1egHFse/jw0wWbq4ibu1c92p/
	F6k/xxd1mVRtTJseo7a+/QrvSW/0oStEgrr+tK51kBfFKWdScwPDwEghksUJvmq5yedOmez3FIF
	7KMQ7RuBb9rRLrtHpoWxGnwbJhlRxEupj0qiDjIqrp+rkVYjt/PUgEHOdUJQYARk9Z5Bq81Pkfl
	TSD4QwADBkSQjBDTJTtIq0nL1DzW7ZhPZpm9x8rWJFmcUW/d7DEDWTAE+JfEHZ3h9T9fILWdTt0
	IJPDqreaHO6067JhAHrzq/UJY4LiZUfOfF++FYUWRXfvYV/aCZ+VsJdT0BnDT1+aQ=
X-Received: by 2002:a05:6122:1b8d:b0:5f0:424d:6a42 with SMTP id 71dfb90a1353d-5f053129bd2mr1031714e0c.2.1796829549775;
        Wed, 09 Dec 2026 07:19:09 -0800 (PST)
X-Received: by 2002:a05:6122:1b8d:b0:5f0:424d:6a42 with SMTP id 71dfb90a1353d-5f053129bd2mr1031653e0c.2.1796829549251;
        Wed, 09 Dec 2026 07:19:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:35 +0100
Subject: [PATCH libgpiod 25/38] tools: gpionotify: don't limit the number
 of watched lines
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
Message-Id: <20261209-gpio-tools-fixes-v1-25-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=988;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=L+XLAZ3RYoteA3VEKCC+B8AJGATEB6q7L304sBgXV/I=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE+WjXd+FhQvKQusLC6GEmT74N6BPzOYdx7E
 rHKOOxW3oWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPgAKCRAFnS7L/zaE
 w+21EACgKpP8uT2jwKB4+MLB2PL+R2yIqUOAGqqd991YT7U9mRKhGdH9QaHmcMWYNJhj0AgIIl7
 vDm2dgH1avQYx1ERxC/vUwkMgjsbZpk7VReQF1eAFaloPOmAzF+D946wiRrhG1hBJdAZX5dffTg
 ecRb2vUBRQUgSynVXUf95EbSlv/EudCkrHgecXwsyNPR7R2PlgSA1JKAO4PIB3ei529dDzWalKZ
 Eg6EFkYIvrpFw7DTriHu/Ik/QUPS5kadGq/glxgi8jewy3RaaLjKyyFTD8P3fIhzKDLWNrV9C9i
 b0PfPmfDA/XDAaD2K/XCvGGqLOFoJT7+p8fkOfo2HJ2KLfVOl2Diit4mUveownA4XzafRQDSegI
 X26D9iIHbBY6qE3g3trnps250eOcvKtdL3/Q6DZaeML7WjBem94RC4UcWBpEwlcVrk1P1ybAH8o
 2dJDUFql5uEvPE/y9EgePecjoWux1bRZmMYUGUEL/lf6fyOo1WsZUC0uucbsbXHATHtpYMi6/dn
 1EiqoYcDX1iQmxjraoSpzOan/c8MK5WASD2p8OLIFqrdsL34KSVDPX39QC/iQmNUW3X2MIc5j88
 gKbVWz4j4lSL6mbfDu2+wKPzR9Ap+qAnCihGhR62OA0dwskPZiJYUH+QkNem5I+NR0O39jcs5TC
 zjAHEoMZCtxFPiw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: jx7VN2lDWEB3iGtP3a0ql4FqxiyGMnB6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX6CmQ3ynznAO0
 pTxZleQNONgqIK3BrodOER9Yovtktt6xqneu1BPLmrGwbsznCVnuS8Z3eWkmMohr1DoIVmfvWHM
 piXuFwZeZRGxwJ4cLyC4TTzne4GXn7LWTjBdosrccq8MiLWmdGVQ6x63P3syQiGiEZiz3nYihum
 i3bwDee9JwJbWm1KGFdfAgLpm1qKay31Gd5qLEILnYS/QvKBVj4SpQsoPY4AGrfUQKhAkilmbtG
 Jd2jZpRIH4pMattDU9w6QYJoQnM/O/5Y3H7dP0JHCjZLD92biBetUz/Gs+B1PfLnmmS3C5+J/c4
 W8vSikhASI2wuBVvuekCfn0XoF0l7PiNhokn+egqRZNOV5ZlIZ/EiC3H+nBywvCfYqHmoJj3vGa
 gnuYGPKXO2/SOQ7NT4Hx5k4C4Q8cH5nD7KYiBmQFeRTizcWLuksaBliG2IpECMmBWxfTEz/vrJw
 i+KOoxrA68XPf8k0pQw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b197170 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=yrylGHfDxV5PITyos1cA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: jx7VN2lDWEB3iGtP3a0ql4FqxiyGMnB6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyRoz5f6PEUM/
 9KW5hDFNJwmSSwjhmshf6KJ3hWw/EnsgKo2ex3WHx2G7y8CzRsfmIhROzNE9UJxfloTH9kF0Kda
 wCFI6IQ/UJOkVAI6YIdyPmPYkS1xMuY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

gpionotify refuses to watch more than 64 lines. That limit was copied
from gpiomon but it doesn't apply here: lines are watched one by one
with gpiod_chip_watch_line_info() and the kernel doesn't limit the
number of lines watched on a chip.

Drop the check.

Fixes: 5f194b001ae6 ("tools: add gpionotify")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpionotify.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/tools/gpionotify.c b/tools/gpionotify.c
index 44e435e6ce10ceab408b33a060471343725c166e..133743b0da1841f4ec9ff4ee5f02c3f37a2fc926 100644
--- a/tools/gpionotify.c
+++ b/tools/gpionotify.c
@@ -389,9 +389,6 @@ int main(int argc, char **argv)
 	if (argc < 1)
 		die("at least one GPIO line must be specified");
 
-	if (argc > 64)
-		die("too many lines given");
-
 	resolver = resolve_lines(argc, argv, cfg.chip_id, cfg.strict,
 				 cfg.by_name);
 	validate_resolution(resolver, cfg.chip_id);

-- 
2.47.3

