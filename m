Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829510;
	b=C+FO6YBab/UZSRWgxu+gbwyxFb8J8RVjSCUARgLba8oZMBtiHaDojC9eDylUimdZ/lKZ
	 EuOEqueMvbNtvHWcn6xA2XfsVrl1hWpaNGRc/RnxGU0ya9+JtWQyIkm3QevCUy9SFkzUA
	 eabZIScOObtYNiy4x9MjsuVPIIMedNEZYBZr/ILWHozxUwydRu7RuwV0mjjjEmJ0MNPZG
	 iiXDkcc63M+FQ1LRZylkWktXY7qPsUFrRf/4DH7SQfdgf+cpNky1RLXFSSjL1FkBst+xj
	 eVAgiIfZ3/Nc0FLhVq5Hw1HNjhRPaMo5qmbsKMq8LQDlcsjnGoU7g9QzbVw5aaqvRCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AgXjG3i1RZRhhDapQiXdyhoBdKAtYZ5qs5EKcn3XaUM=;
	b=YwobaKS8grOCpOCG64BSqUF5Kciz8PHHrkIchF46Iy0V4oOO19locOgB2Jr95d+h4JjC
	 G1r/asKRKszyaZ5BmJRxc6HPtUclIJ5BTWLfFtjDPGdniVV5WslWK7mqCtKcrHF2RjtAo
	 V/u3KKi2lWB8QncstxgxSgSUAYdUdtW9nN+yB2AQ4/cLwWztlcJrH1mBwBGWy5+B/DCqy
	 /GjCfj5ZSJ2hwVJR4/Og7L9RzbOEQjg5zyoSwmXigV9nF32MN+21XnX4E9O5oluyKGtrk
	 GhMtDPY6PdEIyDfXIw8xLciIs+JCiB212hnCIEQ5LyZeO0YGkgMWa2uFrllMUpymPUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g+9ReA0L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTf70WzV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C41606A339
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C41606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g+9ReA0L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTf70WzV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhHZ1062889
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AgXjG3i1RZRhhDapQiXdyhoBdKAtYZ5qs5EKcn3XaUM=; b=g+9ReA0LhkS1CsP/
	F74iDE79rE2LPY4S1LHnbd+/9OeezgJ8eyk7XSLY8+K7YZzUNkCN1dkxUomlJrIV
	Wl3c+kstXvAiOZNBbylfP4qAB9v1ehGxRMQr4fkMSJfYkuSCS+himMXPeWdINPnG
	rdph0MjeoqVwxcfxmYgCEVnwkaSctl+fAj9rN0XLVbkm5EGBeWAdXmnyA4TUKIMj
	JZOREYbsQ/QJ4ttXiiTIPMWt1sfxc44rmRVh1y4aUfpMRr2CTeH9Ze4fQ1Q/cLIU
	0VCCR/v92YikvagY77bzKy9exy62sVNSjuIMnxGqSVTBHVyWIU2y4fkx4FoQCQGK
	Lph+9w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs3xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:28 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f027512d09so777581e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829508; x=1797434308; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AgXjG3i1RZRhhDapQiXdyhoBdKAtYZ5qs5EKcn3XaUM=;
        b=dTf70WzVKG5wGNAST/dr+2suV4z8kixPdCj3bsHGgPoac+mxBCQefSZAVuI5i+jbK8
         HfNIiVcxLzDj9iCHNTgCi6kdbI4MOv9/S8UH9uJWZSuweiA4RtpRpNgB+xk2MghKA+4D
         U4CDvV7iRPu75oCle4xYZNTGxaL/TXFTVA1J3pHCzbYz3jhiNZMtkEsSa9PPITD36L9E
         m78mHTRO+vbbKO2NMudmW+mvuHBn7rEKC73ZQNiy5H89Zq3pXcD6c8/LjGkkMc7g7MTS
         eOxhhuuPMBX7Qjt7hvx3J3d2mFI/fGXhuN3RcKwfrX5qsffCNgknVHtcRjsBM3rpAtJh
         kHGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829508; x=1797434308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AgXjG3i1RZRhhDapQiXdyhoBdKAtYZ5qs5EKcn3XaUM=;
        b=vNK48qnHEnFzqr0FD7pSXN+B55dMOL1rkdHhZwih+j9jvjpSQeQQ5sx97miyMA2ptW
         MBUZIaS6uk/dZplaGrsXB4GTiv4SGOYC1yGyeDup4PKt+5V1yDgaiIfGug7UzncNSzHO
         Ocj9sSfMj+OJttG9PGsfzCFpoWBesH/2fvJCTZ5q7ncEVXBgw+RWi5Se6GvfdnkRFNPy
         BT/+nh/0x/GmU39VXUAQ8Pf2hQzqHXFLLm9M4vUcE7Q9GRNEmyIFbSJaQcjIAoNdnWuf
         StpaB4cmgwikuh2vkmF3NITTkbCWAWYogl8vU6ABl4WCpXaAw8q81M44d11JiJv1ZgZd
         9vDA==
X-Gm-Message-State: AB4q+uGJ76ZpW8Q0n4Mrxh5CcPq9aLHxGxHbNW3z9Djvxv70raSsRvYE
	tOttxmq3zWXNY0Vr0c/tFHxRh0iEmZzzanZ3WIL4E5wCGmu9k9lNBDFWOlPUJXXatHn8+7uS8TK
	jlyi9Bo13qPsSu8N7a2mdYxIEzjruj9GGY39zZ8Bg3W4gbkOW2vnJZsbucR2QE16EFpSSgwA7
X-Gm-Gg: AZFdTZfbjQTqPG4H2r7v+qWqgL88Mm9PXJHysxg9/W4nYIbZLv/Eu4F5mFz2aRd84xp
	l/YUEL7iSdO7DSdEgIXh4UkGFyFcDaoOei9NAPzNpCFbgeN7JGlDIbOeOUH9Wg/uUWrZckELIs7
	EkWQqeGbSJT6Hifnd6x0jhAjY1qaWBFK4xLMLpJ7vVnQKyRYtBKftbTdSloliL/VgMsg+dt8c1L
	Gch2v+RfbRE1FQ3Jn3jjXUhx0S5VPJiufXPLGHqgcvJqh+wUFczClfstHE6NfGjwIMCpvZ0BXwL
	/el1rGKolcHPeTAak54a5Z2lUGdMrHiScbmUCtZGI3ywkdHwd52kzUWlSe5HRzGva+UVvePx2aB
	NNy/1d+4BESCZsfWrwvTRLwVG2n+y45eN8yqJUh5sw/p92eB7dZn4lFsAfvLoP2xlA8EQePkUMV
	57ldUGBhKKn1jOLJ+5NnZJHnTb1X/TpD2j2BIy9Idn+gGja+b4ZZBbgx1bO2O+Lxc=
X-Received: by 2002:a05:6122:1c0f:b0:5f0:fd1:c8db with SMTP id 71dfb90a1353d-5f0532d1348mr978544e0c.6.1796829508321;
        Wed, 09 Dec 2026 07:18:28 -0800 (PST)
X-Received: by 2002:a05:6122:1c0f:b0:5f0:fd1:c8db with SMTP id 71dfb90a1353d-5f0532d1348mr978511e0c.6.1796829507829;
        Wed, 09 Dec 2026 07:18:27 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:27 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:11 +0100
Subject: [PATCH libgpiod 01/38] tools: gpioset: fix a crash on blank
 interactive input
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
Message-Id: <20261209-gpio-tools-fixes-v1-1-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=c8QVMLMTBNlvWJSMyppG6lfTBMNrdRr36g1nxA85/rQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE6Eacycvh6pRx8X73J5rlFBuwS5Jy8UGLM1
 WaPKW8MDTKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOgAKCRAFnS7L/zaE
 w0KWD/0dmMiaXMiUT2Afyu/1487g5vLPBveUQeJTz3zYs1o9+xRy/myHn5uBoFDD3oyY+K7pYWI
 vPxw2L2rk/ZPhpky9IPoHLGn0jNtgaEJnF27qKfhZcfWxLrLSPyKEUTIEy7AlJxCHkaRdRmBRjX
 ySLhfBIVgxYBOVai56UnB8yq76dld/Rz9s6MCCxWFpS8gL52z468cySi9CUcv4fQsl19WJE3E5T
 WwrGYrLXCytkUiYJwO41XU8gE3oqyOAR4NoA8r6E8rv9KGbDV6oPCFTBUl6oIH309lYYkgbWVrr
 G9RF4ywLRS3tyrxgLXR8Utz1rNfAGuIjfcgYL177Mf5pMJFEFxOkW0oKLuUE4+JD2tVRb9cMhfL
 OFM4BZWirBFQFkCCStbCV0WLUs26JpGPgP2uquKEPwDrvbhLy3Fztn+X81TWr0eSAjg6I4XoCtR
 vmpp0PkuXkeHE12fj15xZBfmM4s++HpetP8jmYTIZezZaZnkMylQR8+3+HshLBt6wYX6DHhWt+F
 oQx0fz2STZCCdz85a/JHPNXXEQLcnmMZOhdQIVFXUkiDoyLJP7a+jQDCGGSDM9JTEsGiBPxyldW
 0W9XqB38GBzW8AILWdkdEfT3o/L9KlTkrM0xU2u3jXsnPynACIGUaRUgRXgtWG6UEU1skaJA813
 aQjlLmcEcKXdl6A==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197144 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=6Y00Z2mJX5zilu71XdIA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+vIf1o15cQJ+
 6X0UJhvTFpbkjMUYT/mZWl2ZcpH4ltXUTbsk5HFFUs0279qknXz18H2znut9LWUuz7vC+IGwB+m
 Prh8+FqCKALQW71/YrgtSl8UXFWHL9Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX/1ReyytQcMYo
 CJp42phW0E8fB/XYxZz3A4dM3EjY8xVdXuKd6ACAIJp46xiaR0N4DEkYjE45UeMXzZlpxYUL5Vv
 a385Ss9fPr75RKwQx+nsQxjSr84VM8xT5Aa/1fNnz+Ficm4lGp8ykKLZXFU5vu3csaGCcVMPwzE
 0x7hyVeDMrOXyqoDYxY1/HgmBnkFgaAzNGepgztk/lkhG3hzftsUKem27eputEU2Qu1ZcubzROP
 9WB3l2N+kBF13IGCxv9Ai37hk5q0HCTCoqsxWLJ9HXUw4Ipuj3nAY9S1D+Gx7EknYn5bK71NNe+
 FZD8nQ5th9ujroR1ZdpmBaKkz1FR1aeTeflB+UZRioxisGXJoXq5mSkFMwshyMSi32OsBMWrh6K
 KYgT4BCcYyYqa3Hrp6SbzkGMN1YZNfXzkNb6XvVb/xQbfJyQrgardiNaC9MjNocLYClwN5BTPTY
 CojC0yoNw6ICtbTrcTg==
X-Proofpoint-ORIG-GUID: U8efAAb_vcmNCi85lfjkEHMZaZTyWCOp
X-Proofpoint-GUID: U8efAAb_vcmNCi85lfjkEHMZaZTyWCOp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

A line consisting only of whitespace makes split_words() return zero
words, but interact() still dereferences words[0]. On the first command
words[0] is NULL and gpioset segfaults, later it still points into the
already freed line_buf of the previous command, which is a
use-after-free.

Treat a line without any words the same way as an empty one: ignore it
and don't add it to the history.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioset.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/gpioset.c b/tools/gpioset.c
index 87055b2e3ba36f1b5f788c21671514aab9f50152..28eaddb2a06be3d2025f40b0f1c50b73a84ee0e1 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -687,6 +687,8 @@ static void interact(struct gpiod_line_request **requests,
 
 		line_buf = strdup(line);
 		num_words = split_words(line_buf, max_words, words);
+		if (num_words == 0)
+			goto cmd_done;
 		if (num_words > max_words) {
 			printf("too many command parameters provided\n");
 			goto cmd_done;

-- 
2.47.3

