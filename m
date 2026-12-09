Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829562;
	b=yFfsLa9UOGPi4sHI8EG7M97OQPigBwM3O43hGVX/309nF9Fd2FOIAEzCEwUPePr3q6pU
	 E7gCiEea8Ps+1YusImpAqmwbsXvH5C3n7gRSDI9aixk6lw9P2+zMQ4J3iqEWh9rWg9BT6
	 w5QPHalBBqfrtxnvlDpwzWGk/ODisKxXjmPFpzwC3uHGkOa1pKSJYQVcfgFbTCiJYGrdt
	 516bojsUgkPqBwt4+4R9JM/NJuxpkNRgAxw5El1JYfV1gq6P18XC1z7jXhqvPtSG90UF3
	 wq7t9wx4suh4VAzqp8gwv4clz9d21jB65JPxPfravfiLcGDYnX+qdgwJHMAIp8yD3Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qt/k8Uls56iVvKTfBrek1VVtdMIOLTnAqhwdS/46eOQ=;
	b=Ac6Z76ccm2zOoIWRxZuZhPHStHlMTwtf0OHLQ7f3lVeZ/y0JkeeSfRakCKUyPasmf/Fk
	 PWWk6PaY2wXmBd3LC0j8sjWHBtpiVMgmEQAVI0rLlTK2wnnjmQqQIA7g7DRX9HlqNljKU
	 UyeKh5mZiIKFWPpyNbHcdwWxYMvK2DXVWNyUhfVKDRjPllonXaevtrYi2bF2UnieL85FJ
	 DztREGNDqJQzHAqdT36k2LVyKq+bo4ATSyDC2hosqhl+yIj2g+9V5nx7c+KF6J+34+fXI
	 dl9dNhTx81+IFjVW9ruzSAbkuzubBUNv47I4bZ/Yft0aOaeEQXMPkKJoFj3+QjVsMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kScF0Y85;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KTtW0F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C0E606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kScF0Y85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KTtW0F
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGiF2019508
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qt/k8Uls56iVvKTfBrek1VVtdMIOLTnAqhwdS/46eOQ=; b=kScF0Y85Vfemmpv5
	GIKPhl8FbXD8GtDOPOl0HIrvyr5EG9jkcux1AlXjjHR9eSzkYnez7Wln/MvJY9D2
	hApvL/RItQo/zBxW3HiEI2tWmu2olZl6saZqPCInLRMeFW9e7g3wQbFrmKgBYJ4H
	+l1nMNQevqST0xxmjSxle9Yl4RxCYUgnfKF49lJK71U/HAm25OXEtrbCjwbiXi5P
	tQM71IybVhheb6sZcJDCVtdjodPYGvAI+6n2UGMllneQYYbeth6pAM3jSPw6fyBr
	KIFc4+znT/8tNJXAhLLZbOgGM//dcw0Ff8ylVJMYIPz/2orz/ctuEyuCFmI/ft5U
	CkFIlA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn89r1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:21 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5e93fab204bso868365e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829560; x=1797434360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qt/k8Uls56iVvKTfBrek1VVtdMIOLTnAqhwdS/46eOQ=;
        b=S5KTtW0FVhsrKytVffWg4oNXrPmA3Rl0vNNjKF3S3gNxP5//sEQ+kk+GQUFHnVX/2Y
         ZjKM74vtfbP1SnkvXAhkcNKGhNrkNNUt00P5b0M798SUBQoFQh9gz7qt58Tylj80b0oa
         agpDe8z7MZAJhd5MuR1mDJgE43luok6N3gR172gGjmYp0TGkBV7XbcGQ+3DDtQL2rjaL
         iFaoX3uTqyeF5uSIHbPT7MXG4t04MHZEuFSLV+ygK7Wfse+kxTCz/2O9C4UODnyqPyP0
         FRpXWy8rJM/Si0NRt3/CqfXqncJRxOJhBJXjkVAEkItOmh/4wAFpmD4UAiYkG6DgtH/g
         avKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829560; x=1797434360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qt/k8Uls56iVvKTfBrek1VVtdMIOLTnAqhwdS/46eOQ=;
        b=0l7IUmnpYFTpWJ/LBmLfL/Cj6juPCfnh0w45WJS/dC30fLBD859psQH0B5lvxGsnq3
         bro6zI2Xe/fikTRaXLM4fw/1EJDl4OXovBQm6vEvv78YqXE97g4nPfiPnEd77QgagtCD
         4YqYv7/dHAC9DKZcMFuN2GXHzD4QEaqTNVVLcSwNY8BxO47yUaUsjoev5KicPFMJczs3
         j5CjCZd3xtGwqVej/Cdy6hBS6MpirYdVwk5sfzwadpaHXE1f2q/Z1wfaajmw8ebT6TTU
         qCQM5t+0TzUhLVnpGJ8XlOXjqZQBofUBhO6UIHA0SSu1wHGB4pLGicU8vXV61AhBXz+5
         e3KQ==
X-Gm-Message-State: AB4q+uEtiJFL4ZcmXXtWHF3sXZf5E7zODpH9WFHFWa6PPhRYnrfNFPBH
	iUMEU0EOi6vwYThud9tnevmRGFpXL7kR8RzV0ga2Y063wltwFpYUdssv1go74aYdEcr0R4gBSZa
	60/SikrI+z1T/8Q+21HhgISq3XdiJCELd3OewM2c2bgNBUOBe2oh2ZZeuZyh8+uPg
X-Gm-Gg: AZFdTZd+qGxJsgMtUGmpeYkMjb56U/9DDlT1LCYjbNx6PBjsoZkHfSjWPUbq846LDGw
	FRHSdEro4GuDucNbpRAbwiA4grSi8PKEW632PCi06LbG2f/zzoCOjlG+WuUaNqTBh/IO+3jznXm
	0jlEsB6XxyRj/lpRmYmV9zm7cfYpGgXoywy4VdzSkZWOSkNsMHvLczZqWXyP5rWyPLTgRMMBoaA
	3IBhHaCNTrJdRrvcVM0HK09+Lx9x74fYM/baHpHrKmO2YXEan73yfVUjllIEn7UrIN0iE83PmZv
	mrsdL44zUkQ9SGOy78G3v+eSvgF8f5rURbiiCJDH47ztO4OTzyHj1d3hjq4f+J20qRSclSluto9
	09+GMov+MVofZC+QsXQ4FGNjNFPa9GGr40BOee9ky9C8WRs3hjlmssDB07fW7sfYVN/920b7SrM
	vBIqsqG7eLGsdlgvHIJlN+cASXqIdziO63n+g9ERu714WYVSNqWkEcNHMPwfacXzs=
X-Received: by 2002:a05:6122:2804:b0:5ea:c722:b3a with SMTP id 71dfb90a1353d-5f0532d136dmr1155415e0c.7.1796829560431;
        Wed, 09 Dec 2026 07:19:20 -0800 (PST)
X-Received: by 2002:a05:6122:2804:b0:5ea:c722:b3a with SMTP id 71dfb90a1353d-5f0532d136dmr1155363e0c.7.1796829559998;
        Wed, 09 Dec 2026 07:19:19 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:41 +0100
Subject: [PATCH libgpiod 31/38] tools: yell on errors while writing to
 stdout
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
Message-Id: <20261209-gpio-tools-fixes-v1-31-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7526;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=MjQTbsOGrwohvP/KUk+cFkgb21H246Q1z72ZlebnN8U=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE/EM1J2nwf8siN81yYWzcpY0HRosLzlH4yu
 2xQrbNHDKOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPwAKCRAFnS7L/zaE
 wzsfD/9Ga5Kl7DnYTALyeDKBBraNuAGVFMYhelop5HSshadOU/YvZQT+R+rAXxXBrCX4blNIChs
 zjRJUvPZ9AwRirdV6/HBsyV4YkFzFu3xJUs0zTgY2MyGRggV1KGE8v0c/iaTHGN0Pdir86fQg11
 1Ewn/x5sbQfcf5KYwV/7XC1lb5okjdcwPRoWWfpcMSUF/8dfglZ1jEcaqpJ7WSMhG2usR3jJJSu
 mFmVRglKsZEd/pmcypE8Lw8hmOvj0tUhS/WtUiGN7aCUaDYz6pnHBMHQEQ5q9WVUF66eP4+MvZq
 egwJSkKlHG5rWiCyIxA4+lOiflqn2k93ci7qozHK/qpDnxuHfrjT/ao+64ddJelVEZxCm04hsz/
 i2GmPguq95vN8Ro0bZBluxh0r44pL1L9JCWDVq+Hyc7VMN0NYXo2lAUZ59hYg7ZkxgqKtg6XNys
 hKJ+DKR3uogM3l36JL0YLTGLgmE2hQ8XzkXbxHZSYXWYuFLKz/bmT2l/yNsOe75v0WMTEUaLwMf
 eKBiLirRQKnEEwCCBRG0VWaBjiZlPPBSpkC80I10yESP/OKq865CoFC7uFjKUG978aP73ie5GUi
 l6OrZGspbSIjfqZA9PRdo7/2CexSxpBeLrt4+6cX9joiaW9Rig53UpDvRoQr85uT1FU/4R1ISE5
 AbvT1f4+Msu5rgQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: xMxGjYUoKxMcxg8cFXJ_VK95xP_qaRA4
X-Proofpoint-ORIG-GUID: xMxGjYUoKxMcxg8cFXJ_VK95xP_qaRA4
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b197179 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=sUTFRD8GKKmeZ4iipccA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX7A7xYtQgPfux
 Zm8fTwwqR91K0Dge/AngDtUnGUDt3m1sUC75udw30Fd9oPHpbiqkVKdpNstuUKy8iB6Ky67xuhR
 LaB9GTKAGQadzims+RWJagUwcOwqUIE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX6W69oyk43JKY
 c3VrlDOIBTks4BXbGCQj7NGoCRCG3daDmK6WhBLxCNahKzABgRd/V3KEYzixerqpJS5ibdDuema
 VV8qTXnshEjEkPAN10gMtbyDz7fb6lTQwrimi4RRhqMtccGXEOozxuqmcvNlqWn5dACWv92u1ie
 T0ZhqG/xLlUGTGErxU0PlTge6TGA9vUPaWNvpOX0rikM6kby/8pGnhO0k1hBELk6R6IpD32NYpd
 /bfKRszWVgpR2Vxhqg4jstF8GT9kZ9MQdXBqFIxbTb0HvEruUpSTdIdj0KeAVJd2Rxr535GeCXq
 7uwfvRYzFICIhnyYMOAHiXiPEtDf2/rG/o6ryE36gWAJZwAq8YhPgbYKNjry1v9VvNJ+hujRvdz
 RqChusXv6V+40X4sLSBG+1OYupxn+/Xdb5wpHU47Emx6nAUb6mW5aZFR/gPLk42LdM++/NffVOZ
 DvV8/eY2F2rCbb+RB4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

stdout is buffered, so the tools don't notice when writing their output
fails - for example when it's redirected to a full device or closed -
because the buffer is only flushed by the C library at exit, which
doesn't report errors. They exit with status 0 even though nothing was
printed:

  $ gpiodetect >&-; echo $?
  0

Add a helper that flushes stdout and dies if that or any earlier write
failed. Call it before exiting from gpiodetect, gpioinfo, gpioget,
gpiomon and gpionotify and instead of the bare fflush() in the event
loops of gpiomon and gpionotify, so that they don't keep running with
nowhere to print the events.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 70 ++++++++++++++++++++++++++++++++++++++++++++++
 tools/gpiodetect.c         |  2 ++
 tools/gpioget.c            |  1 +
 tools/gpioinfo.c           |  1 +
 tools/gpiomon.c            |  3 +-
 tools/gpionotify.c         |  3 +-
 tools/tools-common.c       | 16 +++++++++++
 tools/tools-common.h       |  1 +
 8 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 5ed0af5525933812e032356501bf6a2e825045b9..a6c72afddb842d5e847863491a235bba13f88ae7 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -108,6 +108,22 @@ test_gpiodetect_with_nonexistent_chip() {
 ".*cannot find GPIO chip character device 'nonexistent-chip'"
 }
 
+test_gpiodetect_with_stdout_write_error() {
+	gpiosim_chip sim0 num_lines=4
+
+	output=$(timeout 10s gpiodetect "${GPIOSIM_CHIP_NAME[sim0]}" 2>&1 >/dev/full)
+	status=$?
+
+	output_regex_match ".*error writing to stdout: No space left on device"
+	status_is 1
+
+	output=$(timeout 10s gpiodetect "${GPIOSIM_CHIP_NAME[sim0]}" 2>&1 >&-)
+	status=$?
+
+	output_regex_match ".*error writing to stdout: Bad file descriptor"
+	status_is 1
+}
+
 #
 # gpioinfo test cases
 #
@@ -493,6 +509,16 @@ test_gpioinfo_quoted_output_consistency() {
 	dut_wait
 }
 
+test_gpioinfo_with_stdout_write_error() {
+	gpiosim_chip sim0 num_lines=4
+
+	output=$(timeout 10s gpioinfo --chip "${GPIOSIM_CHIP_NAME[sim0]}" 2>&1 >/dev/full)
+	status=$?
+
+	output_regex_match ".*error writing to stdout: No space left on device"
+	status_is 1
+}
+
 #
 # gpioget test cases
 #
@@ -983,6 +1009,16 @@ test_gpioget_with_malformed_offsets() {
 	done
 }
 
+test_gpioget_with_stdout_write_error() {
+	gpiosim_chip sim0 num_lines=4
+
+	output=$(timeout 10s gpioget --chip "${GPIOSIM_CHIP_NAME[sim0]}" 0 2>&1 >/dev/full)
+	status=$?
+
+	output_regex_match ".*error writing to stdout: No space left on device"
+	status_is 1
+}
+
 #
 # gpioset test cases
 #
@@ -2531,6 +2567,23 @@ test_gpiomon_quiet_with_initial_state() {
 	output_is ""
 }
 
+test_gpiomon_with_stdout_write_error() {
+	gpiosim_chip sim0 num_lines=4
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	coproc timeout 10s gpiomon --num-events=1 --chip "$sim0" 0 2>&1 >/dev/full
+	DUT_PID=$COPROC_PID
+
+	# give the process time to request the line
+	sleep 0.2
+	gpiosim_set_pull sim0 0 pull-up
+
+	dut_regex_match ".*error writing to stdout: No space left on device"
+	dut_wait
+	status_is 1
+}
+
 #
 # gpionotify test cases
 #
@@ -3111,6 +3164,23 @@ test_gpionotify_with_custom_format_unknown_specifier() {
 	output_is "%x"
 }
 
+test_gpionotify_with_stdout_write_error() {
+	gpiosim_chip sim0 num_lines=4
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	coproc timeout 10s gpionotify --num-events=1 --chip "$sim0" 0 2>&1 >/dev/full
+	DUT_PID=$COPROC_PID
+
+	# give the process time to start watching the line
+	sleep 0.2
+	request_release_line "$sim0" 0
+
+	dut_regex_match ".*error writing to stdout: No space left on device"
+	dut_wait
+	status_is 1
+}
+
 #
 # gpioctl test cases
 #
diff --git a/tools/gpiodetect.c b/tools/gpiodetect.c
index 0a3461ba4a977a44c605ea051c0c61826910e186..f42bc4dcc170f75f63cf7385f91dbbed8b3a0a12 100644
--- a/tools/gpiodetect.c
+++ b/tools/gpiodetect.c
@@ -120,5 +120,7 @@ int main(int argc, char **argv)
 		}
 	}
 
+	flush_stdout_or_die();
+
 	return ret;
 }
diff --git a/tools/gpioget.c b/tools/gpioget.c
index b733af9f78231eb63632a4ff43d05e449da2cbc1..d8c8b5b71e2814ade474adeb873bc0e046cebe8b 100644
--- a/tools/gpioget.c
+++ b/tools/gpioget.c
@@ -235,6 +235,7 @@ int main(int argc, char **argv)
 	free(requests);
 	free(offsets);
 	free(values);
+	flush_stdout_or_die();
 
 	return EXIT_SUCCESS;
 }
diff --git a/tools/gpioinfo.c b/tools/gpioinfo.c
index 007d944afb26848c41e7117f9307eb6972c72fbf..3a23366323184ff28d0dd0a7a521e9ce2a5e20f7 100644
--- a/tools/gpioinfo.c
+++ b/tools/gpioinfo.c
@@ -267,6 +267,7 @@ int main(int argc, char **argv)
 	if (argc && resolver->num_found != argc)
 		ret = EXIT_FAILURE;
 	free_line_resolver(resolver);
+	flush_stdout_or_die();
 
 	return ret;
 }
diff --git a/tools/gpiomon.c b/tools/gpiomon.c
index 007ffd0d8690224a46044ab1c402deba2cb87f84..c37f2cc81aa27fd703627d3e27da2d130a261eed 100644
--- a/tools/gpiomon.c
+++ b/tools/gpiomon.c
@@ -393,7 +393,7 @@ int main(int argc, char **argv)
 	}
 
 	for (;;) {
-		fflush(stdout);
+		flush_stdout_or_die();
 
 		ret = ppoll(pollfds, resolver->num_chips,
 			    cfg.idle_timeout > 0 ? &idle_timeout : NULL, NULL);
@@ -438,6 +438,7 @@ done:
 	gpiod_edge_event_buffer_free(event_buffer);
 	free(offsets);
 	free(values);
+	flush_stdout_or_die();
 
 	return EXIT_SUCCESS;
 }
diff --git a/tools/gpionotify.c b/tools/gpionotify.c
index 133743b0da1841f4ec9ff4ee5f02c3f37a2fc926..38462f4d071aca8837e65f551ef00118fcdcdcab 100644
--- a/tools/gpionotify.c
+++ b/tools/gpionotify.c
@@ -431,7 +431,7 @@ int main(int argc, char **argv)
 	}
 
 	for (;;) {
-		fflush(stdout);
+		flush_stdout_or_die();
 
 		ret = ppoll(pollfds, resolver->num_chips,
 			    cfg.idle_timeout > 0 ? &idle_timeout : NULL, NULL);
@@ -474,6 +474,7 @@ done:
 	free(pollfds);
 	free(chips);
 	free_line_resolver(resolver);
+	flush_stdout_or_die();
 
 	return EXIT_SUCCESS;
 }
diff --git a/tools/tools-common.c b/tools/tools-common.c
index 820d5080d8f74cb4d5e2cf98c85ee3e2f354a2fe..5d47ca7bd765173074c7861c3f687cf079f24cae 100644
--- a/tools/tools-common.c
+++ b/tools/tools-common.c
@@ -94,6 +94,22 @@ void die_perror(const char *fmt, ...)
 	exit(EXIT_FAILURE);
 }
 
+/*
+ * Output is buffered so write errors, such as with stdout redirected to a full
+ * device, are only noticed when flushing it. Make them fatal so that they
+ * don't go unnoticed.
+ */
+void flush_stdout_or_die(void)
+{
+	bool had_error = ferror(stdout);
+
+	if (fflush(stdout) == EOF)
+		die_perror("error writing to stdout");
+
+	if (had_error)
+		die("error writing to stdout");
+}
+
 void print_version(void)
 {
 	printf("%s v%s (libgpiod v%s)\n",
diff --git a/tools/tools-common.h b/tools/tools-common.h
index eb51fae9286d63e9932a82027c60665ea6e77c05..0458d10ed0f1027edb76c5343ab91dd588be5aaa 100644
--- a/tools/tools-common.h
+++ b/tools/tools-common.h
@@ -35,6 +35,7 @@ void print_perror(const char *fmt, ...) PRINTF(1, 2);
 void die(const char *fmt, ...) NORETURN PRINTF(1, 2);
 void die_oom(void) NORETURN;
 void die_perror(const char *fmt, ...) NORETURN PRINTF(1, 2);
+void flush_stdout_or_die(void);
 void print_version(void);
 int parse_bias_or_die(const char *option);
 int parse_line_value_or_die(const char *option);

-- 
2.47.3

