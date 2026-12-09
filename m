Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829577;
	b=rg9LorMyTm7MvCWGiw+UpVdi/bbVvUjps9EuTVo54HYOwsUDdQV+fIwnfkXoyafVpPGQ
	 mFKmOFfvNbwC+qjg2O7d/C3ssK8Ib6L7yasNKdR1q+zX/dgNuoJb1EKpYHh+GGW2EcT9x
	 lHTs/6rMdLp5K/KrHVdHmHL6AoMwmh6UDo2oj02AnM/Y4DqGgTl3YTC1tls7n1xhOy5Xd
	 LtHeXoNgGnuDaXe5Ef0tu1HALAXyPx3jx8JQAVD5FwRYHN5isT1l2wcoj1AfuSbX+zbtC
	 06IwoIt4SOyo11QcA/CKwUxmF3+o9a0t8FHS8aLGILuvXpil3JnF0GdLW33y0QsZjdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829577;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=poCCqHB++TG7PVzrReJ8I1MLybaiSRFLJfTvRX1YI6Y=;
	b=y+GgzH9TEqBcsAlNMIdRSEFFmBODeKMfHhx4ZcTJ8fdanlVu3CnOfBKcLqztSuj5XoXp
	 wJy3IZGX/BXrsGUVr6VbiZlm3p2mAcCyfDZ69T2pX6UxxvzQNu9p/IWjUvX3KdR1Ck4pq
	 9FI6gygDxeowJkwHTYj50PcYWIImagAFcU59z7pPVJ2PrBg5taLqB3/MRUSa5sQHHsqiP
	 Yvyj7UxMiUy55z4rV0zAz/uL/3EhO3gKalr+ZBJBB6Y9ASvOKyhitj3oVZj3NEqM/qA40
	 InffQLG3xAP25KokIvBxYbGXjrbrldJwYJ3ILnzb+PTSCB1gbnD+KJWC+c/FZzglKeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hure0jjx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jj8Vv+1b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4521C606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4521C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hure0jjx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jj8Vv+1b
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhcd1062992
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	poCCqHB++TG7PVzrReJ8I1MLybaiSRFLJfTvRX1YI6Y=; b=hure0jjxQypX2nXX
	94xMQC1mMe1tizq8kSVH8tXGOCHdw07VslMhzyRkAxOrkdiy4X/jh1d8nxKE/TyD
	SO26ExHmhAFcNwfQO4cLtm+YJD6lVKsTLqOaLjfXZekSIlwlGJsKyWLv/KU70xiL
	+xvsA2F/xmETn4XC+ljFJSdGF/Z0v2ALQfTEDas+8pq2IiXpqykNbELSYqzDAf2j
	v7hE9123rhGgK5DTNbF18ycS71c9scod8y1iHXJjT2b1rJ/T/5j3f+ciVektWJ0B
	4RE/1JeREhg6b5z2y3vCzN6T69i72gvlfQJB8mv+Pl3mdczglsoRaZF2gxeIa7rx
	qzuF1Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs43u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:36 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0231ec44cso148371e0c.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829556; x=1797434356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=poCCqHB++TG7PVzrReJ8I1MLybaiSRFLJfTvRX1YI6Y=;
        b=Jj8Vv+1b6u8rQzdlXxg5P9KWKU2qsIuCxA87p6Im0F0NGECSQXtjzpUrDzqqTBNR9I
         /HGJTNduZdl6PFiKUeZP9oZudKBUC2sPiz75J2eR/V5v0lqSskxbUgPoa1iEnDT+FWFJ
         +pP561dHug7vLjGJ6gDH9T9PhQ6YCei5PidjzRYBOxdcykGgv+ywTUp5Tyr7C5hPjpn2
         dvqv8LvZaq4WLb7f5LcsBmIXY7mmehNcC8RzHhM4bOL+tmp03un3zCV6x8Djpml+bn+M
         sR8i2v186TRgYXwgNeiWbhiMgcw6KXfBeDvXTVL7ZynPfa9SECs2neccwMm9Rhog69xt
         gfig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829556; x=1797434356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=poCCqHB++TG7PVzrReJ8I1MLybaiSRFLJfTvRX1YI6Y=;
        b=zeDymwvAGS92H8o2TOm123NhfceqevVNx4xcdbyJOcvFp1UPojtIegl1b0Woh1XZMI
         ddP1ux2Ido+AKgzBxMuMr1qbXIsa5M/0toLUzr3/l1wbXKigmstfSLQwyBDxtbk0lWvK
         HYBEy200XDe47CuRPFQw9GxP6QGKGUamM2rlnkgFuV3YQbwTCw/icPQGadCKH/W77ylg
         Fd2a5GBc3+jeDIrEu62rvzwJQ1hQ+HY794uRPzhjQ+EuFutLYHllQf9STXpeIxD0kNSI
         8Dr4xuGtl7SOHohn+iYLDUNTYkqfLaGSGnejYYjgJhdtGMTceZyumcGDweJdN2Ps/PJF
         ofkQ==
X-Gm-Message-State: AB4q+uFF31NVIexSLCeyCVOxFKcr/u1CsdkKNn4u2neHN1LTLRlfEz0y
	LufUN4xjEeHc8pyiPOjA1mVhkhK861nDroKZ2pTd7MxYatNYToH1lZ8GRLW0cm/fJ4R8JEbzl3G
	b+6tu3uLSFHggkyoOQatT8SLYm0JfbPWl+nncx2scXmkfgMeE1iwvTFtKmotbJxc+
X-Gm-Gg: AZFdTZda+QQtGfKkmVQj7Hhyu17VC2+Z9eu7nVTu6DdIYOGmzPkHGUX+hJH7of+Suio
	koCQrHMbAeqvxyb0LZrxC0dKkjMzvDa0V3+CWECkVhwoWhnACqOs468GDrzIidpzlQ+rBFA2Ygt
	xcpRULc0l7pvMsbhBpCNsmQBahy1s3xYYP0VlhThuv92CcBWssiN9b5OkSw03Dfj/024KnYrnFo
	oXu23aAq/Tane0ddPhZ4RXI/kZQ+wvwSWjDuTXk8BiYhKDofxU8h2PP+ObEvpGFb3jcKsH9+71z
	P/KErnguuexS9UmTxxQ1ri0WjQfRyVsHAS+wwjM1B2D7DY/PJsVadXJjYJurpqj74N8rpNBxFeb
	GAN0yhAqtUm45KE5H3dpTRLZ2gjrj9U9KNrfIZIExm1lvi2Mnu7sHlHNdod/a1IEjzRJ5H/HKzU
	8uPBnBdp/UNHMIHPfJbQgP1pV76sjVnKONBOCS+eWThjPLr40P
X-Received: by 2002:a05:6122:e16f:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f053329038mr963618e0c.21.1796829555457;
        Wed, 09 Dec 2026 07:19:15 -0800 (PST)
X-Received: by 2002:a05:6122:e16f:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f053329038mr963570e0c.21.1796829554780;
        Wed, 09 Dec 2026 07:19:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:38 +0100
Subject: [PATCH libgpiod 28/38] tools: tests: add a test case for gpioget
 hold period on many chips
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
Message-Id: <20261209-gpio-tools-fixes-v1-28-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1594;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=F0qkSQXztXurjAVbQiyyT7KQHeY9rNmRCPhBWGckhHg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE+O6fx43CxFHh1STwpy9GgidlKslAqkSe4b
 ZbVom6LGKCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPgAKCRAFnS7L/zaE
 w+SxD/0W82fct2VQwoUNuEvNSPlJVvcVbhMzcYH7RURKXc1B9WqPchy8iyFUXZASI3ESPNWPZSB
 bMBx8GTyErFGZmgENgBKMX3PceLNIykzaxh7lmzIswV10Fa+0ZyzOUqT+xbpCZUZfGfaR2Xy9Xo
 /hwxPrcd3/vDNSQxUE2GwMIIKaCxeOpMcLa9TRKWDqw26/NhrXdnkFDBaqfQUQkPgjeGCE1BKkC
 3E+Cgbaj9GFaQHO+SG+MD1ZFqEOKWTNeB+XVCQI7Ztw7gm1V1WPLp6VrHdMT6eS5a3uFo5S5sSw
 9lYDqAmjy9Kl+1dMX6s91lIZsh4njerZJf72MXXjGBhL4HPm/0vWwua+6iKoIczO6ldtCq26mKn
 ic2kzyytrXMiZuoBRR02NOMcMme4LRjSOjlBdYS7o/cuXhEHsowi1oT9ug8cQOlh9e40baoD1zz
 pGiDpDJO+B49d27yJYfIC60t4aJ6dZxntx8cR1wu3Qtdc3xKl8oAp24eJ1yb+otS/fq9cj6bHu6
 CztLS2TYmoRvmOTtQq3uR/8a3R3PJEo0ruhMb9DIy8VWEdenzSONl+u/328gtUZwIRMUkwGzKBi
 HndcVwysr5NnaAyDs1HijiOZDvzOvaXr90+AjxfIXZRtwmrjRFZX0yCjzbNdipN/Ag1BjZpeBV9
 eHxs9LBrwk1z+BA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197188 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=2kqqI27PlJhf01QH32gA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3fIX1NEa6qgY
 LbIUWGbhlVlawMnn5G8VyNzw0qb7GrD0Z99pEC2LyTrepdp7aAlt3QrLMXZhX/iz1SLhrrVce/t
 9IezJZ5lJSj44cJn5L3BV7RjhFiSoJg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5vZrKAbycDeN
 laCnsizheQmT3RFxDRpqOQcai4HLmVHr66+AxBvMQegJB19aHoeRhw/Z5hoj/6Kwo0swMQnE2BG
 v8UxD3QvNP3AZXEczdKZoVM1W/mM4J6aBsSG27LqYg6WZDZ7uP3KdE/429orl2PyMS1t4g4bOo8
 BMR6+Ap8SjbiVhIXlYtIdGCKLlXIsOxBYfiWRd6tn/V9elcyKbW31UpheyAxZO+HKYQgfupVCVe
 M31XnXvuBkKp/mkD3mtOW8VUeCnqyWlLi/yvPCWdbB8T9ZuDm9X3BO9EpcR7dBA05vuiJg44GuK
 F1UJBQ/RnBWNG6lrsC5g4T3Fh0nxznwrj8qzqh0ABeURq+Y4WalU497iaRIFKi1psey6cQZVq6F
 UGa50sV5y6TmZNsmGQ6tcuT2AZgdgznO0fBjaa6/shBtU9I6erasqMbRJ2MIRevbGR9gLn2cnog
 MaQ5NzWzpKCh0eGInfA==
X-Proofpoint-ORIG-GUID: TbakpMmOwAU1JJsboCf_cOGmNuymB2xQ
X-Proofpoint-GUID: TbakpMmOwAU1JJsboCf_cOGmNuymB2xQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

Check that gpioget holds the lines of all chips at the same time. Run
gpioget with a hold period on lines spread over two chips and, while
it's still waiting, check with gpioinfo that the lines on both chips
are requested. Before the fix, gpioget only requested the lines of the
next chip after releasing those of the previous one, so only the line
on the first chip showed up as used.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index aeef5ab0ae245fd71619d800a922397905b4e8cc..bfefb7a0f08ab96c13f6d697ec4ab15441a5322e 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -741,6 +741,26 @@ test_gpioget_with_hold_period() {
 	status_is 0
 }
 
+test_gpioget_with_hold_period_on_multiple_chips() {
+	gpiosim_chip sim0 num_lines=4 line_name=1:foo
+	gpiosim_chip sim1 num_lines=4 line_name=2:bar
+
+	# lines on all chips must be held at the same time
+	dut_run_redirect gpioget --hold-period=1s foo bar
+
+	run_prog gpioinfo foo bar
+
+	output_regex_match ".*\"foo\"\\s+input consumer=\"gpioget\".*"
+	output_regex_match ".*\"bar\"\\s+input consumer=\"gpioget\".*"
+	status_is 0
+
+	dut_wait
+	dut_read_redirect
+
+	output_is "\"foo\"=inactive \"bar\"=inactive"
+	status_is 0
+}
+
 test_gpioget_with_strict_named_line_check() {
 	gpiosim_chip sim0 num_lines=4 line_name=1:foo line_name=2:bar \
 				      line_name=3:foobar

-- 
2.47.3

