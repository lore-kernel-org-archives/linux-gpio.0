Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829574;
	b=HYMoOMPF9KwLvyqqKuB1pTQ+QhifPA0ZQmVeS76RDD/ny6Iy6b+X8Q6RWJ09JqtUIpzd
	 pzvqjJpx5ObYVN2j6uu7NCimGCyM1Q6LBGI2EIwT08aiflHr0O8QfKpS/pKCGCwSoWwui
	 H8hTp9flp0oQ+5EXarkN5+mBUXxP83Y6sqgSN0xOnvUxFEI+vEUsvlKdkR+1QRn5qZ6YH
	 PAeqAm94cPKS/5A+G5D48hy3y8JFylIns6bKWFNHBVQ12nKVBHiI58yDKWevt5lTa8YVa
	 NjcaIjtFYvHhiXd2LLpYwLssw4uafLzjS8Er97tXjDY2ZjcD12V17l8d7Zc7IFX0/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q5b9wCj/BwtbrW+kdbQGn4DVgzungP9b7u5MlkACujk=;
	b=A6fsTTgG7+7IK/mnsvDek3vvX89c3ix1p3irucc3SbFTyagaD1JUUHZuis2UX2Z0rhYB
	 XKBwXITzAAnElZ5K0dEy0nUtzZUMuh7E7hOI/Nhr10xKJl/wFkTkXZoPYIkjtabXNkidM
	 RbaU+HeElbPUhVwih+fBsHYKeLO0xjzjHnWdMplo4FIPgm8G6MAI/Z2SUDL071bOl58U5
	 /Efk0DXKyu5vUhNlHvGLwyJjkSzE+Qwy7LRnYf1CDBT7CJo+DCvx+IKrRe2Xl6UcrJevt
	 ix4Cw7T6lTTQFgn8v9IS450px2klh/+M5ujmM7YdKWlxYYVEocZ53kK1fY02xEV2tsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h1rdGkP0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HeEBNkbk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2287A606A33E
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2287A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h1rdGkP0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HeEBNkbk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edv1D1658565
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q5b9wCj/BwtbrW+kdbQGn4DVgzungP9b7u5MlkACujk=; b=h1rdGkP0JskKtAjc
	N/TIbsAJ0EwC07mvDCY13yVs1neMRzayz5QbCx4jyecEPZZTYZWjlp5oIEtCFoBE
	oFlqQzuNdkLqLDjCxXOcRnAb0yartIGPQdndCrKONForGwlL0Ek0/rZANUFIknPK
	wvklRjgzfixWzU5wKwDy5nVILylJBmukkvKE01CyqQ5n2nXJ/KTcFXicZMRdK7is
	uEYex2VcnaLCUUQl2MZf+1498B+mcgzp3t67JoZIYGdE/g6WZf69YUZMVwWg6IOF
	FRuN5QfLkjoQpM5/D+LU0w45XFo6NIAxTUyeh4xpOb5O25VXmeMgkUz2GGDvgsra
	wcpOCw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv86tk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:33 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso225417241.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829572; x=1797434372; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5b9wCj/BwtbrW+kdbQGn4DVgzungP9b7u5MlkACujk=;
        b=HeEBNkbkro+AOiWRs7+t22cpLTnI1aCOiGNuQDgoiOlbr/YRJ4nodEcYizg8XgC0WC
         tt0vJWN83Nt9FWE0hlJKlST+TAF2u6HKAiabefDZQmx3URSwf9h1Pewpf4EjB1bheBX/
         /PzCVb+Wnq0BsylAjvaesNc1DQhS0SxwuTiE7ecyqEP13DlN4jTRt3BZp66wJYqIJAjb
         FljXG692DBvyS/gxEuoeLYU+e5Ixp/yP8U86FokTM4QSnIqQ/9ar4dBII5/dzi1edOqQ
         0OOhBGqRRBZxHb0YxK8a1G4QaC/3xbsYRq2+WYZS4U0nqfRv1FMZ12glTU8mXkh2Im2a
         NKaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829572; x=1797434372;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q5b9wCj/BwtbrW+kdbQGn4DVgzungP9b7u5MlkACujk=;
        b=MWurC7xwqHxhZ4+hg/OYPllZeV/Q6b3Xp9URmZRX8s37Qvn4GSS9ZnhmCSreOL2gDP
         6LzldthJ/XS1HjKzTKgB7M0f5gZiAPdPCSXeWaq1Wk8t2aSgNm/B3GnDwMY0sy6g5j4C
         sasrY4vX6AZwO9h0MF7vtSad1wtvjMh1ZMb+Lc/fuzgYnb4aKR/dqtCVi+l81CBVo1o6
         pdyX/ZVNBo5TDpM2Kd3QbSCYj1YXGueZuSdZv5CUhhDho1+5BT3qCGJ6MvwkWffi0PeY
         VvFBv5NGeXgsGKXFx/ThvzlUeGXfV8DjQA+ZOQEMSy7dJ1OTqDy/lDNpWY/ro8feW9aj
         LHvw==
X-Gm-Message-State: AB4q+uHIksFid3jWGns+p8B15QpamIVRgEI42gejJkBAXNBgYrdbcZm3
	QEsaC++EWvgPu/hEt7itrgREMsUvS4nbZ8yFVfvYUkDuGxPLP5JDVI2th88QRVgiG++YFr+J5zO
	8s5UKL37pEMXUccFfK/Faj7AOOZhW/1yIjBvj0BRNZgzvw/6vxL4s4tOrlB3m61iv
X-Gm-Gg: AZFdTZdBpOGYkHN/xRGSD0SBi0wAzrgHS/W/V7i0wkm8Or+BGSuj/53lwvs9FzNhHmx
	oPuyMjcBGRR0FH6jU3GKxpj9XQOjG+abWWfZZNXOvOSQZ4CumSO+Ihv3infL3phuWU+M6iHzZ+m
	vEjktEvIJ7ygieIn+QfqFOI1ett+yTxSgxsSBpTi+olkKd8eN47ioO5onnYlacnLEOZmEQcnw6E
	1cjUikrDuJBJtHMg2cSIHi3TtD+Bk1jr46atiCh7kD+3w2ZbmU5L9nunbXlDMsfBRjJp9oCp+fX
	fy6HZbMGgg6Wfb4oDudOE6Cif6fDDKkqjnowwr+1E9cSus09teADZf1myZH2hQCKPEMjYU+cQzn
	a/SnW5YRNjcIxVWvIQIdyuPcW5rGrJBKv/RYIhlYlpyutzokCiCugmLBiKcaezcSO1zHrmxalHj
	tHEvwZXhb6h1mb3fK5ROulSfs/OfrQRgG42es53+jfLQharceBfEqaxroql4JSpPg=
X-Received: by 2002:a05:6122:2804:b0:5f0:4a0e:d285 with SMTP id 71dfb90a1353d-5f0532d5cb3mr1000336e0c.14.1796829572420;
        Wed, 09 Dec 2026 07:19:32 -0800 (PST)
X-Received: by 2002:a05:6122:2804:b0:5f0:4a0e:d285 with SMTP id 71dfb90a1353d-5f0532d5cb3mr1000271e0c.14.1796829571902;
        Wed, 09 Dec 2026 07:19:31 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:48 +0100
Subject: [PATCH libgpiod 38/38] tools: gpioctl: reject malformed offsets in
 set and reconfigure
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
Message-Id: <20261209-gpio-tools-fixes-v1-38-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4015;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZQeDUHc6d1fpaazJy0naa3YSeOjDraeqN/gNXWS6EAo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXFArbIr54ghl68HiEwNOpZv82WRqbnmT/R5f
 b/MyZygdtqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxQAAKCRAFnS7L/zaE
 w/aDEACy8GZ5YZWGrgqgp2suMkBilCCmDittvE8JHkbJM9suimVJzgQjR6IRt/ZVfsGXDohL8Q6
 5RPmt63snkb8UFSYHlvvH7zp1bGvyGWa/kKClZimy4e5jAjN3g6bOpSJlzsgvAEg+a5BRrcpxef
 LeXmntLTPLj9QPuQAhBMICc8MP72NNi8MRhy8bjbpBDU6/Ns/ih+HAXQc2V5ArxNpM6jfZax7cD
 mVVxnVU0iBH9xIihUtkUnMUmgA94Fo87IWoQ3N0W2lwAEmBxbIV0UecJkf0nX/3Knn2cDP3WJr+
 kjNF8KpemIsxtJsSFDJAHydzPKaQydviAMPiWIAsvrjvBuL500u82JZb5TpuBjN8zzVsz+sUhIF
 GaBMsGJMIAU8kbiXgwRq55egcV53PicjSGTbSn7LUH/xVdZFlKVubxxl44qNniJS2Uw9odVoRHj
 ZeFktoP/uP4I/WuAPVwjXjwM1rAYcpB2RjfOrCAHoyfOpe2ZgYEmjCqitFvhs47h+bDLpPWCgMw
 +3qY9ciVkJsai1SgvZ+gCb3OR0ztAC3ZELlvu9ZYty6Per7tVvc3le/jHZcl8tAGw6d6BSLzJIU
 jZuLpj4+aLgWrYdXIL39Yw4+IXthDtMzJcdK68B/F9e/+iI3koxdPwiRkwS/xr4QE45zk6Y9OQg
 nmJCnhn0aw0rp8g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX2QbErm92JOj9
 bHIK5ZD0V+phwBJI6eaBId+DE0+7Tu+tuVzr6XYGyi7K8DzANHAWJ1Cs0fuYaNHcGirK9HJAbB4
 UrA63elideb2eM9X8aQUUDdP9lkeT0A=
X-Proofpoint-ORIG-GUID: ooTfYbXGVYCqLvXIS8GmL3-LnA6MywI3
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197185 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=suvZhe6Yh3k2ngdYfhIA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: ooTfYbXGVYCqLvXIS8GmL3-LnA6MywI3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXww9qN6cjFEIg
 TLcdcQzzpTK09+AIuvqptpuVIF+PlHBzrzAUnHVZ+NSPW2QkTYS4amzSvLSUsY/ZvOTfY/TmVfz
 a8U+m7RAHKRwgwuUYofN5w5ZKr/URhhejHwuyM/T9Al8/+a+/q3dE1rosVls1V4sZAYKJ1Ha09d
 agbUOhsyuuH+ePuiqRY7Ierxr5+x1X/QDhRI/95u9/pDrDJ6mj4pwKZg/fl9yOu4T8SAr+bCNnD
 uHNERoclj/TkNazZ62Oo5qsJknSFYVGsYidwMaJmJuAyul9mGeblu48LNcPcn1/lfT8VbwbRIRW
 gJ3tCGIu6Eo0fQAP8z6p4ctMo1gRKgq1qaM0iNK2UXBs0RybRrxURWvmrWwdpU3YAyPrf+e4S+i
 yQCGxnD9RKSLSYZQattrOWqYxHR5TwA2esvwSHb3cY0kgqpg0ltwAqrtplf6DMGkfse8lxb38zH
 FNmlpxKLFjbVwNtnVig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

The offsets given to 'set' as offset=value pairs and the line ids given
to 'reconfigure --output' that don't match a line name are parsed with
strtoul(), which skips leading whitespace and accepts a sign. " 2=1" and
"+2=1" are therefore taken for offset 2 and "-0" for offset 0:

  $ gpioctl set request0 " 2=1"; echo $?
  0

Require the offset in 'set' to start with a digit, like the request id
already does, and use the strict parse_uint() from tools-common to
look up lines by offset in 'reconfigure'.

Fixes: 462f13dcf959 ("tools: implement gpioctl")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 33 +++++++++++++++++++++++++++++++++
 tools/gpioctl.c            | 16 ++++++++--------
 2 files changed, 41 insertions(+), 8 deletions(-)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 2094f58012cc93640b5e4dd287103c2f3ae6ad8a..fe19ca28e85b26aaa3a04c3391553668a14d73d9 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -4516,6 +4516,30 @@ test_gpioctl_set_mixed_positional_and_offset_rejected() {
 	status_is 0
 }
 
+test_gpioctl_set_malformed_offsets() {
+	gpiosim_chip sim0 num_lines=8
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+	local arg
+
+	run_prog gpioctl -c "$sim0" request --output 2=inactive
+	status_is 0
+
+	# none of these must be taken for offset 2
+	for arg in " 2=1" "+2=1" "=1"
+	do
+		run_prog gpioctl set request0 "$arg"
+
+		assertContains "$output" "invalid offset in '$arg'"
+		status_is 1
+	done
+
+	gpiosim_check_value sim0 2 0
+
+	run_prog gpioctl stop
+	status_is 0
+}
+
 test_gpioctl_get_by_name_multi_request() {
 	gpiosim_chip sim0 num_lines=8 line_name=2:foo
 	gpiosim_chip sim1 num_lines=8 line_name=5:bar
@@ -5336,6 +5360,15 @@ test_gpioctl_reconfigure_values_for_wrong_lines() {
 	status_is 1
 	output_regex_match ".*line '1' specified more than once.*"
 
+	# offsets must not be preceded by blanks or signs
+	run_prog gpioctl reconfigure request0 --output " 1=1" 2=1
+	status_is 1
+	assertContains "$output" "no line ' 1' in request 0"
+
+	run_prog gpioctl reconfigure request0 --output +1=1 2=1
+	status_is 1
+	assertContains "$output" "no line '+1' in request 0"
+
 	run_prog gpioctl reconfigure request0 --output 1=1 0
 	status_is 1
 	output_regex_match ".*cannot mix positional values and line=value pairs.*"
diff --git a/tools/gpioctl.c b/tools/gpioctl.c
index 37b7d7726a4c4af08bad17ce5ccfaa13db43671b..6db355fc490da957c1c2d623245b55c9362220cf 100644
--- a/tools/gpioctl.c
+++ b/tools/gpioctl.c
@@ -3016,10 +3016,12 @@ static void set_request(int sock, int argc, char **argv)
 			if (!eq)
 				die("expected offset=value, got '%s'",
 				    argv[i + 1]);
+			/* strtoul() would also take blanks and signs. */
+			if (!isdigit((unsigned char)*argv[i + 1]))
+				die("invalid offset in '%s'", argv[i + 1]);
 			errno = 0;
 			off = strtoul(argv[i + 1], &end, 10);
-			if (errno || end == argv[i + 1] || end != eq ||
-			    off > UINT_MAX)
+			if (errno || end != eq || off > UINT_MAX)
 				die("invalid offset in '%s'", argv[i + 1]);
 			msg.set_req.offsets[i] = (unsigned int)off;
 			msg.set_req.values[i] = parse_line_value_or_die(eq + 1);
@@ -3359,8 +3361,7 @@ static unsigned int find_info_line(const struct request_info *info,
 {
 	unsigned int i, found = 0;
 	bool match = false;
-	unsigned long off;
-	char *end;
+	int off;
 
 	for (i = 0; i < info->num_offsets; i++) {
 		if (info->line_names[i][0] == '\0' ||
@@ -3377,11 +3378,10 @@ static unsigned int find_info_line(const struct request_info *info,
 	if (match)
 		return found;
 
-	errno = 0;
-	off = strtoul(line, &end, 10);
-	if (!errno && end != line && *end == '\0') {
+	off = parse_uint(line);
+	if (off >= 0) {
 		for (i = 0; i < info->num_offsets; i++) {
-			if (info->offsets[i] == off)
+			if (info->offsets[i] == (unsigned int)off)
 				return i;
 		}
 	}

-- 
2.47.3

