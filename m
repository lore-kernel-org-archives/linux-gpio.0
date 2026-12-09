Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829513;
	b=NYUSke4Ld9lM6TskXd8Jn9EL31ckVBPvFyy5lYv8jh8KhmDOLX/knw89VSR2AQJV4m7/
	 MrS79Ik3IUnaDOYPPt/MJiY/V5rzeWcD/Q8mEgv7y7Y84ACUO56uDTB+kqp7oKC0uN9zq
	 hntqP2fURu3m6SISiQ+BWcAtkOeSI9qP47CsHhgZwm561mWWdiOI68SwXKJGyW/7xvz7V
	 shHmveuI6Vm2/dFZ8t+8COEjpl5tB+MyXkXb0euiJ9Cbym9Je7xE8ITdAcqAQLMZsYpML
	 LP9CK4Ms7YxLPxw/h2+GZOcNTB/PZoo2aX0WJuMtpUWolTJ9pZRtQjQYwRqKOTFL3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PO64DP+mOWjU6fmjTXsR29ZxQgMrALzpm/WwLgIKFNA=;
	b=wF4xAzU0BhNRkX7xKlsTwWOfLILIc5ycqBYgzRxTYgY2IJjEomnSxInJ7TbTalm77bLz
	 w+NFGl8XVbt+iTmQb22XhqyGOKYpz5FILVPp6VeXRBONwljiFs/iS3NiTPcmxw5RHity/
	 XEc3Lw0ZW7aY6RMihHB3QTbKcVFygNF9q65hbJMUOuJEiWSfRFYCvwbb80xVutKsz0n33
	 UPlbfFcXmT2DXoB7M5qG5ht+VQpwIF6XF3tTVY9fIaEIbsb+tFFHjaduTP8ijqVQ2jMtk
	 xIiibt/uSWZdoLrNz+4Agr6Sv1I2JLBJRNwUvg81GYv+pmK18zDRtH1dCsoaBC3xUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mAZ7btGg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZNaRlBNr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCF1606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCF1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mAZ7btGg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZNaRlBNr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSMd3665755
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PO64DP+mOWjU6fmjTXsR29ZxQgMrALzpm/WwLgIKFNA=; b=mAZ7btGg9h5rMDH5
	D5D8sJ4Eezw/PaCBPb4p2yb1pMcrSxmfRqCOfz1blRbXKQjKqQiNa7nDYbVi8Upr
	e2kPAfZr7T3JMHDKZyw1zglXcooC4AuxQr+T5vrz/ZsFCf/jDAx5u9UsJ97/wprz
	MjtkWuneQKT6f+0jWbSIW8A3i8GokoHTyghJIJRmY0TjY46lDflAhq7dYGBBHoBn
	eY3g3LwkwF9R+ebBpMQrlJ5BKRH2O/Bt80C2XDdVzAmUfXgNvogbY5yqEzyok8UQ
	H+WpCWJ0OR8uTHiUUzSO91w05VuFSHDFMUqI8eG23WoxXlaOFq0KIqGl3JoRkZ6s
	mVN/fA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab9xt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:32 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so330072e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829512; x=1797434312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PO64DP+mOWjU6fmjTXsR29ZxQgMrALzpm/WwLgIKFNA=;
        b=ZNaRlBNrG8jZshCu4SIYqEhsGw/DdWjhu/2UFzrNV96qXiyd0PyW7RC0gTQT/cWKUt
         OBI+MZ/GtgXP0LFKpek5JoH2WgtWaJgSx7lZm+bGLigpJDUVt89pwKln7nlb3M5n7baj
         plBs/xfSUXe8kGxLG9RgP7CKOqLF7aM2U5lZoGWrAsOIqYLIZ558fcEuJKyX+6puDX6h
         8lCgtz3pnoAYgyxacjkwxjFIhEwn96z8Q1xREoirokDER7sz0igKqIX1Rg8lJMZGyjTv
         4woNUowmU8Yuw08w+pl02PZqfWBrgWvGBh1CJKhx5m+YGcT99eVZFQnW+02hpRkpW1oB
         VoVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829512; x=1797434312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PO64DP+mOWjU6fmjTXsR29ZxQgMrALzpm/WwLgIKFNA=;
        b=I/0o74Ip8HM7B+tYvP6N+NGDnAR53rb2UKDYwDLix0Gk0xlu/Y6XQAD8iEEr9WjeIS
         qktXyqE5/hyMozmoHSKZQPy+jETWHPNftTCkklyq4a7NyQWrR03ND22i/Eo9NeV9stTE
         dC4FSfKTNOeiFz2SeUEohT0TOEsihRvz26NfnibZkDMocXiepsd2/Zi0FS5MRg/HvSql
         u5qP+SyyS9+UBcRGJlfL/VfmL3vC71bw3wMa07sn1SJlZj0kwOG+RLTKvCNW4bpiRzNh
         pe37PGyDGWm9Ca1i4YvWyEor85ROhXCSQmtUwkUNzfrM74rTOxfPDUqySyIi+8F1Nh29
         6qnQ==
X-Gm-Message-State: AB4q+uF0I6FnS+xwUTG3Wk9+BuZ5Rp5I4zc5YkY+uM2urru2+ktGI3uH
	7D08plfv8OuUCuuN2dnQxg9Rq0YK6MVWuKPQZYhJha8kMEQJGUE4BzEA0TWg7z+rU5g1TDGo/kc
	BQNdT1Mx53dHveoDclhwbq8ftLxC71WzqyHNf5X/KwFUv1kzGYmNyqXMO2euAQ5Yz
X-Gm-Gg: AZFdTZfOLwrZ995z05K9r6stl+DXhtpy3Rf6R8Q67MUb+KSBHLEvtYX94O/hOMquVLQ
	tbdindlOR7cEpQfSEbr34feaEuQGfBoFui7lgamTTV0rvUMo/KwriU5EnLb0k1/1xL1FzSoJNTa
	eh4T9IsIcytU1qFi4CbhcmSndr6aW2Q/r+VEvLZsnrsUmLR5Ie2g1ZXtBM/srPR+qBUdVcoes6e
	LLLT+CvdFFLcSxZF7htLlcN/lZRzXX9Kyxn8LPuYFuhmbHglCImbX5E6P5YI7VdDXjrC+KydC/i
	HPGg16g3L9RoNnmpftC17A0zinnLkt7kj6cIBcIqnOoRDqIxCsOSos4huvw6Xm7ckzPt8/YmAFa
	ILuhFcFfKKfUVdiC9a6NvSCsMCcJdDoW6aJ+uD7EIhou5nT2WwqsB5tHGqY58pnCaU+pM37RHL9
	Nrd3epBTQ34HTx9K+uspS/8W6DJIAIk0XSGWOIf7T09YTp7ZylitNZjXalYtmzK+4=
X-Received: by 2002:a05:6122:1b06:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f05329e093mr957484e0c.11.1796829511643;
        Wed, 09 Dec 2026 07:18:31 -0800 (PST)
X-Received: by 2002:a05:6122:1b06:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f05329e093mr957458e0c.11.1796829511164;
        Wed, 09 Dec 2026 07:18:31 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:30 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:13 +0100
Subject: [PATCH libgpiod 03/38] tools: gpioset: exit interactive mode at
 the end of input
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
Message-Id: <20261209-gpio-tools-fixes-v1-3-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=h5aoscEuEPAfVBa/caw8df0ObBfGteNtUkptZruH97E=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE7PwZsR5ui6lLJLkkoaBEqe5hCW1rcAV6Rt
 +c1iidDffOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOwAKCRAFnS7L/zaE
 w0m3EACGRMzxpNVbWPT9S2MW0zz6Z/copagsYmdh5Ma6SYg9pFWOApaK4B1A1aqCivC921BwDH6
 lVOPR2JdHpmx0riokCwcT2Uts0Toske8dy9V0ZNczgCjbwolmCqiaP1RmzdbhktcqOxYpHxHPtk
 S4ym25YhR8nBV43rTHutyU5oYmtj+MjqRlN2ODo3kUW1b7k4wP1qbeu6aRBI0KIJ3rynmCeijZo
 iYeQM2RAtyv3L8EHSh+iCS9KvKzVcJkxZZ7A/KFhw4Gsyae8L9IcSmYlRcK1Z63dvAEwJUGu3ko
 G6Qh4jjU4rVuP2v/UW9r7KsA2sXEPgDMvsCwxFABc+Ve5wZzMT8HhybNvW3aifuQFgGY+5SAWpo
 kpE0nS0v8W0Ua1gowOBKBFc15Bk6+5pgoIN/zEC6QV2Wr0JAq3p6hinqxmUo/PLnGrCuRcBwyMe
 uRVh8IxOPcPTophdqgSVVOO2VLXDpkNl34c/ckHo5Jay2HoVkdp2zVB8o9xy7t3gKeOzUzmMTP5
 hEZ7D/Cnx+/sm8GVuB8tBYRJ0+VK18ki3Jl503SQMON81VlwWrZxPZp3SO6fKRv54y8s3AAZJ6M
 3xH4+q9tKBryP8EppEpC22u+19OmyxD9yWN38OgEwzRx9q2sZQg5NOFXvPV2VpEqFTE4urR7JFS
 Uf89dLLPHjFugTQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197148 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=XLLaAwvY7Lpb7mps7V0A:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: L4ivWsOaZU1O8_FP4Gr26zUvBmVNgPHz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5YZOWF8wSHUJ
 adMrJ765YkS27Y2UmtruImXaqnaLIxItTUr7z+Jrs3ktkIYeKVBjuHOrIVgHwDrAxcCOiPKvwyP
 IteA4q45KMsoPIImbfZ1U9ieRJ53f2zRPMWde6E52XbkSeay0sBBY3sNWtXJtOuR2sd0HsDWJCp
 QHguTvClDs5ACAiFoJBBjahMhSSDFqprsepjLD0S/lymC10QzcIsJEJp03CdCE+CJchifK1jzTH
 JCZCX/iDt5ut+t3Tl1U2Ajs64XEx7YpyGmRYk045AujauUkT+AsmESJpy+M3G9J1GiSMqBmNvjC
 h7muYRwwZGuBw03b0tqJ1h3/EjuE3peRHG4WBda8hKx5e2d01PvDVc5B9Y9zrZLFPV4Z/WtBb7p
 XEkLB95R1XmCG5whe1l6g6LxpoOeNG5CFQew25yBs7FH0+PC5PoROUi3FL1NWnC/BVF6sleFYlf
 elxNqFbP9Z43hsUYZrg==
X-Proofpoint-GUID: L4ivWsOaZU1O8_FP4Gr26zUvBmVNgPHz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3zTX56mz1VQm
 hMNF92hD+i6QpHaggwtfuJPlDwuOVLTLV4EH65qFoB0AIvN8jMjmY6xhlUqd0Ky96XuUD03Mhz8
 z4LqX6WbqRXUn2bk8zmntF/Xnz1pYSM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

readline() returns NULL once it reaches the end of input but interact()
treats it the same as an empty line and calls it again. When stdin is
closed or redirected from a file without a trailing 'exit' command,
gpioset spins forever, printing prompts and using a whole CPU core.

Leave the interactive loop on end of input and terminate the line after
the prompt so that the shell prompt doesn't end up on the same line.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioset.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/gpioset.c b/tools/gpioset.c
index 28eaddb2a06be3d2025f40b0f1c50b73a84ee0e1..97c8238bc4fd32d82ab239c7477dcc51f735bc61 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -677,7 +677,13 @@ static void interact(struct gpiod_line_request **requests,
 		fflush(stdout);
 
 		line = readline(PROMPT);
-		if (!line || line[0] == '\0') {
+		if (!line) {
+			/* End of input, terminate the line after the prompt. */
+			putchar('\n');
+			break;
+		}
+
+		if (line[0] == '\0') {
 			free(line);
 			continue;
 		}

-- 
2.47.3

