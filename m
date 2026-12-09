Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829541;
	b=fiYONV4+nuBQJHA3QLuVI7FUGtrN1Jj5GMb2mn/uuVCe99vKFfk5rHptcagqnPh2okUX
	 AfwagPcq2WH2II/XuZ+TDn53XldGSt5f6HSM3EaunnLMAN5JFbLhdF/tcC2Bzv/lWEhUv
	 X3WGBAsQZYRJhfp/Ldef9QGJ0cSLP5ajTGmVs7BhCWnUl9VJsFPO2Al2ob9wvURIPOTbk
	 c46VNLT5ds/23cnb9HnNFL2RKI4mjvk6qPjdmrcl4ZV6f5k8z7COOgVwzB5mJCjsoymk5
	 3eAATni+41Hf6Xl5o6Yvop4muHSUfWvKbuVBZijMbAVv2wKfNZTSbk3/5xIZ0g67zmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MJOCezwL8CfkUy2JEyMBj1+dGbaN8qeJi/U0GSRhGfs=;
	b=3WTui0dy4vgedQbG4pzOKKp+3kNPcgulsVCIA9WKNefnHjRvOpB1YCcuPBS4rbyyuSpF
	 PFmcAZMEypi7+R3kC5T6rz4Un6vTGj+YZQQUYxxN1HRc9h+Spt2VuQg5ZtNMmhzsOGY/w
	 DBxi3RbNR5g4O4M1tu09dv1Vqt5TMPVgepkUIu7np9lyrGq3JX2Sc+csGn811Lo4ZrSLO
	 s+l8dsrhWmlJXOojQQgGZUQS7oGaV9P9Gla7EYty/A+cxSU4UvS19r9ck8cc6cZbUqdPA
	 X/fDsOImQ7woQj0lkoKDPdCCc6I96pTqqvyM0zaGJo4Oq3AkG5GlyMbrIBeOTL92iXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iYCL1vYw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CVU3SPOx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EA1606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iYCL1vYw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CVU3SPOx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSdI3665761
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MJOCezwL8CfkUy2JEyMBj1+dGbaN8qeJi/U0GSRhGfs=; b=iYCL1vYwM+lQJMOu
	3Et/cYgBkxUmX3U//WXu2O4Eu8QMXns+qLw+m+VW76gO4eg9X3xOAoJFyGC8gmp3
	1Hhm1IzPK9WEHBHZjex8bHeuLA38iJclyoylz5CiClueAsu1oi/9PGdc5pi0IsNv
	YB/XU1LuX4dNLVNYeqvs0EwtMexWVjsePxzsAbpRvFfcj4RPHzBzzLIWc/XTMntk
	pj0pMkxVGVxOhOpZP/36dC6097b77J1DEiEB5+FqBw6v8jsupsr1UMXK4ATDk/AE
	+pqo33J9F7mAjMgN/T2u3evm9y2cgTNs9QPepks7pc6NM9GEcinnCM+QkIv10apk
	ohYoVg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aba0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:00 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0286c75bfso279505e0c.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829539; x=1797434339; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MJOCezwL8CfkUy2JEyMBj1+dGbaN8qeJi/U0GSRhGfs=;
        b=CVU3SPOxJ18otdOgSPcZ5y/9cUyZL8cfiOrf63A7sUisoT1roa1hOxYRVQMFIJ2YND
         vzWDG+Oeojw6gEg2vGUpGLR2U4mxhlGFgbGVlBhWKPJmhXIqFbHHF9vB+pl5yMdgOwCh
         kh3nWIDS+Ha4AuXqACnBMS9vzqvMw9fLILe1ESqamAKV2vHue8JJnZXNklZdD0gcaEPs
         FUj3R01N5w8f3WIW/7bK+4llpBe/GmgMggTnceRQmlQPQWzu6ZCTftCSt764ZBVh92i7
         UvwDdB7Ko5UhktiKSA3Ccb1xjOJ8Xtel6PbJvT9x4J3ChDQOE1qvrQ1/6t+Qb3P/IMqF
         Islg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829539; x=1797434339;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MJOCezwL8CfkUy2JEyMBj1+dGbaN8qeJi/U0GSRhGfs=;
        b=RURQ05DWCTH+pLPOuG1l83tugP/bmAKwMUkasC6bDpGr3o7B0Yx6BCtvJzRozT9cvB
         1HgW8x4dEk4nhd1tT0Vkxc4lbkC8FalgVuz8v5pZ7UVoJrHugO7BAOkFtNgNuISK3Qdx
         rwaAlA13Cn/4/ugXkJx6oFIEUbod5DN6TcbF0yHWdVgtMnLzxZR/xoAOh+5Kkhu/BmgI
         PK/VGXmUPrGKzhasdnAe5DzyAFjiMkIHxeABtatiFT7RoydP9EJ7N8XqYmXSmF1QGhYZ
         6qy14aBDC+l+Ezc5eFWYhWGiuWD5pcHsVwObDMEJT4hVBiYpW4mBgucW/s69RFn4eiNA
         Sskw==
X-Gm-Message-State: AB4q+uFO/OImAyBmpPT8Dvbn46pmBo91JwwfSF7ivmGxyHjmkq4nnM+I
	x+xINCnACKQrJBUrGKIZWw0U+bCEmzbZZYAhNbJ6yAhsfcOxvjAE0v1S84KppBQ3ChmHjyzHK28
	Jp4EChmU2nJiC8k9HJvTxqVJsBSkjAkDMOLc0PjBjA+B6BMuV47GcUoythQRdaiQ66sGYZux0
X-Gm-Gg: AZFdTZdV1frPCLcRZQIrVnGWC2ma6vC63O7ta4FujzDxV0xgSs6uHn0s1MBttdO/20h
	2+U4exiW+PXaAIj+joP1C1/97aov9zQVMEmCvTi3A1UkISzZ3UtJesQh5JMCRWt/YVIYt5MArRx
	GIrwu+vSesS9NUMJjipFYtlwc1a9BTopeav9yJ7njSO1jVwFR8UWH0oW8WAYQui/5CI+5wquEBE
	xN/tFGHCYttXSLmJac1/bPi4vhIxSXA91G2sbEeeXrLGnel2RPe29PMHEj1Fc5qPaD/VaGz3RuD
	ysE2Bv82lovtR+U4LwiOkU547hUe9ckCS9/lgIb00reStYwi4MyJIas7ruOARyrQDAOBAzPh5iu
	eMb6Jr/VnaKRQZMI8SFAJvprktnQqoNeWOrgHOXgFuOI2rX+J/ND2yLPJJayT3DwQaRMffXUhuK
	HNnMxecMvdAZATziEuJSHSokrM13VjBCZsUPY+/diBx8FceKm5Z9ZVCnbd+XU6X7A=
X-Received: by 2002:a05:6122:4f98:b0:5ea:94cd:c5d7 with SMTP id 71dfb90a1353d-5f0532b546dmr1030035e0c.16.1796829539301;
        Wed, 09 Dec 2026 07:18:59 -0800 (PST)
X-Received: by 2002:a05:6122:4f98:b0:5ea:94cd:c5d7 with SMTP id 71dfb90a1353d-5f0532b546dmr1029998e0c.16.1796829538841;
        Wed, 09 Dec 2026 07:18:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:58 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:29 +0100
Subject: [PATCH libgpiod 19/38] tools: reject periods without digits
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
Message-Id: <20261209-gpio-tools-fixes-v1-19-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1269;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kcyr4jGGIQsY7nhlXhXDhqdmATc6yPtgAnZNwPhPmKw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE9scQVoRJFjyj1s3Q2GZaGRT3UJTvQPQGrH
 J9XcLWIyWaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPQAKCRAFnS7L/zaE
 wxKyEAC2+PcnA+MAYelf0tlb5R6seFzyu2CziTfz/yuoyqPFxkX7b17pJ9YbjnTrz7MGPsB9orf
 NbKRB9KMGQBDFDIlbMOxrM4QM+tuiw89W3Cz0vSKAO8ngG9V/ZgpMp8tju1H1M5hhA0FhJFtI6z
 nYEGOmbCs1MVWGjquZx+OQaCdnM0aN8aySuLfBvRk7RQkm4iR6D7N1HQCCmYC6GT/svtLqOWiqd
 rYhjfEXuFNO2y7/yLFssFZefLN7qBhGtzZIcA+Pd8/+8CJMSVxY6cn7HMqFjSSA781fnq/BDpr/
 UD1aLwlFSi5TJpA89Sr2/oZTVRk/7HR7ugmnysT10qmbRHFI0RyB86zwx9yhctiI4wSlmEDoaz9
 c8zo6htzD2YPblsw5vUaaQzTWCbTZHhNLHFkHmtlLl5Ub9gPCfdgX4g7bOwpT+o4iiybUSdvimg
 F1uz2bj9SDsBtowhD6xCRMTWlZ60vq3TZb1GT06guTzEEO4ruJtdUYB18DUf+5Kl5zzvTQOBIi9
 f17U4mf2bh3NxuxdoF+/hDv6FzyIIf1UyFkCDrIwSHWCFau/Twu18gU7ItH1NEqZOuwN78ju2nE
 VlXLr3povgQ1de3TbWOcO2Ja0WArxFV5adZDqANB7PTUdSV+qPo6I7CdyxBvkbiCeaCbWr0zVRx
 OLAe4CJFTmaV7lg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197164 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=v_X0CN0zBCHLfyU6oVkA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: vRHW6SIaWE8AKeU7RHZdA2pqPyrJWE-L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX6ltHeur41yHO
 XPainmSS2I1JH6hQ9BhHPdg0Ai9HbNzK7tsMx+lwvr2GdIOUsiE8AbFVjj8Fo4ZNXeLm7EPJMhL
 FeQZNPCAKh2yVzPT/zh6xLDUTfgC0gBx1ESOiijSKsM5L/nLsJ1IIpKdnJQ+N8J2QnoiNRXY/Qj
 c6RYtlGH0V4bf6/tBqV6+p2IK+FVp8WwAiS88dJdBXaJdqZQATfUbtYg67k4AbAuHiWyKIbM5mi
 CstEoswF2FOLEOe8BKgDRuHhJM53BMYQu+bNK7itZv015l1aYHXCLuyP0svM0bZN64ANFCd6Cqf
 qklrWMYwZEEoBeoNNBSjEltoPWoAC/wiY4CMan+uofe3lnD07xSBljK2SRAVt9/6U1zYLGbOdVs
 YFonOAIRkIJ5Fmb/apUDbhAZJ9qeXVCLhZ+5h+BOtGtJGFNg4cT+bEl0fa2nARcOaNLnfRTJMbx
 FvNYM5AVYo4gBhhfI2Q==
X-Proofpoint-GUID: vRHW6SIaWE8AKeU7RHZdA2pqPyrJWE-L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+ZlfYM9HG47+
 QRCrA7bNp6gyDa2fUrlUnNgVal/XLoHlsWo/XCm5rTWxKRHxLiqv8lw561mzBi1ie6lsF2OoksF
 NC0j3PlOiw1+oko4J1kBjGya8mBgNMw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

parse_period() is based on strtoull() which returns 0 for a string
without any digits and also skips leading whitespace and accepts a
sign. An empty string or a bare unit such as "ms" or "s" are therefore
taken for a period of 0, so a typo like "--hold-period ms" or
"--toggle 1s,,2s" is silently accepted:

  $ gpioget --hold-period ms --chip gpiochip0 0
  "0"=inactive

Require the period to start with a digit and reject values that
strtoull() can't represent.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/tools-common.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/tools-common.c b/tools/tools-common.c
index 9aedee85244312fe4d332d5a17d7d7700d130b7f..1562b72053991ba759d620b55fdaacea77411736 100644
--- a/tools/tools-common.c
+++ b/tools/tools-common.c
@@ -240,7 +240,14 @@ long long parse_period(const char *option)
 	unsigned long long p, m = 0;
 	char *end;
 
+	/* strtoull() would also take an empty string, blanks and signs. */
+	if (!isdigit((unsigned char)*option))
+		return -1;
+
+	errno = 0;
 	p = strtoull(option, &end, 10);
+	if (errno)
+		return -1;
 
 	switch (*end) {
 	case 'u':

-- 
2.47.3

