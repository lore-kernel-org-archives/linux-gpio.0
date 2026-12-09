Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829519;
	b=DC29ik21/+z5lP9LwKCL3xOKMFviBaMb6q3LpkaOs3xXLeZsPFM5IkRXvPUAPZ4EVv3q
	 KSV3M1ZTqRfhmpYTxgH4ao2e1XE3lcjLUJl1AtD86iovQUvFQRGrJRv4MJl0yxFkW0VHS
	 zeMa1P2eg1ylVU/FOsWLbNVHhzJWhAYZq0xvnzLbDGS8cchqtS89ESp9YhUR8CAyOPZIO
	 /OzM1I8XQRiiqN0DJcOU4v+tej00FDNEUSjF4wLT45rF1ffWztExYl3zwosphz6qBQAiP
	 THoTwfAA9SWiFIZm0SLTyTasioAsj/rWfkctnK4Vy9X43ECdDcyCDCAuXHAVGOvWazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hM1cF+fXYq7pRoHQfelUIG/yfQEnjGeyZHJOS9Sqnwo=;
	b=2zinRnWz46m2mXMuCLW1EhIJ8X45tzXZ7H6+m6b7wUUdKqLVZG671mSZ3/0Rr8cCdREX
	 NHTtyatc2RKi5ZEx+hSWa/mZ+yQoU8eDPSLta8KdhFbrSvearUrV2D4Poofs3bObFHzHo
	 Y3hGKMA1HXettlsopgOAMQ3A4UltiZJQC25BkfCaceCJSHVZ6N8ClVPPg5pLR5Sn1QZh+
	 GRf8GYMRLIosih+nHb1uILvMWkQ9lnEM8INwbMgch5avDsUnVOiTjnUv5LgqXpl6vt3mJ
	 znJjQIMvvjFqIPem224SzY/GPDRZjMuF8v3n74AQjs5UmYdHI0NNuChOn35CzzpQRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LrU2ZTAb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N0w6Xf2u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98FE606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LrU2ZTAb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N0w6Xf2u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmYh3088616
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hM1cF+fXYq7pRoHQfelUIG/yfQEnjGeyZHJOS9Sqnwo=; b=LrU2ZTAbDD2H4VcJ
	XrRJZUYHcpZhANk+fi0LhXwI4KC8LuhHQNrv72ix4nnOaBuJxAegxUF7MoGrtVxJ
	2Wk93sfZbterVD15E8lcFYFrbp7r+xJgcX7Ft4/znG7cWY0XhyvBPQtp1SAVQnwm
	WL/j2WMB8lmDHhvK5VlxAdaw9e250EmzIQomN4rEc+BGIDiD2wYRpYPy9rXOKUQ8
	BqeRKowumfnShoZWNSNobmP3NLuMrCc19W1ACtE+UDFNNW1wcCoL1hpB8sPjKXMz
	5iiwc2ArpJVShzJxcE8Ibc9MkGX0stsqO6KQ6TgJAYY37OeWuX4xspnMMLWC4HhS
	uTZFsQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t8hw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:37 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0245a9009so866320e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829517; x=1797434317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hM1cF+fXYq7pRoHQfelUIG/yfQEnjGeyZHJOS9Sqnwo=;
        b=N0w6Xf2u4I4LbJtMqsVXcllaIRzMBKdXidzuJ3Kr3BfIwmVbWrYxF5bB8ms86zPn71
         LapwHa+coQsksB6tUVX5T6rmR9qsuX9WBTIN7B4n9AJ+oPX+HlgDEo+JHw/xmM/Ke3jg
         DrcyybY1pCv+QB5wPxJc1JVqSpS7ZiNvbqJy32RRqit7aVPmVJHBtlqwtse8Aaw1l3wb
         w6UWqVRikucft3mnviVbHBsLJfOb5P3c3af5fThh4LgETs7+wBnFdSy1nPpUu9MmCVKJ
         XUgthdwUzeTDlMEXR4l+nT4pURIVeDtkfzoQ99xeIo2iIY2eftIxH4EuOqReYaVtboQF
         qUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829517; x=1797434317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hM1cF+fXYq7pRoHQfelUIG/yfQEnjGeyZHJOS9Sqnwo=;
        b=maFW4bnlPcTe0eXW6h1vu/XkFPYiC8hGv6pKQzs4r1mLZOI97/7ffWKf+AuJDWZ33T
         x/zeKWoVyqfQKFnMB6E2d9tPa15PLJZ/u+/2MPUgyfpkya4Rfh2HplVqVw0qdQ+JrJJw
         5YScrpPbgL10ZwRgx258Ej4/Ek5+uJVBhfDVTTkaUKFkeeUPWuVoQbnEKfhD3I8GLJYc
         nA7p772Yl/kXxP4dveYS3yJZDkKHIycvquDuuuDAvMSuBhoA2KuOFXQB3StL9TwPfFXJ
         A8cNQTrTabvz3CbV0CafyCepake8m/2Gt8HkWGiYgfsfIJVCLg1BSRrTyQvlELQc0yzM
         lLvw==
X-Gm-Message-State: AB4q+uGnbm6LPHX9YTwZGPnPHgIapisG3iWL+1v4SRYq9UlnzkmkXv30
	XQUCxKjwqmaJxv5omgpMEivUBCWMlAklH/HyNHfYypdeYMQlFqP91wFm4toIJlGTinFFPY7JjgX
	L+6vP6+HY2kNvwIblCiXnDR1C8XvsklTq0+APn8PELzrtM/mnPy7Yf343btf7m8q0GVYPDNOf
X-Gm-Gg: AZFdTZcgbUyXLAceVnCkT//VtRynXXSy8yyVymipZozqyHE+mhn005Wv2hLeaP4E9oU
	CKHYP/jNlgmE7hoNuby4iE5YmvGAmlO4qdt247gkMJ17dGTpFiMpK73+XIcGrEKQ4twnbBc/0gJ
	ZdJXszSoC+JoeOPhGkFkw2mwYsrZj/8onR+sbu7djIBxtfVcK8W4ldOcLi0JAW0adTs2UjlGDfW
	gWR1yZJ9sAItMFjvUw6OS0xjXKVBGQZyTmmMEOolH9RaANEb3ZNzwFd8D9H91GCTwXerIdcON8c
	iVuad7jQGl6Cqom2A3vYjghvz4XtrQ9clkEyox3SHqB9YSB4unugckgv7Tk2z7afuSua3OpISch
	YtKtx6yFaELNs5tqkuTYNaJ49EpvLvQZzj55S896WL9io1sT591FhrYhxrc4abwkX+b4SemZtfr
	cwQOZjxsF82I4KWalwIWki0x9xEQvZOujmBGbxe3A1HAFPjEOyUYbEKJbU0L40LCE=
X-Received: by 2002:a05:6122:3d11:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f0532d724amr1034962e0c.6.1796829516959;
        Wed, 09 Dec 2026 07:18:36 -0800 (PST)
X-Received: by 2002:a05:6122:3d11:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f0532d724amr1034942e0c.6.1796829516452;
        Wed, 09 Dec 2026 07:18:36 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:35 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:16 +0100
Subject: [PATCH libgpiod 06/38] tools: tests: add a test case for gpioset
 values after a failed set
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
Message-Id: <20261209-gpio-tools-fixes-v1-6-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1339;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=LqK+ylCAUCsHShuOiBb0md3BdGpw0Ky3y9LsNnmZkMI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE7LDInsdFHWpqVfWO6rUxpAkm23hhl/QW/j
 QtJH4h0eWaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOwAKCRAFnS7L/zaE
 w3CmD/9+cI3S9I5aBbT3bm8PXn7y2YDopgCVenxdZZt0Ru36JCpGdLOCtn2XIE7m2tJZUSFhznC
 n2/Bfb0gNOia3M8JBt8eK4v7gAeVxC8rCyORB4eiR689AdsWasGb0otp6lNOKgkX6voJew86/57
 Ho9aVgUmQCR+JJFYsNvPlMPHo9ywkC1JgmbgMvNu2/zHE+AqK2nNhHQa32hhobyIyZhF6ctObls
 yymAhaMXXowDImvwuv1ZNfRsPIc0XUka/3ENfYoEPGjopcDLJCel5ERTr96EUdH4hzH3eNeGN0c
 RPVtNYA/fe4qeYgWfyFRNfadmXZe72zhgwFyd5Ct2pxwVkknh1ZgKvXpQL1fmxj9lVGjXSzWoNh
 NTieKz3KKur+36WGcqOG7otvY/ckyUuzeK38BVsHAeDOo+7uet2AJMWASLEu2NcawfAesR+kz2t
 0D4xfPCZvjEHXFX5gNHxl7lTc80ELXdYZO+kWmrny0Ax5Q0EUaPiq7ovSkiWHbmYXxmkSTELDjB
 B8f59xyjJTsT5b0FIMWr7G3wXiJMKswYjH5M74OSh5zZUiBz+53JwCL/8n04OkrIgdUufuL0JVY
 +ZxWiQ4NSGhpu6cq3BylCOGq7wacH755wO47TdgteC4hup9YMNzuYQOvvRVu0ijklbQEUThxFsl
 70Ae8V4xKyucowA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: h0qvg5_hMo2PrmPdJgkxbkrThk8ywOu6
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19714d cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=2uaC6ijvcVuI7lbZ:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Ra_2UzuTT7F4rXtcMjYA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyw4r5Yc2YWz/
 mYz92QAmwE7LBMZEw/u3CZ0paR1LeQhiMJbkhcfm1tCPlyVXXs4ce7w1CeUNQLP9l39AusdpqQH
 FwWy9MIE2wRxYAtU6TZbPPYCxE9BWzs=
X-Proofpoint-ORIG-GUID: h0qvg5_hMo2PrmPdJgkxbkrThk8ywOu6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5yHMImLfqXZY
 DQQ9dviPwaCRuByhDwIsoFS08uMoNTOCJM0uU9RFBHhiyev7yepHH39Vlo6XYsDy64zn4Pfm0eN
 eivkiRvTgLQpjmvT/2Ev8GMIBjxD4MAPue4Tudg+0MPNrbpK82nn+fzx4iVz0KemaMJgfhoQkaO
 bw71b2X+bAKJlWpRUIb9Zk3kU5ICAjsCP8ynho9FPHSW4PwaZa5xxVp/ad9lrgq7vvAMH9JRdVP
 Zccshwg7QLcdyEeemSTMDs5tDsTlLZEnIQ7f08/KWWEBAJgiP4s6ZnVaP6zDiKgHF+aUzNn0tzi
 5M5UsIgKvV+g54SFDeQcClcNgaBklzeGI3ujGMtiJ9j2yQZmovhY3SEtiJjtZBVqgrlQW8R++Pk
 X5z9h5D7c8p5jc6SyQicMAx4l/zAsn57nVINuRnbqOHphrFOiPsxrOWZ3VmW4HnldLiq54NZBkE
 Xh3n58WVl/9kYZf2CKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

Check that a failed 'set' in gpioset interactive mode doesn't change
the values reported by a subsequent 'get'.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index c56588fd0da4d3b31020eab9085565796b3b0cbf..321c4972a04f4c9f2bb017488cc1311914124b1a 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -1225,6 +1225,32 @@ test_gpioset_interactive_blank_line() {
 	status_is 0
 }
 
+test_gpioset_interactive_set_failure_keeps_values() {
+	gpiosim_chip sim0 num_lines=8 line_name=1:foo line_name=4:bar
+
+	dut_run gpioset --interactive foo=1 bar=0
+
+	gpiosim_check_value sim0 1 1
+	gpiosim_check_value sim0 4 0
+
+	# clear the initial prompt
+	dut_flush
+
+	gpiosim_chip_disable sim0
+
+	dut_write "set bar=1"
+	dut_read
+	output_regex_match "unable to set values"
+
+	dut_write "toggle"
+	dut_read
+	output_regex_match "unable to set values"
+
+	dut_write "get"
+	dut_read
+	output_regex_match "\"foo\"=active \"bar\"=inactive"
+}
+
 test_gpioset_interactive_help() {
 	gpiosim_chip sim0 num_lines=8 line_name=1:foo line_name=4:bar \
 				      line_name=7:baz

-- 
2.47.3

