Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829550;
	b=ocxOQaA1HhyCsMXJhVRARz35CZfHo1YokyMoh2YmVcSBnag9+oR/sLTqyabLgXXAkqal
	 E1EpcN6qaevfUNLX317ETPQrpf+2BvQ001+pLfR7BtguTKL4q9kDo5RVxtRNeDQhrVKZh
	 VouCch88TxQO0jC8XzYt8qPVgAXg2MSpUMZ6dYSPalwlTssDWqB8jKu4Fr44cJ9vik9U4
	 IvVmUdwN/pw5Egxdnipcib8EHHbD9CZbTz8Hb8DEXuGB6FMO0scU0ul+tXXrhHR5NOGNr
	 kSJGBtb5YDBZ5hy3thowqD91hvVIURlq8E0UN8Ox1nhBQ3Tm6DKMiU7ZIIn3HVAqsgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=01yEx9KHhEyYzf1Z2n2u9Cedm+r+k73qgwUk2Jo5Ohs=;
	b=hX2aMi9iFwyMU0kzeZFqZwunendqzmfxILA0GQibIu0N9L16rxAcaO3l/xYqP9yqOZzm
	 whHNIZu/9M9umBbFz4O0V26N4h99oXIzWOqORTjHOsRS+yQfV5+daGxS8llELhratS7E2
	 DxBj5ngRjXIUKfj+G2pXhp38E2zgEXTDLEGw15kH9Xzdi064xEnz0NmsC8DjV4CGxfgmb
	 x6tGsxyVw8OSmeMjRX3eZej15/biPzu6JOk4Wbmcg2LZai5WaUZ8BVIk+HtHg6jMHhcfX
	 CFre9Qz1DTnETFhgAdZd8d1cU/SzTakgq5ObHmVQishCpMttuqIuM4H3isQybfFWY+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULwwd1yq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ef1dl9EX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF854606A330
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF854606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULwwd1yq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ef1dl9EX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjUN3088203
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	01yEx9KHhEyYzf1Z2n2u9Cedm+r+k73qgwUk2Jo5Ohs=; b=ULwwd1yqtvRmgsbL
	uh3NuITgLXcsDUcWpKB+MfIVjchcRYwR21Tu3j/3SYpo0scqrInbczUN+eetnQOy
	RHAU5MgDHt41aRfsTvUr/1trmm/PHiQ20gQwBzBMlx58wD/PTCUpOPGUIuO3nsXH
	Gl2nnwkdnf39zpjleHKdRB5PO1rIyOqkwu75m69aBroV50ZA44XvSMY9pq2evg9K
	NE1/sa0EwRJdCZblvxR3+vhCV/O6tQPN5Odc4tiTUmiwTxM9WF3Qgx6zICIw2Yhp
	n9j+PFQBKpURSEfsHVzXhq6l4Y8R1qxz3Bu6OIibIY00GnQiDIwHzPJe7DdtrfWO
	vfoBaA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t8m5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:08 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0344a5bbcso787707e0c.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829548; x=1797434348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=01yEx9KHhEyYzf1Z2n2u9Cedm+r+k73qgwUk2Jo5Ohs=;
        b=Ef1dl9EXZOYNSNgS54c44Aj2sKY7uaW2psLOnBKge/Q/GNYcs27R93ay8g8bIDFqN3
         m+h79Q4gqcbD/A4glNAsArzl75gMsxz7U91wNtkhXfbAQIQHxsVXPB1nKTcWYJirp7oq
         EbUfOwBq0S8Nx432yjCon5cCcc6yCQO7AZ8O3BoIDrqLbPl4dZokfh9rKXQ/ISfIAmHd
         8luRKA9ZEKJ3HCO033ZU/itZXo0RIJHCTRAZnkKlX0XMzpxVRXaxEMyL8AlJoZZtgPWU
         edGU3ltSXD2wLotPN/bucERMNkj7Lk2TBOb6TJ6JeftohVvixWzCG/uTvOoWbMaEds3v
         bhoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829548; x=1797434348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=01yEx9KHhEyYzf1Z2n2u9Cedm+r+k73qgwUk2Jo5Ohs=;
        b=ljnRFwsRCL8NwrL4d4hsfBCtBwByhU87isdSSbt2xvYJdaIAAXPVC91p5xvEDsVpB0
         g2B5SGNaItygvMCXDzU8KSW3XuzK+gyaqbXyfW0gezR/j1edK57a+69ox/g7ihKRC24W
         UWbhzcoKdfF7s1G3Q3hUOhTVMAsHlBNPgDI/DUyv6PfQ+s6huTsR+UGHfS3/WbmgTb5g
         /mI1x2fykOojTssGBLuoMq9MMMW8P0K5UaCgvFPyEglWPk7WRa5iyHxPF/q3hMWZKVdP
         oAJ5wYkDduCkJ49y4TxUQXgMOjrkZtkHA1MqPStkEQUHWFFc6VrVuye2mrqMvDiVx0dm
         ls5g==
X-Gm-Message-State: AB4q+uEi8FTrRzmAkmcxdyLGf8Tx0RPx0rMPbDqtH3GlxI/4Wnv9UtgM
	xzYQSsg8GpE+Dg/r4m9EaOz9MRtFNADryDaA9T38w62tPk9AF/eSh3YlN+c5krYRuLL86GbKjNT
	4+yGq3t0E8vl5U0o1LAqjTobNB10kvR+y4D9qav+6wo49mHOhIH3cGoJeLTshpQCM
X-Gm-Gg: AZFdTZfcEGPSQaZBAkKGnyuwJus8ru1R1CPpMOPaQ1XUuwl7Y/SbaxKeMlRgJ0xeurb
	WIS3P1ulZ9aR0I6nWcTeRaXtLINld9fFp6ha2aS75JmnUQIaHgVj88D0yaFtwTOwjqL7ACOsqig
	obA0qIVQ06oX08HN9HPCHK2BLzPAf3R6o/euxcYuCJ0VWplk3IbiSSwsFiJb3PrDNdeu5v6f6ER
	1Ty+N2H5g2WitMMEoM943tzYF1mEAxtGuMKkoTPnapfWk6s2RZ/JeyKKv/frHnJoXCctLjdGmNz
	RiKNOQDeOGNFoo7aZb4pVFtPRApYUCJB3WextVxSctKveOrpBqAO9YaXZu8FwWLluphVSLQHmIW
	6jf1+le1AammyJ+dec8pynk/FJQmY8ME0iPJ7SE5PSZKDLVVseM3HcTAwXzvdPUhiRwhG5vNMZK
	KMlj2ENLU9OmfYryUncFkiLMtCL1XSliUvLoxMLw+Q+xQs0iTnuaa10HTutYEeTS8=
X-Received: by 2002:a05:6122:179c:b0:5f0:4596:8a50 with SMTP id 71dfb90a1353d-5f05326f92fmr779602e0c.5.1796829548117;
        Wed, 09 Dec 2026 07:19:08 -0800 (PST)
X-Received: by 2002:a05:6122:179c:b0:5f0:4596:8a50 with SMTP id 71dfb90a1353d-5f05326f92fmr779541e0c.5.1796829547453;
        Wed, 09 Dec 2026 07:19:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:34 +0100
Subject: [PATCH libgpiod 24/38] tools: tests: add test cases for the number
 of lines per chip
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
Message-Id: <20261209-gpio-tools-fixes-v1-24-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2409;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bMhY45rO82qKKJAx9MuksinNi5LPk1LlFnek31/+YbA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE+Orjp4u33dY8ajMrE8KtC94087CJjic/Ib
 4ykCUrunBuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPgAKCRAFnS7L/zaE
 w19pEACj2aHSwWX7qwqwj3TvCE+GVzn16AYC4A/iBdQcQAM71BYUYNa1kJ8auNv3rZ+l6vXQIwq
 6cm6FyGGgVwXjUedIYHGtPUqt43wQ698eiDsm2W88gVQdZycz2O5YthrViTzcVo5mVlW4J54klJ
 dHi2DOsEbBIroQR50G9OGFuYPMe4ksEmabrkGuwXzMou8qC8IVaDtNY5t+h2Rpd7lcOUYXxezSN
 nFg5pLnXnszhJF8ikuqEwOG2WlW5OKlRiyVtYaJ8J0U3ww2kSWBc/TvbdGqCPyolab1dEySBBGH
 zpWVPwdYfzVvIikMRhTT0JOrMAnKhNW/g/hWT8Mkn6/fPShi1QFOAQyftj19qf9yhjo0MN3/TpR
 BE7alkttWhWHLP4viULYjZib9wT6VzMLDujyGOaNNtMJ2q9V7579dmgRFJ5pAv0mXzGJlmLJnx9
 zVAAz8Xh+//DmEdTCzfsNzvydSoiuQlQQqmSZ5pwY6FWRUjk/VVw1nH0eRf4vnHTnRpVV80VM0J
 mu6X9w8guvJMaLIqA86vlSC3FUotqO3a7KiM3ZijqquHw+acgu6v6cRrB+dvVjLaGU1rB1V/WlA
 +5SeQnWYbsW9CpHTmXbCXg3MDG4Qr7i1lhbA7LS28QnJMvOgklcJLOH6CGipXpY5HYD8nTsA6TM
 PNzi417//xJEJrw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: vU5H-sW2xzsmeyGJ5a4uuFip720J7amd
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19716c cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=qxhuDVnMLw373BzvoFIA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxa15hulj64mJ
 33sgtcmi83K/zMYljN07nL+ECt98eM5vvH3Y38ueg/uHYwal8TDnpSxsJKMgymp9Oy6Nahoj7S0
 ODJQhomzm7wkI8a7puTQA0jq81PDrD0=
X-Proofpoint-ORIG-GUID: vU5H-sW2xzsmeyGJ5a4uuFip720J7amd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+d5+ME6MIuC6
 +GjxWV6pkW0SSBnv7G9VAgD3hGmOV3rL0fiXWNmP07t8oteo6Gg/Sh3dYt+aVkyZWhkrVA+MZvE
 aJbOg7+E4BWC60A7TpFL2Ls34W+kIj+KA0ApJYheJ8ly6eWE3ubGewsK1VhF0OO9krS/MB/M35H
 EXah+mrZH9JmmHHZxB0ltwp5AmKM8raCsNhftIBNISERTYa9Q5qhaDJFqvlscyk2a4P7quB6rLu
 wQysu9KEf4/N2F2SsMfQ1UWRkydFDQsFOnJcKq2zV4jZGjli6CwBztKqy7ifja2tE78Le59Qj02
 2zdQCG5oXTyVZgWiDtxzi5HrQ9TW5DBLdBKBqeo1HYfJKOcVnU831nnL6mQUIHw2u3VEv2Zo8T0
 2udXtsiXr3i6jlAOBNB8/oBkqk/pFX1ZkA6PI5eN75vLaABuk7CZATxFiNOd8m4dG0m+uST1SrZ
 opLrCZGpxiSCJ24P4Vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

Check that gpioget and gpioset report too many lines on a single chip
with a clear error and that gpiomon accepts more than 64 lines if
they're spread over several chips.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 89b21d8b451724bf9824587d947009c055a42f08..b7d53631c5fd8b67cd3f32b24d515031b834e0d0 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -830,6 +830,18 @@ test_gpioget_with_chip_but_no_line_specified() {
 	status_is 1
 }
 
+test_gpioget_with_too_many_lines_on_chip() {
+	gpiosim_chip sim0 num_lines=70
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	# shellcheck disable=SC2046
+	run_prog gpioget --chip "$sim0" $(seq 0 64)
+
+	output_regex_match ".*can only handle up to 64 lines per chip, got 65 on chip '$sim0'"
+	status_is 1
+}
+
 test_gpioget_with_offset_out_of_range() {
 	gpiosim_chip sim0 num_lines=4
 	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
@@ -1633,6 +1645,18 @@ test_gpioset_with_chip_but_no_line_specified() {
 	status_is 1
 }
 
+test_gpioset_with_too_many_lines_on_chip() {
+	gpiosim_chip sim0 num_lines=70
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	# shellcheck disable=SC2046
+	run_prog gpioset --chip "$sim0" $(seq -f "%g=1" 0 64)
+
+	output_regex_match ".*can only handle up to 64 lines per chip, got 65 on chip '$sim0'"
+	status_is 1
+}
+
 test_gpioset_with_offset_out_of_range() {
 	gpiosim_chip sim0 num_lines=4
 
@@ -2087,6 +2111,27 @@ test_gpiomon_multiple_lines_across_multiple_chips() {
 	assert_fail dut_readable
 }
 
+test_gpiomon_more_than_64_lines_across_multiple_chips() {
+	local names0=() names1=() lines=() i
+
+	for i in $(seq 0 39)
+	do
+		names0+=("line_name=$i:a$i")
+		names1+=("line_name=$i:b$i")
+		lines+=("a$i" "b$i")
+	done
+
+	# the limit of 64 lines applies to each chip separately
+	gpiosim_chip sim0 num_lines=40 "${names0[@]}"
+	gpiosim_chip sim1 num_lines=40 "${names1[@]}"
+
+	dut_run gpiomon --banner --format=%l "${lines[@]}"
+	dut_regex_match "Monitoring lines .*"
+
+	gpiosim_set_pull sim1 39 pull-up
+	dut_regex_match "b39"
+}
+
 test_gpiomon_exit_after_SIGTERM() {
 	gpiosim_chip sim0 num_lines=8
 

-- 
2.47.3

