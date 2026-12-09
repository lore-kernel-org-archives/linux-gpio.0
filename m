Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829540;
	b=rS+6XW5ltHnYkb4XY6lP/rHa+2rk9l0kGUSGIZaEGUse7V+/xCRN1Q4qDyL40dugZSOC
	 Ct+zyX6JU8FUwcuIJ/4IvQIU+D9vvCsjo8nzSyFqvAgZmwIvER084u3r3mq+uAZFLxGIg
	 ZD/8BO7m2UBDdhcDvIgglNPaszyXnhQyXZ2qj9rO0JcDy+sNW2ZEKHTJGiPwwxvvZ7w3R
	 pZTfrePqqPEvJBF3XumLOsx7wvK+KAQe2bmSLnYby+NMBiBtlki809rW1OeMwk67oWaRi
	 sLBF7jUAkCdR8aLjY8dPP4FmXLDH4gy/vJ6uoDjp3LYCl7Eub9VKrsc9ZNKn/kzcb6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AaQIt+KuM865u7bcXCucA3NWADJJsjNExLysZU932hs=;
	b=ZkF8WGgZhbXwMfx4PJgUTDBMowZdQAGNUVRXIEuXC17D6Ko1WZ0EpjCg2t8qnBgbTO6q
	 FmkVOHg3GYPIN9nV2QNJpRFypJIHYs2cVx3ur6zSSbjFdNPLa8siz0RG90BxeAN0zus1t
	 tnBsP2nnl8viM7ZXc3uCVA+wFom9Vkb/y+d7S8AeQs8S98OMEnP1olDON0yeQVgYZc48m
	 tvH4zo68yzzfSZ4N6J8vJ04LfIagIp1FdhyTU89hX5uA6Tv9uY1UEU9Ew6tkwos4UEtOt
	 SKZWgbclSvytQxRW61rayRKxi2GDgY8XquLoqeSO/Xarz7bxlQm5vV8DOuupgU3JyZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EYkcHvMC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRV0WqMN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4601B606A33A
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4601B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EYkcHvMC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRV0WqMN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHPl1863768
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AaQIt+KuM865u7bcXCucA3NWADJJsjNExLysZU932hs=; b=EYkcHvMCzThLr1AU
	th4sHlY0o9LCdSn4ZBflGS71fzcBkzIhLAqX5f8Xx5a6as/hc+NehV2jhO4j+u1A
	FOXpVs86zMOI0KDJEABeRkuEPPXUiA2J4sGcHsg1P5OrbxMudHJQaMVWW3NBsfJJ
	AaH7tvZhu0BJN0sn04UfqEwI4F/scni4g7SMYaGgWLEIeZOZJnFmbQorZJi2yjcn
	xib3DdDmUMC9QVoJjHBfeWeLpBUheFhboYbsQ++lJ6gHW5Pj0T+Cwii0vWfb9MEj
	Aw7OmVbyidQ6c9XuUFmiWbpr7eX7Lf7fO4o1aa/keEbDJnA+6o/CGsWmZ/iRBqm8
	VjK8zQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererc7xa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:54 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0344a5bbcso787517e0c.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829534; x=1797434334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaQIt+KuM865u7bcXCucA3NWADJJsjNExLysZU932hs=;
        b=WRV0WqMNIAe/8tSHSsAGtmytHJj/UVLsIedxxM+TP61GlwYUQVQIanI8xbSocVLHiy
         yLpxxEc1xHeBRbw1+h3onQvMX0lx8m7rChD6JrDpJtTDShOzGpCXdeRenoB81iLbFFvY
         QDqA9zw34fYtLivwva3NIdbdoBGQSP2k1tQGTKKLYAzxjuluYP1RbZNrDsHeDGWnxFVU
         CPCeOjAIFVuCIPpRwQ54NkZdOjJGakwUNH1gQZrK1SqaIdfAA+TcLjFd3vq1kDpq9HZs
         090k2MJkCqctyvG+Yo/1Hsefjs4Fj4Kcb+J6FJu2HA8VIXzhOxsIXf7/XwbZiDPrvcjR
         cGtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829534; x=1797434334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AaQIt+KuM865u7bcXCucA3NWADJJsjNExLysZU932hs=;
        b=QAonKCagnIT3VnCcI3N0Ng5t6eNgpj83OZuC7wl8ZDJvmVroonUQEhOWd2t6VOhUGG
         dnLNolQ2EfCtBy7SQ4p+Uy/H4mUZ7h5z9BVRcfre0sHRDwr3RdwtftueDwlK8xjmKU1+
         Pii3rc3Fo7zQh0Osa/ZSwnfxvZ6XBZUFsFIJgTl73DHz05SzndISQfHQAZtCYWIrrmqO
         ieHYjrkS+PIYbxvl0llzCxr1pLCXShnImlcAlUVHsxNRiS/6XYOnZ98QRaF13gX2AA7g
         nsGrT3aKosp/cyp+ed5an3wGjKtZxrSripIsyni3lqzfDpDOkzu2yVsCvh4pZG3JeXS9
         4J8w==
X-Gm-Message-State: AB4q+uF0u9JlUOFJUgKlyacbxtUHMsgg64cELVq6vQoN9MAxojZ67sux
	egO+vLWu5XqJ4rkBxabzh/hLmJqFquENbBJ1RGYZ/GLGUKFT7DL6AEaXe2cLr0DWegfM/NhEn8N
	ZtO+csffG2IgugHhriviz6UStz/rkYyUB7yH+886+G2/UeHiqe5gT0gx1F7c8JuEd
X-Gm-Gg: AZFdTZf8xjIpoodjknMm7uKRv7MretN2C7nJ5jUudRfAqEAS1zW6TXrInlSpCQkjJIW
	peZCfBEzzOuhyjMOiurN/6WJoUKjp2epKbdheYfnz75ZtFdVGiqlZI5kzz8tWiUwyOPlKwjjQyP
	WMXMs8yVHqVkZi3nLVb463nyxLptB46mqJhtocHc1qyIUvyd4ZTMhCR7CTFNDxaHPk5W+HajCpW
	mOZeMDJHcUzz7FIo1ghIO+Gc6B3GReCsKt+3f6Is9qbJnj4/rrYVV73/SYSDlSopwpzwQheV8Rs
	ZYs5/auofB8tCPvjPE/J5+nJoS8Sk/Ie9rr8rcuOZCYi/rFXVODx6cHehOcSL39HES5l/Zvs6zl
	WshnyYxJvtZ43oaphUZytaNnp5DWIdtlNdlMCwmbf5Ak+QHJHZD2LzIgGBmxvUPnoQbhOYU9rpH
	cdOPLSzwhBpDSAGQcJzwGeqG2HEunTeG8zGUhd60GBlkXNEP2vhtSvdIFsoseuYEQ=
X-Received: by 2002:ac5:cd39:0:b0:5f0:1936:4ad with SMTP id 71dfb90a1353d-5f047d2915amr2399971e0c.15.1796829533772;
        Wed, 09 Dec 2026 07:18:53 -0800 (PST)
X-Received: by 2002:ac5:cd39:0:b0:5f0:1936:4ad with SMTP id 71dfb90a1353d-5f047d2915amr2399960e0c.15.1796829533307;
        Wed, 09 Dec 2026 07:18:53 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:52 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:26 +0100
Subject: [PATCH libgpiod 16/38] tools: tests: add a test case for gpiomon
 initial states in quiet mode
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
Message-Id: <20261209-gpio-tools-fixes-v1-16-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=843;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kJaQV9IBPGXT8J/Gl5D4SfjSI3/Pc4Mz19vzrvGvE9I=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE9NACSmiwztc6S2RYNDHJcmCXOiUq4MQw/R
 O9IeELsi9+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPQAKCRAFnS7L/zaE
 w6dQEACv13L2DB9M/VZatrcYotHNkwcxqVTS4UAd6ssOa8kHBvXlAto7IwoZrvJ/syitcOeNaHg
 LeITh+xFEgK3YYs9MJNWu65OXsBR0SRooO/o9awMUewgSYbxJX2CDKjRMuwtL3pPI5wK0RVCXUx
 bICuIlNGgCNfoUHhJeO+JdLs+Xbr/9lJT8PkU5RLIGadwefXaB9SR+dLLbcOHFM6lF0cEGQe42h
 KhN3DKxvmNcYhEQaB1fgcUhCmwbK0SnIsAsO7vmaJ0guEpDmqKgE9wmTuBJXX22Thch+hLcyLGD
 qg/qwymHjgdgNSZ6V2dWAsFYXoC3R9TyUqpuvaDkJDQ2KA5Ka/gYoIPa/YvKvX/wMANAfrnpSI/
 sqm2wOSe2wh9F3kCwZW6poiapM/Jir7DhSEQ8iHzZwTy+wHY4j9KOI2BqnVgWBVP1C3zxTZsV5E
 GyLMSuusLrPlU5wLYFKAMo8nOI+mT3wzxRjxfZYZAm/lyIzmBqtWor3pwMrgqzdunkcgzuqmJDJ
 z0UtDRAp6NCMLX4OGr6JGx5lZOlyeIkV8IxU93TKga2NrOt0pt4kNxRxukI9OFqvPtwIRY8I7G7
 IVOesRimAitWrOjsrfJ6ml5fY7+EBP1tSoDXePQol1GWwvKsd6uw60yQ2wcirEK2ykP6cOn98ec
 moWkTAn3iNUkwgw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXynK9krGlKEjv
 owzI+Dks6MiHI9Q5h7N3nGJD5cdpTSQpA+1QPQOS68YLghI5z3vvseFEfw1qvjgUnk/hlDGzcXl
 1PH5SGviC/H+wSSZaSsl/g/+CR5zUBRR+tMwrj10AJXpqyBUc5+8dLn8pUhhQrkrTTi8BaM2ySi
 jtllKKCnh9UsZVDyJr9TokePJmme/uIAtkkUF7frwcyNHI2vvxvnBu/fC1j8dTIgIUDXbg7DjoC
 JDRYutGqAybgxGt7Had2nVk1Why01lJbwQ/kYIVCZygtAu06dPK43laKC6V09S7N7dfKH1lcA2I
 HqWcVg6YYH7QFeQtfkyEV+k5Fs94m9tLeb2P7Pb3A7p9HCfhwR4XZ528HDE20sLNhV4Rc1Dtuqj
 x6hE67Sm/ButIe+ZBzqdvhbx5ipDsRFd+jNUxqGpWx3Tgv29JsOrxFR6PX4so467PRdgLoNE/Cd
 6yu0CCaEBba6I9tLN9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX1P4x7enNnI+S
 qppcpBC7uwW9+8w07pAFMuUtjwCZ/Mput1HT1rM4CLT0SEqmv+ZQMlZPgZiv2gB2kWboQK1Faj1
 KAM5VNHBgf1mTTESALI5+C13elZx+3U=
X-Proofpoint-ORIG-GUID: tk5TzvtDVqNlgHTuf6dAjBCrzKiZAd_A
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b19715e cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=CZInnyWGBInAgVyqPn4A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: tk5TzvtDVqNlgHTuf6dAjBCrzKiZAd_A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpiomon --quiet doesn't print the initial line values
requested with --initial-state.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index bac669f5bce08d31f4e141fc2f87f1976c2195a0..c7ba11c08458cda3058d2d37c5a42f594c5a5036 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -2403,6 +2403,16 @@ test_gpiomon_with_initial_state_on_multiple_chips() {
 	num_lines_is 1
 }
 
+test_gpiomon_quiet_with_initial_state() {
+	gpiosim_chip sim0 num_lines=8 line_name=4:foo
+
+	dut_run gpiomon --quiet --initial-state foo
+	dut_read
+	dut_kill
+
+	output_is ""
+}
+
 #
 # gpionotify test cases
 #

-- 
2.47.3

