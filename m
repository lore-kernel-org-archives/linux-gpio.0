Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829571;
	b=JKb/XH6d/Swul4eHbitClYLhBWeEfG8GQqwvU03tXVK/wnzVecyGGToJJ7NXMUBRCd1K
	 2xdUZGtUSLVyhwmlOS+SFxmOE9hrOEG13TXIhSMbtq9gok+lKFvbz03R9ctTz/3WMjPfq
	 SP5U63jkVUha7DuTv5jeVb7W48D75L1StDqpikPwDvBdVNUvJNeqfBt3MTwXt23+IzQ/a
	 AXkYO97hmcNEHxaHy5i6phlr5YTPMs5hTgKTLoYRHV/UXBuZABQ+UrMaAwYtSOLHZ6DTR
	 a7Ky1dEtNDmvIXjLXHUNoLbPYBKvoclYv10FHPy6Ff/n0cqDhhlZUOpLx5Y21J1ClnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rd+WKxW7r8ickEffNvTgLBIj27r6AUV+rJdR6fPKrRk=;
	b=bowI4loCTppnXZu7BUjQsY+P2b0HdwKl8S8FE2WXpWHOnvHXbRFZUZbcZAOtyndHEqqM
	 8TAZa4PjeilCGLwx8vCSgQG+rIuSmHve5KqwrWv5XkKGfKtNDd4VE+DOPNGm0prx1KVCK
	 dJfEqBtlvHfz2sSca6OuQASkph9RqhaApvjpLm7EOH8Ldc6/n1YKfLmuuhNUb3uc27x9W
	 4cdpPjLONrjlnEy09d/q8Z+bqQZF1k4g6PlSk2tO4af+hYoGNop1rrqCnqOCtossuq4Ng
	 6KlqUljKodWJ+ABfuwR+JbWqFW5JbssatgBltNyQHpvLmoofvtmaMle8maSeXPHJvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PbecmMFK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FwOa21PJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130F9606A33C
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130F9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PbecmMFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FwOa21PJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASR3t3665739
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rd+WKxW7r8ickEffNvTgLBIj27r6AUV+rJdR6fPKrRk=; b=PbecmMFKD7f+YoKE
	N8Hm8NnD2C2cypp73yWOzo7oXeVPHoSEybBtcoTeT/wBDBWmZ4a4ZzEK/wFwEXyd
	yRyVvROCxmENj+88FFmtnSN8TBavVkPqMkPDM+sF+c0La6xFMFSJdqCpefmTI0f3
	72uif7mf63f9jYLhIMnU3UuQ9dYkmVxRU6Dp8/xFxB/6zImXFOP0o90QSfoZkK/h
	cN36WzOenVa0UwrYgHKTLIkzLqz4ts4xNymAJC4AqVXOVSPyELIjtx2/s2kup5zD
	7THEy6cEmU0FT5gT03ZETgkQ31hUxdMaxx928Wjz5/9aYJxM/AbzF7kwcsGHTEK+
	minqFQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aba2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:30 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f039529bc2so574099e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829569; x=1797434369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rd+WKxW7r8ickEffNvTgLBIj27r6AUV+rJdR6fPKrRk=;
        b=FwOa21PJpHRv8RVwJ76gyRfz+VT/q8p505nSPvDrALQ4NmIkMUGHVarYEmXSHALD7Y
         m+DUdGBkjT6JLaKBmxQ/WpqfysHD73CSSkCX1hQi9sEgpS1JS6f4PJJNna5ByqFBNS9T
         Ia3o+iEqRfVn72cwEyB5pry20oht5Sifvx9co0e1H/3ERPDT/R/Ra9YYAr4kWf38vQEG
         NEJpMcjljneDZrOcgzI40ioACPU+44osg05ja/YPhHEPi7603jtomv5hZZJx9Hsruzvz
         7FgndwCKH9QViowbpyNqENF4sx/1MwraCoIi8j2Zf/eGksaD/h3jcfkxDtPO7mmKp+U/
         bWpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829569; x=1797434369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rd+WKxW7r8ickEffNvTgLBIj27r6AUV+rJdR6fPKrRk=;
        b=aQtwVnTBJKPti22cMtJemhCa2ZfvCREw9d5CdDycY5hFKjEem4LDbLszZxFCHwnCNV
         8N/hfnDO/iMm0Zux85K8oO0SGVh4K/gJjJmi0aefzswG/wntKW2Z+63velFoWEy701i2
         1Ut+4s0RcnHhswC58dErTp82Hzp73HTCJlcdrH0CI4YHi/i8jTI/QNWWo5N/NyV4qFnq
         M5WQhlqe8OUet2GSw/5OoskGHq6vrD3NOI0G4Tv0/lwN5853aLHB9bx4wKYavHVFMfNM
         i+1Cp35SSbniePr4PvW7dV/wu8GldsfSq4YNpn4U33aD2D4Mba5s2mnM3cK3YOPEyGcI
         +Qew==
X-Gm-Message-State: AB4q+uEEyNL9Pii2kSZFWpFFpXuAVJrYM8VFKwB8epbdeTXFfvNuSnAs
	Gk5UZr1hot7bXglHpcgjUdOZrrzlsHmT3ekojIu4r4bGf5O7wXKrrjEiG1QyDBwDiKaouk7rh1z
	UuCLgQfscjBGuXncBRl9dAKQrBnSJE6ZukxSoni3i0L8qutHHitcNOwHDUg7BrOV7
X-Gm-Gg: AZFdTZfUfGafGp5kNGYzQwkiG0bE1NPgIyt06OBYoKcPoAzPX2M53h94vTXRPZOaYcm
	UuRe54k2Z217qqeO6FXmtQu01x+lHK4oGgs1oeeMUdUFzz66kV8dYJd4ewfnih1IdH7glaUr7y6
	BI8mtZMM6JdWC40N8ZPQd8TINEVQQVWMNRe4T1/MLgOfyzk8ADgaCoz5fh/OgyK5GuHrrTXl9Y+
	so7U/H2VQ7MU9dqpyA46BJdtgRN6EM/2kgWZqfuIZJcPVrusqMoq0KbAp/+zDfpD0PIhtJWPgiy
	YxDpqh5xgooPFpL7nbRKjtQQU3jXil4/h6Q0D1cqcFZDjOeOQ33m54ZXEdCD8HK3mllT9pLN3pH
	kM16aUoqQDSmDzr3DAH5d1BnA2hdF4UvJ4lIv4owyLXbaJTP347owKto3hrQJze/UdSBWaBmgEC
	3Yzzvt+OJfA82DXyug0631CIWHu3v08nQp0P88bTuKKET+i3R9ExQg9HdGS/uyZ3E=
X-Received: by 2002:a05:6122:4d8b:b0:5f0:452a:79ef with SMTP id 71dfb90a1353d-5f05328acdemr1150968e0c.7.1796829569417;
        Wed, 09 Dec 2026 07:19:29 -0800 (PST)
X-Received: by 2002:a05:6122:4d8b:b0:5f0:452a:79ef with SMTP id 71dfb90a1353d-5f05328acdemr1150941e0c.7.1796829568971;
        Wed, 09 Dec 2026 07:19:28 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:46 +0100
Subject: [PATCH libgpiod 36/38] tools: tests: add a test case for gpiomon
 banners with many lines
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
Message-Id: <20261209-gpio-tools-fixes-v1-36-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=C51ywLvYIXyOa75Qz0y2WUugNtY4e0PB6hq6XfK0GhM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE/arvZSE5efuxcvrkqiPuqsiGOcPnZHr1cY
 gJuPCRYmfeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPwAKCRAFnS7L/zaE
 ww2MEACqw02xx6KICjggMoCIgZw/dOJqONfk6euSAaOjvm9BxEwk+LKk1deokL+rCZvlldVSohU
 DItato2QbABQ1nYkwZFPwAQqbPvHjPKpyGgTOJ2XcxRt23fbX7NBX0zBmQFXjClly/LITaKM/Mx
 7DOodfNWuMWzNRA5wpGo/oZsmysAsgPhbBcx3hyRFHTih6xwe6vRhX6Z6tXmSGcyDApv3EakTMU
 Dp5beEWpQaXYL7ITitu5lDG5lwTXH1z8e5sLn0SpoZqjcyf6Ghldxrot4AIlesdQqC9UMKU52Fy
 kxqLqbWUuYstruHSuCdJa76R65Tgz80OcbXCavdI+4XW20GHoMOMsB/GQgHVyEh5nGoCjnqujXl
 TKcJmNdoRBF6fxs/AW3zHCq2znhdlabSdmZCSLI0mYVLI47HxiGeuFu4J29Q6wp2ptEvuA/96lU
 0dClub7p9kodtSft+UQvh20AHFeqn00dTDIE10axPG5rjATWloVALboLjHQgojuUQKogSKrz7fc
 k79l2AmXhuBD7e+s1Iy5EahBPB6C1tbTqfk39W3j3hvXbE9ssJO107ctnJCTSs9GAG0U1BcREh4
 iwO5BcZeJaiZRFO1dS2bFCiDHXrpOEk2erhjXbjiaoCLJjozC2mxw+JH+pqmvdU1bun4LhFhSrf
 tXrDudgm5xRcIhQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197182 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=XRDki-TrYanR6kcoqfsA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: 2ouVVauZKrtSYppWdXRjwcKEX37zyVGM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9KytTSe/8Tap
 HvrGYuXvnapQeDikMoxa1g1EnqaWnARcu8SnlB3s5e4mCYdWlAG9wEE9GSmgIWVG3TSyEyjWXX3
 BRedh6+tlFMqFCz4L2HeebuGenzdaDcwKoeuS+vnUsUZX4/DgUff01NOD2bIn4zaN0sE9/uCkgf
 6LvBWoPYMmQHfN9C5uORcNIGB3ylE34znwboXrnB+CQdBugT/jq6AUWOXKY/hasFB59IA1qmZn0
 TZWjvFP8ksquPE5h2QTtIbgDCAaOUYUG+61lJNWnC/F02et3mX+buUWsqKOBWSHaXVUJqeYxVKN
 MlI1E3fCmz02qjvKmrshv+dYaGoxatDLn20aj0K3yacM0nYQ9n+BaZAaF1mk14yv/Ikddkz7IIN
 8RKjxKyBzNTHCy4S6gyUW1QAFNEr5zR+umKFuaxeH/ledivNlD9brjkw3o1oRZq6CVMU0udi7jV
 M2dKIYJSdeIZ0YplXwQ==
X-Proofpoint-GUID: 2ouVVauZKrtSYppWdXRjwcKEX37zyVGM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3tIJSBFl0qCI
 qGy2WqzmfvwJpmJHVXsQ8Zfj72tfhtgWqvHJ+YiZemCUuXnqBhhjoyMqBN2xi4llivuF1sAN6up
 xWK+k/Um2nN+GJtlLjgP8RN2Yn1Boog=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that the gpiomon banner separates the lines with commas except
for the last two, which are joined with 'and', both for two and three
lines.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index df488bf2d416e1e98b149c56052152244faa122c..ea42bf8c83b6564c42b3d4f647798854d07f0777 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -2208,6 +2208,19 @@ test_gpiomon_more_than_64_lines_across_multiple_chips() {
 	dut_regex_match "b39"
 }
 
+test_gpiomon_banner_with_multiple_lines() {
+	gpiosim_chip sim0 num_lines=8 line_name=1:foo line_name=2:bar \
+				      line_name=3:baz
+
+	dut_run gpiomon --banner foo bar
+	dut_regex_match "^Monitoring lines 'foo' and 'bar'...$"
+	dut_kill
+	dut_wait
+
+	dut_run gpiomon --banner foo bar baz
+	dut_regex_match "^Monitoring lines 'foo', 'bar' and 'baz'...$"
+}
+
 test_gpiomon_exit_after_SIGTERM() {
 	gpiosim_chip sim0 num_lines=8
 

-- 
2.47.3

