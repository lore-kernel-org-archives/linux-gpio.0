Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829516;
	b=acp2ThGR6TURxa6RdYzpi54efTHDAM0Oku6DWNbaMM0UTAgV8Q7s3PfsgkWZiNis3RMp
	 v+DtqH6C3N5U9XTfF7mr/apuzbD2uaYNb6ylUjdtDjQy+H1ERSbeiYocFtOFfQzh5rwjZ
	 zztwtOYiTx7wjaA0wswUVWFOED78O4h5MJU1bN2LJp5T31LiJTD4Q5AaJUcxFCiY/jRdP
	 4icMV6u12H2lJa+Qhui4PYyCpW/DHlEH+2GMFqwYpHJCYjSUCTSTWADA2uPVA51b79kEe
	 HzGI4EciFvD6NIaD5KxftLtPb+OX7eveMJ/MAY5vleRZHPLHPffYMGB5wcdrxU8IErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EUR2+h1IR1VgJQafxVOy63YsJC8wGtPYZrdN+GvuSpc=;
	b=Vta+U0kKn8kyPuAfWliJ5ls+2Prw0KQwzNlCYlKHOktsATFBEFOIZYapyYIwu3vuhd2x
	 J42K6kQ9t2+8S0QbKRA8NEzV57JCxWr+eqeD89ysrk5p/JP+f5uWuajR/bog/gjfVYMR7
	 uYkZAP9SEYQBdSd9WQRIgYdA5ngCtqP+8U8+l8YrjknOGAYjhdaQK34vTCt8gPhrSbZSn
	 3KIfKPFxBHVbj/PhukLb3lKoUg5BjkdBoC460ifreAcxymVIVeOaMxsrx2A/iDCEoR141
	 rkiIf+NeZwPPeaTRhzT+WWHeB7OEap321zWvUy7dde29+44HDCPXxu7ZpwtrI57fFMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jy0II3Qw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J11hX09i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA3C606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jy0II3Qw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J11hX09i
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASm912234452
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EUR2+h1IR1VgJQafxVOy63YsJC8wGtPYZrdN+GvuSpc=; b=Jy0II3QwlGfPXacE
	Nc4HCZq5WyCCEkj+ZW29ks/em0ZXf2EfGimriuatQEUXO4h2bsjkre3HE/fuMeCx
	FKhvJdk1WVIRXOBEvrfd3tGjH68VVm+2ZYHiQ9YMAt2jmr60d8CpXHYkg5hSna/3
	KodQYuHtEIm+DGGyN6fOqSpTDV2W48kNVMDIQb7RshKITNcZXgVgyUlRZiQzp4MU
	QD1VRSjIyVBaVbaOIbg252kMhiRq4WJ0/YrrstFX6eb0icvAen7AHX9S/7ORuxEd
	75T1O7gEVNomlDscNtL2yXX7g+VvBWke0mDJ0gM4mLTjOQ3AV1dh7+foBiZ6s674
	it8OpQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck0w0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d5f2a49so938260e0c.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829513; x=1797434313; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUR2+h1IR1VgJQafxVOy63YsJC8wGtPYZrdN+GvuSpc=;
        b=J11hX09ihLR9nuZR9cxfs3m30CrU3JIyw+fNpxjTF02+QPpAq2AXL9xujkFZNGV8yL
         uVxeBOo7mstSIroIqaQbq0At4y9h8P5w1HlrYK0lHtg8PQVOv1St3qRlbw0VtsFlmgqv
         iY3uBF094RN60pKseKyikSMs1GpF216VBh8Chv/FeN5f352+13dmAWD5PDdagnVkQXA8
         VtFu6MXnf1xi6s3a9+2IQhyXOhLJUjz3i4dd73ZqxVbtUDxGxxkOYK6UZpmLysDO1O9r
         5XWG73xXdPu4be709P2uBZyxqNemIJpWZPkdomHP/W+qiMiGNhM8n5rYnFY0FCSLtBlz
         cqkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829513; x=1797434313;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUR2+h1IR1VgJQafxVOy63YsJC8wGtPYZrdN+GvuSpc=;
        b=1StyLq+VZJhLB8baRObFb9jGEkNNz9PLnleIFEk9yeeeXhj1HzkXDpPdyho5ix9AuX
         BkM1CdygDoUOW2jyqNqWsE5pTjrIzThl+1iTXEs7ceTnYBytpDBlnhi0GqZrR/ObbAcY
         xC1VPXFYq7hff8pGde2n7tOi7vSAnRe9PzV+o/WYOmnizGE86S+VACybf2vzksguFyg0
         KR/TbXwr/+cdXDyG2Kqkf3RxlDbrkFIBTSgIerIxXNzz8saItxPvPx24m1YgMuEgS3Yc
         Lp/G5WXr9VJqJ7K0qbNuNMVU9SPv3G3WuGLswcqUNK0oDYWFC4I1KKLfehgnYYgJfuoW
         k8Hw==
X-Gm-Message-State: AB4q+uFiwg1Zn1Y7Ozs+1zQ90iTEJj+P8xwrl5+9ogIllHQigrEz36bi
	qXqYDSkEWhTjbn1WcJNZgnaM17TURoJhvrj6J2naa2jBSMf9omWGHsY8GDiTUyuSIgDnmwYy8nW
	DMGJ1tooGtNMEa67ArD8D1ZvWE/W1e5vysFDnR2HZotnFVamm+4dPHJ7gwoovCS7q
X-Gm-Gg: AZFdTZcaWBdJUH9bNCkzO5WUu/S01ABFF2eiTSxC8vnm4nSMr8Gs1ndOLyMwy0uL6L4
	pnXC8P/N1D/X19N5TrcxHOwcS1ikLxWQsGTY4gxJtnMuU1Cea2OFge56ZmTLTauCVLzn3wlfSja
	fAUFCAVsnphd3O6WXF5mnCNi7TSfSjWhSqf8ENzPZRNetQajlqbPB32aD0e5hIHZbLsQm/lYfoT
	cGbSHbgEtOzKwcP9V0t6KSE8yNx2c3zX31xO4HAHTbHeOPmgZ9UaN9Babao0bEKlYTHfvlwv9j+
	u5xhAlkUKYEVzSGoLKk5W3wd7UPwZmv/us192TcMuBXvy460IAWXiCofgWhXeNoSJe30XSnzObu
	xSPNOd9mT1OxN6zYeQyHekeiH2JN0K03HNFU9E6AQBftGOBFGU2Zrs01yX6apO9k7gimni3hO/6
	VloUUSETljgwBbCokz5zu8Ay+GWihqYOPIn5RuQPliTbWgbXbxjLGBw5yUt7/VgGE=
X-Received: by 2002:a05:6122:328e:b0:5f0:424d:6a72 with SMTP id 71dfb90a1353d-5f05332be7dmr1158284e0c.21.1796829513532;
        Wed, 09 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:6122:328e:b0:5f0:424d:6a72 with SMTP id 71dfb90a1353d-5f05332be7dmr1158264e0c.21.1796829513030;
        Wed, 09 Dec 2026 07:18:33 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:32 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:14 +0100
Subject: [PATCH libgpiod 04/38] tools: tests: add a test case for gpioset
 interactive end of input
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
Message-Id: <20261209-gpio-tools-fixes-v1-4-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1039;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=JbS2s/u4Lssu8coGoad1cRFvKwc7P3+C1FG2kLzrKe4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE7iesWuWeotjNDrFcGM1gU+JRzkToMJQSrl
 xegF9CJ8u+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOwAKCRAFnS7L/zaE
 wwbqD/4yHEseF1anLBTZwXfrJepmqXFHG5F8UeLTz2oHfOidPUTLOLmPlgt3BOG++NnBe2SUWED
 XmGJHB5wieLvAQehg2H7XgRolZEODOJzjjMbnEXMqYYGAIPHPJO7UQdAMK73NU0FKcoiqtVVz4L
 N6cT+OJ8tMxGuUx1qGwqSxXw7Ne/HCW+nvUlGmKWziz9F/Q9K1oPGh1aie7FxAsK82S+wkxL/hx
 F6g/gVEYsf64v9W9EnblmkUj48GqSdB/l2LAdG7ZxAv0tA41qYVfYwtqf0bAXVYvTWuFIMzEdPN
 2/XGAUnfMnyHBhdiKlQ2cg9tvqW5SKRqdLcebPik3H6KK8wUo9lI3DfS1cBKthfHyl4/2nTBApL
 8GAdcR36fcONt3SAqBBDc902autocJ2xZeKGuJpoQ6JjxraSOQGEgAJv/kxlFLFP4xnI08XVzjA
 b5ZX2tLc5bvLVLRPk0ecKt2nANq3dVwdpSgvTV/6BGSZ13M9GU+/F7I78bk9smY4xP92WjPPME3
 M3Ur5GB0n0gE0T5IFAS+zd9OyHcwP7N/96+YjMeyvh6r3cK3/sA6otpG1D/PEKe2SDGjA0VCRM+
 k3PlAEtx1WJKZrjsxcQJed4JG/VWC4uNJcfm38sswhcM+jhfVGPsEC1SL+6/RdQwHTeSpKp9Ai2
 hiBay3pQt6uEXhw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: dZUc3Qs1so7gWNiJeuM_34LQQhJWxxrn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX42/B6GjVF4E2
 14ufTr44N65Na6OJpvJAMw8T2XRvioWO8gcYYeXPxUmkNG/e3UCd3BeLRUubyVMGZTZVkA3t5d0
 XnOgOtn2XcjC2AlEDXSbJ0bi9cbPPRI=
X-Proofpoint-GUID: dZUc3Qs1so7gWNiJeuM_34LQQhJWxxrn
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b19714a cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=jFPviMzKfyTr6aQI:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=I24mcTGuL5hniVtg9SQA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5ImpyiynjXnh
 lr6PGv8zyOM4KfUvOPFm/IYVGFOoozmHI8cTjFrwtBHZ/9RCsL0A8c4zcnLLSLeNjRe9xUXUxGj
 qvEZabOICCQ6BpGxv1qKAp6mcLIsh1c5XLpknnv9VmfUoVBE/3o8xNApR8oMpKj1HAyDqWA/k2G
 hP/q9Si40HvXBqdBN+R/wvLr4gnm5jKAYACiXyQ2hh6cTEiz+YA1RKcr1IJZRe5lQYeb67NPXcV
 82stIrGct+RGie+0DIUiQL+OxJmp1AFlCFjn+HVKULfa+hRU0eulMG8HwsR8LPwtrjHqXe/Qlwb
 mcGljHTbziDdxFyTjcYQi+PSXMswa/3k/Q+z2g9HboRDGbIfqAD9xhNNTgwTAxeuhNeWlzNkQ0X
 XzmDMYy2ykAeuRVmqD/pURoScFMfRTt2mJn0E8+wFuQpOumnuOnqgreUnrJgQV+jkOzFSQBfuk8
 +ovIfqsIqv+F06q7tyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpioset leaves interactive mode when it reaches the end of
input without an 'exit' command.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 0391f543de72fa62987e98ad234c08deecac0e63..c56588fd0da4d3b31020eab9085565796b3b0cbf 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -1189,6 +1189,22 @@ test_gpioset_interactive_exit() {
 	status_is 0
 }
 
+test_gpioset_interactive_end_of_input() {
+	gpiosim_chip sim0 num_lines=8
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	dut_run gpioset --interactive --chip "$sim0" 1=1
+
+	gpiosim_check_value sim0 1 1
+
+	# close the write end of the pipe connected to gpioset's stdin
+	exec {COPROC[1]}>&-
+	dut_wait
+
+	status_is 0
+}
+
 test_gpioset_interactive_blank_line() {
 	gpiosim_chip sim0 num_lines=8 line_name=1:foo
 

-- 
2.47.3

