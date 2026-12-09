Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829553;
	b=QBJ3mxjrFGO6MiClDoZ5x2n4G84Tg4q8Y2I1pG8sbQNVgTRO19Wd3R0bmWN1JsNeYYbd
	 fmZtxj0Lta9lgGAyK3HU6oRTZHOEMyU+ETKiJ+MiI4l4kxUOiyBj7OjVgEQXDAj4M9z/M
	 U9LSda4aTkwLW5ya7sbAqwAFyQAf3oM1MMEprLEIrXuHPZ+tNvyOheLe2QQXAa5ZToKo9
	 Z5QyAbkczG+XPqfrGe4zE46zTxx34AHkKpDkCYzEykAvTNN/R9qhy6utUpsrjaJX5nlqF
	 eecqiqYjXWlpNILJNdxxoLJEviQ4t9RNHBVVHUEnBzttuMbkMcncmOyTHbbSuVWt6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o3eyN+IeqFdrBKBydsCPU4lki0dw5xA8m93q14GITU4=;
	b=Z8DG4ZP9Wf6Yx+ymLa368rrGp62BSfJ4Fe6tAciIFkhiHwxT535LDgxfOX1f2uvumvDs
	 +DQ9CjeGtPzk1jJzXAQtXdFdDyHhNUx44TWfxBsg1uguIUiFEfC0dDZLWRaZO01bZ8hej
	 rgIPUSHW40n8zs6GTQrlfmQjY7jzHiPzCBU9qN3NOtdIlOYKcYdsvZCOvjUuzqddoTRn1
	 QmmNDbPuBwzZG0Usp6A3fYjA6S1WnAOHK25TxG2AGvFIXfGMy6/h3PcejYzdvAN41P7Lq
	 b3mObOtIoMiZHT0rf2pnUqUwnvHsU4KshsEwrXkduyfPF/DqUVWep7+fs8DtEYkQaeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyrDNDq+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kn1K+4aw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58811606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58811606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyrDNDq+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kn1K+4aw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGFB2019490
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o3eyN+IeqFdrBKBydsCPU4lki0dw5xA8m93q14GITU4=; b=FyrDNDq+LHERA2MD
	VZLXdThK9x3H8a0bH22CvG8+kUqIcDXsTaoZz5eUIhRfAiucYt1QJrdKnDfNsfc+
	V5u9AOxJErI5ie6nFkmU+ljPk65u6YPbtEPhZRm0f/LbT8WOD2Ces6mailmGTzSK
	bzcCL9y7hgGRtlt+tXZYwA9mFFJKTjptfaSQjhAyXF/8vz3lo688EE+OnqGpgUxt
	DrMLW2zXbt82vrcfBEuHWu1mXIVq+iox5LgPqBtv/SYmR7Dtv4ImzMsi8/3ZasZk
	EZ/VtPD//O/HIowyZZkrjhe6AsNFacvavEAQIQJrPngQqwg1FboA2JQutnZiLrQ6
	ZkreRA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn89qd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:12 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02370d352so335600e0c.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829552; x=1797434352; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3eyN+IeqFdrBKBydsCPU4lki0dw5xA8m93q14GITU4=;
        b=kn1K+4aw8YI4DPA4Ab0jdP0dD/wJzKhyIruQL76WQ+OJk6OxLVj/q9zLV8TYV7h3W0
         wduqZZ+mtmsVuYlH5e/vqBNmQ4VHPiXvBt4jaZqnRD3vLJdmjgs7oAX3Maf4q1HObB7e
         JikbjYyLZgdDWN7L8HDxsxxnewP256GGk9w2f7kQ2u2R/pL+xedbvOrrS0/CHrydi9dZ
         l979CLl1At1ZUtIPtkHh/ebOS+mhRKkzuuhI5ciwpO45yquo6FkgfF8lpr7NnNcpWTxD
         iOrbpyFX60eJenzC1lz4/yS8q+bNg4nVT+2i/MUh2L4E7GTJC8E5EzEE/Cq/pSPS9XWp
         LgYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829552; x=1797434352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3eyN+IeqFdrBKBydsCPU4lki0dw5xA8m93q14GITU4=;
        b=bitS0Akh1zqP4XaGLQN3XtwtxsEhLyfFlZZ3xxyNx2j/YDt93qm1W0GPDeMyAcjcIe
         i4lps4xj6as9kisyRFPUBy2ZUTe5Skhs6jZNw59s/tQQz8G+XPxm1h7DRdAH+W2izNX8
         VMgm1yCgF1b+VdUK+AvRfSKKnVEmYCYUr4beAsJc9Ttp+yoXrDzM3YTyPvlnx0wKmKJ3
         B1PqP0mWI5zzI9Kpji/nQFYdI7LpBBnTj0RGdFsB4Wq5FOGPt3eOTB/KzMwqQgL1Z8n5
         pRQzeRZPyG7/mTYa+MJnueDTNuNdQyEJiau62e2yiDjqo3kZ0VvY+KipcvjjT/NDxTCQ
         22jg==
X-Gm-Message-State: AB4q+uGr3lkzQwFbI3pt7mBzU8ZchHvFnUrwnNx0Xk0/HDy+2pcpjfOD
	XPQTwR1eY/921CfWt/VH07qZMh9j2+mg09XMU8hcdq5oFb8/yQjrJatH5dK/GxZz9QCiDPR4LcC
	zXmPbMpTzMDqxqGcxNsfhRfMmoERf9gevqx7Gh+sa+FPwhqpDOnEak7qFrfT1jJ/i
X-Gm-Gg: AZFdTZfyN01AF5Qx3spB5OGsBeVh/bSwgXGA9dijLDGc23DR+JbdBVC6szlxOCmlMWM
	4RfYXBJqdHBzasnjj5YJAXE65bNSovfiXLDKkqii7p4aRS0Bch9VmnIXdE5PZm7tgMAhkcpqP+a
	P8segDwXmtNqpmPLQ/BtNrl8x1RwbbETB+tVqPzb2KmHUnNW8hOHUc4jTQXoKOAsqSExBmlCiQD
	u3D0PwG+rGfaCsZzK6s2z6Fa7WYsRPNWxHzIHyvNv6KmkZmf6UFIBRQW7xIuGKYPA1tHHj2WNhW
	QJuoMInU8IDUep2QCRXzJiu2za9VDVITluXJUtY2m2LMBZRdWpOWvcGSIOLX+Pgw6frMMCw0MYO
	9XoXyHjP/zl+jb3OTXajvCNY3amh+LYBcm/xWhUkYnhKS9TtuBiVrEcCPgvpVZb7/7qbt92obX/
	uCJqNdZjmvfJEL9rxwyZHSUVfstjcag7lYnaZrU+sc73an4ptp+A18oFAEbgznAHE=
X-Received: by 2002:a05:6122:208b:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f05312b492mr1048082e0c.3.1796829551710;
        Wed, 09 Dec 2026 07:19:11 -0800 (PST)
X-Received: by 2002:a05:6122:208b:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f05312b492mr1048037e0c.3.1796829551120;
        Wed, 09 Dec 2026 07:19:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:36 +0100
Subject: [PATCH libgpiod 26/38] tools: tests: add a test case for
 gpionotify watching over 64 lines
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
Message-Id: <20261209-gpio-tools-fixes-v1-26-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1191;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=G4pYTKItZhedM/6ZsLN+1rkxv+F9RViVfkSlNiZAxs0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE+fmbK6GPblVxJJ1HWDWbxOkj99ofLYV5oN
 f/A7M4etdeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPgAKCRAFnS7L/zaE
 w3UhEAC2SOjioUInTiLXUPZsDdjB+TxQy7JtCaMcdvLbgeHBzg5KqWcxeVpAfrVqSghPIZllyh6
 UK6B+Wi9Er6ZwXwZPVlk5CJxrByIQxr0T1hIZmlRZJRBN4E+fk5+Xs3KbYtu3KtMoUsQbkZWpdI
 7JdxhlTEKQaHLbEMAzW9osqU+72Cv5W2Nh8mtdtjxLsuDh0YolGSj+KnTytrAXGezGkzDkVSTxH
 nF5U2cYKPbophnJ/RcF+BeYHVbJX0UFhhJYfL+IJ5xRXCLX6f0piXkKyhgPK7gBlvIATtSB+ZGx
 KjkPqOnMd8rJeg1zXj0VZXMe5ybSElHHcfUucpqcVoccZ2o6a11xa3F2Wu0u2ZjQthJS1l9KYGF
 EROxZD4duizHuIrtF0LZt3GjxvtA3v+Ei+4Vtd3OmOGKZAX8ZGjUX7nSMdS+fRYnXgfP7XkHGS0
 gAqnZwVFL6CXMfehZ/wIdYBfuqHxMwNaVf7rQ5A+L/5J038FxrtXYsxsdFpvrDbD+jB3QGjx+1l
 3Q28BUgbJYZZS6P+asrXr9Rb9/cuREPeoNJg+vghF+9J4SBnHL8iDRQS0crb+RjgF6E82V1E4Fz
 otVucFYruJQ/FNn6K3kf94xac6OP7xPIjBIm8LviKj+OO6u89osDKiFnHZpsoM3BNgIkkwrtFK2
 fHwc3wvwr339xnA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: taNgybSg16wfBybjkl5nUJ4u1tukuUtz
X-Proofpoint-ORIG-GUID: taNgybSg16wfBybjkl5nUJ4u1tukuUtz
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b197170 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=I69OhxQbi3CeqqAg:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=O3CZmgH83VD-TNj1kOMA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzfuBHRDcuQ7A
 YXw7R4w0uFhXPo4LRRD/BXu5j6xLAehOcEySGQFXv4p7Fxr9TSVNqfWx5Q+cx8kReM7mj5scu0N
 ohZmdh9Q6el1NxSx26Gygw9wW+6cyBE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxDwGF59TNX9X
 lP/E6MM1zU4ytu8724mTOUOe82lFdJDUbU84nmc+ssxf3ZiMyIg2nvWNlgWQjtIuP3vE7gsvJL7
 4zduSCRYh5GJOVZv40MoAgs6Z33pQtb949zmvBFbEF1GrF/T5xSQmfRONRgUJ1nOUhYGCqMNmOh
 NEiFN4vCKhhbtKn3EsWLWlMJTyEBZMbMLYXo3BF8dHWPVP98m7tfVaXYwH6l10MTfuX08MW3fL8
 5vFUer2nLifGj+8dsrSqjscpDxEPtajrVGLA9mYC9KGv3ty5wYYtYA0b7eYE8Yxy5D3lnwFa/em
 ICLihqRJhsGj5LnH02W84mKK5Sm3j+JQIkf3mNF7AOGmEb+ER/7QapxfxGgBP8Ii9XJIqdUqUUj
 KkCkvb+CDWXV8nIhgxa/gyaHcfRnN+I8dOnQXY8MrgAUFETubOwsO9DAn9scfqHf9XeZBCBLHHO
 zr0cS1k/OBTpVDxtFpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpionotify can watch more than 64 lines of a single chip.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index b7d53631c5fd8b67cd3f32b24d515031b834e0d0..aeef5ab0ae245fd71619d800a922397905b4e8cc 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -2701,6 +2701,21 @@ test_gpionotify_multiple_lines() {
 	assert_fail dut_readable
 }
 
+test_gpionotify_more_than_64_lines() {
+	gpiosim_chip sim0 num_lines=70
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	# lines are watched one by one, there's no limit on their number
+	# shellcheck disable=SC2046
+	dut_run gpionotify --banner --chip "$sim0" $(seq 0 69)
+	dut_regex_match "Watching lines .*"
+
+	request_release_line "$sim0" 69
+	dut_regex_match "[0-9]+\.[0-9]+\\s+requested\\s+$sim0 69"
+	dut_regex_match "[0-9]+\.[0-9]+\\s+released\\s+$sim0 69"
+}
+
 test_gpionotify_multiple_lines_by_name_and_offset() {
 	gpiosim_chip sim0 num_lines=4 line_name=1:foo line_name=2:bar
 

-- 
2.47.3

