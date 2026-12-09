Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829539;
	b=jYB4KFjH8qzNv6+7CoQbU9oO+DI9XbviSAzezrDx/x11kOwj1lwn9uqz3ecH3Vs3CXYk
	 GABaSOKnDocl/WVtpMDlOiVhT6wB+3/kzvgQQAdNBp8+iJI+Cxj2KmXgGcbzdVxUorUYY
	 EzVBsmExhVYe4uIRGk2DvCUcEjOXqVpvzwCWtCrAaDRkBSkoev2NXvBSMqZnpGtAcqs8r
	 dUyR1Ukl4FXtNI/QWLxevvtNjpbCPqlJs2HmQqm56X5S1vwKSmemlEvwLmvA49yWqrD1u
	 YBFayDmXoi/foequTGd5HaiVeMtXdb+H1Ict3T1TriwaQmm5JwZL7tEUv2hBeIme4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d8RTBbIHvLvO5QgQmaPWU6HGRXd6eUO2o6dVpcfiOsE=;
	b=peo/Ttu6oGT0zCuYqhjdJXFN29Dx35Ix+VgeX5kRM9Zgd7kTY8Ubdt3jj/7sgTY1IF5q
	 MlJxCQUMOTdQARGvOHqlRFYwy7ZBOQe1NTOlPInxDIVuug0XpASJGulocLfqqlua9E52i
	 NvSQcWRlNPsMweY5C0rPBgJOVUALkHgkJMrKoUPRpjdljVzWwi7f5P6m72c70GxbGwFri
	 ru2gK4Eu+AgYByJP3vYnQQoS0U7M3JZ/A+t/d5YSgznt+iuEPTgzopDdnVHkfprN5uyxs
	 BAXXuLcOnsNkzc7C9TFOo6wF1eJ3hT6vLhWVagXeh7YwX1FlkZenNTjywSWYXduJReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8E2sjm1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g35RuVbT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E71606A338
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E71606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8E2sjm1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g35RuVbT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASU2A3665882
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d8RTBbIHvLvO5QgQmaPWU6HGRXd6eUO2o6dVpcfiOsE=; b=k8E2sjm1EVOBRQD0
	IHFSC5R2rjM/c/etV5B7D/FnAyZujjmv+w+kVsxzYNmemDr8P8Qfdwe22axpUTtF
	5foffdPL5Ts6HF3XbusIkBOPePLlxuMP+Zw3IdPY0RKG/Ea+DM7Ur5eQdcIxLNFm
	PMq7kvhcsLbYHPvh5KSrv1q+azIvTJ/Y7eiQQIYup2lRVMX7Dr4CNZ8bXbMmna7O
	TWOBT2r5zQuPjRP44Nt9553CR2x/EdOeLIJUbrMA1f8qBu5qItObf+zfydK4Ow6x
	M/Lwb5dXwRGfsuo1SAc7LETeaN1ygNa/wmz3TeqXtb+UsqeMK94JFUjqSXu6Vix3
	D4/byQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aba0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:58 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f027512d09so777950e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829537; x=1797434337; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8RTBbIHvLvO5QgQmaPWU6HGRXd6eUO2o6dVpcfiOsE=;
        b=g35RuVbTWAPFFsS9rDedibUfXxcdb7G0zml0or96n6A5DnqoBknZfKlL+KyzPo3/VY
         6SLsw66UuG8ci2chRzxtXtV/jPt43JyvNELdoJFOsAoy77etSO0unNVQsfx2TFcl33da
         XzYXZ0cj+3+7nEUKcQveP45zNa/ru35Lo8oQ556sV09R/pvR3L9zLcdtk8tdwWXGO3A9
         RZrZRoHD0427b8XkpuOPrtzVZMwVl00uMYrriz6OY/rB+eIkCHAheMtIQqPbuiWP2YWm
         sVACUf499FjU+SJWYLjbuurrfcVRLHxnYf3Gbsz11i03YS/KAR84CQ4xRhDeyLcU8eCB
         hCfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829537; x=1797434337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8RTBbIHvLvO5QgQmaPWU6HGRXd6eUO2o6dVpcfiOsE=;
        b=IciQq827/+yZx0WCxieEbu8zmynqPNU4LMb3Hcuph+gVweOCmkCbVXyJUvudMHqcF6
         OYQw76GzfNRgnoc0ldxLl0MDs2Fy1uICzMJ5E/tbgP8Avc/ofk2e74GOlZbywvGI/lKb
         68pAQ5/TNZIvqchKofbgZvnB3L/RU3qd5hT4pCvp/a1V5KoYvtMj+0EeU712nKffZ4sf
         MYNZOiAknnEn63MP0Cckq0owIIJO7qYb9oOj8dQiE5fdxHUldoY4KdrXJpS6Sa8nTCN/
         iAh9w1AE8Lzskb3UY8UjMYLG70nnxjau3VBo+fmK3sNY+oYwHkBPZ9ww0XrxBY4vsNVO
         teMQ==
X-Gm-Message-State: AB4q+uG8xuhVqGWmw4kWc0/YtTGt20CNv38pjfVd9qh1wmRnc43zx2Vk
	WpFkM/QTlN+33wwD9Cjct/Svn5KiByP1t2LTPINuxAtydrKstbxfRQBddbXHHE0fTpos8a/40rq
	5rmlsiNiWYMkAC0hMn5Y+LxMJk3mDsMuE4T7uRACflYBbN5Mas72D3bvPpmhG4M8i
X-Gm-Gg: AZFdTZewLDuwcEBKtX5Zs8/tAznqzxcXrhL4eKvkjIXo90U644IGngM4VsfaCo+fFKQ
	8lizV43SIp8md4f1Id6N4RPqm/4ZUt06QN+06xZMeCwE5dls0YAprMh4Pct5VKPdZ/wfetyF9Sy
	XDcbiEMChlQ6LSY1ZQnulF93r4/K676ZozxEbHi7j6mSE+9hkStgIGylPEnyoRbudwJa+aUJR55
	di0bvAZ+7xpK0FnrNTCl7msvFy9TTr+b4H53nGEoL0B+XtFtwz9uhdON4IUCJTDGnnxj7/CAFcD
	ig5aBjezeWbEHHB4l4ZE0Iw4o9pW3NJ+2Cc68qZeM5fo/0ZLsIPPeQvyX9XNFSoMKc8uSxO6vjb
	CNBxfO075ER1ygdqBMVac1fuH8N1xMYdNRjoNR7z6k8C8LFZ2IQXibpfRkOMlb2mFDa2Y52p7tv
	y671mk2kFKm5Xv+Dq04WpRTdrRQNDkzY4W8526fsZgVyluYRnpF4ono0FwThOJsT8=
X-Received: by 2002:a05:6122:2785:b0:5f0:5058:ec8a with SMTP id 71dfb90a1353d-5f053352d23mr1181093e0c.15.1796829537442;
        Wed, 09 Dec 2026 07:18:57 -0800 (PST)
X-Received: by 2002:a05:6122:2785:b0:5f0:5058:ec8a with SMTP id 71dfb90a1353d-5f053352d23mr1181066e0c.15.1796829537017;
        Wed, 09 Dec 2026 07:18:57 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:28 +0100
Subject: [PATCH libgpiod 18/38] tools: tests: add test cases for malformed
 offsets and counts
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
Message-Id: <20261209-gpio-tools-fixes-v1-18-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1556;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=r0Vv5YtoU+kR7WmVOFjHvCoUnn5AZF+jw03QvgZfM44=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE9vThYIZ4E0lhMfTQwVJDjry7sGdJNjCzIu
 gOubzk4u8eJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPQAKCRAFnS7L/zaE
 w3AvEACKYagV9f89J8RqS7jAlq4xTxtDMELf26Q/YmL8ULk3f7OJGrolNojQuIy0HVSHyABklzT
 svwMihbIaP0JjWWDwN+XrGV2F6VFiaDc1RLp65hrOewmrqzNRfT8QuheJBoRL4EC2IlWsLRD5XO
 7GBvu/P48AnePfYB/Q21PDN+hQyENu1L+4PNoMSMtn9YNYMIWdNRCyCoZrFzmM/CMs2bTwbK/+M
 9yf8YkqEg2FI3n/lPVpd5dvlnH62zqiyZUyApkAI1MlnVSYHqPpBXKcqKxuUsYZVRAzut7cQS4Q
 e+xtr18L3Hq9Ly7/Q5QouinVAWO1uhnPDd4W7LLVSr61V5+FqvuLHCVcPZpJfCblfZ1uVfRtK80
 Mzi42sdMQZHWSfHSQ6mPQFO3KuWjS88KlLoAWWt0sHkdrNo7a+RnfU0cxPvnBDCEmmy1hTaZ5aw
 4z5vlaJ+DXVNn5WGxIT8yqpqXuqhABHbsYeub1pgnUAmHybspbOf7rTELXkTzrhK/IslhVxT1mc
 ryBJoZ0S3msdTj1FluG3uyLWGqmjHugqbm5nDBM1ODGeodE5oT9TunCojTafDryej7q/an8BFH/
 R+3Imqczj2u259lVM6QDNJh2IsdHiVCt+57JjuiKbNgb5WRgGU0+yNEeS026ou8tSIZ47TtirZ8
 KnrMSTSSk2sAt0Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197162 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=nKvU3GFzTw0w3KFb2REA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: G-42jqkR_5xO31bjFnBRc71DkR5E8NXc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXx8LhHxyijb27
 YG7DLyNvokm3DRGn9glAyoK53U/8azpWwZ2HZ6tX2HivuzJPm+5JZUHask6773NTGinbcAwn6x1
 qXEFEjlYo7tNCM6YgJ6Xf7M2+6j8AlXY0O30GFC0u4r5ye4+XCVbkZiKO4iqosJ7KeKq2m4fmol
 6UvEukuDk5DnIoNDj6uV6Sl5J+ObqVuJitAwqizrFvC3Vwjq0AO04pTekK2A29YYGDl0xm2m8Ng
 RuTf0v+kCtoxyLSbs6W/RJr/xe061fjiQtBQ0cl7+R8Zh+GCe0EuJFQ6Pm0nR5tXkUsnq+s6K79
 RTqbc9vGL6jDhcRBl+p3QUu5l5eeyR1RKCqLSvB+4zRiQ40OkqWVdBw2/eff5Hqx0qK4MmdPGRj
 +sPDvMHg7BsjFaPDt3yAeCZ/kh4l4zkOCETuBVElOAPH7AzbdptqAGBVlvErQ/49QS0n0CvRyPm
 6el8T8047sDFDqwv24w==
X-Proofpoint-GUID: G-42jqkR_5xO31bjFnBRc71DkR5E8NXc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxjDhQRehsMLW
 0PUh/gslCYpZYeueXkqsPpPMOewHNlgtgf/c90CR3TKtRgPPU1D84JRdIlGKfcchRs+N6/OKzgr
 Ogk1ydFyaXmzLuM9QmxTv4uVw/qfzlM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that empty, whitespace-prefixed, signed and out of range numbers
are not taken for offsets by gpioget and are rejected as arguments to
gpiomon --num-events.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index c7ba11c08458cda3058d2d37c5a42f594c5a5036..a6175d9d03218051efad0613e88660a82a87fe2e 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -912,6 +912,21 @@ test_gpioget_with_trailing_garbage_in_period() {
 	status_is 1
 }
 
+test_gpioget_with_malformed_offsets() {
+	gpiosim_chip sim0 num_lines=8 line_name=2:foo
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	# none of these must be taken for an offset
+	for id in "" " 2" "+2" "2 "
+	do
+		run_prog gpioget --chip "$sim0" "$id"
+
+		assertContains "$output" "cannot find line '$id'"
+		status_is 1
+	done
+}
+
 #
 # gpioset test cases
 #
@@ -2228,6 +2243,20 @@ test_gpiomon_with_invalid_idle_timeout() {
 	status_is 1
 }
 
+test_gpiomon_with_malformed_num_events() {
+	gpiosim_chip sim0 num_lines=8
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	for num in "" " 1" "+1"
+	do
+		run_prog gpiomon --num-events "$num" -c "$sim0" 0
+
+		assertContains "$output" "invalid number: '$num'"
+		status_is 1
+	done
+}
+
 test_gpiomon_with_custom_format_event_type_offset() {
 	gpiosim_chip sim0 num_lines=8
 

-- 
2.47.3

