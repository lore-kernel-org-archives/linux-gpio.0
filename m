Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829532;
	b=Pn/hiRjW8copk4lVO+MuMmRabkc50lgWhZaCZvSQf4Rmz9UxuVbzMZqeu+g2Hkm7fK6e
	 gMU582mktFLSWUP5XaMbU9xHmzjueo+TrdHOBxUsj+iRk3kJZ1deLqSNDs28wi2hLT1gd
	 sfObynlkStv1AHhpkUy29t5oxYFoKsEmF/S8iaJI41DpWWcSkimqgX5zRmgvxYAFgw/3y
	 15hpZIfDlSzgV93wK2XsxU4Loo4AO/7YdR0vW5974BhutbLp1m/k7ZZBP/BKP/IjqWNit
	 w5ax7h4BG8A2GAHtkj1vlLypAWhSpcj7ShTfQ813JucTD7bkJnpY5UD0mA6qyywm7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uXC40IHe8c5z3aTRGxvM1TWSWOryhm7yqz7TWwU1rFY=;
	b=QPZvNDcTiDJvq2CJpA3c7+sF72/MZD/vEPnaY6K9PjJZEYCtthyIpJCOQWw8at4Hdpv1
	 kT3nne+QlG7GhWYv+3F9PgmXDPRbel2S5j5dlRdPCUkEdpwU6X9HscFJGod/3G6yNW7kd
	 OKI5rRJimAs9Yj1t3ezHH0wZJbgkyLm2ZJXuD7PgELeOczlcqf+CbUrcs5H+Hp3pEv7xw
	 L2I5rbxE2sqq3LJEXrxGrsK0vl5K0u74Pi2nkF2F/iqgP2XQcPYYBZot0YY2WepyIrTuX
	 uYbs+flBuW4yizrwyGq5QAm3oxTHuglGI3LcIzD7ZPi+O89WsP9d57C7X4TQRIAXxzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLJIk7OC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MuQOThP9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038B3606A33B
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038B3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLJIk7OC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MuQOThP9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEpwo1063623
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uXC40IHe8c5z3aTRGxvM1TWSWOryhm7yqz7TWwU1rFY=; b=kLJIk7OCD3+CZnXz
	wEjuQmYgkrqp1B0X3RAX2NLN0t6wGwNNTbjJsorKyj1IhEJ7ZUzhBE0QLKtZA+vK
	xcloMaZHU8pv4VsRbxXZlzMDZJq+SSY9rJwAjDnSyVXp79XVhzrRz0+yrh2ZsjqO
	Tcz6qhFZCIPz1Ut138TdKWm6cSwtEN/gDNO8QKddhZ708jtAZbeLnsDbtCtK74yC
	yYskjzujld8oeVokUbVqa9WgPon7tUmD6W6atjbNmm2X+jyDLYNuAnRlKM2xbz50
	dxLKayFp3frS5XAI+kCp0eGUKUacSU4ljP1Yf09bQS3LK6MFVEGIJjLQCohvWNxs
	9wUHDA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs40d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:51 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02470d521so735767e0c.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829530; x=1797434330; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXC40IHe8c5z3aTRGxvM1TWSWOryhm7yqz7TWwU1rFY=;
        b=MuQOThP9tCnI7xWZZpdSMCVCanVLbKg0LAHMQRh2vw3TfH6k0Zml+32ac8RO5ka8GE
         CYtl2RKZ+UZ54drt9NuzXq2SMytcLCkQhWarOAVXtGIgpYmBO70Y2Jkcyw+UHYr4QOcq
         NZNtSMc/EA0Ep+xT12g4j43ndPSJJXRFE2n9fwiFlwCSUZ9O749+8nfsgLxYqySyTukr
         ksbyWtDe5Ah5fvR5c8Eth1I4pvqfUsWTFqOJU1F0v+a6FwT/2ZXz/ecDGo98fGWeDpn4
         d5tgDCJpy5IrOuVPKzhP77Pc4X3EsOKWiLvcUWZ6P7z2v1K1IKnCWjVzFitvUvvmV2sw
         HOSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829530; x=1797434330;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uXC40IHe8c5z3aTRGxvM1TWSWOryhm7yqz7TWwU1rFY=;
        b=niMnx7ksh0hRNI+pTUIfGtOYVGCtbQ1Zddr3y/cFRI45CHuGRWCKxMNU6r4wjnFQ+8
         Z+QXughzaC6Gxd1BAt/zM43JRPkwXZf3MqBAbGO2Y61Az7/JORButejI1lYB2R+UkWL2
         FavvBwfU4k+FcEAP0RZ+QYCgVbrtqr0Qs22yuoI7lUAr2zxY/+RvxDQRKFNrOoELjb7b
         iV3am4x3gBg46IlNGcvHeTqYUPjqR8pxyMC+Jg8cK/M4frXdxK2MHDhaFPNTT99kwZkr
         bH/eqOfk5T+ZOtoqL7P6vi7ZIcBXtkUc1LzZyLxHslQTxrbZ18uwdrpwTvA3R0sBhjNw
         Dm5A==
X-Gm-Message-State: AB4q+uHiltRlfYyNTusZJxuU3b7SBFN55ksoXUUSTbMfbwqi8buKdvda
	m5n3K/We+QuuxXPyZvecxyq7zBvJLhedurVAFpLoQ59HIRUJacaypfm68P29DgNZtEhKtGGESJJ
	a8I/QltlhFLOaOmAilLZsZrYSxfCo/g3oLlA09SGm7QyROqiU8nH5IPlS/8aT4jXs
X-Gm-Gg: AZFdTZdiisrCB+ViSQmlcXs0WerhOQhpgLomobxEKSn2FbMOM66EggwNaeOJ3j7IPzc
	n9qHm8kwho0mcPF3liwUeLk6xljoqMdoAxjDwucZ7DbRbpTc9lQxSOzFB1mSTpBhF1bM1cQc7aj
	BqklAqVqfd5jovPQd/bxAYsjS3cdlobUx2RWZsCFWmztk758Lv+wt71wFtxu+LSQ2ihScusr3pJ
	sxvLLAG2UyEgt8zqfK5hUi42FYmJhT2bdvlmrCIIQQVe2lkJFSvXh7E5Z9DfKyLg8keiMCA/ChB
	0bhr9W7HXS6tDpdi/gih4+ICF4kDZKyWHu+wl7S5xmlp1QcRIRFJXECgaVLQ32StXGwi3gEv4CP
	XjScztfogqq4SShTGlWPN6K4srWmhrlkIvYlov7QA2TIGfNYYcVmI4cCXlTlm1besacF6bsfZ37
	OihD5IDHiljo+L7YEp1xSuZn2yAzjlS0vUDAfqv+ALacblENvSZDEktijhxE5lR9Y=
X-Received: by 2002:a05:6122:4302:b0:5f0:428e:5866 with SMTP id 71dfb90a1353d-5f05312f8e4mr1114290e0c.2.1796829530426;
        Wed, 09 Dec 2026 07:18:50 -0800 (PST)
X-Received: by 2002:a05:6122:4302:b0:5f0:428e:5866 with SMTP id 71dfb90a1353d-5f05312f8e4mr1114266e0c.2.1796829529905;
        Wed, 09 Dec 2026 07:18:49 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:49 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:24 +0100
Subject: [PATCH libgpiod 14/38] tools: tests: add a test case for gpiomon
 initial states on many chips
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
Message-Id: <20261209-gpio-tools-fixes-v1-14-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=XlSgsLNh40DS1+TXzvflWZSqFkpBQwAc39FrMnKvKgY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE8MyxmaDScIf2L7kVXegeRdjPh6d3FD62GT
 KDmNodF0BmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPAAKCRAFnS7L/zaE
 w1f/D/9HzQ+Da/0js3id6qam5F8OpsovtuU/wauh1aEAFfejKa6Z5ZOWs93fyrsfRvEYlyDgJUi
 JD96JI8V2ik6DsFZR3tHvh6eLS8Rmbx440duz+yCh42aqaNOSoCLUVw3ENhZBRl4am5DkhjwTfi
 IyC0NG7il41oxefyxBpNsf8mKbrTyCOYGMWC9vOqwKLugNp0U3Yy5aG9LqFk0zVNNtu5knB2oay
 AIGprTudicGH3pZMcMJoSNBW16FqqsDaEL5vJc0W5XVXbXTvOwPtxd2z3evh4IharTVY4MjhuPM
 mBdCWKnuYlUSRknnLH3fLNqDG5o1ni10/Tcl4Buc+RWJTl6Q1lN1tf9OWAnVMzoiT/2I+dZLSOC
 c2+b2kEybXIDNtRJbbw485L0N/o4AwsYFy2qMKLhoQA4DJV763vDEYT/wIhYQV9mJL51DzrGFE7
 nTds8thuUp06OAAdzRkxOckmDde2Ghz75vdbb1cYjbHh8DFT1dtWicFjd8Vr44CCse7bYA/O2yC
 KgYBtzpBvRAVMcjIqD4Ue5foQPppVfef8Qh4Mc8GKgWqPXr/TM5Y+pVAtFFPsnVtEg5rmcUI96A
 uvETIFPs6UoLDNQt4z/HQWzGYhY9vd9D0tJfHeuMscThjM1X/haQI5vKLGsuvu8xZozL110uPQ2
 jAiyrFxfwiA0rEg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19715b cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=98OuPZUS7OCCZywR:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=YUyMgUFQHwa2s7_eUIwA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+ta4Tr/LbrZ0
 vXAPCkgSbGAN7tWDesd4aAAkX6yNjzlwOc922Hlliu8rWwyYzzWDrc7hRB9t9FJjpmFNbGrS+Et
 q+BQiObhaoo+qG+No+8tH8DhXDcOqSU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8+F3ssLC2pAY
 w5I50SHDaxXY5LqzRSDU4ASiMlTvAzXqyFX6w1GeW8ufnvxyEn76QGSaL6iQYDB0cPUG17AcZiU
 Ctsu1iJGpj0yOdKYNV9XaNJE8eeK/Mpj+u190dO83SgX06fqcS/iuRzV9X00n8hrPuSraEfZG5O
 o3g9iCk2MqEukmjtBMeLYYSfoJxac16YSu4p3gsUlUqqxcWvFjOBcoc38l8ovZTzXLACTNPufMV
 NocewQTV6H+DU+aRhTDnknOQT6AmQQ3WVvlghE+3+wOvAMSroUPAR2sPlchx8Mh8lEILKgdw1lG
 961+zJToRWZ9oK2Am4Lee5k1NSjVsyqliwbOPY+Hj9A+446vg3wDKZUBiDweHP0nxPITM+GrNN6
 Zfp8zTNizxwij8JKSg3Ew3+KHv5OD2IDqBRC6yNHGGxka3YjP7J8Wbd0eM/XiUufdqecs762/Nq
 alMfLFag3gqfaPfBYOQ==
X-Proofpoint-ORIG-GUID: O_04TvqlaT9TxjPwR2NAw4eJ1-7kfjEU
X-Proofpoint-GUID: O_04TvqlaT9TxjPwR2NAw4eJ1-7kfjEU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

Check that gpiomon --initial-state prints the values of lines spread
over several chips once and that all of them are correct.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 49fb6d5df8560046d2712375e9aabf9c360f3558..bac669f5bce08d31f4e141fc2f87f1976c2195a0 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -2388,6 +2388,21 @@ test_gpiomon_with_initial_state() {
 	output_is "\"0\"=inactive \"1\"=inactive \"2\"=active \"3\"=active \"4\"=inactive \"5\"=active \"6\"=inactive \"7\"=active"
 }
 
+test_gpiomon_with_initial_state_on_multiple_chips() {
+	gpiosim_chip sim0 num_lines=4 line_name=1:foo
+	gpiosim_chip sim1 num_lines=4 line_name=2:bar
+
+	gpiosim_set_pull sim0 1 pull-up
+	gpiosim_set_pull sim1 2 pull-up
+
+	dut_run gpiomon --initial-state foo bar
+	dut_read
+	dut_kill
+
+	output_is "\"foo\"=active \"bar\"=active"
+	num_lines_is 1
+}
+
 #
 # gpionotify test cases
 #

-- 
2.47.3

