Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431711;
	b=oowqXhgCE9QvSA6CnpSwiYuyaRkL+7eHGupWyzXWfESW+3XI8yS/z53MjK2W2WgkjS+6
	 mPgaga4QdZO4tJYbRPxhY3uxmjknoj2aF5h1aEihnZiTZ6OhGTfCrPCLB1mEMZ89qkASZ
	 FNO4BzFvK7cEKtPzIuqUqhB/gNxoUvLklWZLW1g37yAlp5VdrROe/8I7I7X7WP04y/svo
	 ANxGNiJJmO31dNdB90Wh0c+QwVUwx8DfJOqEEo4BoHx/L4Tvd+bZLdpqzX0+HszlT65P9
	 wXanG6v2ZYC0M+JAG0s136sGV7xkgJvQ6kcaVSpkC27HzdQ74bi9cB6Q7U74PvblGgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FbuGG5UHyuT4Xzuq7IDi9+HfM6B/m4HXq9j7JQRMd38=;
	b=2JpcYIceaI+kjcjyfcnh3gEfWXRXTPDpJhGB5gwwJ+mDvsW4L/9EHj7KvS0zz71gXf48
	 wKuzPtnNnLTPSoyYDhdBhGPn7csWv0kQftL9+GcjAvIvE0OGF+MDbcQmB6oljJjR1+F7i
	 qr7vrta/du3sZFPw8xGrEDwHx7TDp8fhs1/vg+CUTYFMuGBnpVF8PvIg009Yy/VapIT83
	 rt7QBEekvQHj61ZqMBSqTU74wGfPtFLnD0NLfcS1E6WZZkUs4HleOVvpiitFOyHVehg/O
	 5udBaFNph/obMWyouw0LiFH+94yK/6xEMdZ5Z58eUzygPSMymqUNvHSQv3vMqfuFJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHmkNVHb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dUu9n3xh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81865606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81865606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHmkNVHb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dUu9n3xh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb93S3380568
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FbuGG5UHyuT4Xzuq7IDi9+HfM6B/m4HXq9j7JQRMd38=; b=hHmkNVHbBABXewCu
	+hP7k/natOBHGopa+HRWdsJMyl2w9yoI7PhewHP78gMWc99tscglNnRgpXWM6koV
	R2vjr0FT/t9f7glqPcS9IYiYBm8Ufpn+DJgBApCMSfLMynyYub36ipCyVobx2T4N
	EgwmTySnA47PXX3yxFEZ/5LdoZfpXktNKr6k1HI5FFK5h4pEfgYXNuJzQnF6uMc3
	nsVG4vEOrEWnuQOrVRGE67cIG2Az8pa8IqsfqOoaTBR2IXiZH3x0zHYuMapP6Qlw
	ESBrgf0NEQ1zqZBTr9lZGaeT8fAZXoNzXt5wDabn/Yqq8IfZz78R+XRzn/JjZhdY
	OpBw9Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9j5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:09 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a184677cadso319947241.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431709; x=1798036509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbuGG5UHyuT4Xzuq7IDi9+HfM6B/m4HXq9j7JQRMd38=;
        b=dUu9n3xhSklpSUwOJKfgfnK0WB+JFtm4fCxrwzu9+7VNaPCv6DZbdjgwa4T2ZP6D5Q
         1tgVkKbyOiDTtzbjVOA4tjGIy875OikgJIvq/XwiGidT49MEAifkijS0UmDdCMq2doxL
         beny20OQWoMLVv709BZ5AfDAy0OkhdkWoP8vTvW6U3SU4LfKIHmVQGVfh+X+vodoRR5S
         H3OR7eqBkHIoVSVHu3y5bODLQeofERhgw2ZpwSjLuzEY90CXcl6JRiy7RIs3uBvFWmXV
         gaLQk4jf5PwiaovJJv8x3BZoPvCdMpIN1tlGr7NBYRh8teKHeJzPFQmAHOCX1zlWmvP3
         TFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431709; x=1798036509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FbuGG5UHyuT4Xzuq7IDi9+HfM6B/m4HXq9j7JQRMd38=;
        b=PdXGl4EKuKKGX+neWLCxYKHRQfyFrQ92uEMWdW7leV8kbMqMw2SWL/VuMmGZIoJEoY
         nkjmGfPntrXguqfrJQf93N8nm09pdUqjJnW55MnVE9S//yn6R01TemlTyQxUyD8Ukswn
         bmvT68enno+JFoT6tLB8rti3klMwtG909pDOjfYJdSZz1Hjr7XbjWE/SJBpMiRFWTHWH
         ROGTJd5B8V/AdIaAARnx+/H4do2VmWa1cgY5EiZZ1OqTOwA7XBO6LmqVeL00k+qcm8cY
         ddxQLdLWtlhDCJWo/94eaf7KUhKUN11arvY3dDvFVLFwIWCckk0FvjRaidUkGHW2iK0O
         TOsA==
X-Gm-Message-State: AB4q+uGhO+QQaQxuQA336o1kCSgC7Jh90XxDyUECqqyHCaw23vOqvSzf
	AMOoOG7k4wOA5zVevUIMEFuB3jXISPM7MRn0kaiK0SecLq01oT2jf0GbpYrE0CKWEN/DoIkFY/T
	U/SChmY0DwV9cyI3vg8t6nj0Ubii7tBIRC9WvX0wI+mf7Q2dgjwBx9MYJbkGLbpnu
X-Gm-Gg: AZFdTZcSfNef2y1ZFrUxC9UmU5JbHsK9GW20Ec++IC0TJUxl+eYZ3d4U4VgQegWGc5p
	Z3yJtxDiB8qIGHH6YXxB4cw0t0r6jkKSl5WUBlreAfcKy7qFs0Mc/JviaAvsTN63QHUV8GLLf0Q
	UxW6Uwq9fy/Brtc9azZ44i2owfRsgepGjbeF+2NIKv5h2aFS+9NVuMMmMScO7TSsFyhuSquSBPT
	KIz1nikr5mn66w6t+kA13BmjeYLwEDNwg/HrK9JwOzXi/leWl+oYue1+usyaDWVrHWEoztgzL2E
	dfDlFPL9xtH4YB8aZR7qXYRdviMet3Ni6PL8cJg9Ty8cPDUVVogw/b2UmTf9xCYlgradAiO0tFh
	g6AbYIi/gx44OkFB1sKBmH3Yxzzm8j5apIi/ukyTINDbgNCvDD4kccS7bHuaV9ByTGUfMwe0E3B
	024F5PRA3xY3hPF9utRpYv8hj6stPWe3TLoSCxL28oC0JYk6EejKr2M3Wa86UBjsSHMFCNM9ysr
	g==
X-Received: by 2002:a05:6102:4497:b0:7cc:9a7:7b83 with SMTP id ada2fe7eead31-7dbd02e99c8mr1551161137.15.1797431708882;
        Wed, 16 Dec 2026 06:35:08 -0800 (PST)
X-Received: by 2002:a05:6102:4497:b0:7cc:9a7:7b83 with SMTP id ada2fe7eead31-7dbd02e99c8mr1551150137.15.1797431708429;
        Wed, 16 Dec 2026 06:35:08 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:50 +0100
Subject: [PATCH libgpiod 10/10] build: respect the bindings-python feature
 when looking up Python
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
Message-Id: <20261216-build-opts-fixes-v1-10-855d88809c14@oss.qualcomm.com>
References: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
In-Reply-To: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Erik Wierich <erik@riscstar.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3472;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=C/DF9PYn6SXfH/p0yf182tLklININYV3GEmKZCXLl7M=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGHhUeDuSbr6m9lFgQtSntf8bWeBz6eTPKrb
 mgsSxUpFReJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhwAKCRAFnS7L/zaE
 w47zEACF/5wxJz8+tEZkdL8a4PYCgcsV8Lvognaq0/JT29xFCQ0z54qNKm9rtSs8U+3B8yyhLQc
 pdescza+Jwcxp9j40C4YPbwgoCsnNPNXFcUMt3850/PEVx4PNGINe+aXCpzVNjMA2E8+6kz4zDn
 LbhlMNvljZmKAIml8tYW/WVcd4HC3moM6LqpdGrk8pOlJJYAkh/eg3uwyF1Q0E4IQjXHLKSxyWb
 tsHAHgqw5Ux7zxB7MZJfg2JWoxgkoHekGlis5VzvFfU8gPTOaISXiDAcI0beI/OVoklycBCDNlX
 68LoyEFnm4uwAGoG3QZxqYH8nsYSx6CF8bbyvKJk92v78Jx5SPInnfBU6GCZn7B9mvCQk+hesLq
 BZKS3i/L5ZLvng3X8jcwb8uZV3vqG8nSXwMnnFLdBAwwcDnM0x+yHDBTOPqgPnOnDvgulShPow8
 8VculJtLC92FThLuvj/Fa4Cm4+dz0uISy/8S9ljq5shMMOM+tosTOFKuhbGz33NGYyvpGlTZlES
 J0OSRt43gl4ViqLYiCW69xkjAY+h+tejY+oHAnlETAHeLH6j1OBQRJB4FJU4qxwlRWt6FARqx48
 D9wWJ21vZmel5VJHkBt5Atj2FpGZ7AvbCc/LX7fq0CfwP+AR8vv/toeS+6ZAmOEvHJm/kE1oiN0
 Ww/XiA+ob/h3vEw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22a19d cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=waYp6A0P6_S1QQMTasoA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: Xr9R8O16KvpM-23E0WntrTN9DAWBRIjD
X-Proofpoint-GUID: Xr9R8O16KvpM-23E0WntrTN9DAWBRIjD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX+wswdM2OEWh3
 rJdBvqxipt/b0dFau0XYdgKpmsTCc7Q+A3IzekzZ98S5O+fgxdr/v85ReoiFVB693FTjrnxJY6Q
 YYIIKPsl3/vnEy1BHBcPkVWxIozLmTk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX22bZ8GAv59Ip
 G9krBThhFvlRjvG15lesgyZJxfaZlV92JXN8itg20sGJ1BlwA0HVgKr+2vEFzqf6Mk/wJHZq7jj
 nEnQBmn0f9b71LY29mo3jmdgFlcSBYIQ/Qx9aZe3ZLvc4CpeDfrkr3vjnFho/RsVk+s0mrd2p6S
 LKfjnsprHXyMX3JW3bhShiROVDqitEmBBMFdncoo3TOZXmb1xt6zCAW0RrE5g5WEN4lpkj07iA/
 N2IfvfxwMMamIXZ1GCJxwECYBN8RlECUczaSMuPijZGIuj+GVz5YBQ5sYd6VoxYhjXiGG+wkWh4
 vQ7/P8HxfQWSZnfQdCOJE9P2Rllvi6WO+Cd+Yr6WTqqqZlOeTR+NsCp97VuaCcr5E3KJBisSgRv
 KxZKWkpRsCnMVz4dYWfVoIgwk2vTyPJnnvEju7T9/85PxNZGvnjFZjFsDMSqmnVDwobGPzywPXs
 ReIhpbcr5rTsIbdrahA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

The Python interpreter is looked up with required: true as soon as the
bindings-python feature is allowed. With -Dbindings-python=auto the
configuration fails if no usable python3 can be found instead of
skipping the bindings:

  $ PATH=<dir with a broken python3>:$PATH meson setup build -Dbindings-python=auto
  bindings/python/meson.build:4:22: ERROR: <PythonExternalProgram 'python3' -> [...]> is not a valid python or it is missing distutils

Moreover, the option's description says Python >= 3.10 is required (as
did the autotools build) but the version is never checked, the Python
development files are not checked for either and the summary reports
the bindings as enabled based on the option value alone.

Look up Python in the top-level meson.build together with the other
dependencies, pass the feature to find_installation() and require
Python >= 3.10 along with its development files. Use the result to
decide whether to build the bindings and what to report in the summary.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 bindings/meson.build        |  2 +-
 bindings/python/meson.build |  2 --
 meson.build                 | 17 ++++++++++++++++-
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/bindings/meson.build b/bindings/meson.build
index 0d8768cfc98dc651286ad0721b35bed18ec0c43b..36cd56ba4237ab0c1fafbc1d353b1691baf9c26c 100644
--- a/bindings/meson.build
+++ b/bindings/meson.build
@@ -9,7 +9,7 @@ if glib_enabled
   subdir('glib')
 endif
 
-if opt_bindings_python.allowed()
+if python_enabled
   subdir('python')
 endif
 
diff --git a/bindings/python/meson.build b/bindings/python/meson.build
index f01923cf33cd9bf2f9a6d2c43c36f6b38622d1a2..9792614ce7eb8f9bf3899acc8831f10f0b3b49cf 100644
--- a/bindings/python/meson.build
+++ b/bindings/python/meson.build
@@ -1,8 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 # SPDX-FileCopyrightText: 2026 Qualcomm Technologies, Inc. and/or its subsidiaries
 
-py = import('python').find_installation('python3', required: true)
-
 subdir('gpiod')
 
 if tests_enabled
diff --git a/meson.build b/meson.build
index ae17e284576d2df81f31a9ba75bc53118e684df8..41fae36e723e144e62e99d9a6923d56e9334395a 100644
--- a/meson.build
+++ b/meson.build
@@ -206,6 +206,21 @@ else
   rust_enabled = false
 endif
 
+if opt_bindings_python.allowed()
+  py = import('python').find_installation('python3', required: opt_bindings_python)
+  python_enabled = py.found()
+  if python_enabled
+    opt_bindings_python = opt_bindings_python.require(
+      py.language_version().version_compare('>= 3.10'),
+      error_message: 'Python bindings require Python >= 3.10')
+    # The C extension needs the Python development files.
+    py_dep = py.dependency(required: opt_bindings_python)
+    python_enabled = opt_bindings_python.allowed() and py_dep.found()
+  endif
+else
+  python_enabled = false
+endif
+
 help2man = find_program('help2man', required: false)
 
 cc = meson.get_compiler('c')
@@ -343,7 +358,7 @@ if cxx_enabled
   bindings_summary += {'C++ tests' : cxx_tests_enabled}
 endif
 bindings_summary += {
-  'Python'                : opt_bindings_python.allowed(),
+  'Python'                : python_enabled,
   'Rust'                  : rust_enabled,
   'GLib'                  : glib_enabled,
 }

-- 
2.47.3

